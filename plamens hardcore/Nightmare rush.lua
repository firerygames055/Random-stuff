---====== load spawner ======---

local Spawner = loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/OldSpawner/refs/heads/main/OldSpawner.lua"))()

---====== Create entity ======---

local entity = Spawner.createEntity({
    CustomName = "Nightmare rush", -- Name shown on death screen
    Model = "https://github.com/firerygames055/Random-stuff/raw/refs/heads/main/plamens%20hardcore/Nightmare%20rush.rbxm", -- GitHub .rbxm link or rbxassetid
    Speed = 200, -- 100 = normal Rush speed
    DelayTime = 4, -- Seconds before it starts moving
    HeightOffset = 0, -- Raise or lower the model vertically
    CanKill = true, -- Set to false for harmless/hallucination entities
    KillRange = 50, -- Studs away it can kill you
    BreakLights = true, -- Shatters lights in rooms it passes through
    BackwardsMovement = false, -- true = spawns in front and rushes backward
    FlickerLights = {
        true, -- Enabled
        5 -- Flicker duration (seconds)
    },
    Cycles = {
        Min = 2, -- Minimum rebounds (1 = single pass like Rush)
        Max = 5, -- Maximum rebounds (set higher like 2-6 for Ambush-style)
        WaitTime = 4 -- Pause time between rebounds (seconds)
    },
    CamShake = {
        true, -- Enabled
        {1.5, 20, 0.1, 1}, -- {Magnitude, Roughness, FadeIn, FadeOut} (don't change if you don't know)
        200 -- Max distance in studs to feel camera shake
    },
    Jumpscare = {
        true, -- Enabled (set to true if you want a custom jumpscare)
        {
            Image1 = "rbxassetid://85610584069870", -- Tease face image
            Image2 = "rbxassetid://85610584069870", -- Jumpscare face image
            Shake = false, -- Shake face during jumpscare
            Sound1 = {
                0, -- Tease sound ID
                { Volume = 0.5 }
            },
            Sound2 = {
                18459521002, -- Jumpscare scream sound ID
                { Volume = 2 }
            },
            Flashing = {
                false, -- Flash background color
                Color3.fromRGB(50, 115, 108) -- Flash color
            },
            Tease = {
                true, -- Grow image before jumpscare
                Min = 3,
                Max = 5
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
    print("Entity spawned!")
end

entity.Debug.OnEntityDespawned = function()
    print("Entity has despawned!")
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
