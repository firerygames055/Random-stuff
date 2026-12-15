---====== new guiding light music ======---
local players = game:GetService("Players")
local localPlayer = players.LocalPlayer
local playerGui = localPlayer:WaitForChild("PlayerGui")

local function applyGuidingLightMusic()
	local mainUI = playerGui:WaitForChild("MainUI", 10)
	if not mainUI then return end

	local initiator = mainUI:WaitForChild("Initiator", 10)
	local mainGame = initiator and initiator:WaitForChild("Main_Game", 10)
	local health = mainGame and mainGame:WaitForChild("Health", 10)
	local music = health and health:WaitForChild("Music", 10)
	local blueMusic = music and music:FindFirstChild("Blue")

	if blueMusic then
		blueMusic.SoundId = "rbxassetid://10472612727"
		blueMusic.Pitch = 0.55
	end
end

applyGuidingLightMusic()

---====== sprint mobile and pc adaptation ======---
task.spawn(function()
	-- ============================================================
-- SPRINT LOADER — PC vs Mobile (no VIM; button drives loop)
-- ============================================================
local Players             = game:GetService("Players")
local UserInputService    = game:GetService("UserInputService")
local TweenService        = game:GetService("TweenService")
local ReplicatedStorage   = game:GetService("ReplicatedStorage")
local RunService          = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local playerGui   = LocalPlayer:WaitForChild("PlayerGui")

local IS_MOBILE = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

-- Shared toggle the mobile button flips; the sprint loop reads it.
local MobileSprintHeld = false

-- ============================================================
-- SHARED: PC SPRINT SYSTEM
-- ============================================================
local function loadPCSprint()
    local SPRINT_KEY        = Enum.KeyCode.Q
    local STAMINA_MAX       = 100
    local DRAIN_RATE        = 7 / 100
    local REGEN_RATE        = 7 / 50
    local EXHAUST_REGEN     = 7 / 50
    local SPRINT_SPEED      = 20
    local WALK_SPEED        = 12
    local CROUCH_SPEED      = 8
    local CHASE_SPEED       = 22
    local CHASE_CROUCH      = 15

    local isSprinting = false
    local exhausted   = false
    local stamina     = STAMINA_MAX

    local staminaGui = Instance.new("ScreenGui")
    staminaGui.Name            = "StaminaGui"
    staminaGui.ResetOnSpawn    = false
    staminaGui.Enabled         = true
    staminaGui.ZIndexBehavior  = Enum.ZIndexBehavior.Sibling
    staminaGui.Parent          = playerGui

    local sprint = Instance.new("Frame")
    sprint.Name                  = "Sprint"
    sprint.Parent                = staminaGui
    sprint.AnchorPoint           = Vector2.new(0, 1)
    sprint.BackgroundColor3      = Color3.fromRGB(255, 255, 255)
    sprint.BackgroundTransparency = 1
    sprint.Position              = UDim2.new(0.931555569, 0, 0.987179458, 0)
    sprint.Size                  = UDim2.new(0.0556001104, 0, 0.0756410286, 0)
    sprint.SizeConstraint        = Enum.SizeConstraint.RelativeYY
    sprint.ZIndex                = 1005

    local imageLabel = Instance.new("ImageLabel")
    imageLabel.Parent                = sprint
    imageLabel.BackgroundColor3      = Color3.fromRGB(255, 222, 189)
    imageLabel.Size                  = UDim2.new(1, 0, 1, 0)
    imageLabel.SizeConstraint        = Enum.SizeConstraint.RelativeYY
    imageLabel.Visible               = false
    local uiCorner = Instance.new("UICorner")
    uiCorner.CornerRadius = UDim.new(1, 0)
    uiCorner.Parent = imageLabel

    local uiPadding = Instance.new("UIPadding")
    uiPadding.Parent        = sprint
    uiPadding.PaddingBottom = UDim.new(0.300000012, -5)
    uiPadding.PaddingLeft   = UDim.new(0.0199999996, 0)
    uiPadding.PaddingRight  = UDim.new(0.0500000007, -15)
    uiPadding.PaddingTop    = UDim.new(0.300000012, -5)

    local bar = Instance.new("Frame")
    bar.Name                  = "Bar"
    bar.Parent                = sprint
    bar.AnchorPoint           = Vector2.new(0, 0.5)
    bar.BackgroundColor3      = Color3.fromRGB(56, 46, 39)
    bar.BackgroundTransparency = 0.7
    bar.Position              = UDim2.new(-2.72600269, 0, 0.499999672, 0)
    bar.Size                  = UDim2.new(3.60599804, 0, 0.600000083, 0)
    bar.ZIndex                = 0

    local uiCorner2 = Instance.new("UICorner")
    uiCorner2.CornerRadius = UDim.new(0.25, 0)
    uiCorner2.Parent = bar

    local uiPadding2 = Instance.new("UIPadding")
    uiPadding2.Parent        = bar
    uiPadding2.PaddingBottom = UDim.new(0, 4)
    uiPadding2.PaddingLeft   = UDim.new(0, 4)
    uiPadding2.PaddingRight  = UDim.new(0, 4)
    uiPadding2.PaddingTop    = UDim.new(0, 4)

    local fill = Instance.new("Frame")
    fill.Name             = "Fill"
    fill.Parent           = bar
    fill.AnchorPoint      = Vector2.new(0, 0.5)
    fill.BackgroundColor3 = Color3.fromRGB(213, 185, 158)
    fill.Position         = UDim2.new(0, 0, 0.5, 0)
    fill.Size             = UDim2.new(1, 0, 1, 0)
    fill.ZIndex           = 2

    local uiCorner3 = Instance.new("UICorner")
    uiCorner3.CornerRadius = UDim.new(0.25, 0)
    uiCorner3.Parent = fill

    local erm = Instance.new("ScreenGui")
    erm.IgnoreGuiInset = true
    erm.Name           = "erm"
    erm.Parent         = playerGui
    erm.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    local vignette = Instance.new("ImageLabel")
    vignette.Parent                = erm
    vignette.BackgroundColor3      = Color3.fromRGB(255, 255, 255)
    vignette.BackgroundTransparency = 1
    vignette.Size                  = UDim2.new(1, 0, 0.998717964, 0)
    vignette.Image                 = "rbxassetid://190596490"
    vignette.ImageColor3           = Color3.fromRGB(0, 0, 0)
    vignette.ImageTransparency     = 1

    local function playVignette()
        vignette.ImageTransparency = 1
        TweenService:Create(vignette, TweenInfo.new(12), { ImageTransparency = 0 }):Play()
    end

    local function fadeVignette()
        TweenService:Create(vignette, TweenInfo.new(1), { ImageTransparency = 1 }):Play()
    end

    local character, humanoid

    local function bindCharacter(char)
        character = char
        humanoid  = char:WaitForChild("Humanoid")
        humanoid.WalkSpeed = WALK_SPEED
        humanoid:SetAttribute("SpeedBoost", 0)
    end

    if LocalPlayer.Character then
        bindCharacter(LocalPlayer.Character)
    end
    LocalPlayer.CharacterAdded:Connect(bindCharacter)

    local MainGame = {}
    local ok, mod = pcall(function()
        return require(LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game)
    end)
    if ok and type(mod) == "table" then
        MainGame = mod
    end

    if hookmetamethod and newcclosure then
        local okHook, err = pcall(function()
            local oldNewIndex
            oldNewIndex = hookmetamethod(game, "__newindex", newcclosure(function(self, key, value)
                if key == "WalkSpeed" and self:IsA("Humanoid") then
                    if MainGame.chase then
                        value = MainGame.crouching and CHASE_CROUCH or CHASE_SPEED
                    elseif MainGame.crouching then
                        value = CROUCH_SPEED
                    else
                        value = isSprinting and SPRINT_SPEED or WALK_SPEED
                    end
                end
                return oldNewIndex(self, key, value)
            end))
        end)
        if not okHook then
            warn("[SprintBar] WalkSpeed hook failed:", err)
        end
    end

    RunService.RenderStepped:Connect(function()
        if not humanoid or not humanoid.Parent then return end
        if MainGame.chase then
            humanoid.WalkSpeed = MainGame.crouching and CHASE_CROUCH or CHASE_SPEED
        elseif MainGame.crouching then
            humanoid.WalkSpeed = CROUCH_SPEED
        elseif isSprinting then
            humanoid.WalkSpeed = SPRINT_SPEED
        else
            humanoid.WalkSpeed = WALK_SPEED
        end
    end)

    local function updateBar()
        fill.Size = UDim2.new(stamina / STAMINA_MAX, 0, 1, 0)
    end

    local function setSprinting(state)
        isSprinting = state
        if humanoid then
            humanoid:SetAttribute("SpeedBoost", state and 4 or 0)
            if not state then
                humanoid.WalkSpeed = WALK_SPEED
            end
        end
    end

    local function exhaust()
        exhausted = true
        setSprinting(false)
        fadeVignette()

        if firesignal and ReplicatedStorage:FindFirstChild("RemotesFolder") then
            pcall(function()
                firesignal(ReplicatedStorage.RemotesFolder.Caption.OnClientEvent, "You're exhausted.")
            end)
        end

        local snd = Instance.new("Sound", workspace)
        snd.SoundId      = "rbxassetid://8258601891"
        snd.Volume       = 0.8
        snd.PlayOnRemove = true
        snd:Destroy()

        TweenService:Create(vignette, TweenInfo.new(0.3), { ImageTransparency = 0 }):Play()
        task.wait(0.3)
        TweenService:Create(vignette, TweenInfo.new(10), { ImageTransparency = 1 }):Play()

        for m = 1, STAMINA_MAX do
            stamina = m
            updateBar()
            task.wait(EXHAUST_REGEN)
        end

        exhausted = false
    end

    -- "Held" = real keyboard Q OR the mobile button flag.
    local function isQHeld()
        return UserInputService:IsKeyDown(SPRINT_KEY) or MobileSprintHeld
    end

    local function startSprintLoop()
        if exhausted then return end
        setSprinting(true)
        playVignette()

        while isQHeld() and stamina > 0 and isSprinting do
            stamina = math.max(stamina - 1, 0)
            updateBar()
            task.wait(DRAIN_RATE)
        end

        setSprinting(false)
        fadeVignette()

        if stamina <= 0 then
            exhaust()
        else
            task.spawn(function()
                while not isQHeld() and stamina < STAMINA_MAX do
                    stamina = math.min(stamina + 1, STAMINA_MAX)
                    updateBar()
                    task.wait(REGEN_RATE)
                end
            end)
        end
    end

    -- PC keyboard path
    UserInputService.InputBegan:Connect(function(input, processed)
        if processed then return end
        if input.KeyCode == SPRINT_KEY and not exhausted and not isSprinting then
            if MainGame.crouching then return end
            task.spawn(startSprintLoop)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.KeyCode == SPRINT_KEY then
            if isSprinting then
                setSprinting(false)
                fadeVignette()
            end
        end
    end)

    -- Mobile button path: exposed so the button can call it directly.
    -- No synthetic key event -> no device-mode switch.
    _G.SprintStart = function()
        if exhausted or isSprinting then return end
        if MainGame.crouching then return end
        task.spawn(startSprintLoop)
    end
    _G.SprintStop = function()
        if isSprinting then
            setSprinting(false)
            fadeVignette()
        end
    end

    local vitaminsBusy = false

    local function onCharacterChildAdded(child)
        if child.Name ~= "Vitamins" then return end
        local conn
        conn = child.Activated:Connect(function()
            if vitaminsBusy then return end
            vitaminsBusy = true
            if humanoid then
                humanoid.Health = humanoid.Health + 30
            end
            stamina = STAMINA_MAX
            updateBar()
            task.delay(10, function() vitaminsBusy = false end)
        end)
        child.Unequipped:Connect(function()
            if conn then conn:Disconnect() end
        end)
    end

    if character then
        character.ChildAdded:Connect(onCharacterChildAdded)
    end
    LocalPlayer.CharacterAdded:Connect(function(char)
        char.ChildAdded:Connect(onCharacterChildAdded)
    end)

    stamina = STAMINA_MAX
    updateBar()
    if humanoid then
        humanoid:SetAttribute("SpeedBoost", 0)
        humanoid.WalkSpeed = WALK_SPEED
    end

    print("[SprintBar] PC system loaded — hold Q to sprint")
end

-- ============================================================
-- MOBILE: hold-to-sprint button (no VirtualInputManager)
-- ============================================================
local function loadMobileButton()
    local gui = Instance.new("ScreenGui")
    gui.Name            = "SprintButtonGui"
    gui.ResetOnSpawn    = false
    gui.Enabled         = true
    gui.IgnoreGuiInset  = true
    gui.ZIndexBehavior  = Enum.ZIndexBehavior.Sibling
    gui.Parent          = playerGui

    local touchBtn = Instance.new("ImageButton")
    touchBtn.Name                  = "SprintButton"
    touchBtn.AnchorPoint           = Vector2.new(1, 1)
    touchBtn.BackgroundColor3      = Color3.fromRGB(25, 20, 18)
    touchBtn.BackgroundTransparency = 0.45
    touchBtn.Position              = UDim2.new(1, -245, 1, -45)
    touchBtn.Size                  = UDim2.new(0, 75, 0, 75)
    touchBtn.ZIndex                = 1010
    touchBtn.ScaleType             = Enum.ScaleType.Fit
    touchBtn.Parent                = gui

    local ok, objs = pcall(function()
        return game:GetObjects("rbxassetid://83639703718560")
    end)
    if ok and objs and objs[1] and objs[1]:IsA("Decal") then
        touchBtn.Image = objs[1].Texture
        objs[1]:Destroy()
    else
        touchBtn.Image = "rbxthumb://type=Asset&id=83639703718560&w=420&h=420"
    end

    local btnPadding = Instance.new("UIPadding", touchBtn)
    btnPadding.PaddingTop    = UDim.new(0.14, 0)
    btnPadding.PaddingBottom = UDim.new(0.14, 0)
    btnPadding.PaddingLeft   = UDim.new(0.14, 0)
    btnPadding.PaddingRight  = UDim.new(0.14, 0)

    local btnCorner = Instance.new("UICorner", touchBtn)
    btnCorner.CornerRadius = UDim.new(1, 0)

    local btnStroke = Instance.new("UIStroke", touchBtn)
    btnStroke.Color            = Color3.fromRGB(213, 185, 158)
    btnStroke.ApplyStrokeMode  = Enum.ApplyStrokeMode.Border
    btnStroke.Thickness        = 2

    -- Hold-to-sprint, driven purely through Lua flags.
    -- No engine key event -> device never switches to PC/keyboard mode.
    touchBtn.MouseButton1Down:Connect(function()
        MobileSprintHeld = true
        if _G.SprintStart then _G.SprintStart() end
    end)

    touchBtn.MouseButton1Up:Connect(function()
        MobileSprintHeld = false
        if _G.SprintStop then _G.SprintStop() end
    end)

    touchBtn.MouseLeave:Connect(function()
        if MobileSprintHeld then
            MobileSprintHeld = false
            if _G.SprintStop then _G.SprintStop() end
        end
    end)

    print("[SprintButton] mobile hold button loaded — hold to sprint")
end

-- ============================================================
-- DISPATCH
-- ============================================================
loadPCSprint()

if IS_MOBILE then
    loadMobileButton()
end
end)

