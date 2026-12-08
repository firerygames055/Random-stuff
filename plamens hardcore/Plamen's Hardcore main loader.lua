local TextChatService = game:GetService("TextChatService")

-- Messages printed when hardcore loads
local CHAT_ANNOUNCE = true
local CHAT_MESSAGES = {
	"<b><font color='rgb(192, 54, 66)'>Plamen6789's Hardcore loaded</font></b>",
	"<b><font color='rgb(192, 54, 66)'>Remade By Noob_Playzz</font></b>",
	"<b><font color='rgb(192, 54, 66)'>I have no idea on how to put closet Blood jack. I tried but l failed</font></b>",
	"<b><font color='rgb(192, 54, 66)'>This mode is currently still in beat so don't expect it to be perfect. Further updates will be held in the future</font></b>",
}

-- This part actually puts the messages into the chat:
if CHAT_ANNOUNCE then
	local textChannels = TextChatService:WaitForChild("TextChannels")
	local generalChannel = textChannels:WaitForChild("RBXGeneral")
	
	for _, message in ipairs(CHAT_MESSAGES) do
		generalChannel:DisplaySystemMessage(message)
	end
end

--- Wait until room is changed to load entities
game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()

--- I use s_load because it is safe
local function s_Load(targetUrl)
    local ok, output = pcall(function() return game:HttpGet(targetUrl) end)
    if ok and output and not output:match("404") then
        local run = loadstring(output)
        if run then pcall(run) end
    end
end

--- Entity attack loops
task.spawn(function()
    while true do
        task.wait(math.random(50, 100))
        game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
        s_Load("https://raw.githubusercontent.com/firerygames055/Random-stuff/refs/heads/main/plamens%20hardcore/Demon%20screech.lua")
    end
end)

task.spawn(function()
    while true do
        task.wait(math.random(150, 290))
        game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
        s_Load("https://raw.githubusercontent.com/firerygames055/Random-stuff/refs/heads/main/plamens%20hardcore/Nightmare%20eyes.lua")
    end
end)

task.spawn(function()
    while true do
        task.wait(math.random(300, 550))
        game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
        s_Load("https://raw.githubusercontent.com/firerygames055/Random-stuff/refs/heads/main/plamens%20hardcore/Nightmare%20eyes.lua")
    end
end)

task.spawn(function()
    while true do
        task.wait(math.random(200, 350))
        game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
        s_Load("https://raw.githubusercontent.com/firerygames055/Random-stuff/refs/heads/main/plamens%20hardcore/Nightmare%20rush.lua")
    end
end)

task.spawn(function()
    while true do
        task.wait(math.random(150, 290))
        game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
        s_Load("https://raw.githubusercontent.com/firerygames055/Random-stuff/refs/heads/main/plamens%20hardcore/Nightmare%20eyes.lua")
    end
end)

task.spawn(function()
    while true do
        task.wait(math.random(300, 600))
        game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
        s_Load("https://raw.githubusercontent.com/firerygames055/Random-stuff/refs/heads/main/plamens%20hardcore/Nightmare%20Ambush.lua")
    end
end)

--- text
local function caption(text)
    require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game).caption(text, true)
end

caption("Plamen's Hardcore initiated")
task.wait(4)
caption("Plamen-(OG creator, modeler, sound composer, creeator). Noob_Playzz(Remaked and Fixed This mode)")
task.wait(4)
caption("I have no freaking idea on how to add closet Blood Jack")
task.wait(4)

local RANDOM_CAPTIONS = {
    "HUSS! HUSS! HUSS!",
    "Lets be real, Doors is better than forsaken",
    "WHO AM I???",
    "Freaky ahh jumpscare",
}

caption(RANDOM_CAPTIONS[math.random(#RANDOM_CAPTIONS)])




