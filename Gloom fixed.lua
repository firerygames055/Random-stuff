local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Debris = game:GetService("Debris")

local LocalPlayer = Players.LocalPlayer
local startTime = tick()

-- Load the Gloom model from GitHub
local modelData = game:HttpGet("https://github.com/DripCapybara/Doors-Modes/blob/main/CreepyMode/Gloom.rbxm?raw=true")
writefile("Gloom.txt", modelData)

local getAsset = getsynasset or getcustomasset
local objects = game:GetObjects(getAsset("Gloom.txt"))
local entityModel = objects[1]
entityModel.Parent = workspace

local gloomPart = entityModel:WaitForChild("Gloom")

-- Spawn at the first active room's entrance
local currentRooms = workspace.CurrentRooms:GetChildren()
if currentRooms[1] and currentRooms[1]:FindFirstChild("RoomEntrance") then
	entityModel:PivotTo(currentRooms[1].RoomEntrance.CFrame)
end

-- Play initial ambience and spawn roar
if entityModel:FindFirstChild("ambience") then
	entityModel.ambience.Volume = 4
	entityModel.ambience.TimePosition = 0
	entityModel.ambience:Play()
end
if gloomPart:FindFirstChild("RAHHHH") then
	gloomPart.RAHHHH:Play()
end

-- Auto-detect and animate face textures from
local faceTextures = {}
local basePart = gloomPart:FindFirstChild("Base")

if basePart then
	for _, child in ipairs(basePart:GetChildren()) do
		if (child:IsA("Decal") or child:IsA("Texture")) and child.Name ~= "Face" and child.Texture ~= "" then
			table.insert(faceTextures, child.Texture)
		end
	end

	-- Fallback to default Face texture if no extra frames are stored inside Base
	if #faceTextures == 0 and basePart:FindFirstChild("Face") then
		table.insert(faceTextures, basePart.Face.Texture)
	end
end

if #faceTextures > 1 then
	task.spawn(function()
		while entityModel and entityModel.Parent do
			for i = 1, #faceTextures do
				task.wait(0.2)
				if basePart and basePart:FindFirstChild("Face") then
					basePart.Face.Texture = faceTextures[i]
				end
			end
			for i = #faceTextures, 1, -1 do
				task.wait(0.2)
				if basePart and basePart:FindFirstChild("Face") then
					basePart.Face.Texture = faceTextures[i]
				end
			end
		end
	end)
end

local character = LocalPlayer.Character
local humanoid = character and character:FindFirstChildOfClass("Humanoid")