---====== new seek and chase music ======---
task.spawn(function()
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

-- 1. Helper function to download and load the custom Seek music from GitHub
local function getGitSoundId(url, soundName)
	local fileName = "customObject_Sound_" .. tostring(soundName) .. ".mp3"
	
	if not isfile(fileName) then
		writefile(fileName, game:HttpGet(url))
	end
	
	local getAsset = getcustomasset or getsynasset
	if getAsset then
		return getAsset(fileName)
	end
	return ""
end

local newSeekMusicId = getGitSoundId(
	"https://github.com/Kotyara19k-Doorsspawner/Ping-s-Dumbass-projects-/raw/refs/heads/main/Here%20i%20come%20but%20WHAT%20THE%20FUCK.mp3",
	"NewSeek"
)

-- 2. Replace Seek's chase music when it spawns
workspace.DescendantAdded:Connect(function(descendant)
	if descendant:IsA("Sound") and descendant.Name == "SeekMusic" then
		if descendant.Parent and descendant.Parent.Name == "SeekMovingNewClone" then
			descendant.Volume = 2.2
			if newSeekMusicId ~= "" then
				descendant.SoundId = newSeekMusicId
			end
		end
	end
end)

-- 3. Replace Seek's model and sync animations during the chase
ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function()
	task.wait(3.5)
	
	local originalSeek = workspace:FindFirstChild("SeekMovingNewClone")
	if not originalSeek then return end
	
	-- Prevent applying the custom model twice to the same Seek
	if originalSeek:GetAttribute("CustomSeekApplied") then return end
	originalSeek:SetAttribute("CustomSeekApplied", true)

	local origSeekRig = originalSeek:FindFirstChild("SeekRig")
	if not origSeekRig then return end

	-- Load the custom Seek model
	local customSeekObjects = game:GetObjects("rbxassetid://11664451634")
	local customSeek = customSeekObjects[1]
	if not customSeek then return end

	customSeek.Name = "seek2"

	-- Stop default sounds inside the custom model initially
	if customSeek:FindFirstChild("Figure") then
		for _, child in ipairs(customSeek.Figure:GetChildren()) do
			if child:IsA("Sound") then
				child:Stop()
			end
		end
	end

	-- Hide the original Seek's eyes/head details and body parts
	if origSeekRig:FindFirstChild("Head") then
		if origSeekRig.Head:FindFirstChild("Eye") then origSeekRig.Head.Eye:Destroy() end
		if origSeekRig.Head:FindFirstChild("Black") then origSeekRig.Head.Black:Destroy() end
	end

	customSeek.Parent = workspace
	local customSeekRig = customSeek:FindFirstChild("SeekRig")
	local customRoot = customSeekRig and customSeekRig:FindFirstChild("Root")
	if customRoot then
		customRoot.Anchored = true
	end

	-- Sync custom Seek's position to the original Seek and keep original invisible
	local syncConnection
	syncConnection = RunService.Heartbeat:Connect(function()
		if not originalSeek or not originalSeek.Parent or not customSeek or not customSeek.Parent then
			if customSeek then customSeek:Destroy() end
			if syncConnection then syncConnection:Disconnect() end
			return
		end

		local origRoot = origSeekRig:FindFirstChild("Root")
		if origRoot and customRoot then
			customRoot.CFrame = origRoot.CFrame
		end

		if customSeek:FindFirstChild("Figure") then
			if customSeek.Figure:FindFirstChild("Footsteps") then customSeek.Figure.Footsteps:Stop() end
			if customSeek.Figure:FindFirstChild("FootstepsFar") then customSeek.Figure.FootstepsFar:Stop() end
		end

		for _, part in ipairs(origSeekRig:GetChildren()) do
			if part:IsA("BasePart") then
				part.Transparency = 1
			end
		end
	end)

	-- Wait for the chase flag to trigger animations and footsteps
	local mainGame = require(Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game)
	while originalSeek and originalSeek.Parent do
		task.wait()
		if mainGame.chase then
			task.spawn(function()
				task.wait(7)
				if customSeek and customSeek:FindFirstChild("Figure") then
					local fig = customSeek.Figure
					if fig:FindFirstChild("FootstepsFar") then fig.FootstepsFar:Play() end
					if fig:FindFirstChild("Footsteps") then fig.Footsteps:Play() end
					if fig:FindFirstChild("Splashing") then fig.Splashing:Play() end
					if fig:FindFirstChild("Splashing Far") then fig["Splashing Far"]:Play() end
				end
			end)

			local animController = customSeekRig and customSeekRig:FindFirstChild("AnimationController")
			if animController then
				local animRaise = animController:LoadAnimation(customSeekRig.AnimRaise)
				animRaise:Play()
				animRaise.Stopped:Wait()

				local animRun = animController:LoadAnimation(customSeekRig.AnimRun)
				animRun:Play()
			end
			break
		end
	end
end)
end)
---====== new lighting, flicker sounds and area titles ======---
task.spawn(function()
local players = game:GetService("Players")
local lighting = game:GetService("Lighting")
local replicatedStorage = game:GetService("ReplicatedStorage")
local workspaceService = game:GetService("Workspace")

local localPlayer = players.LocalPlayer
local playerGui = localPlayer:WaitForChild("PlayerGui")

-- 1. Custom GitHub Audio Loader
local function getGitSoundID(url, fileName)
	local fullName = "customObject_Sound_" .. tostring(fileName) .. ".mp3"
	if not isfile(fullName) then
		local ok, data = pcall(function()
			return game:HttpGet(url)
		end)
		if ok and data then
			writefile(fullName, data)
		else
			warn("[Environment] Failed to download audio: " .. tostring(url))
			return nil
		end
	end
	local assetFunc = getcustomasset or getsynasset
	return assetFunc and assetFunc(fullName) or nil
end

-- Preload Custom Location Music
local darkDepthsMusic = getGitSoundID(
	"https://github.com/Kotyara19k-Doorsspawner/Ping-s-Dumbass-projects-/raw/refs/heads/main/Dark-Depths_Entrance.mp3",
	"dork"
) or "rbxassetid://1837449237"

local infirmaryMusic = getGitSoundID(
	"https://github.com/Kotyara19k-Doorsspawner/Ping-s-Dumbass-projects-/raw/refs/heads/main/Ambience_Infirmary_Entrence.mp3",
	"infermy"
) or "rbxassetid://1835274270"

-- 2. Location Title & Music Handler
local laTheGarden = replicatedStorage:WaitForChild("Sounds"):FindFirstChild("LA_The Garden")

local function preloadLocationSound(locationName, soundId)
	if not soundId or not laTheGarden then return end
	local soundName = "LA_" .. locationName
	if not replicatedStorage.Sounds:FindFirstChild(soundName) then
		local soundClone = laTheGarden:Clone()
		soundClone.SoundId = soundId
		soundClone.Name = soundName
		soundClone.Parent = replicatedStorage.Sounds
	end
end

local function showLocationTitle(locationName, soundId)
	preloadLocationSound(locationName, soundId)

	local mainUI = playerGui:FindFirstChild("MainUI")
	if not mainUI then return end

	local initiator = mainUI:FindFirstChild("Initiator")
	local moduleScript = initiator and (initiator:FindFirstChild("Main_Game") or initiator:FindFirstChild("Main_Lobby"))
	if moduleScript then
		local reminder = moduleScript:FindFirstChild("Reminder")
		if reminder then
			reminder.Enabled = true
		end
		local ok, gameModule = pcall(require, moduleScript)
		if ok and gameModule and gameModule.titlelocation then
			gameModule.titlelocation(locationName)
		end
	end
end

-- 3. Standard Hardcore Lighting & Custom Light Stands (Doors 0 - 50)
local customLightStandModel = nil
pcall(function()
	local objs = game:GetObjects("rbxassetid://12543866876")
	customLightStandModel = objs and objs[1]
end)

local function applyStandardHardcoreLighting()
	lighting.FogColor = Color3.fromRGB(0, 0, 0)
	lighting.FogStart = 5
	lighting.FogEnd = 800
end

if replicatedStorage.GameData.LatestRoom.Value < 53 then
	applyStandardHardcoreLighting()
end

-- Replace BulbZap sound & low-health music pitch
task.spawn(function()
	while task.wait(0.5) do
		local bulbZap = replicatedStorage.Sounds:FindFirstChild("BulbZap")
		if bulbZap then
			bulbZap.SoundId = "rbxassetid://4398878054"
		end
	end
end)

pcall(function()
	local blueMusic = playerGui.MainUI.Initiator.Main_Game.Health.Music.Blue
	blueMusic.SoundId = "rbxassetid://10472612727"
	blueMusic.Pitch = 0.55
end)

-- 4. Early Room Custom Light Stand Swapper (Doors 0 - 50 only)
local function applyCustomLightStands(room)
	if not room or not customLightStandModel then return end
	local currentDoor = replicatedStorage.GameData.LatestRoom.Value
	if currentDoor >= 51 then return end

	local assets = room:FindFirstChild("Assets")
	local fixtures = assets and assets:FindFirstChild("Light_Fixtures")
	if not fixtures then return end

	for _, fixture in pairs(fixtures:GetDescendants()) do
		if fixture.Name == "LightStand" then
			local clone = customLightStandModel:Clone()
			clone.Parent = fixtures

			local lightFixture = clone:FindFirstChild("LightFixture")
			local pointLight = lightFixture and lightFixture:FindFirstChild("PointLight")
			if pointLight then
				local function syncLightEffects()
					local enabled = pointLight.Enabled
					local neon = lightFixture:FindFirstChild("Neon")
					if neon then
						local attachm = neon:FindFirstChild("atachm")
						local goodEffect = attachm and attachm:FindFirstChild("Ok you cannot tell me this isnt good")
						if goodEffect then goodEffect.Enabled = enabled end

						local brightSh = neon:FindFirstChild("Bright sh idfk")
						local brightEmitter = brightSh and brightSh:FindFirstChildOfClass("ParticleEmitter")
						if brightEmitter then brightEmitter.Enabled = enabled end
					end
					local dust = lightFixture:FindFirstChild("Dust")
					local dustEmitter = dust and dust:FindFirstChildOfClass("ParticleEmitter")
					if dustEmitter then dustEmitter.Enabled = enabled end
				end

				pointLight:GetPropertyChangedSignal("Enabled"):Connect(syncLightEffects)
				syncLightEffects()
			end

			clone:PivotTo(fixture:GetPivot())
			fixture:Destroy()
		end
	end
end

-- 5. Location Titles Listener
local shownInfirmary = false
local shownCourtyard = false

local function onRoomChanged(roomNum)
	local room = workspaceService.CurrentRooms:FindFirstChild(tostring(roomNum))
	if not room then return end

	if roomNum < 53 then
		applyStandardHardcoreLighting()
		applyCustomLightStands(room)
	end

	if roomNum == 49 then
		showLocationTitle("The Library", "rbxassetid://1835274270")
	elseif roomNum == 53 then
		showLocationTitle("The Dark Depths", darkDepthsMusic)
	elseif roomNum > 64 and roomNum < 80 and not shownInfirmary then
		local assets = room:FindFirstChild("Assets")
		if assets and assets:FindFirstChild("Bed_Infirmary") then
			shownInfirmary = true
			showLocationTitle("The Infirmary", infirmaryMusic)
		end
	elseif roomNum > 80 and roomNum < 99 and not shownCourtyard then
		local assets = room:FindFirstChild("Assets")
		if assets and assets:FindFirstChild("Garden_LanternUnique") then
			shownCourtyard = true
			showLocationTitle("The CourtYard", "rbxassetid://7132953277")
		end
	elseif roomNum == 90 then
		showLocationTitle("The Lonely Garden", "rbxassetid://1847269119")
	elseif roomNum == 100 then
		showLocationTitle("The Abandoned Power Station", "rbxassetid://1837449237")
	end
end

applyCustomLightStands(workspaceService.CurrentRooms:FindFirstChild(tostring(replicatedStorage.GameData.LatestRoom.Value)))
replicatedStorage.GameData.LatestRoom.Changed:Connect(onRoomChanged)
end)

