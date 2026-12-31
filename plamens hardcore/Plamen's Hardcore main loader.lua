---====== Services ======---
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local GameData = ReplicatedStorage:WaitForChild("GameData")
local LatestRoom = GameData:WaitForChild("LatestRoom")
local character = LocalPlayer.Character
local humanoid = character and character:FindFirstChildOfClass("Humanoid")

---====== Sign text in chat ======---
task.spawn(function()
    local TextChatService = game:GetService("TextChatService")
    local CHAT_ANNOUNCE = true
    local CHAT_MESSAGES = {
        "<b><font color='rgb(192, 54, 66)'>You have executed Hardcore Mode</font></b>",
        "<b><font color='rgb(192, 54, 66)'>Made by Plamen6789</font></b>",
        "<b><font color='rgb(192, 54, 66)'>Fixed by ⟪𝕍ℍ𝕊!𝕊𝔸ℕ𝕊⟫</font></b>",
    }
    if CHAT_ANNOUNCE then
        local textChannels = TextChatService:WaitForChild("TextChannels")
        local generalChannel = textChannels:WaitForChild("RBXGeneral")
        for _, message in ipairs(CHAT_MESSAGES) do
            generalChannel:DisplaySystemMessage(message)
        end
    end
end)

---====== Custom achievement and caption ======---
task.spawn(function()
local achievementGiver = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua"))()

achievementGiver({
    Title = "The Odds Are Against You",
    Desc = "Hardcore Mode has been activated.",
    Reason = "Good luck fellow player, " .. game.Players.LocalPlayer.Name .. ".",
    Image = "rbxassetid://11694388313",
})
require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game).caption("You feel a sinister force around you.", true)
end)

---====== Only let the script load at door 0 ======---
task.spawn(function()
if LatestRoom.Value >= 1 then
	local ok = pcall(function()
		if replicatesignal and LocalPlayer.Kill then
			replicatesignal(LocalPlayer.Kill)
		elseif humanoid then
			humanoid.Health = 0
		end
	end)
	if not ok and humanoid then
		humanoid.Health = 0
	end
	local remotes = ReplicatedStorage:FindFirstChild("RemotesFolder") or ReplicatedStorage:FindFirstChild("EntityInfo")
	local deathHint = remotes and remotes:FindFirstChild("DeathHint")
	if deathHint and firesignal then
		task.spawn(function()
			for _ = 1, 50 do
				task.wait()
				firesignal(deathHint.OnClientEvent, { "You need to execute this script before door 1!" }, "Blue")
			end
		end)
	end

	return
end
end)

---====== Entity attack loops ======---
LatestRoom.Changed:Wait()

