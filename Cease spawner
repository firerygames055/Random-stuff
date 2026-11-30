---====== Load spawner ======---
local spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Entity%20Spawner/V2/Source.lua"))()

---====== Create entity ======---
local entity = spawner.Create({
	Entity = {
		Name = "Cease",
		Asset = "rbxassetid://12262854624",
		HeightOffset = 0
	},
	Lights = {
		Flicker = { Enabled = false, Duration = 7 },
		Shatter = false,
		Repair = false
	},
	Earthquake = { Enabled = false },
	CameraShake = {
		Enabled = true,
		Range = 100,
		Values = {3, 3, 2, 2}
	},
	Movement = {
		Speed = 60,
		Delay = 0,
		Reversed = false
	},
	Rebounding = { Enabled = false },
	Damage = { Enabled = false },
	Crucifixion = {
		Enabled = true,
		Range = 40,
		Resist = false,
		Break = true
	},
	Death = {
		Type = "Guiding",
		Hints = {
			"You died to cease.",
			"When cease is coming, The lights turn blue!",
      "Don't move when cease is coming.."
		},
		Cause = "Cease"
	}
})

---====== On Spawn ======---
entity:SetCallback("OnSpawned", function()
	print("Cease đã xuất hiện")

	local TweenService = game:GetService("TweenService")
	local Tweeninfo = TweenInfo.new(4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
	local spawnColor = {Color = Color3.new(0, 0, 255)}

	for _, v in pairs(workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value]:GetDescendants()) do
		if v:IsA("Light") then
			TweenService:Create(v, Tweeninfo, spawnColor):Play()
		elseif v.Parent and v.Parent.Name == "LightFixture" then
			TweenService:Create(v.Parent, Tweeninfo, spawnColor):Play()
		end
	end

---====== light tint sound ======---
local rawUrl = "https://github.com/firerygames055/Random-stuff/raw/refs/heads/main/Cease_lights.mp3.mpeg"
local fileName = "cease spawn light tint.mpeg"

-- Download the raw audio bytes from GitHub and save locally
local audioData = game:HttpGet(rawUrl)
writefile(fileName, audioData)

-- Create a Sound instance and play it using the custom asset path
local sound = Instance.new("Sound")
sound.SoundId = getcustomasset(fileName)
sound.Volume = 1
sound.Parent = workspace

sound:Play()

	-- === Start precision  movement check === --
	local Players = game:GetService("Players")
	local RunService = game:GetService("RunService")

	-- đảm bảo Cease chính xác có model
	repeat task.wait() until entity.Model
	local ceaseModel = entity.Model

	local hitboxRange = 120

	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Blacklist
	params.FilterDescendantsInstances = {ceaseModel}

	local raycastLoop
	raycastLoop = RunService.Heartbeat:Connect(function()
		local origin = ceaseModel:GetPivot().Position

		for _, player in ipairs(Players:GetPlayers()) do
			local chr = player.Character
			if chr and chr:FindFirstChild("HumanoidRootPart") and chr:FindFirstChild("Humanoid") then
				
				local hrp = chr.HumanoidRootPart
				local humanoid = chr.Humanoid
				
				-- Raycast
				local direction = (hrp.Position - origin).Unit
				local rayResult = workspace:Raycast(origin, direction * hitboxRange, params)

				if rayResult and rayResult.Instance and rayResult.Instance:IsDescendantOf(chr) then

					-- KIỂM TRA DI CHUYỂN CHUẨN
					local isMovingByInput = humanoid.MoveDirection.Magnitude > 0.1
					local isMovingByVelocity = hrp.AssemblyLinearVelocity.Magnitude > 2

					-- Chỉ giết khi cả hai đều đúng
					if isMovingByInput and isMovingByVelocity then
						humanoid.Health = 0
						print(player.Name .. " bị Cease giết vì di chuyển!")

						-- đánh dấu nguyên nhân chết
						local statsFolder = game.ReplicatedStorage:FindFirstChild("GameStats")
						if statsFolder then
							local playerStats = statsFolder:FindFirstChild("Player_" .. player.Name)
							if playerStats and playerStats:FindFirstChild("Total") and playerStats.Total:FindFirstChild("DeathCause") then
								playerStats.Total.DeathCause.Value = "Cease"
							end
						end
					end
				end
			end
		end
	end)

	---====== On Despawn ======---
	entity:SetCallback("OnDespawned", function()
		print("Cease đã biến mất")

		if raycastLoop then
			raycastLoop:Disconnect()
		end

		-- Hiệu ứng ánh sáng khi biến mất
		local Tweeninfo2 = TweenInfo.new(4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
		local despawnColor = {Color = Color3.new(1, 0, 1)}

		for _, v in pairs(workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value]:GetDescendants()) do
			if v:IsA("Light") then
				TweenService:Create(v, Tweeninfo2, despawnColor):Play()
			elseif v.Parent and v.Parent.Name == "LightFixture" then
				TweenService:Create(v.Parent, Tweeninfo2, despawnColor):Play()
			end
		end

		-- Achievement
		local achievementGiver = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua"))()
		achievementGiver({
			Title = "Get out of the way",
			Desc = "Where is it?",
			Reason = "Encounter Cease",
			Image = "rbxassetid://104367200417966"
		})
	end)
end)

---====== Damage Callback ======---
entity:SetCallback("OnDamagePlayer", function(newHealth)
	if newHealth == 0 then
		print("Cease đã giết người chơi")
	else
		print("Cease gây sát thương")
	end
end)

---====== Run entity ======---
entity:Run()