---====== new figure music ======---
task.spawn(function()
local replicatedStorage = game:GetService("ReplicatedStorage")
local workspaceService = game:GetService("Workspace")

-- 1. Custom GitHub Audio Loader
local function getGitSoundID(url, fileName)
	local fullName = "customObject_Sound_" .. tostring(fileName) .. ".mp3"
	if not isfile(fullName) then
		local ok, data = pcall(function()
			return game:HttpGet(url)
		end)
		if ok and data then
			writefile(fullName, data)
		else
			warn("[Figure Music] Failed to download audio: " .. tostring(url))
			return nil
		end
	end
	local assetFunc = getcustomasset or getsynasset
	return assetFunc and assetFunc(fullName) or nil
end

-- 2. Preload Ping's Custom Figure Music Tracks
local figureAmbienceId = getGitSoundID(
	"https://github.com/Kotyara19k-Doorsspawner/Ping-s-Dumbass-projects-/raw/refs/heads/main/Figure%20Ambience.mp3",
	"NewFigure"
)
local figureStartId = getGitSoundID(
	"https://github.com/Kotyara19k-Doorsspawner/Ping-s-Dumbass-projects-/raw/refs/heads/main/Figure%20Start.mp3",
	"NewFigureStart"
)
local figureEndId = getGitSoundID(
	"https://github.com/Kotyara19k-Doorsspawner/Ping-s-Dumbass-projects-/raw/refs/heads/main/Figure%20End.mp3",
	"NewFigureEnd"
)

-- 3. Apply Custom Sounds to Door 50's FigureSetup
local function applyFigureMusic()
	local room50 = workspaceService.CurrentRooms:FindFirstChild("50")
	if not room50 then return end

	local figureSetup = room50:WaitForChild("FigureSetup", 10)
	if not figureSetup then return end

	if figureAmbienceId and figureSetup:FindFirstChild("Ambience") then
		figureSetup.Ambience.SoundId = figureAmbienceId
	end
	if figureStartId and figureSetup:FindFirstChild("AmbienceStart") then
		figureSetup.AmbienceStart.SoundId = figureStartId
	end
	if figureEndId and figureSetup:FindFirstChild("AmbienceEnd") then
		figureSetup.AmbienceEnd.SoundId = figureEndId
	end
end

-- Check immediately if Room 50 is already loaded, and listen for Room 49 -> 50 transition
if workspaceService.CurrentRooms:FindFirstChild("50") then
	task.spawn(applyFigureMusic)
end

replicatedStorage.GameData.LatestRoom.Changed:Connect(function(roomNum)
	if roomNum == 49 or roomNum == 50 then
		task.spawn(applyFigureMusic)
	end
end)
end)

---====== load A-90 and dread only after the dark depths ======---
task.spawn(function()
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LatestRoom = ReplicatedStorage:WaitForChild("GameData"):WaitForChild("LatestRoom")

-- Helper to avoid spawning during boss encounters
local function isBossActive()
    return workspace:FindFirstChild("SeekMovingNewClone")
        or workspace:FindFirstChild("FigureRig")
        or workspace:FindFirstChild("GrumbleRig")
        or workspace:FindFirstChild("TrueSeek")
        or workspace.CurrentRooms:FindFirstChild("50")
        or workspace.CurrentRooms:FindFirstChild("100")
end

-- Wait until the player reaches The Dark Depths (Door 53+)
while LatestRoom.Value < 53 do
    LatestRoom.Changed:Wait()
end

-- 1. Cower (A-90) Attack Loop (Every 90 - 125 seconds after Door 53)
task.spawn(function()
    while true do
        task.wait(math.random(90, 125))
        if not isBossActive() then
            task.spawn(function()
                loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Reviving-doors-hardcore/refs/heads/main/A-90.lua"))()
            end)
        end
    end
end)

-- 2. Dread Attack Loop (Every 185 seconds after Door 53)
task.spawn(function()
    while true do
        task.wait(185)
        -- Prevent stacking multiple Dreads if one is still active in the room
        if not isBossActive() and not workspace:FindFirstChild("Dread") then
            task.spawn(function()
                loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Reviving-doors-hardcore/refs/heads/main/Dread.lua"))()
            end)
        end
    end
end)

task.spawn(function()
        local lighting = game:GetService("Lighting")
local replicatedStorage = game:GetService("ReplicatedStorage")
local workspaceService = game:GetService("Workspace")

local latestRoomValue = replicatedStorage:WaitForChild("GameData"):WaitForChild("LatestRoom")
local darkDepthsActive = false

local function applyDarkDepthsLighting()
	lighting.FogColor = Color3.fromRGB(0, 0, 0)
	lighting.FogStart = 10
	lighting.FogEnd = 10000000
end

local function stripRoomLights(room)
	if not room then return end
	local assets = room:FindFirstChild("Assets")
	if not assets then return end

	for _, desc in pairs(assets:GetDescendants()) do
		if desc.Name == "Chandelier" or desc.Name == "LightStand" then
			desc:Destroy()
		end
	end
end

local function activateDarkDepths(roomNum)
	if roomNum < 53 then return end
	darkDepthsActive = true

	applyDarkDepthsLighting()
	local room = workspaceService.CurrentRooms:FindFirstChild(tostring(roomNum))
	stripRoomLights(room)
end

-- Override Ambience_Dark ONLY after Door 53 has been reached
local ambienceDark = workspaceService:FindFirstChild("Ambience_Dark")
if ambienceDark then
	ambienceDark.Played:Connect(function()
		if not darkDepthsActive and latestRoomValue.Value < 53 then
			return
		end

		task.wait(0.01)
		local room = workspaceService.CurrentRooms:FindFirstChild(tostring(latestRoomValue.Value))
		local assets = room and room:FindFirstChild("Assets")
		local fixtures = assets and assets:FindFirstChild("Light_Fixtures")
		if fixtures then
			fixtures:Destroy()
		end

		ambienceDark:Stop()
		applyDarkDepthsLighting()
	end)
end

-- Check on script execution & listen for Door 53+
if latestRoomValue.Value >= 53 then
	activateDarkDepths(latestRoomValue.Value)
end

latestRoomValue.Changed:Connect(function(newRoomNum)
	if newRoomNum >= 53 then
		activateDarkDepths(newRoomNum)
	end
end)
    end)
end)

---====== finally the captions ======---
task.spawn(function()
--- represent captions
local function caption(text)
    require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game).caption(text, true)
end
--- alert people that hardcore has loaded
caption("Doors hardcore fixed by Noob_Playzz loaded!")

--- wait until room is changed
game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()

--- display text
caption("Hardcore initiated")
task.wait(3)
caption("Made by noonie#0001 (Scripter) and Ping#1841 (Music composer and Modeler)")
task.wait(4)
--- random captions
local RANDOM_CAPTIONS = {
    "Have fun! (You won't)",
    "Five Nights at Freddy's, Is this where you want to be? I just don't get it!!! Why you want to stay?",
    "Extra help by RealCat",
    "Holy ####... Lois",
    "Do Not",
    "Extra help by realCat#3509",
    "Frick L_0 all my homies hate L_0",
    "Who th is joe???"
}

