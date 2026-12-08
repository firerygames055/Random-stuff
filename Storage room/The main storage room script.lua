local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")

local URLS = {
	StorageDoor = "https://github.com/Anctarus7105/Random-Files/raw/refs/heads/main/Storage%20Door.rbxm",
	CharredRoom = "https://github.com/Anctarus7105/Storage-Remake/raw/refs/heads/main/CharredRoomFixed.rbxm",
	AmbientSound = "https://github.com/Anctarus7105/Storage-Remake/raw/refs/heads/main/CharredRoomAmbient.mp3"
}

local function loadGitHubAsset(url)
	if LoadCustomInstance then
		return LoadCustomInstance(url)
	end
	local assetId = (getsynasset and getsynasset(url)) or (getcustomasset and getcustomasset(url))
	return game:GetObjects(assetId)[1]
end

local function showCaption(text)
	local bricks = ReplicatedStorage:FindFirstChild("Bricks")
	if bricks and bricks:FindFirstChild("Caption") then
		firesignal(bricks.Caption.OnClientEvent, text)
	end
end

local function playSound(soundId, volume, parent)
	local sound = Instance.new("Sound")
	sound.Parent = parent or workspace
	sound.SoundId = soundId
	sound.Volume = volume or 0.9
	sound.PlaybackSpeed = 1
	sound:Play()
	sound.Ended:Connect(function()
		sound:Destroy()
	end)
	return sound
end

-- Fixed CharredRoomPrompts logic
local function setupCharredRoomPrompts(charredRoom)
	local folder73 = charredRoom:FindFirstChild("73")
	local assets = folder73 and folder73:FindFirstChild("Assets")
	local charredFolder = charredRoom:FindFirstChild("Charred")
	local toolsFolder = charredRoom:FindFirstChild("Tools_for_script")

	-- Helper to safely grab a ProximityPrompt inside a nested path
	local function getPrompt(root, ...)
		local current = root
		for _, childName in ipairs({...}) do
			if not current then return nil end
			current = current:FindFirstChild(childName)
		end
		return current and (current:IsA("ProximityPrompt") and current or current:FindFirstChildWhichIsA("ProximityPrompt", true))
	end

	local CustomPainting = getPrompt(charredFolder, "CustomPainting")
	local Painting_VeryBig = getPrompt(charredFolder, "Painting_VeryBig")
	local Note = getPrompt(charredFolder, "Note", "OldNote")
	local Burnt = getPrompt(assets, "Burnt")
	local Painting_Small = getPrompt(assets, "Painting_Small")
	local CandleCrate = getPrompt(assets, "CandleCrate")
	local ReallyTextPart = toolsFolder and toolsFolder:FindFirstChild("ReallyTextPart")
	local FogPart = toolsFolder and toolsFolder:FindFirstChild("FogPart")

	if CustomPainting then
		CustomPainting.Triggered:Connect(function()
			showCaption("It emits a strange sound...")
			playSound("rbxassetid://313948389", 0.9)
		end)
	end

	if Burnt then
		Burnt.Triggered:Connect(function()
			showCaption("Its burnt.")
		end)
	end

	if Painting_Small then
		Painting_Small.Triggered:Connect(function()
			showCaption("Its a dusty painting.")
		end)
	end

	if Painting_VeryBig then
		Painting_VeryBig.Triggered:Connect(function()
			showCaption("Its a dusty painting.")
		end)
	end

	if CandleCrate then
		CandleCrate.Triggered:Connect(function()
			showCaption("You search the uncharred box, you find nothing in value but a candle.")
			task.wait(2.5)
            task.spawn(function()
            loadstring(game:HttpGet("https://raw.githubusercontent.com/Junbbinopro/Guiding-light-candle/refs/heads/main/Candle"))()
            end)
            task.wait(2.5)
			showCaption("You pick it up and it bursts in blue flame..")
			task.wait(2.5)
			showCaption("You don't feel safe with this candle.")
		end)
	end

	if Note then
		Note.Triggered:Connect(function()
			showCaption("You read the note... it says...")
			task.wait(2.5)
			showCaption("If you reading this i do not endorse leaving this room.")
			task.wait(2.5)
			showCaption("Your cursed and it's the truth, heck if you do leave")
			task.wait(2.5)
            showCaption("God help if the lights break")
            task.wait(2.5)
			playSound("rbxassetid://4288784832", 1)
			task.wait(1)
			showCaption("... what was that?")
		end)
	end

	-- Touch triggers for ReallyTextPart and FogPart
	local textTriggered = false
	if ReallyTextPart then
		ReallyTextPart.Touched:Connect(function(hit)
			if textTriggered then return end
			if hit.Parent == Players.LocalPlayer.Character then
				textTriggered = true
				showCaption("The smell of dusty fills your nose.")
				task.wait(2.5)
				showCaption("Something doesn't feel right...")
				task.wait(2.5)
				showCaption("Its so dusty, like a fire broke out..")
				task.wait(2.5)
				showCaption("Maybe i should scavenge and see what i can find..")
			end
		end)
	end

	local fogTriggered = false
	if FogPart then
		FogPart.Touched:Connect(function(hit)
			if fogTriggered then return end
			if hit.Parent == Players.LocalPlayer.Character then
				fogTriggered = true
				Lighting.FogEnd = 70
				Lighting.FogStart = 20
				Lighting.OutdoorAmbient = Color3.fromRGB(54, 58, 76)

				playSound("rbxassetid://9112775175", 0.7)
				task.wait(20.6)
				showCaption("Why is it so dark?")

				task.wait(21)
				local latestRoomVal = ReplicatedStorage.GameData.LatestRoom
				local connection
				connection = latestRoomVal.Changed:Connect(function()
					connection:Disconnect()
					latestRoomVal.Changed:Wait()
					local currentRoom = workspace.CurrentRooms:FindFirstChild(tostring(latestRoomVal.Value))
					if currentRoom then
						firesignal(ReplicatedStorage.Bricks.UseEventModule.OnClientEvent, "breakLights", currentRoom, 0.416, 60)
					end
				end)
			end
		end)
	end
