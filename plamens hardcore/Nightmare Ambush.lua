---====== load spawner ======---

local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/OldSpawner/refs/heads/main/OldSpawner.lua"))()

---====== Create entity ======---

local entity = Spawner.createEntity({
    CustomName = "Nightmare Ambush", -- Name shown on death screen
    Model = "https://github.com/firerygames055/Random-stuff/raw/refs/heads/main/plamens%20hardcore/NightmareAmbush.rbxm", -- GitHub .rbxm link or rbxassetid
    Speed = 350, -- 100 = normal Rush speed
    DelayTime = 17, -- Seconds before it starts moving
    HeightOffset = 0, -- Raise or lower the model vertically
    CanKill = true, -- Set to false for harmless/hallucination entities
    KillRange = 50, -- Studs away it can kill you
    BreakLights = true, -- Shatters lights in rooms it passes through
    BackwardsMovement = false, -- true = spawns in front and rushes backward
    FlickerLights = {
        true, -- Enabled
        3 -- Flicker duration (seconds)
    },
    Cycles = {
        Min = 5, -- Minimum rebounds (1 = single pass like Rush)
        Max = 13, -- Maximum rebounds (set higher like 2-6 for Ambush-style)
        WaitTime = 3 -- Pause time between rebounds (seconds)
    },
    CamShake = {
        true, -- Enabled
        {1.5, 20, 0.1, 1}, -- {Magnitude, Roughness, FadeIn, FadeOut} (don't change if you don't know)
        100 -- Max distance in studs to feel camera shake
    },
    Jumpscare = {
        false, -- Enabled (set to true if you want a custom jumpscare)
        {
            Image1 = "rbxassetid://123088602007658", -- Tease face image
            Image2 = "rbxassetid://123088602007658", -- Jumpscare face image
            Shake = false, -- Shake face during jumpscare
            Sound1 = {
                18532501108, -- Tease sound ID
                { Volume = 0.5 }
            },
            Sound2 = {
                18532501108, -- Jumpscare scream sound ID
                { Volume = 2 }
            },
            Flashing = {
                false, -- Flash background color
                Color3.fromRGB(50, 115, 108) -- Flash color
            },
            Tease = {
                true, -- Grow image before jumpscare
                Min = 1,
                Max = 1
            }
        }
    },
    CustomDialog = {
        "You died to an entity known as nightmare rush",
        "This entity has no sond and is faster than Rush",
        "If you feel any shaking hide immedietly!",
        "It will also rebound a few times so use what you have learnt from Ambush"
    }
})

---====== Debug Events (Optional) ======---

entity.Debug.OnEntitySpawned = function()
    task.spawn(function()
    local cue1 = Instance.new("Sound")
    cue1.Parent = workspace
    cue1.Name = "Spawn"
    cue1.SoundId = "rbxassetid://134020218579308"
    cue1.Volume = 1
    cue1.PlaybackSpeed = 0.5
    cue1.Looped = false
    cue1:Play()
end)
end

entity.Debug.OnEntityDespawned = function()
    --- one time achievement lock
    if workspace:GetAttribute("NightmareAmbushAchievementExecuted") then
    return
end

workspace:SetAttribute("NightmareAmbushAchievementExecuted", true)
task.spawn(function()
-- Achievement
local NightmareAmbushAchievement = {
	Title = "Ambush but even harder",
	Desc = "Don't be fooled",
	Reason = 'Encounter and survive nightmare Ambush',
	Image = "https://raw.githubusercontent.com/firerygames055/Random-stuff/refs/heads/main/plamens%20hardcore/artworks-rIu0bflHlwcXfEqp-wpAbag-t500x500.jpg",
}
--- load achievement giver
local Achievements = loadstring(game:HttpGet("https://raw.githubusercontent.com/MuhXd/Models/main/RegularVynixu's%20Achievement%20Modifyer"))()

-- debug achievement 
local function AchievementsGet(Achievement)
	Achievements.Get(Achievement)
end
local function GiveNightmareAmbushAchievement()
	if workspace:FindFirstChild("NightmareAmbushAchievement") then
		return
	end
	local success, err = pcall(function()
		AchievementsGet(NightmareAmbushAchievement)
	end)
	if not success then
		warn("The NightmareAmbush achievement error: " .. tostring(err))
		return
	end
	local obtainedBadge = Instance.new("BoolValue")
	obtainedBadge.Name = "NightmareAmbushAchievement"
	obtainedBadge.Value = true
	obtainedBadge.Parent = workspace
end
task.spawn(GiveNightmareAmbushAchievement)
end)
end

entity.Debug.OnEntityStartMoving = function()
    print("Entity started moving!")
end

entity.Debug.OnEntityFinishedRebound = function()
    print("Entity finished a rebound!")
end

entity.Debug.OnEntityEnteredRoom = function(room)
    print("Entity entered room:", room.Name)
end

entity.Debug.OnLookAtEntity = function()
    print("Player looked at entity!")
end

entity.Debug.OnDeath = function()
    print("Entity has killed player!")
end

---====== Run entity ======---

Spawner.runEntity(entity)
