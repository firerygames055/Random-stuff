local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local hasSpawnedCustomRoom = false

local function SetupRoomAndInteractions()
    if hasSpawnedCustomRoom then return end

    local latestRoomVal = ReplicatedStorage.GameData.LatestRoom.Value
    local roomFolder = Workspace:WaitForChild("CurrentRooms"):FindFirstChild(tostring(latestRoomVal))
    if not roomFolder then return end

    -- ============================================================
    -- SPAWN THE ROOM
    -- ============================================================
    local fakeDoor = roomFolder:FindFirstChild("FakeDoor_Hotel", true)
    local targetCFrame = fakeDoor and fakeDoor:GetPivot() or CFrame.new(0, 0, 0)
    if fakeDoor then fakeDoor:Destroy() end

    local url = "https://github.com/firerygames055/Random-stuff/raw/refs/heads/main/Storage%20room/TheStorageRoomFixed.rbxm"
    local fileName = "CharredRoomFixed2.rbxm"
    writefile(fileName, game:HttpGet(url))
    
    local newRoom = game:GetObjects(getcustomasset(fileName))[1]
    newRoom.Parent = roomFolder
    newRoom:PivotTo(targetCFrame * CFrame.Angles(0, math.rad(180), 0))

    hasSpawnedCustomRoom = true
    task.wait(0.5)

    local CharredRoomlast = roomFolder:FindFirstChild("CharredRoom")
    if not CharredRoomlast then return warn("[CharredRoom] Model not found") end

    -- ============================================================
    -- BARRIER DESTROYER
    -- ============================================================
    for _, part in ipairs(CharredRoomlast:GetDescendants()) do
        if part:IsA("BasePart") then
            local isInvisible = part.Transparency == 1
            local isBlack = part.Color == Color3.fromRGB(0,0,0)
            local isBarrierName = string.find(string.lower(part.Name), "barrier") or string.find(string.lower(part.Name), "blocker")
            
            if isInvisible or isBlack or isBarrierName then
                part.CanCollide = false
                part.CanTouch = false
            end
        end
    end

    -- ============================================================
    -- EXACT LEGACY PATHS
    -- ============================================================
    local function find(instance, path)
        local current = instance
        for _, name in ipairs(path) do
            current = current:FindFirstChild(name)
            if not current then return nil end
        end
        return current
    end

    local CustomPainting = find(CharredRoomlast, {"Charred", "CustomPainting", "InteractPrompt"}) or find(CharredRoomlast, {"Charred", "CustomPainting", "ProximityPrompt"})
    local Painting_VeryBig = find(CharredRoomlast, {"Charred", "Painting_VeryBig", "InteractPrompt"}) or find(CharredRoomlast, {"Charred", "Painting_VeryBig", "ProximityPrompt"})
    local Painting_Small = find(CharredRoomlast, {"73", "Assets", "Painting_Small", "InteractPrompt"}) or find(CharredRoomlast, {"73", "Assets", "Painting_Small", "ProximityPrompt"})
    
    -- Note prompt lives at Charred -> Note -> ProximityPrompt
    local Note = find(CharredRoomlast, {"Charred", "Note", "OldNote", "InteractPrompt"})
    --- candlecrate
    local CandleCrate = find(CharredRoomlast, {"73", "Assets", "CandleCrate", "Base", "InteractPrompt"})
    
    -- All 3 Burnt Objects
    local Burnt = find(CharredRoomlast, {"73", "Assets", "Burnt", "InteractPrompt"})
    local Burnt2 = find(CharredRoomlast, {"73", "Assets", "Burnt2", "InteractPrompt"})
    local Burnt3 = find(CharredRoomlast, {"73", "Assets", "Burnt3", "InteractPrompt"})
    --- IDK
    local ReallyTextPart = find(CharredRoomlast, {"Tools_for_script", "ReallyTextPart"})
    local FogPart = find(CharredRoomlast, {"Tools_for_script", "FogPart"})

    -- ============================================================
    -- HANDLERS
    -- ============================================================
    local function cap(s) firesignal(ReplicatedStorage.Bricks.Caption.OnClientEvent, s) end

    local function onTriggered1()
        cap("It emits a strange sound...")
        local s = Instance.new("Sound"); s.Parent = Workspace
        s.SoundId = "rbxassetid://313948389"; s.Volume = 0.9; s:Play()
        task.wait(1)
    end

    local function onTriggered2() cap("Its burnt.") end
    local function onTriggered3() cap("Its a dusty painting.") end

    local function onTriggered4()
        cap("You search the uncharred box, you find nothing in value but a candle.")
        task.wait(2.5)
        cap("You pick it up and it bursts in blue flame..")
        task.spawn(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/Junbbinopro/Guiding-light-candle/refs/heads/main/Candle"))()
        end)
        task.wait(2.5)
        cap("You don't feel safe with this candle.")
    end

    local function onTriggeredNote()
        cap("You read the note... it says...")
        task.wait(2.5)
        cap("If you reading this i do not endorse leaving this room.")
        task.wait(2.5)
        cap("God help if the lights break")
        task.wait(2.5)

        game.Lighting.FogEnd = 70
        game.Lighting.FogStart = 20
        game.Lighting.OutdoorAmbient = Color3.fromRGB(54, 58, 76)
        
        local s = Instance.new("Sound"); s.Parent = Workspace
        s.SoundId = "rbxassetid://4288784832"; s.Volume = 1; s:Play()
        
        task.wait(1)
        cap("... what was that?")

        task.wait(3)
        local currentRoom = Workspace.CurrentRooms[ReplicatedStorage.GameData.LatestRoom.Value]
        firesignal(ReplicatedStorage.Bricks.UseEventModule.OnClientEvent, "breakLights", currentRoom, 0.416, 60)
        
        task.spawn(function()
            local currentVal = ReplicatedStorage.GameData.LatestRoom.Value
            while ReplicatedStorage.GameData.LatestRoom.Value == currentVal do
                task.wait(1)
            end
            game.Lighting.FogEnd = 100000
            game.Lighting.FogStart = 0
            game.Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
        end)
    end

    local function onTriggeredText()
        task.wait(3) 
        cap("The smell of dust fills your nose.")
        task.wait(2.5); cap("Something doesn't feel right...")
        task.wait(2.5); cap("Its so dusty, like a fire broke out..")
        task.wait(2.5); cap("Maybe i should scavenge and see what i can find..")
    end

    -- ============================================================
    -- DOOR HANDLER (360 Degree Spin)
    -- ============================================================
    local storageDoor = find(CharredRoomlast, {"Charred", "StorageDoor"})
    if storageDoor then
        local doorPart = storageDoor:IsA("BasePart") and storageDoor or storageDoor:FindFirstChildWhichIsA("BasePart")
        
        if doorPart then
            local prompt = storageDoor:FindFirstChildWhichIsA("ProximityPrompt", true)
            
            if not prompt then
                prompt = Instance.new("ProximityPrompt")
                prompt.ActionText = "Open"
                prompt.ObjectText = "Storage Door"
                prompt.HoldDuration = 0
                prompt.MaxActivationDistance = 10
                prompt.Parent = doorPart
            end

            local isDoorOpen = false

            prompt.Triggered:Connect(function(player)
                if player ~= LocalPlayer or isDoorOpen then return end
                isDoorOpen = true
                prompt.Enabled = false

                local s = Instance.new("Sound"); s.Parent = Workspace
                s.SoundId = "rbxassetid://320946744" 
                s.Volume = 0.8; s:Play()

                for _, child in ipairs(doorPart:GetChildren()) do
                    if child:IsA("Weld") or child:IsA("WeldConstraint") then child:Destroy() end
                end
                for _, child in ipairs(storageDoor:GetChildren()) do
                    if child:IsA("Weld") or child:IsA("WeldConstraint") then child:Destroy() end
                end

                doorPart.Anchored = false
                
                local startCFrame = doorPart.CFrame
                local hingeOffset = startCFrame * CFrame.new(-doorPart.Size.X / 2, 0, 0)
                local centerOffset = CFrame.new(doorPart.Size.X / 2, 0, 0)
                local endCFrame = hingeOffset * CFrame.Angles(0, math.rad(-120), 0) * centerOffset
                
                local TweenService = game:GetService("TweenService")
                local tweenInfo = TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
                
                local tween = TweenService:Create(doorPart, tweenInfo, {CFrame = endCFrame})
                tween:Play()
                
                tween.Completed:Wait()
                for _, part in ipairs(storageDoor:GetDescendants()) do
                    if part:IsA("BasePart") then part.CanCollide = false end
                end
            end)
        end
    end

    -- ============================================================
    -- CONNECTIONS
    -- ============================================================
    local function connectPrompt(obj, handler)
        if not obj then return end
        if obj:IsA("ProximityPrompt") then
            obj.Triggered:Connect(handler)
            return
        end
        local p = obj:FindFirstChildWhichIsA("ProximityPrompt", true)
        if p then p.Triggered:Connect(handler) end
    end

    connectPrompt(CustomPainting, onTriggered1)
    connectPrompt(Painting_VeryBig, onTriggered3)
    connectPrompt(Painting_Small, onTriggered3)
    connectPrompt(Note, onTriggeredNote)
    connectPrompt(CandleCrate, onTriggered4)
    
    connectPrompt(Burnt, onTriggered2)
    connectPrompt(Burnt2, onTriggered2)
    connectPrompt(Burnt3, onTriggered2)
    
    task.spawn(onTriggeredText)

    if FogPart and FogPart:IsA("BasePart") then
        FogPart.CanCollide = false
    end
end

SetupRoomAndInteractions()