end

-- Spawner Logic
local spawnedRooms = {}

local function processRoom(room)
	if spawnedRooms[room] then return end
	task.wait(0.5)

	local hasTable = room:FindFirstChild("Table", true)
	local fakeDoorModel = room:FindFirstChild("FakeDoor_Hotel", true)

	if hasTable and fakeDoorModel then
		spawnedRooms[room] = true
		local doorPart = fakeDoorModel:FindFirstChild("FakeDoor") or fakeDoorModel.PrimaryPart
		if not doorPart then return end

		local targetCFrame = doorPart.CFrame

		-- 1. Spawn StorageDoor
		local storageDoor = loadGitHubAsset(URLS.StorageDoor)
		if storageDoor then
			storageDoor.Parent = room
			storageDoor:PivotTo(targetCFrame)
		end

		-- 2. Spawn CharredRoom inside the room so prompts can find it
		local charredRoom = loadGitHubAsset(URLS.CharredRoom)
		if charredRoom then
			charredRoom.Name = "CharredRoom"
			charredRoom.Parent = room
			charredRoom:PivotTo(targetCFrame)
			setupCharredRoomPrompts(charredRoom)
		end

		-- 3. Remove original FakeDoor_Hotel
		fakeDoorModel:Destroy()
	end
end

for _, room in ipairs(workspace.CurrentRooms:GetChildren()) do
	task.spawn(processRoom, room)
end

workspace.CurrentRooms.ChildAdded:Connect(processRoom)

--- Finnaly load the him entity very scary
task.wait(30)
loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Random-stuff/refs/heads/main/Storage%20room/Him%20entity"))()
