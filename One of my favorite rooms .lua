--[[
made by screech and
jessica.
Fixed by Noob_Playzz
--]]
warn("Thanks for buying man")
local CF = CFrame.new
local nicefrane = game.Players.LocalPlayer.Character.HumanoidRootPart.Position
local sussyroom = game:GetObjects("rbxassetid://11626479968")[1]
sussyroom.Parent = workspace
wait(2)
local CameraShaker = require(game.ReplicatedStorage.CameraShaker)
		local camara = game.Workspace.CurrentCamera
		local camShake = CameraShaker.new(Enum.RenderPriority.Camera.Value, function(shakeCf)
			camara.CFrame = camara.CFrame * shakeCf
		end)
		camShake:Start()
		camShake:ShakeOnce(300,300,0.3,0.5)
		wait(0.5)
game.Players.LocalPlayer.Character:PivotTo(CF(game.Workspace.TestCustomRoom.sussy_part.Position))
game:GetService("Workspace").TestCustomRoom.sussy_part2.Touched:Connect(function()
game.Players.LocalPlayer.Character:PivotTo(CF(0.352394, -0.3796, 3263.22))
game.Lighting.MainColorCorrection.TintColor = Color3.fromRGB(255, 147, 15)
game.Lighting.MainColorCorrection.Contrast = 1
camShake:ShakeOnce(300,300,0.3,0.5)
		local TweenService = game:GetService("TweenService")
		local TW = TweenService:Create(game.Lighting.MainColorCorrection, TweenInfo.new(math.random(2.5,3)),{TintColor = Color3.fromRGB(255, 255, 255)})
		TW:Play()
wait(0.3)
local tween = game:GetService("TweenService")
tween:Create(game.Lighting.MainColorCorrection, TweenInfo.new(6), {Contrast = 0}):Play()
end)
pcall(function()
spawn(function()
	while wait() do
	local currentroomnumber = game:GetService("ReplicatedStorage").GameData.LatestRoom.Value
		if workspace["CurrentRooms"][currentroomnumber]:FindFirstChild("Door") ~= nil then
		 if workspace["CurrentRooms"][currentroomnumber]:FindFirstChild("Door"):FindFirstChild("Door") ~= nil then
			workspace["CurrentRooms"][currentroomnumber]:FindFirstChild("Door"):FindFirstChild("Door").Material = Enum.Material.Slate
			workspace["CurrentRooms"][currentroomnumber]:FindFirstChild("Door"):FindFirstChild("Door").Color = Color3.new(0.341176, 0.341176, 0.341176)
		    end
		end
	end
end)
spawn(function()
	while wait() do
	local currentroomnumber = game:GetService("ReplicatedStorage").GameData.LatestRoom.Value
		if workspace["CurrentRooms"][currentroomnumber]:FindFirstChild("Door") ~= nil then
		 if workspace["CurrentRooms"][currentroomnumber]:FindFirstChild("Door"):FindFirstChild("Door") ~= nil then
		 if workspace["CurrentRooms"][currentroomnumber]:FindFirstChild("Door"):FindFirstChild("Door"):FindFirstChild("Sign") ~= nil then
		 workspace["CurrentRooms"][currentroomnumber]:FindFirstChild("Door").Sign:Destroy()
		 workspace["CurrentRooms"][currentroomnumber]:FindFirstChild("Door"):FindFirstChild("Door"):FindFirstChild("Sign"):Destroy()
                end
		    end
		end
	end
end)
end)
workspace["The Damned"]:Play()
workspace["The Damned"].SoundId = "rbxassetid://9113731836"
workspace["The Damned"].Pitch = 1
workspace["The Damned"].Looped = true
workspace["The Damned"].Volume = 1
function ambiance()
	while true do
		local ambiencefirst = Instance.new("Sound", workspace)
		ambiencefirst.SoundId = "rbxassetid://12229501"
		ambiencefirst.Pitch = 0.11
		ambiencefirst:Play()
		wait(120)
	end