---====== Nightmare jack ======---
task.spawn(function()
local ModuleEvents = require(ReplicatedStorage.ClientModules.Module_Events)
local SPAWN_CHANCE_PERCENT = 10
local JACK_MODEL_ID = "rbxassetid://11694397266"
local CLOSET_ANIM_ID = "rbxassetid://9460435404"
local closetAnim = ReplicatedStorage:FindFirstChild("closetAnim")
if not closetAnim then
    closetAnim = Instance.new("Animation")
    closetAnim.AnimationId = CLOSET_ANIM_ID
    closetAnim.Name = "closetAnim"
    closetAnim.Parent = ReplicatedStorage
end

local jackModel = ReplicatedStorage:FindFirstChild("JackModel")
if not jackModel then
    local loadedObjects = game:GetObjects(JACK_MODEL_ID)
    if loadedObjects and loadedObjects[1] then
        jackModel = loadedObjects[1]
        jackModel.Name = "JackModel"
        jackModel.Parent = ReplicatedStorage
    end
end

local function setupJackWardrobes(wardrobes, room, keepOriginalPrompt)
    for _, wardrobe in pairs(wardrobes) do
        local hidePrompt = wardrobe:WaitForChild("HidePrompt", 1)

        if hidePrompt and not wardrobe:FindFirstChild("fakePrompt") then
            local fakePrompt = hidePrompt:Clone()

            if not keepOriginalPrompt then
                hidePrompt:Destroy()
            else
                hidePrompt.Enabled = false
            end

            fakePrompt.Parent = wardrobe
            fakePrompt.Name = "fakePrompt"

            local connection
            connection = fakePrompt.Triggered:Connect(function()
                if connection then connection:Disconnect() end

                local template = ReplicatedStorage:FindFirstChild("JackModel")
                if template and not wardrobe:FindFirstChild(template.Name) then
                    local jackClone = template:Clone()
                    jackClone:SetPrimaryPartCFrame(wardrobe.Main.CFrame)
                    jackClone.Parent = workspace

                    local animController = wardrobe:FindFirstChild("AnimationController")
                    if animController then
                        local track = animController:LoadAnimation(closetAnim)
                        track:Play()
                    end

                    ModuleEvents.flickerLights(room, 1.664)

                    if jackClone:FindFirstChild("Sound") then
                        jackClone.Sound:Play()
                    end

                    task.wait(1)
                    jackClone:Destroy()

                    if keepOriginalPrompt and hidePrompt then
                        hidePrompt.Enabled = true
                    end
                    fakePrompt:Destroy()
                end
            end)
        end
    end
end

ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function()
    local roll = math.random(1, 100)
    task.wait(1)

    local currentRoom = workspace.CurrentRooms[ReplicatedStorage.GameData.LatestRoom.Value]
    if not currentRoom then return end

    local hasWardrobe = currentRoom.Assets:FindFirstChild("Wardrobe")
    local isSeekActive = workspace:FindFirstChild("SeekMoving")
    local isShadeActive = workspace:FindFirstChild("Shade")

    if hasWardrobe and not isSeekActive and not isShadeActive then
        if roll <= SPAWN_CHANCE_PERCENT then
            local wardrobes = {}
            for _, asset in pairs(currentRoom.Assets:GetChildren()) do
                if asset.Name == "Wardrobe" then
                    table.insert(wardrobes, asset)
                end
            end

            if #wardrobes > 0 then
                setupJackWardrobes(wardrobes, currentRoom, true)
            end
        end
    end
end)
end)