caption(RANDOM_CAPTIONS[math.random(#RANDOM_CAPTIONS)])
end)

---====== entity attacks ======---
game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()

---====== Shocker ======---
task.spawn(function()
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

local function spawnShocker()
    local shockerModel = game:GetObjects("rbxassetid://139492121216099")[1]
    shockerModel.PrimaryPart = shockerModel:FindFirstChild("HumanoidRootPart") or shockerModel:FindFirstChildWhichIsA("Part")
    
    local camera = Workspace.CurrentCamera
    shockerModel:SetPrimaryPartCFrame(camera.CFrame * CFrame.new(0, 0, -7))
    shockerModel.Parent = Workspace

    local oogaBoogaaPart = shockerModel:WaitForChild("OOGA BOOGAAAA")
    local horrorScream = shockerModel:WaitForChild("OOGA BOOGAAAA"):WaitForChild("HORROR SCREAM 15")

    local lookDuration = 4
    local startTime = tick()
    local playerLookingAtShocker = true

    while playerLookingAtShocker do
        wait(0.1)

        local angle = (oogaBoogaaPart.Position - character.PrimaryPart.Position).unit
        local direction = camera.CFrame.LookVector

        if (angle:Dot(direction) > 0.9) then
            if tick() - startTime >= lookDuration then
                horrorScream:Play()
                humanoid:TakeDamage(30)
                playerLookingAtShocker = false

                local speed = 10
                local targetPosition = character.PrimaryPart.Position

                while oogaBoogaaPart.Position.Y > targetPosition.Y do
                    local directionToPlayer = (targetPosition - oogaBoogaaPart.Position).unit
                    oogaBoogaaPart.Position = oogaBoogaaPart.Position + directionToPlayer * speed * 0.1
                    wait(0.1)
                end

                oogaBoogaaPart.CanCollide = false
                oogaBoogaaPart.Anchored = false
                wait(3)
                shockerModel:Destroy()
game:GetService("ReplicatedStorage").GameStats["Player_".. game.Players.LocalPlayer.Name].Total.DeathCause.Value = "Shocker"
firesignal(game.ReplicatedStorage.RemotesFolder.DeathHint.OnClientEvent, {"You died to who you call Shocker...","Dont look at it or it stuns you!"},"Blue")
                break
            end
        else
            
            oogaBoogaaPart.CanCollide = false
            oogaBoogaaPart.Anchored = false
            break
        end
    end
oogaBoogaaPart.CanCollide = false
oogaBoogaaPart.Anchored = false
wait(3)
    shockerModel:Destroy()

    ---====== one time achievemnt lock ======---
if workspace:GetAttribute("ShockerAchievementExecuted") then
    return
end

workspace:SetAttribute("ShockerAchievementExecuted", true)
---====== Load achievement giver ======---
local achievementGiver = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua"))()

---====== Display achievement ======---
achievementGiver({
    Title = "Shocking Experience",
    Desc = "Look at me.",
    Reason = "Encounter Shocker.",
    Image = "rbxassetid://17857830685"
})
end

--- run it
while true do
task.wait(math.random(6, 100))
spawnShocker()
end
end)

---====== ripper ======---
task.spawn(function()
local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local tweenService = game:GetService("TweenService")
local debris = game:GetService("Debris")
local workspaceService = game:GetService("Workspace")
local runService = game:GetService("RunService")
local badgeService = game:GetService("BadgeService")

local localPlayer = players.LocalPlayer
local mainUI = localPlayer:WaitForChild("PlayerGui"):FindFirstChild("MainUI")

-- 1. Ensure current & future rooms have "Nodes" folders for Ripper's pathfinding
local function setupRoomNodes(room)
	if not room then return end
	for _, descendant in pairs(room:GetDescendants()) do
		if descendant:IsA("Folder") and descendant.Name == "PathfindNodes" then
			if descendant.Parent and not descendant.Parent:FindFirstChild("Nodes") then
				local nodesClone = descendant:Clone()
				nodesClone.Name = "Nodes"
				nodesClone.Parent = descendant.Parent
			end
		end
	end
end

for _, room in pairs(workspaceService.CurrentRooms:GetChildren()) do
	setupRoomNodes(room)
end

workspaceService.CurrentRooms.ChildAdded:Connect(function(room)
	task.wait(0.2)
	setupRoomNodes(room)
end)

-- 2. Helper functions (Custom Audio, Death Hint, Badge Popup)
local function makeCustomSound(url, fileName)
	local fullName = tostring(fileName) .. ".mp3"
	if not isfile(fullName) then
		writefile(fullName, game:HttpGet(url))
	end
	local sound = Instance.new("Sound")
	sound.SoundId = (getcustomasset or getsynasset)(fullName)
	return sound
end

local function triggerDeathMessage(messages, cause)
	task.spawn(function()
		for _ = 1, 50 do
			task.wait()
			local stats = replicatedStorage:FindFirstChild("GameStats")
			local playerStats = stats and stats:FindFirstChild("Player_" .. localPlayer.Name)
			if playerStats and playerStats:FindFirstChild("Total") then
				playerStats.Total.DeathCause.Value = cause
			end
			firesignal(replicatedStorage.RemotesFolder.DeathHint.OnClientEvent, messages, "Blue")
		end
	end)
end

local function createBadge(title, desc, reason, badgeId, fallbackIconId)
	if not mainUI or not mainUI.Parent or not mainUI.Parent:FindFirstChild("GlobalUI") then return end

	local iconId = tostring(fallbackIconId or "11816152645")
	if badgeId then
		local ok, info = pcall(function()
			return badgeService:GetBadgeInfoAsync(badgeId)
		end)
		if ok and info and info.IconImageId then
			iconId = tostring(info.IconImageId)
		end
	end

	local liveAchievement = mainUI.Parent.GlobalUI.AchievementsHolder.Achievement:Clone()
	liveAchievement.Size = UDim2.new(0, 0, 0, 0)
	liveAchievement.Frame.Position = UDim2.new(1.1, 0, 0, 0)
	liveAchievement.Name = "LiveAchievement"
	liveAchievement.Visible = true
	liveAchievement.Parent = mainUI.Parent.GlobalUI.AchievementsHolder
	liveAchievement.Frame.Details.Title.Text = title
	liveAchievement.Frame.Details.Desc.Text = desc
	liveAchievement.Frame.Details.Reason.Text = reason
	liveAchievement.Frame.ImageLabel.Image = "rbxassetid://" .. iconId
	liveAchievement.Sound:Play()
	liveAchievement:TweenSize(UDim2.new(1, 0, 0.2, 0), Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.8, true)

	task.wait(0.8)
	liveAchievement.Frame:TweenPosition(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.5, true)
	tweenService:Create(
		liveAchievement.Frame.Glow,
		TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
		{ ImageTransparency = 1 }
	):Play()
	task.wait(8)
	liveAchievement.Frame:TweenPosition(UDim2.new(1.1, 0, 0, 0), Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.5, true)
	task.wait(0.5)
	liveAchievement:TweenSize(UDim2.new(1, 0, -0.1, 0), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.5, true)
	task.wait(0.5)
	liveAchievement:Destroy()
end

-- 3. Ripper Jumpscare Sequence
local function playRipperJumpscare(ripperModel)
	local noiseGui = Instance.new("ScreenGui")
	noiseGui.Name = "Noise"
	noiseGui.IgnoreGuiInset = true
	noiseGui.Parent = localPlayer:WaitForChild("PlayerGui")

	local staticImg = Instance.new("ImageLabel")
	staticImg.Parent = noiseGui
	staticImg.BackgroundTransparency = 1
	staticImg.Size = UDim2.new(1, 0, 1, 0)
	staticImg.Image = "rbxassetid://236542974"
	staticImg.ImageTransparency = 1

	task.spawn(function()
		local character = localPlayer.Character
		if not character then return end
		local hrp = character:FindFirstChild("HumanoidRootPart")
		if not hrp then return end

		local jumpscareClone = ripperModel:Clone()
		jumpscareClone.Parent = workspaceService
		jumpscareClone.CFrame = ripperModel.CFrame

		for _, desc in pairs(jumpscareClone:GetDescendants()) do
			if desc:IsA("ParticleEmitter") then
				desc.Texture = "rbxassetid://11816152645"
				desc:Clear()
				desc:Emit(10)
				task.spawn(function()
					desc.Rate = 9999
					task.wait(0.25)
					desc.TimeScale = 0
				end)
			elseif desc:IsA("Decal") or desc:IsA("Texture") then
				desc.Texture = "rbxassetid://11816152645"
			elseif desc:IsA("ImageLabel") or desc:IsA("ImageButton") then
				desc.Image = "rbxassetid://11816152645"
			elseif desc:IsA("Sound") then
				desc.Volume = 0
			end
		end

		ripperModel:Destroy()

		local earRinging = Instance.new("Sound", workspaceService)
		earRinging.SoundId = "rbxassetid://372770465"
		earRinging.Volume = 0
		earRinging.Pitch = 0.7

		local okSound, screamSound = pcall(function()
			return makeCustomSound(
				"https://github.com/Kotyara19k-Doorsspawner/Random-files/raw/refs/heads/main/myheadgonebruh.mp3",
				"ripperscare"
			)
		end)

		if not okSound or not screamSound then
			screamSound = Instance.new("Sound")
			screamSound.SoundId = "rbxassetid://10483790459"
		end
		screamSound.Parent = workspaceService
		screamSound.Volume = 3
		screamSound.Pitch = 1

		local camAnchor = Instance.new("Part", workspaceService)
		camAnchor.Transparency = 1
		camAnchor.CanCollide = false
		camAnchor.CanTouch = false
		camAnchor.Anchored = true
		camAnchor.Name = "RipperCamAnchor"

		hrp.Anchored = true
		local camera = workspaceService.CurrentCamera
		camAnchor.CFrame = camera.CFrame
		screamSound:Play()
		camera.CameraType = Enum.CameraType.Scriptable

		local glitchActive = true
		local staticTextures = { 8482795900, 236542974, 184251462, 236777652 }

		task.spawn(function()
			while glitchActive and noiseGui.Parent do
				runService.RenderStepped:Wait()
				camera.CFrame = camAnchor.CFrame
				staticImg.Image = "rbxassetid://" .. tostring(staticTextures[math.random(1, #staticTextures)])
			end
		end)

		local lookTween = tweenService:Create(
			camAnchor,
			TweenInfo.new(0.3, Enum.EasingStyle.Circular, Enum.EasingDirection.InOut),
			{ CFrame = CFrame.lookAt(camAnchor.Position, jumpscareClone.Position) }
		)
		lookTween:Play()
		lookTween.Completed:Wait()

		task.wait(1)
		tweenService:Create(staticImg, TweenInfo.new(2), { ImageTransparency = 0 }):Play()
		earRinging:Play()
		tweenService:Create(earRinging, TweenInfo.new(2), { Volume = 10 }):Play()

		task.wait(2)
		glitchActive = false

		tweenService:Create(staticImg, TweenInfo.new(1), { ImageTransparency = 1 }):Play()
		tweenService:Create(earRinging, TweenInfo.new(1), { Volume = 0 }):Play()

		jumpscareClone.Anchored = false
		jumpscareClone.CanCollide = false
		hrp.Anchored = false
		camera.CameraType = Enum.CameraType.Custom

		replicatesignal(localPlayer.Kill)
		triggerDeathMessage({
			"You died to who you call Ripper...",
			"You can tell his presence by the lights and his scream.",
			"Hide when he does this!",
		}, "Ripper")

		debris:AddItem(jumpscareClone, 3)
		debris:AddItem(camAnchor, 3)
		debris:AddItem(earRinging, 3)
		debris:AddItem(noiseGui, 2)
	end)
end

-- 4. Main Ripper Spawner Function
local badgeAwarded = false

local function spawnRipper()
	if workspaceService:FindFirstChild("SeekMovingNewClone") or workspaceService.CurrentRooms:FindFirstChild("50") then
		warn("[Ripper] Cannot spawn during Seek chase or Door 50 Figure room.")
		return
	end

	local cameraShaker = require(replicatedStorage.CameraShaker)
	local currentCamera = workspaceService.CurrentCamera
	local shaker = cameraShaker.new(Enum.RenderPriority.Camera.Value, function(shakeCFrame)
		currentCamera.CFrame = currentCamera.CFrame * shakeCFrame
	end)
	shaker:Start()
	shaker:Shake(cameraShaker.Presets.Earthquake)

	-- Turn room lights red
	task.spawn(function()
		task.wait(1.5)
		local redTweenInfo = TweenInfo.new(3)
		local redColor = { Color = Color3.new(1, 0, 0.133333) }
		for _, obj in pairs(workspaceService.CurrentRooms:GetDescendants()) do
			if obj:IsA("Light") then
				tweenService:Create(obj, redTweenInfo, redColor):Play()
				if obj.Parent and obj.Parent.Name == "LightFixture" then
					tweenService:Create(obj.Parent, redTweenInfo, redColor):Play()
				end
			end
		end
	end)

	-- Load Ripper Model
	local objects = game:GetObjects("rbxassetid://12797541507")
	local ripperContainer = objects and objects[1]
	if not ripperContainer then
		warn("[Ripper] Failed to load Ripper model asset (12797541507).")
		return
	end
	ripperContainer.Parent = workspaceService

	local ripe = ripperContainer:WaitForChild("Ripe")
	ripe.Anchored = true
	ripe.CanCollide = false
	ripe.Ambush.Volume = 0

	-- Ensure all visual effects/particles on Ripper are enabled
	for _, desc in pairs(ripperContainer:GetDescendants()) do
		if desc:IsA("ParticleEmitter") or desc:IsA("Beam") or desc:IsA("Trail") or desc:IsA("PointLight") then
			desc.Enabled = true
		end
	end

	-- Find the first currently loaded room so Ripper has a valid starting position
	local latestRoomVal = replicatedStorage.GameData.LatestRoom.Value
	local startRoomNum = latestRoomVal
	for r = 1, latestRoomVal do
		if workspaceService.CurrentRooms:FindFirstChild(tostring(r)) then
			startRoomNum = r
			break
		end
	end

	local heightOffset = Vector3.new(0, 5, 0)
	local firstRoom = workspaceService.CurrentRooms:FindFirstChild(tostring(startRoomNum))
	if firstRoom then
		if firstRoom:FindFirstChild("RoomEntrance") then
			ripe.CFrame = firstRoom.RoomEntrance.CFrame + heightOffset
elseif firstRoom:FindFirstChild("Nodes") and firstRoom.Nodes:FindFirstChild("1") then
ripe.CFrame = firstRoom.Nodes["1"].CFrame + heightOffset
end
end
local spawnSound = ripe.Spawn:Clone()
spawnSound.Parent = workspaceService
spawnSound.TimePosition = 0
spawnSound.Volume = 6
spawnSound:Play()
debris:AddItem(spawnSound, 10)
local killedPlayer = false
local raycastStarted = false
local function canSeePlayer(character, maxDist)
if raycastStarted or not character or not character:FindFirstChild("HumanoidRootPart") then
return false
end
local origin = ripe.Position
local direction = (character.HumanoidRootPart.Position - origin).Unit * maxDist
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances = { ripperContainer }
local result = workspaceService:Raycast(origin, direction, params)
if result and result.Instance and result.Instance:IsDescendantOf(character) then
raycastStarted = true
return true
end
return false
end
-- Line-of-Sight & Proximity Shake Loop
task.spawn(function()
while ripe and ripe.Parent and not killedPlayer do
task.wait(0.2)
local char = localPlayer.Character
if char and not char:GetAttribute("Hiding") then
if canSeePlayer(char, 50) then
killedPlayer = true
playRipperJumpscare(ripe)
break
end
end
if char and char:FindFirstChild("HumanoidRootPart") then
if (ripe.Position - char.HumanoidRootPart.Position).Magnitude < 80 then
shaker:ShakeOnce(15, 25, 0, 2, 1, 6)
end
end
end
end)
-- Configure & Play Moving Ambience
ripe.Ambush:Stop()
ripe.Ambush.SoundId = "rbxassetid://6963538865"
ripe.Ambush.RollOffMinDistance = 5
ripe.Ambush.PlaybackSpeed = 0.37
ripe.Ambush.TimePosition = 0
ripe.Ambush.Volume = 10
task.wait(8)
if killedPlayer then return end
ripe.Ambush:Play()
tweenService:Create(ripe.Ambush, TweenInfo.new(6), { Volume = 0.8 }):Play()
-- Move Ripper through all loaded rooms up to LatestRoom
local speed = 100
latestRoomVal = replicatedStorage.GameData.LatestRoom.Value
for roomNum = startRoomNum, latestRoomVal do
if killedPlayer then break end
local room = workspaceService.CurrentRooms:FindFirstChild(tostring(roomNum))
if room then
setupRoomNodes(room)
local nodes = room:FindFirstChild("Nodes")
if nodes and #nodes:GetChildren() > 0 then
for nodeIdx = 1, #nodes:GetChildren() do
if killedPlayer then break end
local targetNode = nodes:FindFirstChild(tostring(nodeIdx))
if targetNode then
local dist = (ripe.Position - targetNode.Position).Magnitude
local duration = math.max(dist / speed, 0.05)
local moveTween = tweenService:Create(
ripe,
TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
{ CFrame = targetNode.CFrame + heightOffset }
)
moveTween:Play()
moveTween.Completed:Wait()
end
end
elseif room:FindFirstChild("RoomExit") then
local dist = (ripe.Position - room.RoomExit.Position).Magnitude
local duration = math.max(dist / speed, 0.05)
local moveTween = tweenService:Create(
ripe,
TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
{ CFrame = room.RoomExit.CFrame + heightOffset }
)
moveTween:Play()
moveTween.Completed:Wait()
end
end
end
if killedPlayer then return end
-- Open Latest Room Door & Despawn
local finalRoom = workspaceService.CurrentRooms:FindFirstChild(tostring(replicatedStorage.GameData.LatestRoom.Value))
if finalRoom and finalRoom:FindFirstChild("Door") and finalRoom.Door:FindFirstChild("ClientOpen") then
finalRoom.Door.ClientOpen:FireServer()
end
local despawnSound = Instance.new("Sound", ripe)
despawnSound.Volume = 10
despawnSound.SoundId = "rbxassetid://1837829565"
despawnSound:Play()
task.wait(1)
ripe.Anchored = false
ripe.CanCollide = false
debris:AddItem(ripperContainer, 5)
if not badgeAwarded then
badgeAwarded = true
createBadge("Torn Apart", "Dont leave too early..", "Encounter Ripper.", nil, "76538257597439")
end
end
-- Execute Ripper immediately when script is run
while true do
task.wait(179)
game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
spawnRipper()
end
end)

---====== Rebound ======---
task.spawn(function()
local players = game:GetService("Players")
local lighting = game:GetService("Lighting")
local replicatedStorage = game:GetService("ReplicatedStorage")
local tweenService = game:GetService("TweenService")
local debris = game:GetService("Debris")
local workspaceService = game:GetService("Workspace")
local badgeService = game:GetService("BadgeService")

local localPlayer = players.LocalPlayer
local mainUI = localPlayer:WaitForChild("PlayerGui"):FindFirstChild("MainUI")

-- 1. Ensure current & future rooms have "Nodes" folders for Rebound's pathfinding
local function setupRoomNodes(room)
	if not room then return end
	for _, descendant in pairs(room:GetDescendants()) do
		if descendant:IsA("Folder") and descendant.Name == "PathfindNodes" then
			if descendant.Parent and not descendant.Parent:FindFirstChild("Nodes") then
				local nodesClone = descendant:Clone()
				nodesClone.Name = "Nodes"
				nodesClone.Parent = descendant.Parent
			end
		end
	end
end

for _, room in pairs(workspaceService.CurrentRooms:GetChildren()) do
	setupRoomNodes(room)
end

workspaceService.CurrentRooms.ChildAdded:Connect(function(room)
	task.wait(0.2)
	setupRoomNodes(room)
end)

-- 2. Helper functions (Custom Audio, Death Hint, Badge Popup)
local function makeCustomSound(url, fileName)
	local fullName = tostring(fileName) .. ".mp3"
	if not isfile(fullName) then
		writefile(fullName, game:HttpGet(url))
	end
	local sound = Instance.new("Sound")
	sound.SoundId = (getcustomasset or getsynasset)(fullName)
	return sound
end

local function triggerDeathMessage(messages, cause)
	task.spawn(function()
		for _ = 1, 50 do
			task.wait()
			pcall(function()
				local stats = replicatedStorage:FindFirstChild("GameStats")
				local playerStats = stats and stats:FindFirstChild("Player_" .. localPlayer.Name)
				if playerStats and playerStats:FindFirstChild("Total") then
					playerStats.Total.DeathCause.Value = cause
				end
				if replicatedStorage:FindFirstChild("RemotesFolder") and replicatedStorage.RemotesFolder:FindFirstChild("DeathHint") and firesignal then
					firesignal(replicatedStorage.RemotesFolder.DeathHint.OnClientEvent, messages, "Blue")
				end
			end)
		end
	end)
end

local function createBadge(title, desc, reason, badgeId, fallbackIconId)
	if not mainUI or not mainUI.Parent or not mainUI.Parent:FindFirstChild("GlobalUI") then return end

	local iconId = tostring(fallbackIconId or "10914800940")
	if badgeId then
		local ok, info = pcall(function()
			return badgeService:GetBadgeInfoAsync(badgeId)
		end)
		if ok and info and info.IconImageId then
			iconId = tostring(info.IconImageId)
		end
	end

	local liveAchievement = mainUI.Parent.GlobalUI.AchievementsHolder.Achievement:Clone()
	liveAchievement.Size = UDim2.new(0, 0, 0, 0)
	liveAchievement.Frame.Position = UDim2.new(1.1, 0, 0, 0)
	liveAchievement.Name = "LiveAchievement"
	liveAchievement.Visible = true
	liveAchievement.Parent = mainUI.Parent.GlobalUI.AchievementsHolder
	liveAchievement.Frame.Details.Title.Text = title
	liveAchievement.Frame.Details.Desc.Text = desc
	liveAchievement.Frame.Details.Reason.Text = reason
	liveAchievement.Frame.ImageLabel.Image = "rbxassetid://" .. iconId
	liveAchievement.Sound:Play()
	liveAchievement:TweenSize(UDim2.new(1, 0, 0.2, 0), Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.8, true)

	task.wait(0.8)
	liveAchievement.Frame:TweenPosition(UDim2.new(0, 0, 0, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.5, true)
	tweenService:Create(
		liveAchievement.Frame.Glow,
		TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
		{ ImageTransparency = 1 }
	):Play()
	task.wait(8)
	liveAchievement.Frame:TweenPosition(UDim2.new(1.1, 0, 0, 0), Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.5, true)
	task.wait(0.5)
	liveAchievement:TweenSize(UDim2.new(1, 0, -0.1, 0), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, 0.5, true)
	task.wait(0.5)
	liveAchievement:Destroy()
end

-- 3. Rebound Jumpscare Sequence
local function playReboundJumpscare()
	local reboundJs = Instance.new("ScreenGui")
	reboundJs.Name = "ReboundJs"
	reboundJs.IgnoreGuiInset = true
	reboundJs.Parent = localPlayer:WaitForChild("PlayerGui")

	local staticImg = Instance.new("ImageLabel")
	staticImg.Name = "Static"
	staticImg.Parent = reboundJs
	staticImg.BackgroundColor3 = Color3.fromRGB(0, 63, 139)
	staticImg.BackgroundTransparency = 1
	staticImg.BorderSizePixel = 0
	staticImg.Size = UDim2.new(1, 0, 1, 0)
	staticImg.Image = "rbxassetid://236543215"
	staticImg.ImageColor3 = Color3.fromRGB(0, 255, 255)
	staticImg.ImageTransparency = 1

	local reboundImg = Instance.new("ImageLabel")
	reboundImg.Name = "Rebound"
	reboundImg.Parent = reboundJs
	reboundImg.BackgroundColor3 = Color3.fromRGB(0, 63, 139)
	reboundImg.BackgroundTransparency = 1
	reboundImg.BorderSizePixel = 0
	reboundImg.Position = UDim2.new(0.486631036, 0, 0.479363143, 0)
	reboundImg.Size = UDim2.new(0.0267379656, 0, 0.0387096703, 0)
	reboundImg.Image = "rbxassetid://10914800940"

	local jsSize = Instance.new("ImageLabel")
	jsSize.Name = "JSSIZE"
	jsSize.Parent = reboundJs
	jsSize.BackgroundTransparency = 1
	jsSize.Position = UDim2.new(-0.586452842, 0, -1.25140607, 0)
	jsSize.Size = UDim2.new(2.12834215, 0, 3.08128953, 0)
	jsSize.Visible = false
	jsSize.Image = "rbxassetid://10914800940"

	-- Static flicker loop
	task.spawn(function()
		while reboundJs.Parent do
			staticImg.Image = "rbxassetid://236543215"
			task.wait(0.02)
			staticImg.Rotation = 0
			task.wait(0.02)
			staticImg.Rotation = 180
			task.wait(0.02)
			staticImg.Image = "rbxassetid://236777652"
			task.wait(0.02)
			staticImg.Rotation = 0
			task.wait(0.02)
			staticImg.Rotation = 180
			task.wait(0.02)
		end
	end)

	-- Jumpscare animation & kill
	task.spawn(function()
		local okKill, killSound = pcall(function()
			return makeCustomSound(
				"https://github.com/thelostw3r/ScriptsForMyModes/raw/refs/heads/main/ReboundMurder.mp3",
				"ReboundMurder"
			)
		end)
		if not okKill or not killSound then
			killSound = Instance.new("Sound")
			killSound.SoundId = "rbxassetid://10483837590"
		end
		killSound.Parent = workspaceService
		killSound.Volume = 2

		tweenService:Create(staticImg, TweenInfo.new(0.5), {
			BackgroundTransparency = 0,
			ImageTransparency = 0.8,
		}):Play()
		tweenService:Create(reboundImg, TweenInfo.new(0.5), {
			Size = jsSize.Size,
			Position = jsSize.Position,
		}):Play()

		killSound:Play()
		task.spawn(function()
			task.wait(0.3)
			local char = localPlayer.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")
			local success = pcall(function()
				if replicatesignal and localPlayer.Kill then
					replicatesignal(localPlayer.Kill)
				elseif hum then
					hum.Health = 0
				end
			end)
			if not success and hum then
				hum.Health = 0
			end

			triggerDeathMessage({
				"You died to who you call Rebound...",
				"He makes his presence known and keeps coming back...",
				"Hide when this happens!",
			}, "Rebound")
		end)

		task.wait(0.5)
		tweenService:Create(staticImg, TweenInfo.new(1), {
			BackgroundTransparency = 1,
			ImageTransparency = 1,
		}):Play()
		tweenService:Create(reboundImg, TweenInfo.new(0.3), {
			ImageTransparency = 1,
		}):Play()

		task.wait(1)
		killSound:Destroy()
		reboundJs:Destroy()
	end)
end

-- 4. Single Rebound Pass (Spawns ahead and rushes backwards through rooms)
local function runReboundPass(shaker)
	if workspaceService:FindFirstChild("SeekMovingNewClone") or workspaceService.CurrentRooms:FindFirstChild("50") then
		return
	end

	local objects = game:GetObjects("rbxassetid://12254145022")
	local reboundContainer = objects and objects[1]
	if not reboundContainer then
		warn("[Rebound] Failed to load Rebound model asset (12254145022).")
		return
	end
	reboundContainer.Parent = workspaceService

	local rebound = reboundContainer:WaitForChild("Rebound")
	rebound.Anchored = true
	rebound.CanCollide = false

	for _, desc in pairs(reboundContainer:GetDescendants()) do
		if desc:IsA("ParticleEmitter") or desc:IsA("PointLight") then
			desc.Enabled = true
		end
	end

	local heightOffset = Vector3.new(0, 0.6, 0)
	local latestVal = replicatedStorage.GameData.LatestRoom.Value
	local spawnRoom = workspaceService.CurrentRooms:FindFirstChild(tostring(latestVal + 1))
		or workspaceService.CurrentRooms:FindFirstChild(tostring(latestVal))

	if spawnRoom then
		if spawnRoom:FindFirstChild("RoomExit") then
			rebound.CFrame = spawnRoom.RoomExit.CFrame + heightOffset
		elseif spawnRoom:FindFirstChild("RoomEntrance") then
			rebound.CFrame = spawnRoom.RoomEntrance.CFrame + heightOffset
		end
	end

	task.wait(4)
	if workspaceService:FindFirstChild("SeekMovingNewClone") or workspaceService.CurrentRooms:FindFirstChild("50") then
		reboundContainer:Destroy()
		return
	end

	local okMove, moveSound = pcall(function()
		return makeCustomSound(
			"https://github.com/thelostw3r/ScriptsForMyModes/raw/refs/heads/main/ReboundMoving.mp3",
			"ReboundMoving"
		)
	end)
	if not okMove or not moveSound then
		moveSound = Instance.new("Sound")
		moveSound.SoundId = "rbxassetid://6963538865"
	end
	moveSound.Parent = rebound
	moveSound.Volume = 9
	moveSound:Play()

	local killedPlayer = false
	local raycastTriggered = false

	local function canSeePlayer(character, maxDist)
		if raycastTriggered or not character or not character:FindFirstChild("HumanoidRootPart") then
			return false
		end
		local origin = rebound.Position
		local direction = (character.HumanoidRootPart.Position - origin).Unit * maxDist
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = { reboundContainer }

		local result = workspaceService:Raycast(origin, direction, params)
		if result and result.Instance and result.Instance:IsDescendantOf(character) then
			raycastTriggered = true
			return true
		end
		return false
	end

	-- Line-of-Sight & Proximity Shake Loop
	task.spawn(function()
		while rebound and rebound.Parent and not killedPlayer do
task.wait(0.2)
local char = localPlayer.Character
local isHiding = char and (char:GetAttribute("Hiding") == true or char:FindFirstChild("Hidden") ~= nil)
if char and not isHiding then
if canSeePlayer(char, 50) then
killedPlayer = true
moveSound:Stop()
playReboundJumpscare()
break
end
end
if char and char:FindFirstChild("HumanoidRootPart") then
if (rebound.Position - char.HumanoidRootPart.Position).Magnitude <= 80 then
shaker:ShakeOnce(9, 8, 0.1, 2, 1, 6)
end
end
end
end)
-- Find lowest loaded room so Rebound doesn't tween into unloaded rooms
local currentRooms = workspaceService.CurrentRooms
local minRoomNum = 0
for r = 0, latestVal + 1 do
if currentRooms:FindFirstChild(tostring(r)) then
minRoomNum = r
break
end
end
-- Rush backwards from LatestRoom + 1 down to the earliest loaded room, pausing 1s at every door
local secondsPerRoom = 1.5
local pauseAtDoor = 1
for roomIdx = latestVal + 1, minRoomNum, -1 do
if killedPlayer or workspaceService:FindFirstChild("SeekMovingNewClone") or currentRooms:FindFirstChild("50") then
break
end
local room = currentRooms:FindFirstChild(tostring(roomIdx))
if room then
setupRoomNodes(room)
local entrance = room:FindFirstChild("RoomEntrance")
if entrance then
local tween = tweenService:Create(
rebound,
TweenInfo.new(secondsPerRoom, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
{ CFrame = entrance.CFrame + heightOffset }
)
tween:Play()
tween.Completed:Wait()
-- Stop at every door for 1 second before moving to the next room
if not killedPlayer and roomIdx > minRoomNum then
task.wait(pauseAtDoor)
end
end
end
end
-- Despawn after finishing pass
moveSound:Stop()
rebound.Anchored = false
rebound.CanCollide = false
debris:AddItem(reboundContainer, 3)
end
-- 5. Main Rebound Sequence (Warning + Initial Pass + 3 Consecutive Door Rebounds)
local badgeAwarded = false
local function spawnRebound()
if workspaceService:FindFirstChild("SeekMovingNewClone") or workspaceService.CurrentRooms:FindFirstChild("50") then
warn("[Rebound] Cannot spawn during Seek chase or Door 50 Figure room.")
return
end
local cameraShaker = require(replicatedStorage.CameraShaker)
local currentCamera = workspaceService.CurrentCamera
local shaker = cameraShaker.new(Enum.RenderPriority.Camera.Value, function(shakeCFrame)
currentCamera.CFrame = currentCamera.CFrame * shakeCFrame
end)
shaker:Start()
-- Warning scream + blue ColorCorrection tint
local okWarn, warnSound = pcall(function()
return makeCustomSound(
"https://github.com/thelostw3r/ScriptsForMyModes/raw/refs/heads/main/ReboundWarning.mp3",
"ReboundWarning"
)
end)
if not okWarn or not warnSound then
warnSound = Instance.new("Sound")
warnSound.SoundId = "rbxassetid://9043357758"
end
warnSound.Parent = workspaceService
warnSound.Volume = 3
warnSound:Play()
debris:AddItem(warnSound, 10)
local warnTint = Instance.new("ColorCorrectionEffect", lighting)
warnTint.Name = "Warn"
warnTint.TintColor = Color3.fromRGB(65, 138, 255)
warnTint.Saturation = -0.7
warnTint.Contrast = 0.2
debris:AddItem(warnTint, 24)
tweenService:Create(warnTint, TweenInfo.new(15), {
TintColor = Color3.fromRGB(255, 255, 255),
Saturation = 0,
Contrast = 0,
}):Play()
shaker:ShakeOnce(10, 3, 0.1, 6, 2, 0.5)
-- First pass immediately after warning
runReboundPass(shaker)
-- Rebound 3 more times every time a new door is opened
local reboundsLeft = 3
while reboundsLeft > 0 do
if workspaceService.CurrentRooms:FindFirstChild("50") then
break
end
replicatedStorage.GameData.LatestRoom.Changed:Wait()
reboundsLeft = reboundsLeft - 1
task.wait(2)
runReboundPass(shaker)
end
if not badgeAwarded then
badgeAwarded = true
createBadge("Out Of Many Rebounds", "Back for more!", "Encounter Rebound.", nil, "121233622730273")
end
end
-- Execute Rebound to a loop
while true do
task.wait(260)
game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
spawnRebound()
end
end)

---====== Frostbite ======---
task.spawn(function()
--- main frostbite script
local players = game:GetService("Players")
local lighting = game:GetService("Lighting")
local replicatedStorage = game:GetService("ReplicatedStorage")
local tweenService = game:GetService("TweenService")
local debris = game:GetService("Debris")
local workspaceService = game:GetService("Workspace")

local localPlayer = players.LocalPlayer

-- 1. Ensure current & future rooms have "Nodes" folders so FrostBite can find the room center
local function setupRoomNodes(room)
	if not room then return end
	for _, descendant in pairs(room:GetDescendants()) do
		if descendant:IsA("Folder") and descendant.Name == "PathfindNodes" then
			if descendant.Parent and not descendant.Parent:FindFirstChild("Nodes") then
				local nodesClone = descendant:Clone()
				nodesClone.Name = "Nodes"
				nodesClone.Parent = descendant.Parent
			end
		end
	end
end

for _, room in pairs(workspaceService.CurrentRooms:GetChildren()) do
	setupRoomNodes(room)
end

workspaceService.CurrentRooms.ChildAdded:Connect(function(room)
	task.wait(0.2)
	setupRoomNodes(room)
end)

-- 2. Death Message Helper
local function triggerDeathMessage(messages, cause)
	task.spawn(function()
		for _ = 1, 50 do
			task.wait()
			pcall(function()
				local stats = replicatedStorage:FindFirstChild("GameStats")
				local playerStats = stats and stats:FindFirstChild("Player_" .. localPlayer.Name)
				if playerStats and playerStats:FindFirstChild("Total") then
					playerStats.Total.DeathCause.Value = cause
				end
				if replicatedStorage:FindFirstChild("RemotesFolder") and replicatedStorage.RemotesFolder:FindFirstChild("DeathHint") and firesignal then
					firesignal(replicatedStorage.RemotesFolder.DeathHint.OnClientEvent, messages, "Blue")
				end
			end)
		end
	end)
end

-- 3. Heat Source Helper (Checks for lit Lighter or Candle regardless of DOORS update hierarchy)
local function hasHeatSource(character)
	if not character then return false end
	for _, toolName in ipairs({"Lighter", "Candle"}) do
		local tool = character:FindFirstChild(toolName)
		if tool then
			for _, descendant in ipairs(tool:GetDescendants()) do
				if (descendant:IsA("Light") or descendant:IsA("ParticleEmitter")) and descendant.Enabled == true then
					return true
				end
			end
		end
	end
	return false
end

-- 4. Main FrostBite Spawner Function
local function spawnFrostBite()
	if workspaceService:FindFirstChild("SeekMovingNewClone") or workspaceService.CurrentRooms:FindFirstChild("50") then
		warn("[FrostBite] Cannot spawn during Seek chase or Door 50 Figure room.")
		return
	end

	local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
	local currentCamera = workspaceService.CurrentCamera

	local cameraShaker = require(replicatedStorage:WaitForChild("CameraShaker"))
	local shaker = cameraShaker.new(Enum.RenderPriority.Camera.Value, function(shakeCFrame)
		currentCamera.CFrame = currentCamera.CFrame * shakeCFrame
	end)
	shaker:Start()

	-- Load FrostBite Model
	local objects = game:GetObjects("rbxassetid://12272255258")
	local frostBiteContainer = objects and objects[1]
	if not frostBiteContainer then
		warn("[FrostBite] Failed to load FrostBite model asset (12272255258).")
		return
	end
	frostBiteContainer.Parent = workspaceService

	local frostyNew = frostBiteContainer:WaitForChild("FrostyNew")
	frostyNew.Anchored = true
	frostyNew.CanCollide = false
	local attachment = frostyNew:WaitForChild("Attachment")

	-- Position FrostBite in the center of the current room
	local currentRoom = workspaceService.CurrentRooms:FindFirstChild(tostring(replicatedStorage.GameData.LatestRoom.Value))
	if currentRoom then
		setupRoomNodes(currentRoom)
		local nodes = currentRoom:FindFirstChild("Nodes")
		local centerPart = currentRoom:FindFirstChild("Base") or currentRoom:FindFirstChild("RoomEntrance")
		if nodes and #nodes:GetChildren() > 0 then
			local midIdx = math.floor(#nodes:GetChildren() / 2)
			if midIdx > 0 and nodes:FindFirstChild(tostring(midIdx)) then
				centerPart = nodes[tostring(midIdx)]
			end
		end
		if centerPart then
			frostyNew.CFrame = centerPart.CFrame + Vector3.new(0, 11, 0)
		end
	end

	-- Create blue freezing ColorCorrection effect
	local freezeTint = Instance.new("ColorCorrectionEffect")
	freezeTint.Name = "FrostBiteTint"
	freezeTint.Parent = lighting
	freezeTint.TintColor = Color3.new(1, 1, 1)
	freezeTint.Enabled = false

	-- Phase 1: Buildup & Static Warning (7 seconds total before freezing begins)
	local buildupShake = shaker:StartShake(3.6, 55, 5)

	attachment.face.Enabled = false
	attachment.BlackTrail.Enabled = false
	attachment.Heylois.Enabled = false
	attachment.smoke.Enabled = true
	attachment.BlackTrai3l.Enabled = true
	attachment.BlackTrai2l.Enabled = true
	frostyNew.Part.ParticleEmitter.Enabled = false

	frostyNew["Static Effect"]:Play()
	task.wait(5)

	frostyNew["Static Effect"]:Play()
	tweenService:Create(frostyNew["Static Effect"], TweenInfo.new(2), { Pitch = 0 }):Play()
	buildupShake:StartFadeOut(2.5)
	task.wait(2)

	-- Start FrostBite's attack audio right when freezing begins
	local cue1 = Instance.new("Sound")
	cue1.Parent = workspaceService
	cue1.Name = "Frostbite_Attack"
	cue1.SoundId = "rbxassetid://127072724991408"
	cue1.Volume = 3
	cue1.PlaybackSpeed = 1
	cue1.Looped = true
	cue1:Play()

	-- Phase 2: Active Freezing (start dealing damage)
	local activeShake = shaker:StartShake(2, 55, 25, nil, Vector3.new(5, 5, 5))
	freezeTint.Enabled = true
	tweenService:Create(freezeTint, TweenInfo.new(7), {
		TintColor = Color3.new(0.00784314, 0.188235, 1),
	}):Play()

	local isFreezing = true
	task.spawn(function()
		while isFreezing and frostBiteContainer.Parent do
			task.wait(1)
			local char = localPlayer.Character
			local hum = char and char:FindFirstChildOfClass("Humanoid")

			if hum and hum.Health > 0 then
				if not hasHeatSource(char) then
					hum:TakeDamage(5)
					if hum.Health < 10 then
						isFreezing = false
						local success = pcall(function()
							if replicatesignal and localPlayer.Kill then
								replicatesignal(localPlayer.Kill)
							else
								hum.Health = 0
							end
						end)
						if not success then
							hum.Health = 0
						end
						triggerDeathMessage({
							"You died to who you call FrostBite...",
							"He will spawn in the middle and start freezing the room.",
							"Find something that has heat to keep you warm!",
						}, "FrostBite")
						break
					end
				end
			end
		end
	end)

	attachment.face.Enabled = true
	attachment.BlackTrail.Enabled = true
	attachment.Heylois.Enabled = true
	attachment.smoke.Enabled = true
	attachment.BlackTrai3l.Enabled = true
	attachment.BlackTrai2l.Enabled = true
	frostyNew.Part.ParticleEmitter.Enabled = true

	frostyNew.Ambience:Play()
	frostyNew.AmbienceFar:Play()

	-- Phase 3: Wait until the player opens the next door to despawn FrostBite
	replicatedStorage.GameData.LatestRoom:GetPropertyChangedSignal("Value"):Wait()
	isFreezing = false

	-- Immediately stop attack audio when room changes
	cue1:Stop()
	cue1:Destroy()

	activeShake:StartFadeOut(15)
	buildupShake:StartFadeOut(1)

	frostyNew["Static Effect"]:Stop()
	frostyNew.Ambience:Stop()
	frostyNew.AmbienceFar:Stop()

	-- Distorted despawn scream
	local despawnScream = Instance.new("Sound", frostyNew)
	despawnScream.Name = "ahhhhhh"
	despawnScream.MaxDistance = 500
	despawnScream.Pitch = 0.24
	despawnScream.PlaybackSpeed = 0.24
	despawnScream.RollOffMode = Enum.RollOffMode.InverseTapered
	despawnScream.SoundId = "rbxassetid://6305809364"

	local flange1 = Instance.new("FlangeSoundEffect", despawnScream)
	flange1.Rate = 0.75
	flange1.Depth = 1
	flange1.Mix = 0.73

	local distortion = Instance.new("DistortionSoundEffect", despawnScream)
	distortion.Level = 0.98

	local flange2 = Instance.new("FlangeSoundEffect", despawnScream)
	flange2.Rate = 0.25
	flange2.Depth = 1
	flange2.Mix = 1

	despawnScream:Play()

	attachment.face.Enabled = false
	attachment.BlackTrail.Enabled = false
	attachment.Heylois.Enabled = false
	attachment.smoke.Enabled = true
	attachment.BlackTrai3l.Enabled = true
	attachment.BlackTrai2l.Enabled = true
	frostyNew.Part.ParticleEmitter.Enabled = false

	despawnScream.Ended:Wait()

	attachment.BlackTrai3l.Enabled = false
	attachment.BlackTrai2l.Enabled = false
	attachment.smoke.Enabled = false

	task.wait(2)
	frostBiteContainer:Destroy()

	local clearTint = tweenService:Create(freezeTint, TweenInfo.new(7), {
		TintColor = Color3.new(1, 1, 1),
	})
	clearTint:Play()
	debris:AddItem(freezeTint, 8)
end

-- Execute FrostBite to a loop
while true do
task.wait(275)
game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
spawnFrostBite()
end
end)

---====== Deer god ======---
task.spawn(function()
-- Load Vynixu Entity Spawner V2
local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/DOORS-Entity-Spawner-V2/main/init.luau"))()

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CameraShaker = require(ReplicatedStorage:WaitForChild("CameraShaker"))

-- Shared state
local shaker = nil
local shakeLoopRunning = false
local SHAKE_INTERVAL = 1

local function startShakeLoop()
    if shakeLoopRunning then return end
    shakeLoopRunning = true
    task.spawn(function()
        while shakeLoopRunning do
            if shaker then
                shaker:ShakeOnce(9, 8, 0.1, 2, 1, 6)
            end
            task.wait(SHAKE_INTERVAL)
        end
    end)
end

local function stopShakeLoop()
    shakeLoopRunning = false
    if shaker then
        pcall(function() shaker:Stop() end)
    end
end

local entity = Spawner:Create({
    Entity = {
        Name = "Deer god",
        Asset = "rbxassetid://78108060996767",
        HeightOffset = 0
    },
    Lights = {
        Flicker = { Enabled = true, Duration = 40 },
        Shatter = true,
        Repair = false
    },
    Earthquake = { Enabled = false },
    CameraShake = {
        Enabled = false,
        Range = 100,
        Values = {1.5, 20, 0.1, 1}
    },
    Movement = {
        Speed = 25,
        Delay = 0,
        Reversed = false
    },
    Rebounding = {
        Enabled = false,
        Min = 1,
        Max = 1,
        Delay = 2
    },
    Damage = {
        Enabled = true,
        Range = 50,
        Amount = 125
    },
    Death = {
        Type = "Guiding",
        Hints = {
            "You died to whom you call The Deer God",
            "Closets Wont work! So try running",
            "Its form is incomprehensible to a human upclose...",
            "..-so avoid Eye Contact"
        },
        Cause = "Deer god"
    }
})

-- Load achievement giver ONCE at top level
local achievementGiver = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua"))()

entity.Debug.OnEntitySpawned = function(ent)
    if not shaker then
        shaker = CameraShaker.new(Enum.RenderPriority.Camera.Value, function(a)
            workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame * a
        end)
        shaker:Start()
    end
    startShakeLoop()
end

entity.Debug.OnEntityDespawned = function(ent)
    stopShakeLoop()
    if shaker then
        shaker:Stop()
        shaker = nil
    end

    -- Grant achievement ONLY after despawn, and only if still alive
    local char = game.Players.LocalPlayer.Character
    local humanoid = char and char:FindFirstChildWhichIsA("Humanoid")
    if humanoid and humanoid.Health > 0 then
        achievementGiver({
            Title = "Last Chance Too Look Away",
            Desc = "Why are you running?",
            Reason = "Survive the rare Entity called Dear God",
            Image = "rbxassetid://114825307168774"
        })
    end
end

entity.Debug.OnDeath = function()
    print("Player died to entity")
end

--- execute deer god to a timed loop
while true do
task.wait(385)
Spawner:Run(entity)
end
end)

---====== Silence ======---
task.spawn(function()
-- Load Vynixu Entity Spawner V2
local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/DOORS-Entity-Spawner-V2/main/init.luau"))()

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local entity = Spawner:Create({
    Entity = {
        Name = "Silence",
        Asset = "rbxassetid://12797525404",
        HeightOffset = 0
    },
    Lights = {
        Flicker = { Enabled = true, Duration = 6 },
        Shatter = true,
        Repair = false
    },
    Earthquake = { Enabled = false },
    CameraShake = {
        Enabled = false,
        Range = 10,
        Values = {1.5, 20, 0.1, 1}
    },
    Movement = {
        Speed = 40,
        Delay = 0,
        Reversed = false
    },
    Rebounding = {
        Enabled = false,
        Min = 1,
        Max = 1,
        Delay = 2
    },
    Damage = {
        Enabled = true,
        Range = 50,
        Amount = 100
    },
    Death = {
        Type = "Curious",
        Hints = {
            "You died to who you call Silence",
            "Stay as silent as possible when you suspect its coming, so you know when to hide!",
            "Its slow, but hard to hear",
            "so hide!"
        },
        Cause = "Silence"
    }
})

-- Load achievement giver ONCE at top level
local achievementGiver = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua"))()

-- ============================================================
-- SILENCE JUMPSCARE (2 second flash matching 2s audio)
-- ============================================================

local function playSilenceJumpscare()
    local gui = Instance.new("ScreenGui")
    gui.Name = "SilenceJumpscare"
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 9999
    gui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

    local flash = Instance.new("Frame")
    flash.Size = UDim2.new(1, 0, 1, 0)
    flash.Position = UDim2.new(0, 0, 0, 0)
    flash.BackgroundColor3 = Color3.fromRGB(37, 24, 88)
    flash.BackgroundTransparency = 0
    flash.BorderSizePixel = 0
    flash.Parent = gui

    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://116282238939992"
    sound.Volume = 5
    sound.Parent = gui
    sound:Play()

    local colorA = Color3.fromRGB(37, 24, 88)
    local colorB = Color3.fromRGB(0, 0, 0)
    local flashDuration = 2 -- matches the 2 second audio
    local interval = 0.08

    task.spawn(function()
        local elapsed = 0
        local toggle = false

        while elapsed < flashDuration do
            toggle = not toggle
            flash.BackgroundColor3 = toggle and colorA or colorB
            task.wait(interval)
            elapsed += interval
        end

        -- Snap to black at the end of the audio, then fade out
        flash.BackgroundColor3 = colorB
        TweenService:Create(flash, TweenInfo.new(0.3), { BackgroundTransparency = 1 }):Play()
        task.wait(0.4)
        gui:Destroy()
    end)
end

entity.Debug.OnEntitySpawned = function(ent)
    print("Silence spawned")
end

entity.Debug.OnEntityDespawned = function(ent)
    print("Silence despawned")

    local char = game.Players.LocalPlayer.Character
    local humanoid = char and char:FindFirstChildWhichIsA("Humanoid")
    if humanoid and humanoid.Health > 0 then
        achievementGiver({
            Title = "Eyes Closed Ears open",
            Desc = "Stay silent or I wont be heard",
            Reason = "Encounter Silence",
            Image = "rbxassetid://72880069448778"
        })
    end
end

entity.Debug.OnDeath = function()
    print("Player died to Silence")
    playSilenceJumpscare()
end

--- Run silence to a timed loop
while true do
task.wait(560)
Spawner:Run(entity)
end
end)

---====== A-60 ======---
task.spawn(function()
-- Load Vynixu Entity Spawner V2
local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/DOORS-Entity-Spawner-V2/main/init.luau"))()

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local Debris = game:GetService("Debris")
local CameraShaker = require(ReplicatedStorage:WaitForChild("CameraShaker"))

-- Shared shaker (created lazily on despawn)
local a60Shaker = nil

local entity = Spawner:Create({
    Entity = {
        Name = "A-60",
        Asset = "rbxassetid://114689754707968",
        HeightOffset = 0.5
    },
    Lights = {
        Flicker = { Enabled = true, Duration = 3 },
        Shatter = true,
        Repair = false
    },
    Earthquake = { Enabled = false },
    CameraShake = {
        Enabled = false,   -- we drive our own shake on despawn
        Range = 100,
        Values = {3, 15, 0.1, 1}
    },
    Movement = {
        Speed = 350,
        Delay = 3,
        Reversed = false
    },
    Rebounding = {
        Enabled = true,
        Type = "Ambush",
        Min = 2,
        Max = 4,
        Delay = 2
    },
    Damage = {
        Enabled = false,
        Range = 50,
        Amount = 0
    },
    Death = {
        Type = "Guiding",
        Hints = {
            "You died to who you call A-60.",
            "It rebounds — don't leave your hiding spot too early.",
            "Listen for the scream to know it's coming back."
        },
        Cause = "A-60"
    }
})

-- Load achievement giver ONCE at top level
local achievementGiver = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua"))()

-- ============================================================
-- A-60 DESPAWN EFFECTS (red flash + shake + loud sound)
-- ============================================================

local function playA60DespawnEffects()
    -- 1) Loud despawn sound
    local sound = Instance.new("Sound")
    sound.SoundId = "rbxassetid://7757472223"
    sound.Pitch = 0.1
    sound.Volume = 10
    sound.Parent = workspace
    sound:Play()
    Debris:AddItem(sound, 25)

    -- Tween its volume down over 2s
    TweenService:Create(sound, TweenInfo.new(2), { Volume = 0 }):Play()

    -- 2) Red ColorCorrectionEffect, tweened back to normal
    local cc = Instance.new("ColorCorrectionEffect")
    cc.Name = "A60Despawn"
    cc.TintColor = Color3.fromRGB(255, 0, 4)
    cc.Saturation = -0.7
    cc.Contrast = 0.2
    cc.Parent = Lighting
    Debris:AddItem(cc, 40)

    TweenService:Create(cc, TweenInfo.new(2), {
        TintColor = Color3.fromRGB(255, 255, 255),
        Saturation = 0,
        Contrast = 0
    }):Play()

    -- 3) Camera shake (6-arg ShakeOnce, same style as hardcore script)
    if not a60Shaker then
        a60Shaker = CameraShaker.new(Enum.RenderPriority.Camera.Value, function(a)
            workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame * a
        end)
        a60Shaker:Start()
    end
    a60Shaker:ShakeOnce(5, 45, 0.1, 20, 2, 20)

    -- Clean up the shaker after the shake is well past done
    task.delay(25, function()
        if a60Shaker then
            a60Shaker:Stop()
            a60Shaker = nil
        end
    end)
end

entity.Debug.OnEntitySpawned = function(ent)
    print("A-60 spawned")
end

entity.Debug.OnEntityDespawned = function(ent)
    print("A-60 despawned")

    -- Run the despawn effects FIRST
    playA60DespawnEffects()

    -- Then grant achievement if player survived
    local char = game.Players.LocalPlayer.Character
    local humanoid = char and char:FindFirstChildWhichIsA("Humanoid")
    if humanoid and humanoid.Health > 0 then
        achievementGiver({
            Title = "A nostalgic fright...",
            Desc = "Might Come back...",
            Reason = "Encounter and survive the rare Entity called A-60",
            Image = "rbxassetid://11394048190"
        })
    end
end

entity.Debug.OnDeath = function()
    print("Player died to A-60")
end

--- Run A-60 to a timed loop
while true do
task.wait(680)
Spawner:Run(entity)
end
end)

---====== Cease ======---
task.spawn(function()
local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local tweenService = game:GetService("TweenService")
local debris = game:GetService("Debris")
local workspaceService = game:GetService("Workspace")

local localPlayer = players.LocalPlayer

-- 1. Ensure current & future rooms have "Nodes" folders for Cease's pathfinding
local function setupRoomNodes(room)
	if not room then return end
	for _, descendant in pairs(room:GetDescendants()) do
		if descendant:IsA("Folder") and descendant.Name == "PathfindNodes" then
			if descendant.Parent and not descendant.Parent:FindFirstChild("Nodes") then
				local nodesClone = descendant:Clone()
				nodesClone.Name = "Nodes"
				nodesClone.Parent = descendant.Parent
			end
		end
	end
end

for _, room in pairs(workspaceService.CurrentRooms:GetChildren()) do
	setupRoomNodes(room)
end

workspaceService.CurrentRooms.ChildAdded:Connect(function(room)
	task.wait(0.2)
	setupRoomNodes(room)
end)

-- 2. Death Message Helper
local function triggerDeathMessage(messages, cause)
	task.spawn(function()
		for _ = 1, 50 do
			task.wait()
			local stats = replicatedStorage:FindFirstChild("GameStats")
			local playerStats = stats and stats:FindFirstChild("Player_" .. localPlayer.Name)
			if playerStats and playerStats:FindFirstChild("Total") then
				playerStats.Total.DeathCause.Value = cause
			end
			firesignal(replicatedStorage.RemotesFolder.DeathHint.OnClientEvent, messages, "Blue")
		end
	end)
end

-- 3. Main Cease Spawner Function
local function spawnCease()
	if workspaceService:FindFirstChild("SeekMovingNewClone") or workspaceService.CurrentRooms:FindFirstChild("50") then
		warn("[Cease] Cannot spawn during Seek chase or Door 50 Figure room.")
		return
	end

	local cameraShaker = require(replicatedStorage.CameraShaker)
	local currentCamera = workspaceService.CurrentCamera
	local shaker = cameraShaker.new(Enum.RenderPriority.Camera.Value, function(shakeCFrame)
		currentCamera.CFrame = currentCamera.CFrame * shakeCFrame
	end)
	shaker:Start()
	shaker:Shake(cameraShaker.Presets.Earthquake)

	-- Turn room lights blue for 5 seconds
	local lightTweenInfo = TweenInfo.new(0.5)
	local blueColor = { Color = Color3.new(0.454902, 0.529412, 1) }

	for _, obj in pairs(workspaceService.CurrentRooms:GetDescendants()) do
		if obj:IsA("Light") then
			local origLightColor = obj.Color
			tweenService:Create(obj, lightTweenInfo, blueColor):Play()
			task.delay(5, function()
				if obj and obj.Parent then
					tweenService:Create(obj, lightTweenInfo, { Color = origLightColor }):Play()
				end
			end)

			if obj.Parent and obj.Parent.Name == "LightFixture" then
				local neon = obj.Parent:FindFirstChild("Neon")
				if neon then
					local origNeonColor = neon.Color
					tweenService:Create(neon, lightTweenInfo, blueColor):Play()
					task.delay(5, function()
						if neon and neon.Parent then
							tweenService:Create(neon, lightTweenInfo, { Color = origNeonColor }):Play()
						end
					end)
				end
			end
		end
	end

	-- Load Cease Model (indexed with [1]!)
	local objects = game:GetObjects("rbxassetid://12262854624")
	local ceaseContainer = objects and objects[1]
	if not ceaseContainer then
		warn("[Cease] Failed to load Cease model asset (12797515632).")
		return
	end
	ceaseContainer.Parent = workspaceService

	local corePart = ceaseContainer:FindFirstChildWhichIsA("BasePart")
	if not corePart then
		warn("[Cease] No BasePart found inside Cease model.")
		ceaseContainer:Destroy()
		return
	end

	corePart.Anchored = true
	corePart.CanCollide = false

	-- Enable all visual particles/lights on Cease
	for _, desc in pairs(ceaseContainer:GetDescendants()) do
		if desc:IsA("ParticleEmitter") or desc:IsA("PointLight") or desc:IsA("Beam") then
			desc.Enabled = true
		end
	end

	-- Position Cease at the first currently loaded room
	local latestRoomVal = replicatedStorage.GameData.LatestRoom.Value
	local startRoomNum = latestRoomVal
	for r = 1, latestRoomVal do
		if workspaceService.CurrentRooms:FindFirstChild(tostring(r)) then
			startRoomNum = r
			break
		end
	end

	local heightOffset = Vector3.new(0, 3, 0)
	local firstRoom = workspaceService.CurrentRooms:FindFirstChild(tostring(startRoomNum))
	if firstRoom then
		if firstRoom:FindFirstChild("RoomEntrance") then
			corePart.CFrame = firstRoom.RoomEntrance.CFrame + heightOffset
		elseif firstRoom:FindFirstChild("Nodes") and firstRoom.Nodes:FindFirstChild("1") then
			corePart.CFrame = firstRoom.Nodes["1"].CFrame + heightOffset
		end
	end

	-- Setup & Play Cease Audio
	if corePart:FindFirstChild("Silence") then
		corePart.Silence:Play()
	end
	if corePart:FindFirstChild("Rush") then
		corePart.Rush.Volume = 10
		corePart.Rush.RollOffMinDistance = 2
		corePart.Rush.RollOffMaxDistance = 150
		corePart.Rush.Pitch = 0.1
		corePart.Rush:Play()
		tweenService:Create(corePart.Rush, TweenInfo.new(6), { Volume = 0.8 }):Play()
	end

	local killedPlayer = false
	local raycastTriggered = false

	local function canSeePlayer(character, maxDist)
		if raycastTriggered or not character or not character:FindFirstChild("HumanoidRootPart") then
			return false
		end
		local origin = corePart.Position
		local direction = (character.HumanoidRootPart.Position - origin).Unit * maxDist
		local params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.FilterDescendantsInstances = { ceaseContainer }

		local result = workspaceService:Raycast(origin, direction, params)
		if result and result.Instance and result.Instance:IsDescendantOf(character) then
			raycastTriggered = true
			return true
		end
		return false
	end

	-- Movement & Wardrobe Detection Loop (3-second grace period, just like original)
	task.spawn(function()
		task.wait(3)
		while corePart and corePart.Parent and not killedPlayer do
			task.wait(0.2)
			local char = localPlayer.Character
			local hum = char and char:FindFirstChildWhichIsA("Humanoid")
			local hrp = char and char:FindFirstChild("HumanoidRootPart")

			if hum and hrp then
				-- Proximity shake within 80 studs
				if (corePart.Position - hrp.Position).Magnitude < 80 then
					shaker:ShakeOnce(6, 66, 0, 2, 1, 6)
				end

				-- Kills if player moves OR hides in a wardrobe within 50 studs
				local isMoving = hum.MoveDirection ~= Vector3.new(0, 0, 0)
				local isHiding = char:GetAttribute("Hiding") == true

				if isMoving and (isHiding or canSeePlayer(char, 50)) then
					killedPlayer = true
					if corePart:FindFirstChild("Rush") then
						corePart.Rush:Stop()
					end
					replicatesignal(localPlayer.Kill)
					triggerDeathMessage({
						"You died to who you call Cease...",
						"Its tactic is appearing after rush...",
						"It sees through movement and can see anyone in wardrobes.",
					}, "Cease")
					break
				end
			end
		end
	end)

	-- Move Cease through all loaded rooms at original speed (40 studs/sec)
	local speed = 40
	latestRoomVal = replicatedStorage.GameData.LatestRoom.Value

	for roomNum = startRoomNum, latestRoomVal do
		if killedPlayer then break end
		local room = workspaceService.CurrentRooms:FindFirstChild(tostring(roomNum))
		if room then
			setupRoomNodes(room)
			local nodes = room:FindFirstChild("Nodes")
			if nodes and #nodes:GetChildren() > 0 then
				for nodeIdx = 1, #nodes:GetChildren() do
					if killedPlayer then break end
					local targetNode = nodes:FindFirstChild(tostring(nodeIdx))
					if targetNode then
						local dist = (corePart.Position - targetNode.Position).Magnitude
						local duration = math.max(dist / speed, 0.05)
						local moveTween = tweenService:Create(
							corePart,
							TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
							{ CFrame = targetNode.CFrame + heightOffset }
						)
						moveTween:Play()
						moveTween.Completed:Wait()
					end
				end
			elseif room:FindFirstChild("RoomExit") then
				local dist = (corePart.Position - room.RoomExit.Position).Magnitude
				local duration = math.max(dist / speed, 0.05)
				local moveTween = tweenService:Create(
					corePart,
					TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
					{ CFrame = room.RoomExit.CFrame + heightOffset }
				)
				moveTween:Play()
				moveTween.Completed:Wait()
			end
		end
	end

	-- Open final door & despawn
	local finalRoom = workspaceService.CurrentRooms:FindFirstChild(tostring(replicatedStorage.GameData.LatestRoom.Value))
	if finalRoom and finalRoom:FindFirstChild("Door") and finalRoom.Door:FindFirstChild("ClientOpen") then
		finalRoom.Door.ClientOpen:FireServer()
	end

	corePart.Anchored = false
	corePart.CanCollide = false
	task.wait(2)
	debris:AddItem(ceaseContainer, 1)
end

-- Execute Cease to a timed loop
while true do
task.wait(260)
spawnCease()
end
end)

---====== custom paintings ======---
task.spawn(function()
	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local Players = game:GetService("Players")
	local MainGame = require(Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game)

	-- Add your custom painting Decal/Image IDs and Titles here
	local customPaintings = {
		{ "rbxassetid://11881132074", "Despair" },
		{ "rbxassetid://11881132745", "Odd feline specimen" },
		{ "rbxassetid://11881654771", "A tryhard..." },
		{ "rbxassetid://7084794697", "Him" }
	}

	local function showCaption(text)
		if MainGame and MainGame.caption then
			MainGame.caption(text, true, 4)
		end
	end

	local function replacePaintingsInRoom(roomNumber)
		local room = workspace.CurrentRooms:FindFirstChild(tostring(roomNumber))
		if not room then return end

		local assets = room:FindFirstChild("Assets")
		if not assets then return end

		-- Collect all painting models in the room
		local paintings = {}
		for _, item in ipairs(assets:GetChildren()) do
			if item.Name:find("Painting") then
				table.insert(paintings, item)
			end
		end

		-- Replace each painting's image and interaction prompt
		for _, painting in ipairs(paintings) do
			local canvas = painting:FindFirstChild("Canvas")
			if canvas then
				local chosenPainting = customPaintings[math.random(1, #customPaintings)]
				local imageId = chosenPainting[1]
				local paintingTitle = chosenPainting[2]

				-- Swap the SurfaceGui ImageLabel
				local surfaceGui = canvas:FindFirstChildOfClass("SurfaceGui")
				local imageLabel = surfaceGui and surfaceGui:FindFirstChildOfClass("ImageLabel")
				if imageLabel then
					imageLabel.Image = imageId
				end

				-- Replace the default InteractPrompt so it shows your custom title
				local oldPrompt = painting:FindFirstChild("InteractPrompt")
				if oldPrompt then
					local newPrompt = oldPrompt:Clone()
					newPrompt.Name = "fakeInteract"
					newPrompt.Parent = painting
					oldPrompt:Destroy()

					newPrompt.Triggered:Connect(function()
						showCaption('This painting is titled "' .. paintingTitle .. '"')
					end)
				end
			end
		end
	end

	-- Apply to the current room immediately, then every new room opened
	replacePaintingsInRoom(ReplicatedStorage.GameData.LatestRoom.Value)

	ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function(newRoom)
		task.wait(0.1) -- Brief delay so room assets finish loading
		replacePaintingsInRoom(newRoom)
	end)
end)

--- Credits
--[[

	Main coder: noonie#0001 (@NoonieLoafer:yt)
	modeler and music composer: ping#1848 or ping#1048 idfk whatever he had #1048 and #1848 at same time (@Dumbass_Ping:yt)
	Extra help: Extra help by realCat#3509
	Credits to: Dripocapy
	Fixer: Noob_Playzz
	
--]]