end
spawn(function()
firesignal(game.ReplicatedStorage.Bricks.Caption.OnClientEvent, "balls")
wait(7.5)
firesignal(game.ReplicatedStorage.Bricks.Caption.OnClientEvent, "jiggly ones")
wait(7.5)
firesignal(game.ReplicatedStorage.Bricks.Caption.OnClientEvent, "boogy")
wait(7.5)
firesignal(game.ReplicatedStorage.Bricks.Caption.OnClientEvent, "omgfrfr")
wait(2)
end)
local lightpivot = game:GetObjects((getcustomasset or getsynasset)("LightPivot.rbxm"))[1]
local light = game:GetObjects((getcustomasset or getsynasset)("Light.rbxm"))[1]
light.Parent = game.ReplicatedStorage
lightpivot.Parent = game.ReplicatedStorage
lightpivot.Transparency = 1
room = game:GetService("ReplicatedStorage").GameData.LatestRoom.Value
for i, v in pairs(workspace.CurrentRooms[room].Parts:GetChildren()) do 
	if v.Name == "Wall" then
		v.Material = "Limestone"
		v.Color = Color3.fromRGB(30,30,30)
			if v:FindFirstChild("Wallpaper") ~= nil then
			v.Wallpaper:Destroy()
			end
	end
end
for i, v in pairs(workspace.CurrentRooms[room].Parts.DropCeiling:GetChildren()) do 
	if v.Name == "Ceiling" then
		v.Material = "Limestone"
		v.Color = Color3.fromRGB(86, 86, 86)
	end
end
for i, v in pairs(workspace.CurrentRooms[room].Parts.DropCeiling.Model:GetChildren()) do 
	v.Material = "Limestone"
	v.Color = Color3.fromRGB(86, 86, 86)
end
for i, r in pairs(workspace.CurrentRooms[room].Assets.Light_Fixtures:GetChildren()) do 
	if r.Name == "LightStand" then
		local pivotcloney = game.ReplicatedStorage.Pivot:Clone()
		pivotcloney.Parent = workspace.CurrentRooms[room]
		pivotcloney:PivotTo(r.LightFixture.CFrame)
		pivotcloney.CFrame = pivotcloney.CFrame - Vector3.new(0, 6, 0)
		pivotcloney.Transparency = 1
		r:Destroy()
	end
end
for i, r in pairs(workspace.CurrentRooms[room]:GetChildren()) do 
	if r.Name == "Pivot" then
		local copylight = Game.ReplicatedStorage.IndustrialLight:Clone()
		copylight.Parent = workspace.CurrentRooms[room]
		copylight:PivotTo(r.CFrame)
	end
end
for i, r in pairs(workspace.CurrentRooms[room].Assets:GetChildren()) do 
	if r.Name == "Chandelier" then
		r:Destroy()
	end
