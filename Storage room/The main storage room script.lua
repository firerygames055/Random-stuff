local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local hasSpawnedCustomRoom = false

local function SetupRoom()
    if hasSpawnedCustomRoom then return end

    local latestRoomVal = ReplicatedStorage.GameData.LatestRoom.Value
    local roomFolder = Workspace:WaitForChild("CurrentRooms"):FindFirstChild(tostring(latestRoomVal))
    if not roomFolder then return end

    local fakeDoor = roomFolder:FindFirstChild("FakeDoor_Hotel", true)
    local targetCFrame = fakeDoor and fakeDoor:GetPivot() or CFrame.new(0, 0, 0)
    if fakeDoor then fakeDoor:Destroy() end

    local url = "https://github.com/firerygames055/Random-stuff/raw/refs/heads/main/Storage%20room/TheStorageRoomFixed.rbxm"
    local fileName = "StorageRoom.rbxm"
    writefile(fileName, game:HttpGet(url))

    local newRoom = game:GetObjects(getcustomasset(fileName))[1]
    newRoom.Parent = roomFolder
    newRoom:PivotTo(targetCFrame * CFrame.Angles(0, math.rad(180), 0))

    hasSpawnedCustomRoom = true
    task.wait(0.5)

    local CharredRoomlast = roomFolder:FindFirstChild("CharredRoom")
    if not CharredRoomlast then return warn("[StorageRoom] Model not found") end

    -- ============================================================
    -- SAFE LOOKUPS
    -- ============================================================
    local function find(instance, path)
        local current = instance
        for _, name in ipairs(path) do
            if not current then return nil end
            current = current:FindFirstChild(name)
        end
        return current
    end

    local CustomPainting   = find(CharredRoomlast, {"Charred", "CustomPainting", "InteractPrompt"})
    local Burnt            = find(CharredRoomlast, {"73", "Assets", "Burnt", "InteractPrompt"})
    local Painting_Small   = find(CharredRoomlast, {"73", "Assets", "Painting_Small", "InteractPrompt"})
    local CandleCrate      = find(CharredRoomlast, {"73", "Assets", "CandleCrate", "InteractPrompt"})
    local Note             = find(CharredRoomlast, {"Charred", "Note", "OldNote", "InteractPrompt"})
    local Candle           = find(CharredRoomlast, {"73", "Assets", "CandleCrate", "Candle", "Handle", "InteractPrompt"})
    local Painting_VeryBig = find(CharredRoomlast, {"Charred", "Painting_VeryBig", "InteractPrompt"})
    local ReallyTextPart   = find(CharredRoomlast, {"Tools_for_script", "ReallyTextPart"})
    local FogPart          = find(CharredRoomlast, {"Tools_for_script", "FogPart"})

    -- ============================================================
    -- CAPTION HELPER
    -- ============================================================
    local function cap(text)
        firesignal(ReplicatedStorage.Bricks.Caption.OnClientEvent, text)
    end

    -- ============================================================
    -- HANDLERS
    -- ============================================================
    local function onTriggered1()
        cap("It emits a strange sound...")
        local cue2 = Instance.new("Sound")
        cue2.Parent = Workspace
        cue2.Name = "Sound"
        cue2.SoundId = "rbxassetid://313948389"
        cue2.Volume = 0.9
        cue2.PlaybackSpeed = 1
        cue2:Play()
        task.wait(1)
    end

    local function onTriggered2()
        cap("Its burnt.")
    end

    local function onTriggered3()
        cap("Its a dusty painting.")
    end

    local function onTriggered4()
        cap("You search the uncharred box, you find nothing in value but a candle.")
        task.wait(2.5)
        cap("You pick it up and it bursts in blue flame..")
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
        local cue2 = Instance.new("Sound")
        cue2.Parent = Workspace
        cue2.Name = "Sound"
        cue2.SoundId = "rbxassetid://4288784832"
        cue2.Volume = 1
        cue2.PlaybackSpeed = 1
        cue2:Play()
        task.wait(1)
        cap("... what was that?")
    end

    local function onTriggeredPainting_VeryBig()
        cap("Its a dusty painting.")
    end

    local function onTriggeredText()
        cap("The smell of dusty fills your nose.")
        task.wait(2.5)
        cap("Something doesn't feel right...")
        task.wait(2.5)
        cap("Its so dusty, like a fire broke out..")
        task.wait(2.5)
        cap("Maybe i should scavenge and see what i can find..")
    end

    local function onTriggeredFog()
        game.Lighting.FogEnd = 70
        game.Lighting.FogStart = 20
        game.Lighting.OutdoorAmbient = Color3.fromRGB(54, 58, 76)

        local cue2 = Instance.new("Sound")
        cue2.Parent = Workspace
        cue2.Name = "Sound"
        cue2.SoundId = "rbxassetid://9112775175"
        cue2.Volume = 0.7
        cue2.PlaybackSpeed = 1
        cue2:Play()
        task.wait(0.6)

        task.wait(20)
        cap("Why is it so dark?")

        task.wait(21)
        ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
        firesignal(
            ReplicatedStorage.Bricks.UseEventModule.OnClientEvent,
            "breakLights",
            Workspace.CurrentRooms[ReplicatedStorage.GameData.LatestRoom.Value],
            0.416,
            60
        )
    end

    -- ============================================================
    -- DOOR HANDLER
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
    -- CONNECTIONS (safe, only if prompt exists)
    -- ============================================================
    local function connectPrompt(prompt, handler, label)
        if not prompt then
            warn("[StorageRoom] Missing prompt: " .. label)
            return
        end
        prompt.Triggered:Connect(handler)
    end

    connectPrompt(CustomPainting,   onTriggered1,                "CustomPainting")
    connectPrompt(Burnt,            onTriggered2,                "Burnt")
    connectPrompt(Painting_Small,   onTriggered3,                "Painting_Small")
    connectPrompt(CandleCrate,      onTriggered4,                "CandleCrate")
    connectPrompt(Note,             onTriggeredNote,             "Note")
    connectPrompt(Painting_VeryBig, onTriggeredPainting_VeryBig, "Painting_VeryBig")
    connectPrompt(ReallyTextPart,   onTriggeredText,             "ReallyTextPart")
    connectPrompt(FogPart,          onTriggeredFog,              "FogPart")

    -- fire the intro text once
    task.spawn(onTriggeredText)
end

SetupRoom()