---====== Nightmare eyes ======---
task.spawn(function()
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local EYES_MODEL_ID = "rbxassetid://11687849511"
local SPAWN_CHANCE = 15

ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function()
    local chance = math.random(1, SPAWN_CHANCE)
    local roomNum = ReplicatedStorage.GameData.LatestRoom.Value
    task.wait(0.5)

    local currentRoom = workspace.CurrentRooms:FindFirstChild(tostring(roomNum))
    if not currentRoom then return end

    local isRushActive = workspace:FindFirstChild("RushMoving")
    local isAmbushActive = workspace:FindFirstChild("AmbushMoving")
    local isSeekActive = workspace:FindFirstChild("SeekMoving")
    local isFigureRoom = currentRoom:FindFirstChild("FigureSetup")
    local isShadeActive = workspace:FindFirstChild("Shade")

    if not isRushActive and not isAmbushActive and not isSeekActive and not isFigureRoom and not isShadeActive then
        if chance == 1 then
            local loadedObjects = game:GetObjects(EYES_MODEL_ID)
            local eyesModel = loadedObjects and loadedObjects[1]

            if eyesModel and not workspace:FindFirstChild("Eyes") then
                local corePart = eyesModel:IsA("BasePart") and eyesModel or eyesModel:FindFirstChildWhichIsA("BasePart", true)
                if not corePart then return end

                local eyesActive = true
                local despawnConnection
                despawnConnection = ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function(newRoom)
                    if newRoom > roomNum then
                        eyesActive = false
                        if eyesModel then
                            eyesModel:Destroy()
                        end
                        if despawnConnection then
                            despawnConnection:Disconnect()
                        end
                    end
                end)

                local targetCFrame
                local pathNodes = currentRoom:FindFirstChild("PathfindNodes") and currentRoom.PathfindNodes:GetChildren() or {}
                local legacyNodes = currentRoom:FindFirstChild("Nodes") and currentRoom.Nodes:GetChildren() or {}

                if #pathNodes > 0 then
                    table.sort(pathNodes, function(a, b)
                        return (tonumber(a.Name) or 0) < (tonumber(b.Name) or 0)
                    end)
                    local midNode = pathNodes[math.max(1, math.floor(#pathNodes / 2))]
                    targetCFrame = midNode.CFrame
                elseif #legacyNodes > 0 then
                    local midNode = legacyNodes[math.max(1, math.floor(#legacyNodes / 2))]
                    targetCFrame = midNode.CFrame
                elseif currentRoom:FindFirstChild("RoomStart") and currentRoom:FindFirstChild("RoomEnd") then
                    local midPos = (currentRoom.RoomStart.Position + currentRoom.RoomEnd.Position) / 2
                    targetCFrame = CFrame.new(midPos)
                else
                    local centerCFrame = currentRoom:GetBoundingBox()
                    targetCFrame = centerCFrame
                end

                eyesModel.Name = "Eyes"
                local spawnCFrame = targetCFrame + Vector3.new(0, 7, 0)
                if eyesModel:IsA("Model") then
                    eyesModel:PivotTo(spawnCFrame)
                else
                    eyesModel.CFrame = spawnCFrame
                end
                eyesModel.Parent = workspace

                local ambience = eyesModel:FindFirstChild("Ambience", true)
                if ambience and ambience:IsA("Sound") then
                    ambience:Play()
                end

                task.wait(0.5)

                for _, desc in ipairs(eyesModel:GetDescendants()) do
                    if desc:IsA("ParticleEmitter") or desc:IsA("Light") or desc:IsA("BillboardGui") then
                        desc.Enabled = true
                    end
                end

                local localPlayer = Players.LocalPlayer
                local character = localPlayer.Character
                local humanoid = character and character:FindFirstChildOfClass("Humanoid")

                while eyesActive and eyesModel and eyesModel.Parent and humanoid and humanoid.Health > 0 do
                    local _, isOnScreen = workspace.CurrentCamera:WorldToScreenPoint(corePart.Position)

                    if isOnScreen then
                        humanoid.Health = humanoid.Health - 20

                        local attackSound = eyesModel:FindFirstChild("Attack", true)
                        if attackSound and attackSound:IsA("Sound") then
                            attackSound:Play()
                        end

                        if humanoid.Health <= 0 then
                            local stats = ReplicatedStorage:FindFirstChild("GameStats")
                            local playerStats = stats and stats:FindFirstChild("Player_" .. localPlayer.Name)
                            if playerStats and playerStats:FindFirstChild("Total") and playerStats.Total:FindFirstChild("DeathCause") then
                                playerStats.Total.DeathCause.Value = "Eyes"
                            end

                            local remotes = ReplicatedStorage:FindFirstChild("RemotesFolder") or ReplicatedStorage:FindFirstChild("Bricks")
                            local deathHint = remotes and remotes:FindFirstChild("DeathHint")

                            if deathHint and getconnections and debug and debug.setupvalue then
                                local connections = getconnections(deathHint.OnClientEvent)
                                if connections[1] and connections[1].Function then
                                    debug.setupvalue(connections[1].Function, 1, {
                                        "You died to the Eyes...",
                                        "They don't like to be stared at."
                                    })
                                end
                            end
                            break
                        end
                    end

                    task.wait(0.1)
                end
            end
        end
    end
end)
end)

---====== Nightmare rush ======---
task.spawn(function()
local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Reviving-doors-hardcore/refs/heads/main/Modified%20spawner.lua"))()

local SPAWN_CHANCE = 10

ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function()
    local chance = math.random(1, SPAWN_CHANCE)
    task.wait(1)

    local currentRoom = workspace.CurrentRooms[ReplicatedStorage.GameData.LatestRoom.Value]
    if not currentRoom then return end

    local hasWardrobe = currentRoom.Assets:FindFirstChild("Wardrobe")
    local isRushActive = workspace:FindFirstChild("RushMoving")
    local isAmbushActive = workspace:FindFirstChild("AmbushMoving")
    local isSeekActive = workspace:FindFirstChild("SeekMoving")
    local isDoorLocked = currentRoom:FindFirstChild("Door") and currentRoom.Door:FindFirstChild("Lock")
    local isFigureRoom = currentRoom:FindFirstChild("FigureSetup")

    if hasWardrobe and not isRushActive and not isAmbushActive and not isSeekActive and not isDoorLocked and not isFigureRoom then
        if chance == 1 then
            local entity = Spawner.createEntity({
                CustomName = "Rush",
                Model = "https://github.com/firerygames055/Random-stuff/raw/refs/heads/main/plamens%20hardcore/Nightmare%20rush.rbxm",
                Speed = 200,
                DelayTime = 5,
                HeightOffset = 0,
                CanKill = true,
                KillRange = 75,
                BackwardsMovement = false,
                BreakLights = true,
                FlickerLights = {
                    true,
                    2.5
                },
                Cycles = {
                    false,
                    1,
                    1
                },
                CamShake = {
                    true,
                    {5, 15, 0.1, 1},
                    100
                },
                Jumpscare = {
                    true,
                    {
                        Image1 = "rbxassetid://10483855823",
                        Image2 = "rbxassetid://10483999903",
                        Shake = true,
                        Sound1 = {
                            10483790459,
                            { Volume = 0.5 }
                        },
                        Sound2 = {
                            10483837590,
                            { Volume = 0.5 }
                        },
                        Flashing = {
                            true,
                            Color3.fromRGB(0, 0, 255)
                        },
                        Tease = {
                            true,
                            Min = 1,
                            Max = 3
                        }
                    }
                },
                CustomDialog = {
                    "You died to Rush..",
                    "This one seems different.",
                    "It may come back multiple times.",
                    "Pay attention to any cues that might hint at its arrival."
                }
            })

            ---====== Advanced =======---
            entity.Debug.OnEntitySpawned = function()
                print("Entity has spawned:", entity.Config.CustomName)
            end
            entity.Debug.OnEntityDespawned = function()
                print("Entity has despawned:", entity.Config.CustomName)
            end
            entity.Debug.OnDeath = function()
                warn("Player has died to Nightmare Rush.")
            end

            ---====== Run entity ======---
            Spawner.runEntity(entity)
        end
    end
end)
end)

---====== Nightmare Ambush ======---
task.spawn(function()
---====== Load spawner ======---
local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Reviving-doors-hardcore/refs/heads/main/Modified%20spawner.lua"))()

local SPAWN_CHANCE = 30

ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function()
    local chance = math.random(1, SPAWN_CHANCE)
    task.wait(1)

    local currentRoom = workspace.CurrentRooms[ReplicatedStorage.GameData.LatestRoom.Value]
    if not currentRoom then return end

    local hasWardrobe = currentRoom.Assets:FindFirstChild("Wardrobe")
    local isRushActive = workspace:FindFirstChild("RushMoving")
    local isAmbushActive = workspace:FindFirstChild("AmbushMoving")
    local isSeekActive = workspace:FindFirstChild("SeekMoving")
    local isDoorLocked = currentRoom:FindFirstChild("Door") and currentRoom.Door:FindFirstChild("Lock")
    local isFigureRoom = currentRoom:FindFirstChild("FigureSetup")

    ---===== Create entity ======---
    if hasWardrobe and not isRushActive and not isAmbushActive and not isSeekActive and not isDoorLocked and not isFigureRoom then
        if chance == 1 then
            local entity = Spawner.createEntity({
                CustomName = "Ambush",
                Model = "https://github.com/firerygames055/Random-stuff/raw/refs/heads/main/plamens%20hardcore/NightmareAmbush.rbxm",
                Speed = 325,
                DelayTime = 8,
                HeightOffset = 0,
                CanKill = true,
                KillRange = 125,
                BackwardsMovement = false,
                BreakLights = true,
                FlickerLights = {
                    true,
                    1.5
                },
                Cycles = {
                    true,
                    2,
                    6
                },
                CamShake = {
                    true,
                    {5, 15, 0.1, 1},
                    100
                },
                Jumpscare = {
                    true,
                    {
                        Image1 = "rbxassetid://10483855823",
                        Image2 = "rbxassetid://1075087760",
                        Shake = true,
                        Sound1 = {
                            10483790459,
                            { Volume = 0.5 }
                        },
                        Sound2 = {
                            5263560896,
                            { Volume = 0.5 }
                        },
                        Flashing = {
                            true,
                            Color3.fromRGB(0, 255, 0)
                        },
                        Tease = {
                            false,
                            Min = 1,
                            Max = 1
                        }
                    }
                },
                CustomDialog = {
                    "You died to Ambush..",
                    "Ambush has gotten far more aggressive.",
                    "Pay attention to any cues that might hint at its arrival."
                }
            })

            ---====== Advanced =======---
            entity.Debug.OnEntitySpawned = function()
                print("Entity has spawned:", entity.Config.CustomName)
            end

            entity.Debug.OnEntityDespawned = function()
            -- Load achievement giver
            local achievementGiver = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua"))()
            -- Display achievement
            achievementGiver({
            Title = "Ambush but even harder",
            Desc = "Don't be fooled",
            Reason = "Encounter Nightmare Ambush",
            Image = "rbxassetid://123088602007658"
            })
            end

            entity.Debug.OnEntityFinishedRebound = function()
                print("Entity has finished rebound:", entity.Config.CustomName)
            end

            entity.Debug.OnDeath = function()
                warn("Player has died to Nightmare Ambush.")
            end

            ---====== Run entity ======---
            Spawner.runEntity(entity)
        end
    end
end)
end)

---====== Nightmare Halt ======---
task.spawn(function()
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local HALT_MODEL_ID = "rbxassetid://11700404798"

local entitiesFolder = ReplicatedStorage:FindFirstChild("Entities")
if entitiesFolder then
    local defaultShade = entitiesFolder:FindFirstChild("Shade")
    if defaultShade then
        defaultShade:Destroy()
    end

    local loadedObjects = game:GetObjects(HALT_MODEL_ID)
    if loadedObjects and loadedObjects[1] then
        local nightmareHalt = loadedObjects[1]
        nightmareHalt.Name = "Shade"
        nightmareHalt.Parent = entitiesFolder
    end
end
end)

---====== Nightmare Screech ======---
task.spawn(function()
while true do
task.wait(math.random(25, 45))
--- Load screech spawner
local ScreechSpawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Random-stuff/refs/heads/main/Screech%20spawner.lua"))()

--- Create screech
local demonScreech = ScreechSpawner.createEntity({
    Model = "https://github.com/firerygames055/Random-stuff/raw/refs/heads/main/plamens%20hardcore/Demon%20screech.rbxm", -- or raw .rbxm URL
    Hurts = true,
    Damage = 40,
    WaitTime = 5,
    DeathCause = "Nightmare Screech",
    CustomDialog = {
        "You died to Nightmare Screech...",
        "It lurks in the shadows behind you.",
        "Look around immediately when you hear its whisper!"
    }
})

demonScreech.Debug.Spawned = function()
    local rawUrl = "https://github.com/reboundplayz/Doors-Fixed-Modes/raw/refs/heads/main/0617.MP3"
	local fileName = "Demonscreech warn.mp3"
	local audioData = game:HttpGet(rawUrl)
	writefile(fileName, audioData)
	local sound = Instance.new("Sound")
	sound.SoundId = getcustomasset(fileName)
	sound.Volume = 2
	sound.Parent = workspace
	sound:Play()
end

demonScreech.Debug.Looked = function()
    local screech = Instance.new("Sound")
    screech.Parent = workspace
    screech.Name = "Spawn"
    screech.SoundId = "rbxassetid://107138620327446"
    screech.Volume = 2
    screech.PlaybackSpeed = 1
    screech.Looped = false
    screech:Play()
end

demonScreech.Debug.TimeOut = function()
task.spawn(function()
    local bite = Instance.new("Sound")
    bite.Parent = workspace
    bite.Name = "Spawn"
    bite.SoundId = "rbxassetid://115721369332402"
    bite.Volume = 2
    bite.PlaybackSpeed = 1
    bite.Looped = false
    bite:Play()
end)
end

demonScreech.Debug.Despawned = function()
    print("Demon Screech despawned!")
end

--- Run screech
ScreechSpawner.Run(demonScreech)
end
end)