end
game.ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function()
local lightpivot = game:GetObjects((getcustomasset or getsynasset)("LightPivot.rbxm"))[1]
local light = game:GetObjects((getcustomasset or getsynasset)("Light.rbxm"))[1]
	light.Parent = game.ReplicatedStorage
	lightpivot.Parent = game.ReplicatedStorage
	lightpivot.Transparency = 1
	room = game:GetService("ReplicatedStorage").GameData.LatestRoom.Value
	for i, v in pairs(workspace.CurrentRooms[room].Parts:GetChildren()) do 
		if v.Name == "Wall" then
			v.Material = "Limestone"
			v.Color = Color3.fromRGB(86, 86, 86)
			if v:FindFirstChild("Wallpaper") ~= nil then
			v.Wallpaper:Destroy()
			end
		end
	end
	for i, v in pairs(workspace.CurrentRooms[room].Parts.DropCeiling:GetChildren()) do 
		if v.Name == "Ceiling" then
			v.Material = "Limestone"
			v.Color = Color3.fromRGB(86, 86, 86)
		end
	end
	for i, v in pairs(workspace.CurrentRooms[room].Parts.DropCeiling.Model:GetChildren()) do 
		v.Material = "Limestone"
		v.Color = Color3.fromRGB(86, 86, 86)
	end
	for i, r in pairs(workspace.CurrentRooms[room].Assets.Light_Fixtures:GetChildren()) do 
		if r.Name == "LightStand" then
			local pivotcloney = game.ReplicatedStorage.Pivot:Clone()
			pivotcloney.Parent = workspace.CurrentRooms[room]
			pivotcloney:PivotTo(r.LightFixture.CFrame)
			pivotcloney.CFrame = pivotcloney.CFrame - Vector3.new(0, 6, 0)
			r:Destroy()
		end
	end
	for i, r in pairs(workspace.CurrentRooms[room]:GetChildren()) do 
		if r.Name == "Pivot" then
			local copylight = Game.ReplicatedStorage.IndustrialLight:Clone()
			copylight.Parent = workspace.CurrentRooms[room]
			copylight:PivotTo(r.CFrame)
			workspace.Ambience_Dark.Played:Connect(function()
				for i, r in pairs(workspace.CurrentRooms[room]:GetChildren()) do 
					if r.Name == "IndustrialLight" then
						r:Destroy()
					end
				end
			end)
		end
	end
	for i, r in pairs(workspace.CurrentRooms[room].Assets:GetChildren()) do 
		if r.Name == "Chandelier" then
			r:Destroy()
		end
	end
	local chancebreak = math.random(1,20)
    if chancebreak == 20 then 
		local buzzbuzz = Instance.new("Sound", workspace)
		buzzbuzz.SoundId = "rbxassetid://9065112164"
		buzzbuzz:Play()
		buzzbuzz.Volume = 0
		local tween = game:GetService("TweenService")
		tween:Create(game.Lighting.MainColorCorrection, TweenInfo.new(1), {Contrast = 0.3}):Play()
		local TweenService = game:GetService("TweenService")
		local TW = TweenService:Create(buzzbuzz, TweenInfo.new(1),{Volume = 3})
		TW:Play()
		local CameraShaker = require(game.ReplicatedStorage.CameraShaker)
		local camara = game.Workspace.CurrentCamera
		local camShake = CameraShaker.new(Enum.RenderPriority.Camera.Value, function(shakeCf)
			camara.CFrame = camara.CFrame * shakeCf
		end)
		camShake:Start()
		camShake:ShakeOnce(30,3,1,0.5)
		wait(0.7)
		workspace.Ambience_Dark:Play()
		workspace.Ambience_Dark.Pitch = 1.3
		wait(0.4)
		buzzbuzz:Destroy()
		local CameraShaker = require(game.ReplicatedStorage.CameraShaker)
		local camara = game.Workspace.CurrentCamera
		local camShake = CameraShaker.new(Enum.RenderPriority.Camera.Value, function(shakeCf)
			camara.CFrame = camara.CFrame * shakeCf
		end)
		local camara = game.Workspace.CurrentCamera
		local camShake = CameraShaker.new(Enum.RenderPriority.Camera.Value, function(shakeCf)
			camara.CFrame = camara.CFrame * shakeCf
		end)
		camShake:Start()
		camShake:ShakeOnce(40,40,0.5,0.5)
		firesignal(game.ReplicatedStorage.Bricks.UseEventModule.OnClientEvent, "breakLights", workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value], 0.416, 60) 
		game.Lighting.Ambient = Color3.fromRGB(20,20,20)
		game.Lighting.MainColorCorrection.Contrast = 0
	else
	end
end)
workspace.ChildAdded:Connect(function(seek)
	if seek.Name == "SeekMoving" then
		firesignal(game.ReplicatedStorage.Bricks.Caption.OnClientEvent, "I feel like im being watched...")
		wait(0.5)
		seek.SeekRig.Head.Eye.Decal.Texture = "rbxassetid://11523633591"
		seek.Figure.Scream.SoundId = "rbxassetid://9113985604"
		seek.Figure.Scream.Pitch = 0.8
		workspace.Ambience_Seek.SoundId = "rbxassetid://9046421438"
		seek.Figure.Scream.RollOffMaxDistance = 10000
		seek.Figure.Scream.RollOffMinDistance = 10
		seek.SeekRig.LeftLowerArm.Color = Color3.new(1,0,0)
		seek.SeekRig.LeftLowerArm.Material = "Neon"
		seek.SeekRig.RightLowerLeg.Color = Color3.new(1,0,0)
		seek.SeekRig.RightLowerLeg.Material = "Neon"
		seek.SeekRig.RightUpperArm.Color = Color3.new(1,0,0)
		seek.SeekRig.RightUpperArm.Material = "Neon"
		local eye1 = game:GetObjects("rbxassetid://11574477069")[1]
		eye1.Parent = seek.SeekRig.Head
		local weldingconstraint = Instance.new("WeldConstraint", seek.SeekRig.Head)
		eye1:PivotTo(seek.SeekRig.Head.CFrame)
		weldingconstraint.Part0 = seek.SeekRig.Head
		weldingconstraint.Part1 = eye1.Part
	else

	end
end)
