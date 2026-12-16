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

-- Execute Cease immediately when script is run
spawnCease()
