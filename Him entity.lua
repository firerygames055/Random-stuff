local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Random-stuff/refs/heads/main/OldSpawner.lua"))()

---====== Create entity ======---

local entity = Spawner.createEntity({
    CustomName = "Him",
    Model = "rbxassetid://114440873768242",
    Speed = 660,
    DelayTime = 4,
    HeightOffset = 0,
    CanKill = true,
    KillRange = 60,
    BackwardsMovement = false,
    BreakLights = false,
    FlickerLights = {
        false,
        1
    },
    Cycles = {
        Min = 6,
        Max = 7,
        WaitTime = 0
    },
    CamShake = {
        false,
        {1.5, 20, 0.1, 1},
        100
    },
    Jumpscare = {
        false,
        {}
    },
    CustomDialog = {
        "!!!!!!!!!!!!!!!!!!",
        "Uhhh... Okay.",
        "I really don't know where did that entity come from.",
        "Hide when this happens!"
    }
})

---====== Debug entity ======---

entity.Debug.OnEntitySpawned = function()
    print("Entity has spawned")
end

entity.Debug.OnEntityDespawned = function()
    print("Entity has despawned")
end

entity.Debug.OnEntityStartMoving = function()
    print("Entity has started moving")
end

entity.Debug.OnEntityFinishedRebound = function()
    print("Entity has finished rebounding")
end

entity.Debug.OnEntityEnteredRoom = function(room)
    print("Entity has entered room:", room.Name)
end

entity.Debug.OnLookAtEntity = function()
    print("Player is looking at entity")
end

entity.Debug.OnDeath = function()
    print("Entity has killed the player")

    local TweenService = game:GetService("TweenService")
    local CoreGui = game:GetService("CoreGui")

    pcall(function()
        if CoreGui:FindFirstChild("JumpscareGui") then
            CoreGui.JumpscareGui:Destroy()
        end
    end)

    local gui = Instance.new("ScreenGui")
    gui.Name = "JumpscareGui"
    gui.IgnoreGuiInset = true
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent = CoreGui

    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(1, 0, 1, 0)
    bg.BackgroundColor3 = Color3.new(0, 0, 0)
    bg.BorderSizePixel = 0
    bg.ZIndex = 999
    bg.Parent = gui

    local face = Instance.new("ImageLabel")
    face.AnchorPoint = Vector2.new(0.5, 0.5)
    face.Position = UDim2.new(0.5, 0, 0.5, 0)
    face.Size = UDim2.new(0, 150, 0, 150)
    face.BackgroundTransparency = 1
    face.Image = "rbxassetid://10601028487" -- 2 eye sets
    face.ResampleMode = Enum.ResamplerMode.Pixelated
    face.Parent = bg

    local sound1 = Instance.new("Sound")
    sound1.SoundId = "rbxassetid://2663254285"
    sound1.Volume = 12
    sound1.Parent = workspace

    local sound2 = Instance.new("Sound")
    sound2.SoundId = "rbxassetid://7837535984" -- 1 eye / "I see you"
    sound2.Volume = 14
    sound2.Parent = workspace

    local screenY = gui.AbsoluteSize.Y
    local minSize = screenY / 5
    local maxSize = screenY / 2.5

    -- Shake loop
    task.spawn(function()
        local basePos = face.Position
        while gui.Parent do
            face.Position = basePos + UDim2.new(0, math.random(-10, 10), 0, math.random(-10, 10))
            face.Rotation = math.random(-5, 5)
            task.wait()
        end
    end)

    -- 1. 3 steps coming close (3 x 0.75s = 2.25 seconds)
    sound1:Play()
    for _ = 1, 3 do
        task.wait(0.75)
        local grow = (maxSize - minSize) / 3
        face.Size = face.Size + UDim2.new(0, grow, 0, grow)
    end

    -- 2. Single big eye + "I see you" (1.75 seconds -> Total = 4.0 seconds exact)
    face.Image = "rbxassetid://10657365540"
    face.Size = UDim2.new(0, maxSize, 0, maxSize)
    sound2:Play()

    TweenService:Create(face, TweenInfo.new(1.75), {
        Size = UDim2.new(0, screenY * 3, 0, screenY * 3),
        ImageTransparency = 0.5
    }):Play()

    task.wait(1.75)

    gui:Destroy()
    sound1:Destroy()
    sound2:Destroy()
end

---====== Run entity ======---

Spawner.runEntity(entity)
