---====== play the first sound =======---
task.spawn(function()
    local cue2 = Instance.new("Sound")
    cue2.Parent = workspace
    cue2.Name = "Spawn"
    cue2.SoundId = "rbxassetid://9125712561"
    cue2.Volume = 1
    cue2.PlaybackSpeed = 1
    cue2.Looped = false
    cue2:Play()
end)
---====== first wait command ======---
            task.wait(3)
---====== change the enviorenment ======---
task.spawn(function()
    local Lighting = game:GetService("Lighting")

    Lighting.FogColor = Color3.fromRGB(25, 20, 45)
    Lighting.FogStart = 0
    Lighting.FogEnd = 60
    Lighting.ClockTime = 0
    Lighting.Brightness = 0.5
    Lighting.GlobalShadows = true
    Lighting.ExposureCompensation = -0.5
    Lighting.Ambient = Color3.fromRGB(15, 12, 25)
    Lighting.OutdoorAmbient = Color3.fromRGB(5, 5, 10)
end)
---====== second wait command =====---
            task.wait(12)
---====== display text ======---
require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game).caption("Something is following you",true)
---====== third wait command ======---
            task.wait(230)
---====== activate him entity ======---
task.spawn(function()
loadstring(game:HttpGet("https://raw.githubusercontent.com/firerygames055/Random-stuff/refs/heads/main/Him%20entity.lua"))()
end)
