local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local LatestRoom = ReplicatedStorage.GameData.LatestRoom.Value

local jobByte = 0
for i = 1, #game.JobId do
	jobByte = string.byte(game.JobId, i)
end

local rng = Random.new(jobByte + LatestRoom)
local variant = rng:NextInteger(1, 2)
local imgUrl = variant == 1 
	and "https://github.com/DripCapybara/Doors-Modes/blob/main/CreepyMode/Variant1.png?raw=true"
	or "https://github.com/DripCapybara/Doors-Modes/blob/main/CreepyMode/Variant2.png?raw=true"

local fileName = "SightReaper_v" .. variant .. ".png"
local imageAsset = ""

if writefile and getcustomasset then
	writefile(fileName, game:HttpGet(imgUrl))
	imageAsset = getcustomasset(fileName)
end

local entity = Instance.new("Part")
entity.Name = "Stealer"
entity.Anchored = true
entity.Size = Vector3.new(3, 3, 3)
entity.CanCollide = false
entity.CanTouch = false
entity.Transparency = 1
entity.Position = workspace.CurrentRooms[LatestRoom]:GetPivot().Position
entity.Parent = workspace

local billboard = Instance.new("BillboardGui")
billboard.Size = UDim2.fromScale(4, 4)
billboard.AlwaysOnTop = true
billboard.Parent = entity

local imageLabel = Instance.new("ImageLabel")
imageLabel.Size = UDim2.new(1, 0, 1, 0)
imageLabel.BackgroundTransparency = 1
imageLabel.Image = imageAsset
imageLabel.Parent = billboard

local screamSound = Instance.new("Sound")
screamSound.SoundId = "rbxassetid://9065112164"
screamSound.Volume = 1
screamSound.Parent = workspace
screamSound:Play()

local CameraShaker = require(ReplicatedStorage.CameraShaker)
local camShake = CameraShaker.new(Enum.RenderPriority.Camera.Value, function(shakeCFrame)
	Camera.CFrame = Camera.CFrame * shakeCFrame
end)
camShake:Start()

local finished = false
task.delay(0.5, function()
	for _, desc in pairs(workspace.CurrentRooms:GetDescendants()) do
		if desc:IsA("Light") then
			task.spawn(function()
				while not finished and desc.Parent do
					task.wait()
					desc.Brightness = desc.Brightness + 0.01
				end
			end)
		elseif desc:IsA("MeshPart") and desc.Name == "Neon" then
			task.spawn(function()
				while not finished and desc.Parent do
					task.wait()
					desc.Size = desc.Size + Vector3.new(0.01, 0.01, 0.01)
				end
			end)
		end
	end
end)

local MainGame = require(LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game)
local originalFov = MainGame.fovtarget or 70
MainGame.stopcam = true

local fov = Camera.FieldOfView
local speed = 15
local lastJitter = tick()
local camTween

local connection
connection = RunService.RenderStepped:Connect(function(dt)
	fov = math.min(fov + (60 * dt), 120)
	speed = speed + (30 * dt)
	Camera.FieldOfView = fov
	MainGame.fovtarget = fov

	local targetCFrame = CFrame.new(Camera.CFrame.Position, entity.Position)
	camTween = TweenService:Create(Camera, TweenInfo.new(0.1, Enum.EasingStyle.Circular, Enum.EasingDirection.Out), { CFrame = targetCFrame })
	camTween:Play()

	local direction = (Camera.CFrame.Position - entity.Position).Unit
	entity.Position = entity.Position + (direction * speed * dt)

	screamSound.Volume = math.min(screamSound.Volume + (0.5 * dt), 5)
	billboard.Size = UDim2.fromScale(billboard.Size.X.Scale + (2 * dt), billboard.Size.Y.Scale + (2 * dt))

	if tick() - lastJitter >= 0.05 then
		lastJitter = tick()
		local dist = (entity.Position - Camera.CFrame.Position).Magnitude
		local rot = -(math.random() * (25 - (dist / 10)) - (dist * 0.01))
		imageLabel.Rotation = rot
	end

	if (entity.Position - Camera.CFrame.Position).Magnitude < 2 then
		finished = true
		connection:Disconnect()
	end
end)

TweenService:Create(Lighting.MainColorCorrection, TweenInfo.new(1), { Contrast = 1 }):Play()

local startTime = tick()
while not finished and (tick() - startTime) < 6 do
	task.wait()
end

if connection and connection.Connected then
	connection:Disconnect()
end

if camTween then
	camTween:Cancel()
end

MainGame.fovtarget = originalFov
MainGame.stopcam = false
Camera.FieldOfView = originalFov
entity:Destroy()

task.spawn(function()
	local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if hum and hum:GetState() ~= Enum.HumanoidStateType.Dead then
		local agFunc = getgenv().AG
		if not agFunc then
			pcall(function()
				agFunc = loadstring(game:HttpGet("https://githubusercontent.com"))()
			end)
		end

		if type(agFunc) == "function" then
			agFunc("A Temporary Darkness", "All Dark", "Encounter Sight Reaper.", "", "SRAchiv")
		elseif type(agFunc) == "table" and agFunc.Get then
			agFunc.Get({
				Title = "A Temporary Darkness",
				Desc = "All Dark",
				Reason = "Encounter Sight Reaper.",
				Image = ""
			})
		end
	end
end)

local shatterSound = Instance.new("Sound")
shatterSound.SoundId = "rbxassetid://9114222045"
shatterSound.Volume = 1.5
shatterSound.PlayOnRemove = true
shatterSound.Parent = workspace
shatterSound:Destroy()

for _, room in pairs(workspace.CurrentRooms:GetChildren()) do
	for _, desc in pairs(room:GetDescendants()) do
		if desc:IsA("Light") then
			desc.Enabled = false
		elseif desc:IsA("BasePart") and (desc.Material == Enum.Material.Neon or desc.Name == "Neon" or desc.Name == "LightFixture") then
			desc.Material = Enum.Material.SmoothPlastic
			desc.Color = Color3.fromRGB(30, 30, 30)
		end
	end
end

Lighting.MainColorCorrection.Contrast = 10
pcall(function()
	local darkAmbience = workspace:FindFirstChild("Ambience_Dark")
	if darkAmbience then
		local clone = darkAmbience:Clone()
		clone.Parent = workspace
		clone.Name = "Delude"
		clone.Volume = 2
		clone.PlaybackSpeed = 1.5
		clone.PlayOnRemove = true
		clone:Destroy()
	end
end)

task.wait(0.4)
screamSound:Destroy()
camShake:ShakeOnce(10, 10, 0.5, 0.5)
Lighting.Ambient = Color3.fromRGB(10, 10, 10)
TweenService:Create(Lighting.MainColorCorrection, TweenInfo.new(1), { Contrast = 0 }):Play()
