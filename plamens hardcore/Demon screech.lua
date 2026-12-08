-- Spawns a Screech That is Customizable! Example:
Screech = loadstring(game:HttpGet('https://github.com/MuhXd/DoorSuff/blob/main/ScreechSpawner/TheCode.lua?raw=true'))()


DemonScreech = Screech.createEntity{
    Model="https://github.com/firerygames055/Random-stuff/raw/refs/heads/main/plamens%20hardcore/Demon%20screech%202.rbxm",
    Hurts = true,
}

-----[[ Advanced Settings ]]-----
DemonScreech.Debug.Spawned = function(NameofModel)
    		local rawUrl = "https://github.com/reboundplayz/Doors-Fixed-Modes/raw/refs/heads/main/0617.MP3"
	local fileName = "Demonscreech warn.mp3"
	
	-- Download the raw audio bytes from GitHub and save locally
	local audioData = game:HttpGet(rawUrl)
	writefile(fileName, audioData)
	
	-- Create a Sound instance and play it using the custom asset path
	local sound = Instance.new("Sound")
	sound.SoundId = getcustomasset(fileName)
	sound.Volume = 2
	sound.Parent = workspace
	
	sound:Play()
end

DemonScreech.Debug.Looked = function(NameofModel)
    local cue2 = Instance.new("Sound")
    cue2.Parent = workspace
    cue2.Name = "Spawn"
    cue2.SoundId = "rbxassetid://107138620327446"
    cue2.Volume = 2
    cue2.PlaybackSpeed = 1
    cue2.Looped = false
    cue2:Play()
end
DemonScreech.Debug.TimeOut = function(NameofModel)
    task.spawn(function()
    local cue2 = Instance.new("Sound")
    cue2.Parent = workspace
    cue2.Name = "Spawn"
    cue2.SoundId = "rbxassetid://115721369332402"
    cue2.Volume = 2
    cue2.PlaybackSpeed = 1
    cue2.Looped = false
    cue2:Play()
end)
end

DemonScreech.Debug.Despawned = function(NameofModel)
    print("Entity Has Despawned : Model Name ".. NameofModel)
end

Screech.Run(DemonScreech)