if humanoid and humanoid.Health > 0 then
	local heightOffset = Vector3.new(0, 2, 0)
	local moveSpeed = 120 -- Studs per second
	local breakMove = false

	-- node-to-node movement
	local function drag(targetPos)
		if breakMove or not gloomPart or not gloomPart.Parent then return end
		local goalPos = targetPos + heightOffset
		local distance = (gloomPart.Position - goalPos).Magnitude
		local duration = math.max(distance / moveSpeed, 0.01)

		local tweenInfo = TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)
		local tween = TweenService:Create(gloomPart, tweenInfo, { Position = goalPos })
		tween:Play()
		tween.Completed:Wait()
	end

	-- Camera Shaker
	local CameraShaker = require(ReplicatedStorage:WaitForChild("CameraShaker"))
	local camShake = CameraShaker.new(Enum.RenderPriority.Camera.Value, function(shakeCf)
		workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame * shakeCf
	end)
	camShake:Start()
	camShake:ShakeOnce(3, 3, 1, 2.5)

	-- turn room lights purple
	local purpleColor = Color3.fromRGB(120, 40, 140)
	for _, descendant in pairs(workspace.CurrentRooms:GetDescendants()) do
		if descendant:IsA("Light") then
			task.spawn(function()
				if math.random(1, 2) == 1 then return end
				local originalColor = descendant.Color

				TweenService:Create(descendant, TweenInfo.new(1.5), { Color = purpleColor }):Play()

				if descendant.Parent and descendant.Parent.Name == "LightFixture" then
					local neon = descendant.Parent:FindFirstChild("Neon")
					if neon then
						local origNeon = neon.Color
						TweenService:Create(neon, TweenInfo.new(1.5), { Color = purpleColor }):Play()
						task.delay(3, function()
							TweenService:Create(neon, TweenInfo.new(1.5), { Color = origNeon }):Play()
						end)
					end
				end

				task.wait(3)
				TweenService:Create(descendant, TweenInfo.new(1.5), { Color = originalColor }):Play()
			end)
		end
	end

	task.wait(3.4)

	-- Play and fade in main movement sounds
	local sounds = {
		{ obj = gloomPart:FindFirstChild("PlaySound"), maxDist = 150 },
		{ obj = gloomPart:FindFirstChild("PlaySound2"), maxDist = 350 },
		{ obj = gloomPart:FindFirstChild("PlaySound3"), maxDist = 350 }
	}
	for _, s in ipairs(sounds) do
		if s.obj then
			s.obj:Play()
			TweenService:Create(s.obj, TweenInfo.new(1), { Volume = 10, RollOffMaxDistance = s.maxDist }):Play()
		end
	end

	-- Raycast Line-of-Sight Check
	local function hasLineOfSight(targetChar, maxRange)
		local hrp = targetChar:FindFirstChild("HumanoidRootPart")
		if not hrp then return false end

		local direction = (hrp.Position - gloomPart.Position).Unit * maxRange
		local ray = Ray.new(gloomPart.Position, direction)
		local hitPart = workspace:FindPartOnRay(ray, entityModel)

		if hitPart and hitPart:IsDescendantOf(targetChar) then
			return true
		end
		return false
	end

	-- Jumpscare Sequence
	local isKilling = false
	local function triggerJumpscare(targetChar)
		if isKilling then return end
		isKilling = true
		breakMove = true

		local camPart = Instance.new("Part")
		camPart.CanCollide = false
		camPart.Anchored = true
		camPart.CanTouch = false
		camPart.Transparency = 1
		camPart.CFrame = workspace.CurrentCamera.CFrame
		camPart.Parent = workspace

		local cloneModel = entityModel:Clone()
		cloneModel.Parent = workspace
		if targetChar:FindFirstChild("Collision") then
			targetChar.Collision.Size = Vector3.new(1, 1, 1)
		end

		for _, desc in pairs(cloneModel:GetDescendants()) do
			if desc:IsA("Sound") then
				desc:Destroy()
			end
		end
		entityModel:Destroy()

		-- Lock camera to jumpscare part
		local camConn
		camConn = RunService.RenderStepped:Connect(function()
			if camPart and camPart.Parent then
				workspace.CurrentCamera.CFrame = camPart.CFrame
			else
				camConn:Disconnect()
			end
		end)

		local lookCFrame = CFrame.new(camPart.Position, cloneModel.Gloom.Position)
		TweenService:Create(camPart, TweenInfo.new(0.4), { CFrame = lookCFrame }):Play()
		task.wait(0.5)

		-- Static & Jumpscare GUI
		local jsSound = Instance.new("Sound", workspace)
		jsSound.SoundId = "rbxassetid://6567183465"
		jsSound.Volume = 1.5
		jsSound.Pitch = 0.99
		jsSound.Looped = true
		jsSound:Play()

		local screenGui = Instance.new("ScreenGui")
		screenGui.Name = "ReboundJs"
		screenGui.IgnoreGuiInset = true
		screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

		local staticImg = Instance.new("ImageLabel", screenGui)
		staticImg.Name = "Static"
		staticImg.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
		staticImg.BackgroundTransparency = 1
		staticImg.BorderSizePixel = 0
		staticImg.Size = UDim2.new(1, 0, 1, 0)
		staticImg.Image = "rbxassetid://236543215"
		staticImg.ImageColor3 = Color3.fromRGB(0, 255, 255)
		staticImg.ImageTransparency = 1

		local faceImg = Instance.new("ImageLabel", screenGui)
		faceImg.Name = "Rebound"
		faceImg.BackgroundTransparency = 1
		faceImg.AnchorPoint = Vector2.new(0.5, 0.5)
		faceImg.Position = UDim2.new(0.5, 0, 0.5, 0)
		faceImg.Size = UDim2.new(0.0567, 0, 0.0887, 0)
		faceImg.Image = "rbxassetid://11110560177"
		faceImg.ImageTransparency = 1

		local normalSize = faceImg:Clone()
		normalSize.Name = "NORMALJSSIZE"
		normalSize.Visible = false
		normalSize.Parent = screenGui

		local maxSize = Instance.new("ImageLabel", screenGui)
		maxSize.Name = "JSSIZE"
		maxSize.BackgroundTransparency = 1
		maxSize.Position = UDim2.new(-0.586, 0, -1.251, 0)
		maxSize.Size = UDim2.new(2.128, 0, 3.081, 0)
		maxSize.Visible = false
		maxSize.Parent = screenGui

		-- Static flicker loop
		task.spawn(function()
			while screenGui and screenGui.Parent do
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

		-- Scream & Kill
		local scream = Instance.new("Sound", workspace)
		scream.Volume = 5
		scream.SoundId = "rbxassetid://7316694853"
		Instance.new("DistortionSoundEffect", scream)

		TweenService:Create(staticImg, TweenInfo.new(0.2), { BackgroundTransparency = 0, ImageTransparency = 0.8 }):Play()
		local fadeInFace = TweenService:Create(faceImg, TweenInfo.new(0.15), { ImageTransparency = 0 })
		fadeInFace:Play()
		fadeInFace.Completed:Wait()

		local popTween = TweenService:Create(faceImg, TweenInfo.new(0.25), { Size = normalSize.Size })
		popTween:Play()
		scream:Play()
		cloneModel:Destroy()
		camPart:Destroy()
		popTween.Completed:Wait()

		local zoomTween = TweenService:Create(faceImg, TweenInfo.new(0.4), { Size = maxSize.Size, Position = maxSize.Position })
		zoomTween:Play()
		TweenService:Create(jsSound, TweenInfo.new(0.4), { Pitch = 0 }):Play()

		task.spawn(function()
			task.wait(0.3)
			local hum = targetChar:FindFirstChildWhichIsA("Humanoid")
			if hum then
				hum:TakeDamage(100)
			end
			pcall(function()
				ReplicatedStorage.GameStats["Player_" .. LocalPlayer.Name].Total.DeathCause.Value = "Gloom"
				firesignal(ReplicatedStorage.RemotesFolder.DeathHint.OnClientEvent, {
					"You died to who i call 'Gloom'...",
					"Gloom is one of the most mysterious entities..",
					"I only know somewhat of what it does...",
					"Gloom is really fast and rebounds over 2 times..",
					"The only way you can beat it is by hiding!",
				}, "Blue")
			end)
		end)

		zoomTween.Completed:Wait()
		TweenService:Create(staticImg, TweenInfo.new(0.5), { BackgroundTransparency = 1, ImageTransparency = 1 }):Play()
        TweenService:Create(faceImg, TweenInfo.new(0.5), { ImageTransparency = 1 }):Play()
task.wait(1)
scream:Destroy()
jsSound:Destroy()
screenGui:Destroy()
end
-- Proximity Shake & Kill Detection Loop
task.spawn(function()
while entityModel and entityModel.Parent and not isKilling do
task.wait(0.2)
local char = LocalPlayer.Character
if char and char:FindFirstChild("HumanoidRootPart") then
local dist = (gloomPart.Position - char.HumanoidRootPart.Position).Magnitude
if dist < 45 then
camShake:ShakeOnce(22, 25, 0, 2, 1, 6)
end
if not char:GetAttribute("Hiding") then
if hasLineOfSight(char, 55) then
triggerJumpscare(char)
break
end
end
end
end
end)
-- Rebound Pathfinding Loop (4 to 8 rebounds)
local seed = math.floor(tick() - startTime) + ReplicatedStorage.GameData.LatestRoom.Value
local reboundCount = Random.new(seed):NextInteger(4, 8)
for rebound = 1, reboundCount do
if breakMove then break end
if rebound % 2 == 1 then
-- Move Forward (Room 1 -> 100)
for roomNum = 1, 100 do
local room = workspace.CurrentRooms:FindFirstChild(tostring(roomNum))
if room then
local nodes = room:FindFirstChild("Nodes")
if nodes then
for nodeIdx = 1, #nodes:GetChildren() do
local node = nodes:FindFirstChild(tostring(nodeIdx))
if node then drag(node.Position) end
end
end
if room:FindFirstChild("RoomExit") then
drag(room.RoomExit.Position)
end
end
end
else
-- Rebound Backward (Room 100 -> 1)
for roomNum = 100, 1, -1 do
local room = workspace.CurrentRooms:FindFirstChild(tostring(roomNum))
if room then
local nodes = room:FindFirstChild("Nodes")
if nodes then
for nodeIdx = #nodes:GetChildren(), 1, -1 do
local node = nodes:FindFirstChild(tostring(nodeIdx))
if node then drag(node.Position) end
end
end
if room:FindFirstChild("RoomEntrance") then
drag(room.RoomEntrance.Position)
end
end
end
end
end
-- Despawn Sequence & Achievement
if not isKilling and entityModel and entityModel.Parent then
for _, desc in pairs(gloomPart:GetDescendants()) do
if desc:IsA("Sound") and desc.Name ~= "Despawn" then
TweenService:Create(desc, TweenInfo.new(1.5), { Pitch = 0 }):Play()
end
end
task.wait(2)
task.spawn(function()
local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
if hum and hum:GetState() ~= Enum.HumanoidStateType.Dead and _G.Achievements then
_G.Achievements.Get("A Strange Encounter", "Wait, it isn't Glooming..", "Survive Gloom.", "", "GAchiv")
end
end)
breakMove = true
if gloomPart:FindFirstChild("Despawn") then
gloomPart.Despawn:Play()
TweenService:Create(gloomPart.Despawn, TweenInfo.new(2), { Pitch = 0 }):Play()
end
gloomPart.Anchored = false
gloomPart.CanCollide = false
gloomPart.CFrame = gloomPart.CFrame * CFrame.new(0, -1, 0)
Debris:AddItem(entityModel, 5)
end
end
