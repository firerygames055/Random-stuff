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

    local url = "https://github.com/firerygames055/Random-stuff/raw/refs/heads/main/Storage%20room/CharredRoom.rbxm"
    local fileName = "CharredRoomFixed.rbxm"
    writefile(fileName, game:HttpGet(url))
    
    local newRoom = game:GetObjects(getcustomasset(fileName))[1]
    newRoom.Parent = roomFolder
    newRoom:PivotTo(targetCFrame * CFrame.Angles(0, math.rad(180), 0))

    hasSpawnedCustomRoom = true
    task.wait(0.5)

    local CharredRoomlast = roomFolder:FindFirstChild("CharredRoom")
    if not CharredRoomlast then return warn("[CharredRoom] Model not found") end

    -- ============================================================
    -- EXACT PATHS
    -- ============================================================
    -- Candle Crate
    local candlePart = CharredRoomlast:FindFirstChild("73") and CharredRoomlast["73"]:FindFirstChild("Assets") and CharredRoomlast["73"].Assets:FindFirstChild("CandleCrate")
    local candlePrompt = candlePart and candlePart:FindFirstChild("InteractPrompt", true)

    -- Burnt, Burnt2, Burnt3
    local assetsFolder = CharredRoomlast:FindFirstChild("73") and CharredRoomlast["73"]:FindFirstChild("Assets")
    local burntPrompt = assetsFolder and assetsFolder:FindFirstChild("Burnt") and assetsFolder.Burnt:FindFirstChild("InteractPrompt", true)
    local burnt2Prompt = assetsFolder and assetsFolder:FindFirstChild("Burnt2") and assetsFolder.Burnt2:FindFirstChild("InteractPrompt", true)
    local burnt3Prompt = assetsFolder and assetsFolder:FindFirstChild("Burnt3") and assetsFolder.Burnt3:FindFirstChild("InteractPrompt", true)

    -- Note
    local notePrompt
    for _, d in ipairs(CharredRoomlast:GetDescendants()) do
        if d:IsA("ProximityPrompt") and d.Parent and d.Parent.Name == "Note" then
            notePrompt = d
            break
        end
    end

    -- Paintings
    local function findPromptByParent(name)
        for _, d in ipairs(CharredRoomlast:GetDescendants()) do
            if d:IsA("ProximityPrompt") and d.Parent and d.Parent.Name == name then return d end
        end
    end

    -- Invisible Parts
    local fogPart = CharredRoomlast:FindFirstChild("FogPart", true)
    local textPart = CharredRoomlast:FindFirstChild("ReallyTextPart", true)

    -- Storage Door
    local storageDoor = CharredRoomlast:FindFirstChild("Charred") and CharredRoomlast.Charred:FindFirstChild("StorageDoor")

    -- ============================================================
    -- HANDLERS
    -- ============================================================
    local function cap(s) firesignal(ReplicatedStorage.Bricks.Caption.OnClientEvent, s) end

    local function onTriggeredCustomPainting()
        cap("It emits a strange sound...")
        local s = Instance.new("Sound"); s.Parent = Workspace
        s.SoundId = "rbxassetid://313948389"; s.Volume = 0.9; s:Play()
    end

    local function onTriggeredBurnt()
        cap("Its burnt.")
    end

    local function onTriggeredPaintingSmall()
        cap("Its a dusty painting.")
    end

    local function onTriggeredCandle()
        cap("You search the uncharred box, you find nothing in value but a candle.")
        task.wait(2.5)
        cap("You pick it up and it bursts in blue flame..")
        
        -- Load the Guiding Light Candle script safely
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
        cap("God help you if the lights turn a color.")
        task.wait(2.5)
        local s = Instance.new("Sound"); s.Parent = Workspace
        s.SoundId = "rbxassetid://4288784832"; s.Volume = 1; s:Play()
        task.wait(1)
        cap("... what was that?")
    end

    local function onTriggeredText()
        cap("The smell of dusty fills your nose.")
        task.wait(2.5); cap("Something doesn't feel right...")
        task.wait(2.5); cap("Its so dusty, like a fire broke out..")
        task.wait(2.5); cap("Maybe i should scavenge and see what i can find..")
    end

    local function onTriggeredFog()
        local s = Instance.new("Sound"); s.Parent = Workspace
        s.SoundId = "rbxassetid://9112775175"; s.Volume = 0.7; s:Play()
        task.wait(0.6)
        task.wait(20)
        cap("Why is it so dark?")
        
        -- Wait for player to leave the room, THEN break lights and apply fog
        ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function()
            ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
            
            firesignal(ReplicatedStorage.Bricks.UseEventModule.OnClientEvent, "breakLights",
                Workspace.CurrentRooms[ReplicatedStorage.GameData.LatestRoom.Value], 0.416, 60)
                
            game.Lighting.FogEnd = 70
            game.Lighting.FogStart = 20
            game.Lighting.OutdoorAmbient = Color3.fromRGB(54, 58, 76)
            
            -- Reset after the NEXT room so the game doesn't stay black forever
            ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
            game.Lighting.FogEnd = 100000
            game.Lighting.FogStart = 0
            game.Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128) 
        end)
    end

    -- ============================================================
    -- DOOR HANDLER (Guaranteed to work)
    -- ============================================================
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

            prompt.Triggered:Connect(function(player)
                if player ~= LocalPlayer then return end
                
                local s = Instance.new("Sound"); s.Parent = Workspace
                s.SoundId = "rbxassetid://12222103" 
                s.Volume = 0.5; s:Play()

                -- Break welds to free the door
                for _, child in ipairs(doorPart:GetChildren()) do
                    if child:IsA("Weld") or child:IsA("WeldConstraint") then child:Destroy() end
                end
                for _, child in ipairs(storageDoor:GetChildren()) do
                    if child:IsA("Weld") or child:IsA("WeldConstraint") then child:Destroy() end
                end

                doorPart.Anchored = false
                doorPart.CanCollide = false
                
                -- Swing open
                local TweenService = game:GetService("TweenService")
                local openCFrame = doorPart.CFrame * CFrame.Angles(0, math.rad(-90), 0)
                TweenService:Create(doorPart, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {CFrame = openCFrame}):Play()
                
                task.wait(0.5)
                for _, part in ipairs(storageDoor:GetDescendants()) do
                    if part:IsA("BasePart") then part.CanCollide = false end
                end
            end)
        end
    end

    -- ============================================================
    -- CONNECTIONS
    -- ============================================================
    local function connect(obj, handler, label)
        if not obj then return warn("[CharredRoom] MISSING: " .. label) end
        if obj:IsA("ProximityPrompt") then
            obj.Triggered:Connect(handler)
        elseif obj:IsA("BasePart") then
            local db = false
            obj.Touched:Connect(function(hit)
                if db then return end
                if Players:GetPlayerFromCharacter(hit.Parent) ~= LocalPlayer then return end
                db = true; handler(); task.wait(1); db = false
            end)
        end
    end

    if candlePrompt then connect(candlePrompt, onTriggeredCandle, "Candle") end
    if burntPrompt then connect(burntPrompt, onTriggeredBurnt, "Burnt") end
    if burnt2Prompt then connect(burnt2Prompt, onTriggeredBurnt, "Burnt2") end
    if burnt3Prompt then connect(burnt3Prompt, onTriggeredBurnt, "Burnt3") end
    if notePrompt then connect(notePrompt, onTriggeredNote, "Note") end

    connect(findPromptByParent("CustomPainting"), onTriggeredCustomPainting, "CustomPainting")
    connect(findPromptByParent("Painting_Small"), onTriggeredPaintingSmall, "Painting_Small")
    connect(findPromptByParent("Painting_VeryBig"), onTriggeredPaintingSmall, "Painting_VeryBig")

    if fogPart then fogPart.CanCollide = false; fogPart.Transparency = 1 end
    if textPart then textPart.CanCollide = false; textPart.Transparency = 1 end

    task.spawn(onTriggeredText)
    task.spawn(function()
        task.wait(2)
        onTriggeredFog()
    end)
end

SetupRoomAndInteractions()
