-- ===========================================================
-- LOAD THE LIGHT COLOUR CHANGE AND REBOUNDS SPAWN SOUND
-- ===========================================================
local Reboundcolor = Instance.new("ColorCorrectionEffect",game.Lighting) game.Debris:AddItem(Reboundcolor,24) 
    Reboundcolor.Name = "Warn" 
    Reboundcolor.TintColor = Color3.fromRGB(65, 138, 255) Reboundcolor.Saturation = -0.7 Reboundcolor.Contrast = 0.2 
    game.TweenService:Create(Reboundcolor,TweenInfo.new(15),{TintColor = Color3.fromRGB(255, 255, 255),Saturation = 0, Contrast = 0}):Play()

local CameraShaker = require(game.ReplicatedStorage.CameraShaker)
local camara = game.Workspace.CurrentCamera
local camShake = CameraShaker.new(Enum.RenderPriority.Camera.Value, function(shakeCf)
 camara.CFrame = camara.CFrame * shakeCf
end)
camShake:Start()
camShake:ShakeOnce(10,3,0.1,6,2,0.5)

function GitAud(soundgit,filename)
    SoundName=tostring(SoundName)
    local url=soundgit
    local FileName = filename
    writefile(FileName..".mp3", game:HttpGet(url))
    return (getcustomasset or getsynasset)(FileName..".mp3")
end

function CustomGitSound(soundlink, vol, filename)
    local Sound = Instance.new("Sound")
    Sound.SoundId = GitAud(soundlink, filename)
    Sound.Parent = workspace
    Sound.Volume = 3
    Sound:Play()
end

CustomGitSound("https://github.com/Isth4t/ReboundMain/raw/main/ReboundWarning.mp3", 1, "ReboundWarning")
-- ============================================================
-- LOAD THE SPAWNER FIRST
-- ============================================================
local Spawner = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/firerygames055/OldSpawner/refs/heads/main/OldSpawner.lua"
))()

-- ============================================================
-- CUSTOMIZE YOUR ENTITY HERE
-- ============================================================
local entityConfig = {

    -- ===== MODEL / IDENTITY =====
    Model = "rbxassetid://87802222611160",            -- Asset name/id string OR a Model Instance
    CustomName = "Rebound",          -- Optional rename of the cloned model (nil = keep original)
    HeightOffset = 0,             -- Vertical offset when placed on nodes

    -- ===== MOVEMENT =====
    Speed = 100,                  -- Internally scaled by StaticRushSpeed/100 (60/100 = ×0.6)
    DelayTime = 7,                -- Seconds to wait before movement starts
    BackwardsMovement = true,    -- true = spawn at last node and move backwards
    Cycles = {
        Min = 1,                  -- Minimum back-and-forth passes
        Max = 1,                  -- Maximum back-and-forth passes
        WaitTime = 0,             -- Wait between cycles
    },

    -- ===== LIGHTS =====
    FlickerLights = { false, 0 },-- {enabled, param passed to ModuleEvents.flickerLights}
    BreakLights = false,           -- Break lights when entering a room

    -- ===== CAMERA =====
    CamShake = {
        true,                     -- enabled
        { 3.5, 20, 0.1, 1 },      -- shake params (passed to camShaker.ShakeOnce)
        100,                      -- max distance for shake to apply
    },

    -- ===== KILLING =====
    CanKill = true,               -- Can the entity kill the player
    KillRange = 50,               -- Distance (studs) required to kill

    -- ===== JUMPSCARE =====
    Jumpscare = {
        false,                     -- enabled
        {
            Image1 = "rbxassetid://0",   -- Tease image
            Image2 = "rbxassetid://0",   -- Jumpscare image
            Sound1 = { 0, { Volume = 1 } }, -- Tease sound {id, properties}
            Sound2 = { 0, { Volume = 1 } }, -- Jumpscare sound {id, properties}
            Tease = { true, Min = 5, Max = 10 }, -- {enabled, Min, Max}
            Flashing = { true, Color3.new(1, 0, 0) }, -- {enabled, color}
            Shake = true,             -- Shake the face
        },
    },

    -- ===== DEATH DIALOGUE =====
    CustomDialog = {              -- Array of strings; empty = default dialogue
        "You died to an entiy known as Rebound",
        "This entity wil keep coming for the next 3 rooms after it's initial spawn",
        "Hide when it does this!",
    },
}

-- ============================================================
-- CREATE + RUN
-- ============================================================
local entity = Spawner.createEntity(entityConfig)

if entity then
    -- Optional: attach debug callbacks
    entity.Debug.OnEntitySpawned = function()
        print("[Entity] Spawned:", entity.Model.Name)
    end
    entity.Debug.OnEntityStartMoving = function()
        print("[Entity] Started moving")
    end
    entity.Debug.OnEntityEnteredRoom = function(room)
        print("[Entity] Entered room:", room.Name)
    end
    entity.Debug.OnLookAtEntity = function()
        print("[Entity] Player looked at entity")
    end
    entity.Debug.OnDeath = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/reviving-that-one-random-script-on-scriptblox-named-doors-hardcore-v2-by-noonie/refs/heads/main/Rebounds%20jumpscare"))()
    end
    entity.Debug.OnEntityFinishedRebound = function()
        print("[Entity] Finished a rebound/cycle")
    end
    entity.Debug.OnEntityDespawned = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Random-stuff/refs/heads/main/Rebound%20OLD%20phase%202"))()
    end
---====== Run entity ======---
    Spawner.runEntity(entity)
else
    warn("[Entity] createEntity failed — check that Model is a valid Model with a PrimaryPart/BasePart")
end
