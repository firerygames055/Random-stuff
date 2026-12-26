--[[
    Patched Screech Spawner (Latest Hotel Compatible)
    Original by MuhXd / Cosmella-v
    Fixed for Latest Hotel by removing Bricks remote & legacy ax_t/ay_t camera crashes
]]--

local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local ReSt = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local Plr = Players.LocalPlayer

local DefaultConfig = {
    Model = "https://github.com",
    Hurts = true,
    Damage = 30,
    WaitTime = 5,
    DeathCause = "Screech",
    CustomDialog = {
        "You died to who you call Screech...",
        "It likes to hide in dark rooms.",
        "If you hear it psst, look around quickly!"
    }
}

local Screech = {}
local screechCounter = 0

-- Self-contained model loader (supports rbxassetid://, numbers, and raw GitHub .rbxm URLs)
local function loadCustomModel(source)
    if source == nil then return nil end
    local str = tostring(source):match("^%s*(.-)%s*$")

    local assetId = str:match("^rbxassetid://(%d+)$") or str:match("^(%d+)$")
    if assetId then
        local ok, objs = pcall(function()
            return game:GetObjects("rbxassetid://" .. assetId)
        end)
        if ok and objs and objs[1] then
            return objs[1]
        end
        warn("ScreechSpawner: Failed to load rbxassetid:", assetId)
        return nil
    end

    if str:match("^https?://") then
        local fileName = "ScreechModel_" .. tostring(math.abs(string.byte(str, 1) or 1) + #str) .. ".rbxm"
        local dlOk, dlErr = pcall(function()
            if not isfile(fileName) then
                writefile(fileName, game:HttpGet(str))
            end
        end)
        if not dlOk then
            warn("ScreechSpawner: Failed to download model:", dlErr)
            return nil
        end

        local getAsset = getcustomasset or getsynasset
        if not getAsset then
            warn("ScreechSpawner: Executor lacks getcustomasset/getsynasset.")
            return nil
        end

        local assetOk, assetUri = pcall(getAsset, fileName)
        if not assetOk then
            warn("ScreechSpawner: Failed to get custom asset:", assetUri)
            return nil
        end

        local objOk, objs = pcall(function()
            return game:GetObjects(assetUri)
        end)
        if objOk and objs and objs[1] then
            return objs[1]
        end
    end

    warn("ScreechSpawner: Could not load model from:", str)
    return nil
end

Screech.createEntity = function(configs)
    assert(typeof(configs) == "table", "ScreechSpawner: Config must be a table")

    for i, v in next, DefaultConfig do
        if configs[i] == nil then
            configs[i] = v
        end
    end

    local modelInstance = loadCustomModel(configs.Model)
    if not modelInstance then
        return nil
    end

    modelInstance.Parent = ReSt

    return {
        entity = modelInstance,
        Config = configs,
        Debug = {
            Looked = function() end,
            Spawned = function() end,
            TimeOut = function() end,
            Despawned = function() end,
        }
    }
end

Screech.Run = function(Model)
    if not Model or not Model.entity then
        warn("ScreechSpawner: Invalid entity table passed to Run()")
        return
    end

    local FakeScreech = Model.entity:Clone()
    local cam = workspace.CurrentCamera

    -- Safely try to load Main_Game for camShaker / finalCamCFrame, fallback to workspace.CurrentCamera
    local okMain, MainGame = pcall(function()
        return require(Plr.PlayerGui.MainUI.Initiator.Main_Game)
    end)
    if not okMain then MainGame = nil end

    screechCounter = screechCounter + 1
    local bindName = "screechStuff_" .. screechCounter

    local verticalOffset = math.random(-1, 1) * 2
    if verticalOffset < 0 then
        verticalOffset = -1.1
    end

    local initCamCF = (MainGame and MainGame.finalCamCFrame) or cam.CFrame
    local spawnDir = (initCamCF.LookVector * Vector3.new(-1, 0, -1) + Vector3.new(0, verticalOffset, 0)).Unit

    FakeScreech.PrimaryPart = FakeScreech.PrimaryPart or FakeScreech:FindFirstChildWhichIsA("BasePart", true)
    if FakeScreech.PrimaryPart then
        FakeScreech:PivotTo(CFrame.new(initCamCF.Position + spawnDir * 4, initCamCF.Position) * CFrame.new(0, 0.5, 0))
    end
    FakeScreech.Parent = cam

    -- Load Animations safely
    local anims = {}
    local animFolder = FakeScreech:FindFirstChild("Animations")
    local animController = FakeScreech:FindFirstChildOfClass("AnimationController") or FakeScreech:FindFirstChildOfClass("Humanoid")

    if animFolder and animController then
        for _, anim in ipairs(animFolder:GetChildren()) do
            if anim:IsA("Animation") then
                anims[anim.Name] = animController:LoadAnimation(anim)
            end
        end
    end

    if anims.Idle then anims.Idle:Play() end

    -- Play Psst Sound safely
    task.delay(math.random(1, 10) / 5, function()
        local root = FakeScreech:FindFirstChild("Root") or FakeScreech.PrimaryPart
        local snd = root and root:FindFirstChildWhichIsA("Sound", true)
        if snd then
            snd:Play()
        end
    end)

    local startTime = tick()
    local duration = (Model.Config.WaitTime or 5) + (math.random(1, 10) / 5)
    local isDone = false
    local targetCFrame = FakeScreech:GetPivot()
    local trackingLook = true
    local pointLight = FakeScreech:FindFirstChildWhichIsA("PointLight", true)
    local lookHoldTime = 0
    local lookedAt = false

    RunService:BindToRenderStep(bindName, 100, function(dt)
        if not isDone and FakeScreech.Parent then
            FakeScreech:PivotTo(targetCFrame)
        else
            RunService:UnbindFromRenderStep(bindName)
            return
        end

        if trackingLook then
            local curCamCF = (MainGame and MainGame.finalCamCFrame) or cam.CFrame
            local angleDiff = (curCamCF.LookVector.Unit - spawnDir).Magnitude * 100
            if pointLight then
                pointLight.Brightness = math.clamp(50 - angleDiff, 0, 50) / 50
            end
            if angleDiff < 35 then
                lookHoldTime = lookHoldTime + dt
            end
            if lookHoldTime >= 0.1 then
                lookedAt = true
            end
        end
    end)

    task.spawn(Model.Debug.Spawned, FakeScreech.Name)
    if MainGame and MainGame.camShaker then
        MainGame.camShaker:ShakeOnce(0.5, 12, 3, 1)
    end

    while FakeScreech.Parent do
        task.wait()
        local curCamCF = (MainGame and MainGame.finalCamCFrame) or cam.CFrame
        targetCFrame = CFrame.new(curCamCF.Position + spawnDir * 3.5, curCamCF.Position) * CFrame.new(0, 0.5, 0)

        if tick() - startTime >= duration or lookedAt then
            break
        end
    end

    local reactionStart = tick()
    local reactionStartCF = FakeScreech:GetPivot()

    if lookedAt then
        if anims.Caught then anims.Caught:Play() end
        task.spawn(Model.Debug.Looked, FakeScreech.Name)
        if MainGame and MainGame.camShaker then
            MainGame.camShaker:ShakeOnce(8, 42, 0, 1)
        end
    else
        if anims.Attack then anims.Attack:Play() end
        task.spawn(Model.Debug.TimeOut, FakeScreech.Name)

        if Model.Config.Hurts == true then
            local char = Plr.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then
                hum:TakeDamage(Model.Config.Damage or 30)

                if hum.Health <= 0 then
                    local gameStats = ReSt:FindFirstChild("GameStats")
                    local playerStats = gameStats and gameStats:FindFirstChild("Player_" .. Plr.Name)
                    local total = playerStats and playerStats:FindFirstChild("Total")
                    local deathCause = total and total:FindFirstChild("DeathCause")
                    if deathCause then
                        deathCause.Value = Model.Config.DeathCause or FakeScreech.Name
                    end

                    local entityInfo = ReSt:FindFirstChild("EntityInfo")
                    local deathHint = entityInfo and entityInfo:FindFirstChild("DeathHint")
                    if deathHint and firesignal and Model.Config.CustomDialog then
                        firesignal(deathHint.OnClientEvent, Model.Config.CustomDialog, "Blue")
                    end
                end
            end
        end

        if MainGame and MainGame.camShaker then
            MainGame.camShaker:ShakeOnce(6, 42, 0, 1)
        end
    end

    local root = FakeScreech:FindFirstChild("Root") or FakeScreech.PrimaryPart
    local snd = root and root:FindFirstChildWhichIsA("Sound", true)
    if snd then snd:Stop() end
    if pointLight then pointLight.Brightness = 1 end

    trackingLook = false

    -- Lunge / retreat animation
    while tick() - reactionStart < 0.1 and FakeScreech.Parent do
        task.wait()
        local curCamCF = (MainGame and MainGame.finalCamCFrame) or cam.CFrame
        local alpha = TweenService:GetValue((tick() - reactionStart) / 0.1, Enum.EasingStyle.Linear, Enum.EasingDirection.In)
        targetCFrame = reactionStartCF:Lerp(CFrame.new(curCamCF.Position + spawnDir * 3.5, curCamCF.Position) * CFrame.new(0, 0.5, 0), alpha)
    end

    local holdStart = tick()
    while tick() - holdStart < 2 and FakeScreech.Parent do
        task.wait()
        local curCamCF = (MainGame and MainGame.finalCamCFrame) or cam.CFrame
        targetCFrame = CFrame.new(curCamCF.Position + curCamCF.LookVector * 3, curCamCF.Position) * CFrame.new(0, 0.5, 0)
    end

    isDone = true
    RunService:UnbindFromRenderStep(bindName)
    local modelName = FakeScreech.Name
    FakeScreech:Destroy()
    task.spawn(Model.Debug.Despawned, modelName)
end

return Screech
