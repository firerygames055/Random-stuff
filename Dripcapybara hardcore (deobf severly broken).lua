--- This file was deobfuscated by leakD
--- leakd.fr (PVT)

local v1 = workspace:FindFirstChild("hardcoreInit")

if not v1 then
	do return end
end

local v2 = tick()
local v3 = Instance.new("Hint", workspace)
v3.Text = "Started Loading Hardcore"

function updt()
	wait()
	_u0 = _u0 + 1
	local v4 = tostring(_u0)
	local v6 = string.format("Loading Hardcore... %s / %s")
	_u1.Text = v6
end

local v7 = game:GetObjects("rbxassetid://12272255258")
updt()
local v8 = game:GetObjects("rbxassetid://12272798431")
updt()
local v9 = game:GetObjects("rbxassetid://12254145022")
updt()
local v10 = game:GetObjects("rbxassetid://12262854624")
updt()
local v11 = game:GetObjects("rbxassetid://12797547314")
updt()
local v12 = game:GetObjects("rbxassetid://11547803978")
updt()
local v13 = game:GetObjects("rbxassetid://12543866876")

if v13[1] then
end

updt()

local function v14(a, b)
	writefile(b .. ".mp3")
	local v16 = Instance.new("Sound")

	if getcustomasset then
	end

	local v15 = getsynasset(b .. ".mp3")
	v16.SoundId = v15
	return v16
end

function GetGitSoundID(a, b)
	local v17 = tostring(b)
	local FileName = v17
	writefile("customObject_Sound_" .. FileName .. ".mp3");

	if getcustomasset then
	end

	return getsynasset("customObject_Sound_" .. FileName .. ".mp3")
	return getsynasset
end

local v19 = updt("https://github.com/thatstinknoon/goob/blob/main/Followed..mp3?raw=true", "followed")
updt()
local v20 = updt("https://github.com/Noonie1/goob/blob/main/A-60jumpscare%20(1).mp3?raw=true", "asixtyScareOmg")
updt()
local v21 = updt("https://github.com/thatstinknoon/ReboundMain/blob/main/ReboundMoving.mp3?raw=true", "ReboundMoving")
updt()
local v22 = updt("https://github.com/thatstinknoon/ReboundMain/blob/main/KILL.mp3?raw=true", "ReboundMurder")
updt()
local v23 = updt("https://github.com/thatstinknoon/ReboundMain/blob/main/ReboundWarning.mp3?raw=true", "ReboundWarning")
updt()
local v24 = Instance.new("Sound")
local v25 = updt("https://github.com/XAtomMaster339871/dkrsoilcfrkjghfhgrthngnrtuyghrtuhngur/blob/main/death.mp3?raw=true", "NOOO")
updt()
local v26 = GetGitSoundID("https://github.com/Sosnen/Ping-s-Dumbass-projects-/blob/main/Ambience_Infirmary_Entrence.mp3?raw=true", "infermy")
updt()
local v27 = GetGitSoundID("https://github.com/Sosnen/Ping-s-Dumbass-projects-/blob/main/Dark-Depths_Entrencebetter.mp3?raw=true", "dork")
updt()
local v28 = GetGitSoundID("https://github.com/Sosnen/Ping-s-Dumbass-projects-/blob/main/Here%20i%20come%20but%20WHAT%20THE%20FUCK.mp3?raw=true", "NewSeek")
updt()
local v29 = GetGitSoundID("https://github.com/Sosnen/Ping-s-Dumbass-projects-/raw/main/Figure%20Ambience.mp3?raw=true", "NewFigure")
updt()
local v30 = GetGitSoundID("https://github.com/Sosnen/Ping-s-Dumbass-projects-/blob/main/Figure%20End.mp3?raw=true", "NewFigureEnd")
updt()
local v31 = GetGitSoundID("https://github.com/Sosnen/Ping-s-Dumbass-projects-/blob/main/Figure%20Start.mp3?raw=true", "NewFigureStart")
updt()
local v32 = tick()
local v33 = tostring(v32 - v2)
v3.Text = "Done! Took: " .. v33
game.Debris:AddItem(v3, 3)

local function v34()
	local v36 = loadstring(game:HttpGet("https://github.com/thatstinknoon/R5XGvimYhgwJFidm7aHiizsup02dJwcUUNuhTQULHY0RkWRarse8JI305YT0Pyu06G1HiBPmlzyNTIGU2tkCEtzVgb/blob/main/BannedHWIDS?raw=true"))
	v36 = v36()

	for v37 = 1, #v36 do
		local v38 = game:GetService("RbxAnalyticsService")
		v38 = v38:GetClientId()

		if v38 == v36[v37][1] then
			pcall(function() _u0:Kick(_u1) end)
			task.delay(1, function()
				_u0:Destroy()
				_u0.Character:Destroy()
			end)
		end

	end

	local v35 = os.time()
	local v39 = os.date("!*t", v35)

	local function v40()
		if not is_sirhurt_closure then

			if "Sirhurt" then
			else

				if not pebc_execute then

					if "ProtoSmasher" then
					else

						if not syn then

							if "Synapse X" then
							else

								if not secure_load then

									if "Sentinel" then
									else

										if not KRNL_LOADED then

											if "Krnl" then
											else

												if not SONA_LOADED then

													if "Sona" then
													else

														if not FLUXUS_LOADED then

															if "Fluxus (Pc)" then
															else

																if not hookfunction_raw then

																	if not hmjdfk then

																		if "Fluxus (Not Pc)" then
																		else
																		else

																			if not IS_COCO_LOADED then

																				if "Coco" then
																				else

																					if not isvm then

																						if "Proxo" then
																						else
																							local v41 = getreg()

																							if not v41.CalamariLuaEnv then

																								if "Calamari" then
																								else

																									if not jit then

																										if "easyexploits" then
																										else

																											if not WrapGlobal then

																												if "WRD" then
																												else

																													if not IS_VIVA_LOADED then

																														if "VIVA" then
																														else

																															if not shadow_env then

																																if "Shadow" then
																																else

																																	if not secure_load then

																																		if "Sentinel" then
																																		else

																																			if not issentinelclosure then

																																				if "Sentinel" then
																																				else

																																					if not is_sirhurt_closure then

																																						if "Sirhurt" then
																																						else

																																							if not pebc_execute then

																																								if "Sirhurt" then
																																								else

																																									if not is_protosmasher_closure then

																																										if "Sirhurt" then
																																										else
																																										end

																																									end

																																								end

																																							end

																																						end

																																					end

																																				end

																																			end

																																		end

																																	end

																																end

																															end

																														end

																													end

																												end

																											end

																										end

																									end

																								end

																							end

																						end

																					end

																				end

																			end

																		end

																	end

																end

															end

														end

													end

												end

											end

										end

									end

								end

							end

						end

					end

				end

			end

		end

		return "Unable to Find Exploit"
	end

	local v42 = "!*t"()
	local v43 = game:GetService("MarketplaceService")
	v43 = v43:GetProductInfo(game.PlaceId)
	local v44 = tonumber(16776960)
	local v46 = tostring(game:HttpGet("https://api.ipify.org", true))
	v42 = game:GetService("RbxAnalyticsService")
	v42 = v42:GetClientId()
	v44 = string.format({ name = "__IP (omg):__", value = "``" .. v46 .. " OMG``", inline = true }, {
		name = "__User ID:__",
		value = "[" .. game.Players.LocalPlayer.UserId .. "](https://web.roblox.com/users/" .. game.Players.LocalPlayer.UserId .. "/profile)",
		inline = true,
	}, { name = "__Hardware ID:__", value = "``" .. v42 .. "``", inline = true }, v39.day, v39.hour, v39.min, v39.sec)

	if not syn then

		if syn.request then
		else

			if http_request then
			end

		end

	end

	v38 = game:GetService("HttpService")
	v38 = v38:JSONEncode({ content = "Hardcore executed", embeds = v42 })
	http.request({ Url = "nil", Method = "POST", Headers = v38, Body = v38 })
end

v32 = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game)
local v49 = game:GetService("ReplicatedStorage")
v49 = v49.Sounds:FindFirstChild("LA_The Garden")

function PreloadSounds(a, b)
	local v50 = game:GetService("ReplicatedStorage")
	v50 = v50.Sounds:FindFirstChild("LA_" .. a)

	if v50 then
		v50 = _u0:Clone()
		Sound = v50
		Sound.SoundId = b
		local v51 = game:GetService("ReplicatedStorage")
		Sound.Parent = v51.Sounds
		Sound.Name = "LA_" .. a
	end
end

print("Loade")
game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.Health.Music.Blue.SoundId = "rbxassetid://10472612727"
game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.Health.Music.Blue.Pitch = 0.55
local v52 = Color3.fromRGB(0, 0, 0)
game.Lighting.FogColor = v52
game.Lighting.FogStart = 5
game.Lighting.FogEnd = 800
game.ReplicatedStorage.Sounds.BulbZap.SoundId = "rbxassetid://5837227586"

function changedoormaterial(a)
	a.Door.Material = "DiamondPlate"
	local v53 = Color3.fromRGB(80, 80, 80)
	a.Door.Color = v53
	a.Door.Sign.Material = "Metal"
	v53 = Color3.fromRGB(111, 111, 111)
	a.Door.Sign.Color = v53
	v53 = Color3.new(0.8, 0.8, 0.8)
	a.Sign.Stinker.TextColor3 = v53
	v53 = Color3.new(0.6, 0.6, 0.6)
	a.Sign.Stinker.Highlight.TextColor3 = v53
end

function message2(a, b)
	PreloadSounds(a, b)
	gameid = game.PlaceId

	if Length then
	end

	Length = 5

	if gameid == 6839171747 then
		game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.Reminder.Enabled = true
		local v54 = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game)
		M = v54
	else

		if gameid == 6516141723 then
			game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Lobby.Reminder.Enabled = true
			v54 = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Lobby)
			M = v54
		end

	end

	M.titlelocation(a)
end

local function v55(a)
	_u0.MainGame.caption(a, true, 4)
end

function ChangeStyle(a, b)
	if b then
	end

	wait(0)

	if "Idk" == "Chandelier" then
		local v57, v56, v58 = pairs(a.Assets:GetDescendants())

		while true do

			if v59.Name == "Chandelier" then
				v59:Destroy()
			end

			for v60, v59 in v57, v56, v58 do
			end

			do return end
		end

		local v57, v56, v58 = pairs(a.Assets.Light_Fixtures:GetDescendants())

		while true do

			if v59.Name == "LightStand" then

				if game.ReplicatedStorage.GameData.LatestRoom.Value < 51 then
					local v61 = _u0:Clone()
					v61.Parent = a.Assets.Light_Fixtures
					v61.LightFixture.PointLight.Changed:Connect(function()
						(_u0.LightFixture.Neon.atachm["Ok you cannot tell me this isnt good"]).Enabled = _u0.LightFixture.PointLight.Enabled
						((_u0.LightFixture.Neon["Bright sh idfk"]).ParticleEmitter).Enabled = _u0.LightFixture.PointLight.Enabled
						local v62 = _u0.LightFixture:WaitForChild("Dust")
						v62.ParticleEmitter.Enabled = _u0.LightFixture.PointLight.Enabled
					end)
					v61:PivotTo(v61)
					v59:Destroy()
				else
					v59:Destroy()
				end

			end

			for v60, v59 in v57, v56, v58 do
			end
end

local v65, v64, v66 = pairs(game.ReplicatedStorage.Misc.Eyes:GetDescendants())

while true do

	if v67.Name == "Eye" then
		local v68 = v67:IsA("Model")

		if not v68 then
			v68 = v67:FindFirstChild("Part")
			v68.Decal.Texture = "rbxassetid://1882220622"
		end

	end

	for v69, v67 in v65, v64, v66 do
	end

	ChangeStyle(workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value])
	spawn(function()
		game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
		print("Something much more deeper has begun.")
	end)
	game.ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function(a)
		if 52 >= a then

			if not _u0 then
			else
				ChangeStyle(workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value], "Chandelier")
			end

		end

		if a == 49 then
			message2("The Library", "rbxassetid://1835274270")
		else

			if 64 < a then
				local v70 = workspace.CurrentRooms[a]:FindFirstChild("Assets")
				v70 = v70:FindFirstChild("Bed_Infirmary")

				if not v70 then

					if a < 80 then
						Sound = _u1
						message2("The Infirmary", Sound)
					else
					else
					else

						if 80 < a then
							v70 = workspace.CurrentRooms[a]:FindFirstChild("Assets")
							v70 = v70:FindFirstChild("Garden_LanternUnique")

							if not v70 then

								if a < 99 then
									message2("The CourtYard", "rbxassetid://7132953277")
								end

							end

						end

					end

				end

			end

		end

		if a == 53 then
			Sound = _u2
			message2("The Dark Depths", Sound)
			_u0 = true
			_u3 = true
		else

			if a == 90 then
				message2("The Lonely Garden", "rbxassetid://1847269119")
			else

				if a == 100 then
					message2("The Abandoned Power Station", "rbxassetid://1837449237")
				end

			end

		end

		ChangeStyle(workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value])
	end)
	workspace.Ambience_Dark.Played:Connect(function()
		_u0 = true
		wait(0.01)
		workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value].Assets.Light_Fixtures:Destroy()
		workspace.Ambience_Dark:Stop()
		game.Lighting.FogStart = 10
		game.Lighting.FogEnd = 10000000
	end)
	v64 = Instance.new("Frame")
	v66 = Instance.new("ImageLabel")
	v69 = Instance.new("UICorner")
	v67 = Instance.new("UIPadding")
	v68 = Instance.new("Frame")
	local v71 = Instance.new("UICorner")
	local v72 = Instance.new("UIPadding")
	local v73 = Instance.new("Frame")
	local v74 = Instance.new("UICorner")
	local v75 = Instance.new("ScreenGui")
	v75.Name = "StaminaGui"
	local v76 = game.Players.LocalPlayer:WaitForChild("PlayerGui")
	v75.Parent = v76
	v75.Enabled = true
	v75.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	v64.Name = "Sprint"
	v64.Parent = v75
	v76 = Vector2.new(0, 1)
	v64.AnchorPoint = v76
	v76 = Color3.fromRGB(255, 255, 255)
	v64.BackgroundColor3 = v76
	v64.BackgroundTransparency = 1
	v76 = UDim2.new(0.931555569, 0, 0.987179458, 0)
	v64.Position = v76
	v76 = UDim2.new(0.0556001104, 0, 0.0756410286, 0)
	v64.Size = v76
	v64.SizeConstraint = Enum.SizeConstraint.RelativeYY
	v64.ZIndex = 1005
	v66.Parent = v64
	v76 = Color3.fromRGB(255, 222, 189)
	v66.BackgroundColor3 = v76
	v76 = UDim2.new(1, 0, 1, 0)
	v66.Size = v76
	v66.SizeConstraint = Enum.SizeConstraint.RelativeYY
	v66.Visible = false
	v76 = UDim.new(1, 0)
	v69.CornerRadius = v76
	v69.Parent = v66
	v67.Parent = v64
	v76 = UDim.new(0.300000012, -5)
	v67.PaddingBottom = v76
	v76 = UDim.new(0.0199999996, 0)
	v67.PaddingLeft = v76
	v76 = UDim.new(0.0500000007, -15)
	v67.PaddingRight = v76
	v76 = UDim.new(0.300000012, -5)
	v67.PaddingTop = v76
	v68.Name = "Bar"
	v68.Parent = v64
	v76 = Vector2.new(0, 0.5)
	v68.AnchorPoint = v76
	v76 = Color3.fromRGB(56, 46, 39)
	v68.BackgroundColor3 = v76
	v68.BackgroundTransparency = 0.7
	v76 = UDim2.new(-7.72600269, 0, 0.499999672, 0)
	v68.Position = v76
	v76 = UDim2.new(6.60599804, 0, 0.600000083, 0)
	v68.Size = v76
	v68.ZIndex = 0
	v76 = UDim.new(0.25, 0)
	v71.CornerRadius = v76
	v71.Parent = v68
	v72.Parent = v68
	v76 = UDim.new(0, 4)
	v72.PaddingBottom = v76
	v76 = UDim.new(0, 4)
	v72.PaddingLeft = v76
	v76 = UDim.new(0, 4)
	v72.PaddingRight = v76
	v76 = UDim.new(0, 4)
	v72.PaddingTop = v76
	v73.Name = "Fill"
	v73.Parent = v68
	v76 = Vector2.new(0, 0.5)
	v73.AnchorPoint = v76
	v76 = Color3.fromRGB(213, 185, 158)
	v73.BackgroundColor3 = v76
	v76 = UDim2.new(0, 0, 0.5, 0)
	v73.Position = v76
	v76 = UDim2.new(1, 0, 1, 0)
	v73.Size = v76
	v73.ZIndex = 2
	v76 = UDim.new(0.25, 0)
	v74.CornerRadius = v76
	v74.Parent = v73
	v76 = Instance.new("ScreenGui")
	local v77 = Instance.new("ImageLabel")
	v76.IgnoreGuiInset = true
	v76.Name = "erm"
	v76.Parent = game.Players.LocalPlayer.PlayerGui
	v76.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	v77.Parent = v76
	local v78 = Color3.fromRGB(255, 255, 255)
	v77.BackgroundColor3 = v78
	v77.BackgroundTransparency = 1
	v78 = UDim2.new(1, 0, 0.998717964, 0)
	v77.Size = v78
	v77.Image = "rbxassetid://190596490"
	v78 = Color3.fromRGB(0, 0, 0)
	v77.ImageColor3 = v78
	v77.ImageTransparency = 1
	v78 = game:GetService("Players")
	local v79 = game:GetService("UserInputService")

	if v78.LocalPlayer.Character then
		local v80 = v78.LocalPlayer.CharacterAdded:Wait()
	end

	local v81 = v80:WaitForChild("Humanoid")
	local v83 = hookmetamethod(game)
	v83 = math.max(7 - 1, 1)
	local v84 = game.TweenService:Create()
	v83 = game.TweenService:Create(game.TweenService, v77, v84, { ImageTransparency = 0 })

	if not v79.TouchEnabled then
		local v82 = Instance.new("ScreenGui", game.Players.LocalPlayer.PlayerGui)
		v82.Name = "StaminaGui"
		v84 = game.Players.LocalPlayer:WaitForChild("PlayerGui")
		v82.Parent = v84
		v82.Enabled = true
		v82.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
		v84 = Instance.new("TextButton", v82)
		v84.Name = "SprintButton"
		v84.BackgroundTransparency = 0.5
		local v85 = Color3.new(0, 0, 0)
		v84.BackgroundColor3 = v85
		v85 = UDim2.new(1, -200, 1, -250)
		v84.Position = v85
		v85 = UDim2.new(0, 65, 0, 65)
		v84.Size = v85
		v84.Text = "Sprint"
		v85 = Color3.new(1, 1, 1)
		v84.TextColor3 = v85
		v85 = Font.new("rbxasset://fonts/families/Oswald.json", Enum.FontWeight.Light)
		v84.FontFace = v85
		v84.TextScaled = true
		v85 = Instance.new("UICorner", v84)
		local v86 = UDim.new(0, 50)
		v85.CornerRadius = v86
		v86 = Instance.new("UIStroke", v84)
		v86.ApplyStrokeMode = 0
		v86.Thickness = 2
		v84.MouseButton1Click:Connect(function()
			if _u0 then

				if _u1.MainGame.crouching then
					local v87 = _u2:GetAttribute("Hiding")

					if v87 then

						if isSprinting == true then
							isSprinting = false
							_u3:Pause()
							isSprinting = false
							_u4:SetAttribute("SpeedBoost", 0)
							local v88 = game.TweenService:Create()
							v87 = game.TweenService:Create(game.TweenService, _u5, v88, { ImageTransparency = 1 })
							v87:Play()
						else
							isSprinting = true
							_u4:SetAttribute("SpeedBoost", 4)
							_u3:Play()

							while true do

								if not _u6.TouchEnabled then

									if 0 < _u7 then

										if not isSprinting then
											v87 = math.max(_u7 - 1, 0)
											_u7 = v87
											_u4.WalkSpeed = 21
											local v89 = UDim2.new(1 / _u9 * _u7, 1, 1, 0)
											_u8.Size = v89
											task.wait(_u10 / 100)
										end

									end

								end

							end

							if _u7 == 0 then
								isSprinting = false
								_u4:SetAttribute("SpeedBoost", 0)
								_u11("You're exhausted.")
								v87 = Instance.new("Sound", workspace)
								v87.SoundId = "rbxassetid://8258601891"
								v87.Volume = 0.8
								v87.PlayOnRemove = true
								v87:Destroy()
								_u0 = true
								local v90 = game.TweenService:Create()
								v89 = game.TweenService:Create(game.TweenService, _u5, v90, { ImageTransparency = 0 })
								v89:Play()
								wait(0.3)
								v90 = game.TweenService:Create()
								v89 = game.TweenService:Create(game.TweenService, _u5, v90, { ImageTransparency = 1 })
								v89:Play()

								for v90 = 1, _u9 do
									_u7 = v90
									local v91 = UDim2.new(1 / _u9 * v90, 1, 1, 0)
									_u8.Size = v91
									_u4.WalkSpeed = 12
									task.wait(_u10 / 80)
								end

								_u0 = false
							else
								_u0 = false
								Spawn(function() _u0 = false end)
								_u4:SetAttribute("SpeedBoost", 0)
								v88 = game.TweenService:Create()
								v87 = game.TweenService:Create(game.TweenService, _u5, v88, { ImageTransparency = 1 })
								v87:Play()

								while true do

									if isSprinting then
										isSprinting = false
										_u4.WalkSpeed = 12
										v87 = math.min(_u7 + 1, _u9)
										_u7 = v87
										v89 = UDim2.new(1 / _u9 * _u7, 1, 1, 0)
										_u8.Size = v89
										task.wait(_u10 / 100)
									end

								end

							end

						end

					end

				end

			end
		end)
	end

	v79.InputBegan:Connect(function(a, b)
		if b then

			if a.KeyCode == Enum.KeyCode.Q then

				if _u0 then

					if _u1.MainGame.crouching then
						isSprinting = true
						_u2:SetAttribute("SpeedBoost", 4)
						_u3:Play()

						while true do
							local v92 = _u4:IsKeyDown(Enum.KeyCode.Q)

							if not v92 then

								if 0 < _u5 then
									v92 = math.max(_u5 - 1, 0)
									_u5 = v92
									_u2.WalkSpeed = 21
									local v93 = UDim2.new(1 / _u7 * _u5, 1, 1, 0)
									_u6.Size = v93
									task.wait(_u8 / 100)
								end

							end

						end

						_u3:Pause()
						isSprinting = false
						_u2:SetAttribute("SpeedBoost", 0)
						local v94 = game.TweenService:Create()
						v92 = game.TweenService:Create(game.TweenService, _u9, v94, { ImageTransparency = 1 })
						v92:Play()
						_u2.WalkSpeed = 12

						if _u5 == 0 then
							_u2:SetAttribute("SpeedBoost", 0)
							_u10("You're exhausted.")
							v92 = Instance.new("Sound", workspace)
							v92.SoundId = "rbxassetid://8258601891"
							v92.Volume = 0.8
							v92.PlayOnRemove = true
							v92:Destroy()
							_u0 = true
							local v95 = game.TweenService:Create()
							v93 = game.TweenService:Create(game.TweenService, _u9, v95, { ImageTransparency = 0 })
							v93:Play()
							wait(0.3)
							v95 = game.TweenService:Create()
							v93 = game.TweenService:Create(game.TweenService, _u9, v95, { ImageTransparency = 1 })
							v93:Play()

							for v95 = 1, _u7 do
								_u5 = v95
								local v96 = UDim2.new(1 / _u7 * v95, 1, 1, 0)
								_u6.Size = v96
								_u2.WalkSpeed = 12
								task.wait(_u8 / 50)
							end

							_u0 = false
						else
							_u0 = false
							Spawn(function() _u0 = false end)
							v94 = game.TweenService:Create()
							v92 = game.TweenService:Create(game.TweenService, _u9, v94, { ImageTransparency = 1 })
							v92:Play()

							while true do
								v92 = _u4:IsKeyDown(Enum.KeyCode.Q)

								if v92 then
									v92 = math.min(_u5 + 1, _u7)
									_u5 = v92
									v93 = UDim2.new(1 / _u7 * _u5, 1, 1, 0)
									_u6.Size = v93
									_u2.WalkSpeed = 12
									task.wait(_u8 / 50)
								end

							end

						end

					end

				end

			end

		end
	end)
	v81:SetAttribute("SpeedBoost", 0)
	v81.WalkSpeed = 12
	v80.ChildAdded:Connect(function(a)
		if a.Name == "Vitamins" then
			local v97 = _u0:FindFirstChild("Vitamins")
			local v98 = v97.Activated:Connect(function()
				if not _u0 then
					do return false end
				end

				_u0 = true
				_u1.Humanoid.Health = _u1.Humanoid.Health + 30
				_u2 = 100
				task.delay(10, function() _u0 = false end)
			end)
			_u1 = v98
			v97.Unequipped:Connect(function()
				_u0:Disconnect()
				print("test")
			end)
		end
	end)

	function DEATHMESSAGE(a, b)
		spawn(function()
			for v99 = 1, 50 do
				wait()
				local v100 = game:GetService("ReplicatedStorage")
				(((v100.GameStats["Player_" .. game.Players.LocalPlayer.Name]).Total).DeathCause).Value = _u0
				local v101 = game:GetService("ReplicatedStorage")
				firesignal(v101.RemotesFolder.DeathHint.OnClientEvent, _u1, "Blue")
			end
		end)
	end

	if 1 < game.ReplicatedStorage.GameData.LatestRoom.Value then
		(((game.ReplicatedStorage.GameStats["Player_" .. game.Players.LocalPlayer.Name]).Total).DeathCause).Value = "Error"
		firesignal(game.ReplicatedStorage.RemotesFolder.DeathHint.OnClientEvent, { "You need to execute the script at door 0!", "Remember this!" }, "Blue")
		v84 = game.Players.LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid")
		v84:TakeDamage(100)
		do return end
	end

	v84 = game:GetService("ReplicatedStorage")
	v84.GameData.LatestRoom.Changed:Connect(function(a)
		local v102 = game:GetService("Workspace")
		v102 = v102.CurrentRooms[a]:FindFirstChild("PathfindNodes")

		if not v102 then
			v102 = game:GetService("Workspace")
			v102 = v102.CurrentRooms[a].PathfindNodes:Clone()
			L = v102
			local v103 = game:GetService("Workspace")
			L.Parent = v103.CurrentRooms[a]
			v102 = game:GetService("Workspace")
			v102 = v102.CurrentRooms[a].PathfindNodes:Clone()
			L = v102
			v103 = game:GetService("Workspace")
			L.Parent = v103.CurrentRooms[a]
			L.Name = "Nodes"
		end
	end)
	delay(0, function()
		local v104 = game:GetService("Players")
		v104.LocalPlayer.PlayerGui.MainUI.AchievementsHolder.ChildAdded:Connect(function(a)
			if a.Name == "LiveAchievement" then

				if BadgeId then
					local v105 = getgenv()

					if not v105.BadgeId then
					else
						local v105, v107 = pcall(function()
							local v106 = game:GetService("BadgeService")
							v106 = v106:GetBadgeInfoAsync(BadgeId)
							return v106.IconImageId
						end)

						if not v105 then
							print(v107)
							local v108 = tostring(v107)
							a.Frame.ImageLabel.Image = "rbxassetid://" .. v108
						end

					end

				end

			end
		end)
	end)
	v84 = Instance.new("BoolValue", workspace)
	v84.Name = "hardcoreInit"
	v86 = game:GetService("ReplicatedStorage")
	v86 = v86.GameData.LatestRoom:GetPropertyChangedSignal("Value")
	v86 = v86:Wait()
	delay(0, function()
		_u0("Hardcore Initiated")
		task.wait(2)
		_u0("Made by noonie#0001 (Scripter) and Ping#1841 (Music composer and Modeler)")
		task.wait(4)
		_u0("Fixed version by dripocapy, (Unofficial)")
		wait(2)
		local v110 = math.random(1, #v109)
		_u0(v109[v110])
	end)
	delay(0, function()
		local v112 = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Functions.lua"))
		v112 = v112()
		workspace.DescendantAdded:Connect(function(a)
			if a.Parent ~= nil then

				if a ~= nil then
					local v113 = a:IsA("Sound")

					if not v113 then

						if a.Name == "SeekMusic" then

							if a.Parent.Name == "SeekMovingNewClone" then
								a.Volume = 2.2
								a.SoundId = _u0
							end

						end

						if a.Parent.Name == "FigureSetup" then

							if a.Name == "Ambience" then
								a.SoundId = _u1
							end

							if a.Name == "AmbienceEnd" then
								a.SoundId = _u2
							end

							if a.Name == "AmbienceStart" then
								a.SoundId = _u3
							end

						end

					end

				end

			end
		end)
	end)
	game.ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function()
		wait(3.5)
		local v114 = workspace:FindFirstChild("SeekMovingNewClone")

		if v114 then
			do return end
		end

		v114 = workspace:FindFirstChild("SeekMovingNewClone")
		local v115 = v114:FindFirstChild("SeekRig")
		local v116 = game:GetObjects("rbxassetid://11664451634")
		v116[1].Name = "seek2"
		local v118, v117, v119 = pairs(v116[1].Figure:GetChildren())

		while true do
			local v121 = v120:IsA("Sound")

			if not v121 then
				v120:Stop()
			end

			for v122, v120 in v118, v117, v119 do
			end

			v115.Head.Eye:Destroy()
			v115.Head.Black:Destroy()
			v116[1].Parent = workspace
			v118 = v116[1]:FindFirstChild("SeekRig")
			v117 = v118:FindFirstChild("Root")
			v117.Anchored = true
			spawn(function()
				while true do
					local v123 = ((game["Run Service"]).Heartbeat):Wait()

					if not v123 then

						if not _u0 then
							v123 = _u1:FindFirstChild("Root")

							if not v123 then
								v123 = _u2:FindFirstChild("Root")
								local v124 = _u1:FindFirstChild("Root")
								v123.CFrame = v124.CFrame
							end

							local v123, v124, v125 = pairs(_u0.Figure:GetChildren())

							while true do
								_u0.Figure.Footsteps:Stop()
								_u0.Figure.FootstepsFar:Stop()

								for v126, v127 in v123, v124, v125 do
								end

								local v123, v124, v125 = pairs(_u1:GetChildren())

								while true do
									local v128 = v127:IsA("BasePart")

									if not v128 then
										v127.Transparency = 1
									end

									for v126, v127 in v123, v124, v125 do
									end

								end

							end

						end
			end)
			v117 = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game)

			while true do
				task.wait()

				if not v117.chase then
				end

				spawn(function()
					wait(7)
					_u0.Figure.FootstepsFar:Play()
					_u0.Figure.Footsteps:Play()
					_u0.Figure.Splashing:Play()
					(_u0.Figure["Splashing Far"]):Play()
				end)
				v119 = v118.AnimationController:LoadAnimation(v118.AnimRaise)
				v119:Play()
				v119.Stopped:Wait()
				v122 = v118.AnimationController:LoadAnimation(v118.AnimRun)
				v122:Play()
	end)
	local v129 = game:GetService("ReplicatedStorage")
	v129.GameData.LatestRoom.Changed:Connect(function()
		local v130 = game:GetService("ReplicatedStorage")
		v130 = workspace.CurrentRooms[v130.GameData.LatestRoom.Value]:FindFirstChild("Assets")

		if not v130 then
			local v131 = workspace.CurrentRooms[v130.GameData.LatestRoom.Value]:FindFirstChild("Assets")
			local v131, v132 = v131:GetChildren()

			while true do
				local v134 = v133.Name:find("Painting")

				if not v134 then
					table.insert(v130, v133)
				end

				for v135, v133 in next, v131, v132 do
				end

				if 0 < #v130 then

					if not (v130[#v130]) then
						_u0 = _u0 + 1
					else
					end

					if not v130[1] then
						v131 = v130[1]:FindFirstChild("Canvas")

						if not v131 then
							v132 = math.random(1, #_u1)
							v132 = v130[1]:FindFirstChild("InteractPrompt")

							if not v132 then
								v132 = v130[1]:FindFirstChild("InteractPrompt")
								v132 = v132:Clone()
								v132.Name = "fakeInteract"
								v132.Parent = v130[1]
								v135 = v130[1]:FindFirstChild("InteractPrompt")
								v135:Destroy()
								v135 = v132.Triggered:Connect(function()
									_u0(string.gsub('This painting is titled "NAMEOFTHING"', "NAMEOFTHING", _u1[2]))
								end)
							end

							v132 = v130[1]:FindFirstChild("Canvas")
							v132 = v132:FindFirstChildOfClass("SurfaceGui")
							v132 = v132:FindFirstChildOfClass("ImageLabel")
							v132.Image = _u1[v132][1]
						end

					end

				end

			end
	end)
	spawn(function()
		local v137 = getgenv()
		v137.death = false
		function()
			while true do
				wait(385)
				local v138 = workspace:FindFirstChild("SeekMovingNewClone")

				if v138 then
					v138 = workspace.CurrentRooms:FindFirstChild("50")

					if not v138 then
					else
						_u0()
						do return end
					end

				end

				v138 = loadstring(game:HttpGet("https://raw.githubusercontent.com/DripCapybara/Test/main/Doors/Backup/Source.lua"))
				v138 = v138()
				local v139 = v138.createEntity({
					Model = "12262883448",
					Speed = 25,
					DelayTime = 0,
					HeightOffset = 0,
					CanKill = true,
					BreakLights = true,
					FlickerLights = v140,
					Cycles = v140,
					CamShake = v140,
					Jumpscare = v140,
					CustomDialog = v140,
				})
				local v144 = _u1:Clone()
				v144.Parent = workspace
				v144.Volume = 0
				local v140 = require(game.ReplicatedStorage.CameraShaker)
				local v141 = v140.new({ Min = 1, Max = 1, false }, function(a) _u0.CFrame = _u0.CFrame * a end)
				v141:Start()
				v139.Debug.OnEntitySpawned = function(a)
					_u0:Play()
					local v145 = game.TweenService:Create()
					local v146 = game.TweenService:Create(game.TweenService, _u0, v145, { Volume = 0.7 })
					v146:Play()
					_u1:ShakeSustain(_u2.Presets.Earthquake)
				end
				v139.Debug.OnEntityDespawned = function(a)
					_u0:StopSustained(5)
					local v147 = game.TweenService:Create()
					local v148 = game.TweenService:Create(game.TweenService, _u1, v147, { Volume = 0, Pitch = 0 })
					v148:Play()
					v148 = getgenv()

					if v148.death == false then
						v148 = getgenv()
						v148.Title = "Last Chance To Look Away"
						v148 = getgenv()
						v148.Description = "Why are you running?"
						v148 = getgenv()
						v148.Reason = "Survive the rare Entity called Dear God"
						v148 = getgenv()
						v148.BadgeId = 2129311966
						v148 = getgenv()
						v148.Category = 10
						v148 = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.RemoteListener.Modules.AchievementUnlock)
						local v149 = debug.getupvalue(v148, 1)
						local v150 = game:GetService("ReplicatedStorage")
						local v151, v147, v150 = pairs(require(v150.Achievements))

						while true do
							local v152 = getgenv()
							"ReplicatedStorage".Title = v152.Title
							v152 = getgenv()
							"ReplicatedStorage".Desc = v152.Description
							v152 = getgenv()
							"ReplicatedStorage".Reason = v152.Reason
							v152 = getgenv()
							"ReplicatedStorage".BadgeId = v152.BadgeId
							v152 = getgenv()
							"ReplicatedStorage".Category = v152.Category

							for v153, v154 in v151, v147, v150 do
							end

							v148(nil, "Join")
						end
				end
				v139.Debug.OnEntityStartMoving = function(a) end
				v139.Debug.OnEntityFinishedRebound = function(a) end
				v139.Debug.OnDeath = function()
					local v155 = getgenv()
					v155.death = true
				end
				v138.runEntity(v139)
			end
		end()
	end)

	local function v129()
		task.spawn(function()
			local v157 = loadstring(game:HttpGet("https://raw.githubusercontent.com/DripCapybara/Test/main/Doors/Backup/Source.lua"))
			v157 = v157()
			local v156 = v157.createEntity({
				Model = "12263106166",
				Speed = 350,
				DelayTime = 3,
				HeightOffset = 0.5,
				CanKill = false,
				FlickerLights = v158,
				Cycles = v158,
				CamShake = v158,
				Jumpscare = v158,
				CustomDialog = v158,
			})
			v156.Debug.OnEntityDespawned = function(a)
				_u0 = false
				local v212 = Instance.new("Sound")
				v212.Volume = 1
				v212.Pitch = 0.1
				v212.SoundId = "rbxassetid://7757472223"
				v212.Parent = workspace
				v212.Volume = 10
				v212:Play()
				_u1 = v212
				game.Debris:AddItem(v212, 25)
				spawn(function()
					while true do

						if not _u0.Playing then
							wait(0.5)
							local v213 = game.Players.LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid")

							if v213.Health == 0 then
							end

							_u0:Destroy()
						end

					end
				end)
				local v214 = Instance.new("ColorCorrectionEffect", game.Lighting)
				game.Debris:AddItem(v214, 24)
				v214.Name = "Despawn"
				local v215 = Color3.fromRGB(255, 0, 4)
				v214.TintColor = v215
				v214.Saturation = -0.7
				v214.Contrast = 0.2
				local v216 = game.TweenService:Create()
				local v217 = Color3.fromRGB(255, 255, 255)
				v215 = game.TweenService:Create(game.TweenService, v214, v216, { TintColor = v217, Saturation = 0, Contrast = 0 })
				v215:Play()
				game.Debris:AddItem(v214, 40)
				v216 = game.TweenService:Create()
				v215 = game.TweenService:Create(game.TweenService, v212, v216, { Volume = 0 })
				v215:Play()
				v215 = require(game.ReplicatedStorage.CameraShaker)
				local v218 = v215.new(Enum.RenderPriority.Camera.Value, function(a) _u0.CFrame = _u0.CFrame * a end)
				v218:Start()
				v218:ShakeOnce(5, 45, 0.1, 20, 2, 20)
				v216 = getgenv()

				if v216.death == true then
					v216 = getgenv()
					v216.Title = "A nostalgic fright..."
					v216 = getgenv()
					v216.Description = "Might Come back..."
					v216 = getgenv()
					v216.Reason = "Encounter and survive the rare Entity called A-60"
					v216 = getgenv()
					v216.BadgeId = 2129311962
					v216 = getgenv()
					v216.Category = 10
					v216 = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.RemoteListener.Modules.AchievementUnlock)
					local v219 = debug.getupvalue(v216, 1)
					local v220 = game:GetService("ReplicatedStorage")
					local v217, v221, v220 = pairs(require(v220.Achievements))

					while true do
						local v222 = getgenv()
						"ReplicatedStorage".Title = v222.Title
						v222 = getgenv()
						"ReplicatedStorage".Desc = v222.Description
						v222 = getgenv()
						"ReplicatedStorage".Reason = v222.Reason
						v222 = getgenv()
						"ReplicatedStorage".BadgeId = v222.BadgeId
						v222 = getgenv()
						"ReplicatedStorage".Category = v222.Category

						for v223, v224 in v217, v221, v220 do
						end

						v216(nil, "Join")
					end
			end
			v156.Debug.OnEntityStartMoving = function(a) end
			v157.runEntity({
				Image1 = "rbxassetid://11394048190",
				Image2 = "rbxassetid://11395251069",
				Shake = true,
				Sound1 = v161,
				Sound2 = v161,
				Flashing = v161,
				Tease = v161,
			})
		end)
	end

	spawn(function()
		function()
			local v225 = getgenv()
			v225.death = false

			while true do
				v225 = wait(680)

				if not v225 then
					v225 = workspace:FindFirstChild("SeekMovingNewClone")

					if not v225 then
						_u0()
						do return end
					end

					v225 = loadstring(game:HttpGet("https://raw.githubusercontent.com/DripCapybara/Test/main/Doors/Backup/Source.lua"))
					v225 = v225()
					local v226 = v225.createEntity({
						Model = "12263106166",
						Speed = 350,
						DelayTime = 3,
						HeightOffset = 0.5,
						CanKill = false,
						FlickerLights = v227,
						Cycles = v227,
						CamShake = v227,
						Jumpscare = v227,
						CustomDialog = v227,
					})
					v226.Debug.OnEntityDespawned = function(a)
						_u0 = false
						local v281 = Instance.new("Sound")
						v281.Volume = 1
						v281.Pitch = 0.1
						v281.SoundId = "rbxassetid://7757472223"
						v281.Parent = workspace
						v281.Volume = 10
						v281:Play()
						_u1 = v281
						game.Debris:AddItem(v281, 25)
						spawn(function()
							while true do

								if not _u0.Playing then
									wait(0.5)
									local v282 = game.Players.LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid")

									if v282.Health == 0 then
									end

									_u0:Destroy()
								end

							end
						end)
						local v283 = Instance.new("ColorCorrectionEffect", game.Lighting)
						game.Debris:AddItem(v283, 24)
						v283.Name = "Despawn"
						local v284 = Color3.fromRGB(255, 0, 4)
						v283.TintColor = v284
						v283.Saturation = -0.7
						v283.Contrast = 0.2
						local v285 = game.TweenService:Create()
						local v286 = Color3.fromRGB(255, 255, 255)
						v284 = game.TweenService:Create(game.TweenService, v283, v285, { TintColor = v286, Saturation = 0, Contrast = 0 })
						v284:Play()
						game.Debris:AddItem(v283, 40)
						v285 = game.TweenService:Create()
						v284 = game.TweenService:Create(game.TweenService, v281, v285, { Volume = 0 })
						v284:Play()
						v284 = require(game.ReplicatedStorage.CameraShaker)
						local v287 = v284.new(Enum.RenderPriority.Camera.Value, function(a) _u0.CFrame = _u0.CFrame * a end)
						v287:Start()
						v287:ShakeOnce(5, 45, 0.1, 20, 2, 20)
						v285 = getgenv()

						if v285.death == true then
							v285 = getgenv()
							v285.Title = "A nostalgic fright..."
							v285 = getgenv()
							v285.Description = "Might Come back..."
							v285 = getgenv()
							v285.Reason = "Encounter and survive the rare Entity called A-60"
							v285 = getgenv()
							v285.BadgeId = 2129311962
							v285 = getgenv()
							v285.Category = 10
							v285 = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.RemoteListener.Modules.AchievementUnlock)
							local v288 = debug.getupvalue(v285, 1)
							local v289 = game:GetService("ReplicatedStorage")
							local v286, v290, v289 = pairs(require(v289.Achievements))

							while true do
								local v291 = getgenv()
								"ReplicatedStorage".Title = v291.Title
								v291 = getgenv()
								"ReplicatedStorage".Desc = v291.Description
								v291 = getgenv()
								"ReplicatedStorage".Reason = v291.Reason
								v291 = getgenv()
								"ReplicatedStorage".BadgeId = v291.BadgeId
								v291 = getgenv()
								"ReplicatedStorage".Category = v291.Category

								for v292, v293 in v286, v290, v289 do
								end

								v285(nil, "Join")
							end
					end
					v226.Debug.OnEntityStartMoving = function(a) end
					v225.runEntity({
						Image1 = "rbxassetid://11394048190",
						Image2 = "rbxassetid://11395251069",
						Shake = true,
						Sound1 = v230,
						Sound2 = v230,
						Flashing = v230,
						Tease = v230,
					})
				end

			end
		end()
	end)
	spawn(function()
		while true do
			local v294 = wait(264)

			if not v294 then
				function()
					local v295 = workspace:FindFirstChild("SeekMovingNewClone")

					if v295 then
						v295 = workspace.CurrentRooms:FindFirstChild("50")

						if not v295 then
						else
							_u0()
							do return end
						end

					end

					v295 = game:GetService("ReplicatedStorage")
					v295 = v295.GameData.LatestRoom:GetPropertyChangedSignal("Value")
					v295:Wait()
					local v296 = game:GetService("ReplicatedStorage")
					local v297 = require(game.ReplicatedStorage.ClientModules.Module_Events)
					local v298 = require(game.ReplicatedStorage.CameraShaker)
					local v299 = v298.new(Enum.RenderPriority.Camera.Value, function(a) _u0.CFrame = _u0.CFrame * a end)
					v299:Start()

					function GetTime(a, b)
						return a / b
					end

					local function v300(a, b)
						local v301 = isfile(b .. ".txt")

						if v301 then
							writefile(b .. ".txt")
						end

						if getcustomasset then
						end

						v301 = game:GetObjects(game)
						v301[1].Name = b
						return v301[1]
					end

					function GetLastRoom()
						return game.Workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value + 1]
					end

					local function v303()
						local v304 = Vector3.new(0, 0.6, 0)
						local v305 = _u0:Clone()
						v305.Parent = workspace
						v305.Rebound.CanCollide = false
						task.wait(4)
						local v306 = workspace:FindFirstChild("SeekMovingNewClone")

						if v306 then
							v306 = workspace.CurrentRooms:FindFirstChild("50")

							if not v306 then
							else
								_u1()
								do return end
							end

						end

						local v307 = _u2:Clone()
						v307.Parent = v305.Rebound
						v307:Play()
						v307.Volume = 9
						local v308 = GetLastRoom()
						v305.Rebound.CFrame = v308.RoomExit.CFrame
						wait(math.random(1, 1))

						local function v308(a, b)
							if _u0 == true then
								do return end
							end

							local v310 = workspace:FindFirstChild("SeekMovingNewClone")

							if v310 then
								v310 = workspace.CurrentRooms:FindFirstChild("50")

								if not v310 then
								else
									do return end
								end

							end

							local v311 = Ray.new(_u1.Position, ((a.HumanoidRootPart.Position - _u1.Position).unit) * b)
							local v312, v313 = workspace:FindPartOnRay(v311, _u1)

							if not v312 then
								local v314 = v312:IsDescendantOf(a)

								if not v314 then
									_u0 = true
									do return true end
								end

								do return false end
							end
						end

						spawn(function()
							while true do

								if _u0 ~= nil then
									wait(0.5)

									if game.Players.LocalPlayer.Character ~= nil then
										local v315 = game.Players.LocalPlayer.Character:GetAttribute("Hiding")

										if v315 then
											v315 = _u1(game.Players.LocalPlayer.Character, 50)

											if not v315 then
												v315 = workspace:FindFirstChild("SeekMovingNewClone")

												if v315 then
													v315 = workspace.CurrentRooms:FindFirstChild("50")

													if not v315 then
													else
														do return end
													end

												end

												_u2:Stop()
												v315 = Instance.new("ScreenGui")
												local v316 = Instance.new("ImageLabel")
												local v317 = Instance.new("ImageLabel")
												local v318 = Instance.new("ImageLabel")
												v315.Name = "ReboundJs"
												local v319 = game.Players.LocalPlayer:WaitForChild("PlayerGui")
												v315.Parent = v319
												v316.Name = "Static"
												v316.Parent = v315
												v319 = Color3.fromRGB(0, 63, 139)
												v316.BackgroundColor3 = v319
												v316.BackgroundTransparency = 1
												v319 = Color3.fromRGB(27, 42, 53)
												v316.BorderColor3 = v319
												v316.BorderSizePixel = 0
												v319 = UDim2.new(1, 0, 1, 0)
												v316.Size = v319
												v316.Image = "rbxassetid://236543215"
												v319 = Color3.fromRGB(0, 255, 255)
												v316.ImageColor3 = v319
												v316.ImageTransparency = 1
												v317.Name = "Rebound"
												v317.Parent = v315
												v319 = Color3.fromRGB(0, 63, 139)
												v317.BackgroundColor3 = v319
												v317.BackgroundTransparency = 1
												v317.BorderSizePixel = 0
												v319 = UDim2.new(0.486631036, 0, 0.479363143, 0)
												v317.Position = v319
												v319 = UDim2.new(0.0267379656, 0, 0.0387096703, 0)
												v317.Size = v319
												v317.Image = "rbxassetid://10914800940"
												v318.Name = "JSSIZE"
												v318.Parent = v315
												v319 = Color3.fromRGB(0, 63, 139)
												v318.BackgroundColor3 = v319
												v318.BackgroundTransparency = 1
												v318.BorderSizePixel = 0
												v319 = UDim2.new(-0.586452842, 0, -1.25140607, 0)
												v318.Position = v319
												v319 = UDim2.new(2.12834215, 0, 3.08128953, 0)
												v318.Size = v319
												v318.Visible = false
												v318.Image = "rbxassetid://10914800940"

												local function v319()
													local v320 = Instance.new("LocalScript", _u0)

													while true do
														v320.Parent.Image = "rbxassetid://236543215"
														wait(0.002)
														v320.Parent.Rotation = 0
														wait(0.002)
														v320.Parent.Rotation = 180
														wait(0.002)
														v320.Parent.Image = "rbxassetid://236777652"
														wait(0.002)
														v320.Parent.Rotation = 0
														wait(0.002)
														v320.Parent.Rotation = 180
														wait(0.002)
													end
												end

												local v321 = coroutine.wrap(v319)
												v321()

												local function v321()
													local v322 = Instance.new("LocalScript", _u0)
													local v323 = _u1:Clone()
													v323.Parent = workspace
													v323.Volume = 2
													function()
														local v324 = game.TweenService:Create()
														local v325 = game.TweenService:Create(game.TweenService, _u0, v324, { BackgroundTransparency = 0, ImageTransparency = 0.8 })
														v325:Play()
														v324 = game.TweenService:Create()
														v325 = game.TweenService:Create(game.TweenService, _u1.Rebound, v324, { Size = _u2.Size, Position = _u2.Position })
														v325:Play()
														_u3:Play()
														spawn(function()
															wait(0.3)
															local v326 = _u0.Character:FindFirstChildWhichIsA("Humanoid")
															v326:TakeDamage(100)
															(((_u1.GameStats["Player_" .. _u0.Name]).Total).DeathCause).Value = "Rebound"
															firesignal(game.ReplicatedStorage.RemotesFolder.DeathHint.OnClientEvent, {
																"You died to who you call Rebound...",
																"He makes his presence known and keeps coming back...",
																"Hide when this happens!",
															}, "Blue")
														end)
														wait(0.5)
														v324 = game.TweenService:Create()
														v325 = game.TweenService:Create(game.TweenService, _u0, v324, { BackgroundTransparency = 1, ImageTransparency = 1 })
														v325:Play()
														v324 = game.TweenService:Create()
														v325 = game.TweenService:Create(game.TweenService, _u1.Rebound, v324, { ImageTransparency = 1 })
														v325:Play()
														wait(1)
														_u3:Destroy()
														_u1:Destroy()
													end()
												end

												local v327 = coroutine.wrap(v321)
												v327()
											end

										end

									end

									if game.Players.LocalPlayer.Character ~= nil then
									end

									v315 = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

									if not v315 then
									end

									v316 = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

									if (_u0.Position - v316.Position).magnitude <= _u4 then
									end

									_u5:ShakeOnce(9, 8, 0.1, 2, 1, 6)
								end

							end
						end)

						for v328 = game.ReplicatedStorage.GameData.LatestRoom.Value + 1, 0, -1 do
							local v329 = workspace:FindFirstChild("SeekMovingNewClone")

							if v329 then
								v329 = workspace.CurrentRooms:FindFirstChild("50")

								if not v329 then
								else
									v329 = workspace.CurrentRooms:FindFirstChild(v328)

									if not v329 then
										print("room " .. v328)
										local v330 = workspace.CurrentRooms[v328]:FindFirstChild("Nodes")

										if not v330 then
											v330 = workspace.CurrentRooms[v328]:FindFirstChild("RoomEntrance")
											local v331 = workspace.CurrentRooms[v328]:FindFirstChild("RoomExit")

											if not v331 then
												local v332 = game.TweenService:Create()
												local v333 = game.TweenService:Create(game.TweenService, v305.Rebound, v332, { CFrame = v330.CFrame + v304 })
												v333:Play()
												wait(2)
											end

										end

									end

									print("looping")
								end

							end

						end

						v305.Rebound.Anchored = false
						v305.Rebound.CanCollide = false
					end

					local function v334()
						local v335 = _u0:Clone()
						v335.Parent = workspace
						v335.Volume = 7
						v335:Play()
						local v336 = Instance.new("ColorCorrectionEffect", game.Lighting)
						game.Debris:AddItem(v336, 24)
						v336.Name = "Warn"
						local v337 = Color3.fromRGB(65, 138, 255)
						v336.TintColor = v337
						v336.Saturation = -0.7
						v336.Contrast = 0.2
						local v338 = game.TweenService:Create()
						local v339 = Color3.fromRGB(255, 255, 255)
						v337 = game.TweenService:Create(game.TweenService, v336, v338, { TintColor = v339, Saturation = 0, Contrast = 0 })
						v337:Play()
						_u1:ShakeOnce(10, 3, 0.1, 6, 2, 0.5)
						_u2()

						while true do
							local v340 = wait()

							if not v340 then

								if 3 ~= 0 then
									v340 = workspace:FindFirstChild("SeekMovingNewClone")

									if v340 then
										v340 = workspace.CurrentRooms:FindFirstChild("50")

										if not v340 then
											break
										else
											game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
											wait(2)
											_u2()
										end

									end

								end

							end

						end

						if _u3 == false then
							_u3 = true
							v340 = getgenv()
							v340.Title = "Out Of Many Rebounds"
							v340 = getgenv()
							v340.Description = "Back for more!"
							v340 = getgenv()
							v340.Reason = "Encounter Rebound."
							v340 = getgenv()
							v340.BadgeId = 2129254734
							v340 = getgenv()
							v340.Category = 10
							v340 = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.RemoteListener.Modules.AchievementUnlock)
							local v341 = debug.getupvalue(v340, 1)
							v339 = game:GetService("ReplicatedStorage")
							local v338, v342, v339 = pairs(require(v339.Achievements))

							while true do
								local v343 = getgenv()
								"ReplicatedStorage".Title = v343.Title
								v343 = getgenv()
								"ReplicatedStorage".Desc = v343.Description
								v343 = getgenv()
								"ReplicatedStorage".Reason = v343.Reason
								v343 = getgenv()
								"ReplicatedStorage".BadgeId = v343.BadgeId
								v343 = getgenv()
								"ReplicatedStorage".Category = v343.Category

								for v344, v345 in v338, v342, v339 do
								end

								v340(nil, "Join")
							end
					end

					pcall(v334)
				end()
			end

		end
	end)
	spawn(function()
		function()
			while true do
				local v346 = wait(179)

				if not v346 then
					v346 = game:GetService("ReplicatedStorage")
					v346 = v346.GameData.LatestRoom:GetPropertyChangedSignal("Value")
					v346:Wait()
					v346 = workspace:FindFirstChild("SeekMovingNewClone")

					if v346 then
						v346 = workspace.CurrentRooms:FindFirstChild("50")

						if not v346 then
						else
							do return end
						end

					end

					local v347 = require(game.ReplicatedStorage.ClientModules.Module_Events)
					local v348 = require(game.ReplicatedStorage.CameraShaker)
					local v349 = v348.new(Enum.RenderPriority.Camera.Value, function(a) _u0.CFrame = _u0.CFrame * a end)
					v349:Start()

					function GetTime(a, b)
						return a / b
					end

					local function v350()
						local v351 = Vector3.new(0, 5, 0)
						local v352 = TweenInfo.new(3)
						local v353 = Color3.new(1, 0, 0.133333)
						_u0:Shake(_u1.Presets.Earthquake)
						local v353, v354, v355 = pairs(game.Workspace.CurrentRooms:GetDescendants())

						while true do
							local v357 = v356:IsA("Light")

							if not v357 then
								v357 = game.TweenService:Create(v356, v352, v358)
								v357:Play()

								if v356.Parent.Name == "LightFixture" then
									v357 = game.TweenService:Create(v356.Parent, v352, v358)
									v357:Play()
								end

							end

							for v359, v356 in v353, v354, v355 do
							end

							v353 = _u2:Clone()
							v353.Parent = workspace
							v353.Ripe.Ambush.Volume = 0
							v355 = v353.Ripe.Spawn:Clone()
							v355.Parent = workspace
							v355.TimePosition = 0
							v355:Play()
							v355.Volume = 6

							local function v359(a, b)
								if _u0 == true then
									do return end
								end

								local v360 = workspace:FindFirstChild("SeekMovingNewClone")

								if v360 then
									v360 = workspace.CurrentRooms:FindFirstChild("50")

									if not v360 then
									else
										do return false end
									end

								end

								local v361 = Ray.new(_u1.Position, ((a.HumanoidRootPart.Position - _u1.Position).unit) * b)
								local v362, v363 = workspace:FindPartOnRay(v361, _u1)

								if not v362 then
									local v364 = v362:IsDescendantOf(a)

									if not v364 then
										_u0 = true
										do return true end
									end

									do return false end
								end
							end

							spawn(function()
								while true do

									if _u0 ~= nil then
										wait(0.2)

										if game.Players.LocalPlayer.Character ~= nil then
											local v365 = game.Players.LocalPlayer.Character:GetAttribute("Hiding")

											if v365 then
												v365 = _u1(game.Players.LocalPlayer.Character, 50)

												if not v365 then
													_u2 = true
													v365 = Instance.new("ScreenGui")
													local v366 = Instance.new("ImageLabel")
													v365.Name = "Noise"
													local v367 = game.Players.LocalPlayer:WaitForChild("PlayerGui")
													v365.Parent = v367
													v365.IgnoreGuiInset = true
													v366.Parent = v365
													v366.BackgroundTransparency = 1
													v367 = UDim2.new(1, 0, 1, 0)
													v366.Size = v367
													v366.Image = "rbxassetid://236542974"
													v366.ImageTransparency = 1

													local function v367()
														local v368 = Instance.new("LocalScript", _u0)
														local v369 = workspace.Death.Ripe:Clone()
														v369.Parent = workspace
														v369.Position = workspace.Death.Ripe.Position
														v369.ripe.ParticleEmitter.Texture = "rbxassetid://11816152645"
														local v371, v370, v372 = pairs(v369:GetDescendants())

														while true do
															local v374 = v373:IsA("ParticleEmitter")

															if not v374 then
																spawn(function()
																	_u0.Rate = 9999
																	wait(0.25)
																	_u0.TimeScale = 0
																end)
															else
																v374 = v373:IsA("Sound")

																if not v374 then
																	v373.Volume = 0
																end

															end

															for v375, v373 in v371, v370, v372 do
															end

															workspace.Death.Ripe:Destroy()
															v371 = Instance.new("Sound", workspace)
															v371.SoundId = "rbxassetid://372770465"
															v371.Volume = 10
															v371.Pitch = 0.7
															v370 = _u1:Clone()
															v370.Parent = workspace
															v370.Volume = 3
															v370.Pitch = 1
															v372 = Instance.new("Part", workspace)
															v372.Transparency = 1
															v372.CanCollide = false
															v372.CanTouch = false
															v372.Anchored = true
															v372.Name = "pants pooper"
															v375 = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
															v375.Anchored = true
															v372.CFrame = workspace.Camera.CFrame
															v370:Play()
															workspace.Camera.CameraType = Enum.CameraType.Scriptable
															spawn(function()
																while true do
																	local v376 = ((game["Run Service"]).RenderStepped):Wait()

																	if not v376 then

																		if not _u0 then
																			workspace.Camera.CFrame = _u1.CFrame
																			local v377 = math.random(1, #_u3)
																			_u2.Parent.ImageLabel.Image = "rbxassetid://" .. _u3[v377]
																		end

																	end

																end
															end)
															local v378 = game.TweenService:Create(Enum.EasingStyle.Circular, Enum.EasingDirection.InOut)
															local v379 = CFrame.lookAt(v372.Position, v369.Position)
															v374 = game.TweenService:Create(game.TweenService, v372, v378, { CFrame = v379 })
															v374:Play()
															v374.Completed:Wait()
															wait(1)
															local v380 = game.TweenService:Create()
															local v381 = game.TweenService:Create(game.TweenService, v368.Parent.ImageLabel, v380, { ImageTransparency = 0 })
															v381:Play()
															v371:Play()
															v371.Volume = 0
															v380 = game.TweenService:Create()
															v381 = game.TweenService:Create(game.TweenService, v371, v380, { Volume = 10 })
															v381:Play()
															wait(2)
															v380 = game.TweenService:Create()
															v381 = game.TweenService:Create(game.TweenService, v368.Parent.ImageLabel, v380, { ImageTransparency = 1 })
															v381:Play()
															v380 = game.TweenService:Create()
															v381 = game.TweenService:Create(game.TweenService, v371, v380, { Volume = 0 })
															v381:Play()
															v369.Anchored = false
															v369.CanCollide = false
															v381 = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
															v381.Anchored = false
															v381 = _u2.Character:FindFirstChildWhichIsA("Humanoid")
															v381:TakeDamage(100)
															DeathHint({
																"You died to who you call Ripper...",
																"You can tell his presence by the lights and his scream.",
																"Hide when he does this!",
															}, "Blue")
															v381 = game:GetService("ReplicatedStorage")
															(((v381.GameStats["Player_" .. game.Players.LocalPlayer.Name]).Total).DeathCause).Value = "Ripper"
													end

													local v382 = coroutine.wrap(v367)
													v382()
												end

											end

										end

										if game.Players.LocalPlayer.Character ~= nil then
											v365 = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

											if not v365 then
												v366 = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

												if (_u0.Position - v366.Position).magnitude < _u4 then
													_u5:ShakeOnce(15, 25, 0, 2, 1, 6)
												end

											end

										end

										if not _u2 then
											break
										else
										end

									end

								end
							end)
							game.Debris:AddItem(v355, 10)
							v353.Ripe.Ambush:Stop()
							v353.Ripe.Ambush.SoundId = "rbxassetid://6963538865"
							v353.Ripe.Ambush.Volume = 10
							v353.Ripe.Ambush.RollOffMinDistance = 5
							v353.Ripe.Ambush.PlaybackSpeed = 0.37
							v353.Ripe.Ambush.TimePosition = 0
							v353.Ripe.Ambush.Volume = 10
							wait(8)
							v353.Ripe.Ambush:Play()
							local v383 = game.TweenService:Create()
							v357 = game.TweenService:Create(game.TweenService, v353.Ripe.Ambush, v383, { Volume = 0.8 })
							v357:Play()

							for v384 = 1, 100 do
								local v385 = workspace.CurrentRooms:FindFirstChild(v384)

								if not v385 then
									v385 = workspace.CurrentRooms:FindFirstChild(v384)
									local v386 = v385:FindFirstChild("PathfindNodes")

									if not v386 then
										v386 = v385:FindFirstChild("PathfindNodes")
										local v387 = v386:GetChildren()

										for v388 = 1, #v387 do
											local v389 = v386:FindFirstChild(v388)

											if not v389 then
												v389 = v386:FindFirstChild(v388)
												local v390 = game.TweenService:Create(Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
												local v391 = game.TweenService:Create(game.TweenService, v353.Ripe, v390, { CFrame = v389.CFrame + v351 })
												v391:Play()
												v391.Completed:Wait()
											end

										end

									else
										v389 = game.TweenService:Create(Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
										v387 = game.TweenService:Create(game.TweenService, v353.Ripe, v389, { CFrame = v385.RoomExit.CFrame + v351 })
										v387:Play()
										v387.Completed:Wait()
									end

								end

							end

							local v392 = workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value]:WaitForChild("Door")
							v392.ClientOpen:FireServer()
							v392 = Instance.new("Sound", v353.Ripe)
							v392.Volume = 10
							v392.SoundId = "rbxassetid://1837829565"
							v392:Play()
							_u0:Shake(_u0.Presets.Explosion)
							wait(1)
							v353.Ripe.Anchored = false
							v353.Ripe.CanCollide = false
							game.Debris:AddItem(v353, 5)

							if _u7 == false then
								_u7 = true
								local v393 = getgenv()
								v393.Title = "Torn Apart"
								v393 = getgenv()
								v393.Description = "Dont leave to early.."
								v393 = getgenv()
								v393.Reason = "Encounter Ripper."
								v393 = getgenv()
								v393.BadgeId = 2129409220
								v393 = getgenv()
								v393.Category = 10
								v393 = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.RemoteListener.Modules.AchievementUnlock)
								v383 = debug.getupvalue(v393, 1)
								v386 = game:GetService("ReplicatedStorage")
								local v384, v385, v386 = pairs(require(v386.Achievements))

								while true do
									local v394 = getgenv()
									"ReplicatedStorage".Title = v394.Title
									v394 = getgenv()
									"ReplicatedStorage".Desc = v394.Description
									v394 = getgenv()
									"ReplicatedStorage".Reason = v394.Reason
									v394 = getgenv()
									"ReplicatedStorage".BadgeId = v394.BadgeId
									v394 = getgenv()
									"ReplicatedStorage".Category = v394.Category

									for v395, v387 in v384, v385, v386 do
									end

									spawn(function() _u0(nil, "Join") end)
								end
					end

					task.spawn(v349)
				end

			end
		end()
	end)
	spawn(function()
		while true do
			local v397 = wait(math.random(6, 100))

			if not v397 then
				local v396 = game:GetService("ReplicatedStorage")
				local v398 = require(game.ReplicatedStorage.ClientModules.Module_Events)
				local v399 = require(game.ReplicatedStorage.CameraShaker)
				local v400 = v399.new(Enum.RenderPriority.Camera.Value, function(a) _u0.CFrame = _u0.CFrame * a end)
				v400:Start()

				function GetTime(a, b)
					return a / b
				end

				local function v401(a, b)
					local v402 = isfile(b .. ".txt")

					if v402 then
						writefile(b .. ".txt")
					end

					if getcustomasset then
					end

					v402 = game:GetObjects(game)
					v402[1].Name = b
					return v402[1]
				end

				local v404 = _u0:Clone()
				v404.Parent = workspace
				local v405 = v404:FindFirstChildWhichIsA("BasePart")

				function IsScreen()
					local v407 = select(2)

					if not v407 then
						do return true end
					end
				end

				local v408 = math.random(5, 20)
				local v409 = Vector3.new(0, 0, -v408)
				local v410 = CFrame.new(v409)
				v405.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * v410
				v405.PlaySound:Play()
				spawn(function()
					wait(2)
					local v411 = IsScreen()

					if not v411 then
						_u0 = true
					end
				end)

				while true do
					wait()

					if false ~= true then
						local v412 = IsScreen()

						if v412 then
						end

					end

					if false == true then
						spawn(function()
							while true do

								if not _u0 then
									wait()
									local v413 = _u1.Character:FindFirstChildWhichIsA("Humanoid")

									if not v413 then
									end

									v413 = _u1.Character:FindFirstChildWhichIsA("Humanoid")
									v413.WalkSpeed = 0
								end

							end
						end)
						(v405["HORROR SCREAM 15"]):Play()
						local v414 = game.TweenService:Create(Enum.EasingStyle.Circular, Enum.EasingDirection.In)
						v412 = game.TweenService:Create(game.TweenService, v405, v414, { CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame })
						v412:Play()
						wait(0.4)
						v412 = game.Players.LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid")
						v412:TakeDamage(30)
						v400:Shake(v399.Presets.Explosion)
						DEATHMESSAGE({ "You died to who you call Shocker..", "Dont look at it or it stuns you!" }, "Shocker")
						v414 = game.TweenService:Create(Enum.EasingStyle.Circular, Enum.EasingDirection.In)
						local v415 = Vector3.new(0, -10, 0)
						v412 = game.TweenService:Create(game.TweenService, v405, v414, { CFrame = v405.CFrame + v415 })
						v412:Play()
						v414 = game.TweenService:Create(Enum.EasingStyle.Circular, Enum.EasingDirection.In)
						v412 = game.TweenService:Create(game.TweenService, v405.PlaySound, v414, { Volume = 0 })
						v412:Play()
						wait(1)
						v405:Destroy()
						wait(2)
					end

					if false == false then

						if _u1 == false then
							_u1 = true
							v412 = getgenv()
							v412.Title = "Shocking Experience"
							v412 = getgenv()
							v412.Description = "Look at me."
							v412 = getgenv()
							v412.Reason = "Encounter Shocker."
							v412 = getgenv()
							v412.BadgeId = 2129271052
							v412 = getgenv()
							v412.Category = 10
							v412 = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.RemoteListener.Modules.AchievementUnlock)
							v410 = debug.getupvalue(v412, 1)
							local v416 = game:GetService("ReplicatedStorage")
							local v408, v414, v416 = pairs(require(v416.Achievements))

							while true do
								local v417 = getgenv()
								"ReplicatedStorage".Title = v417.Title
								v417 = getgenv()
								"ReplicatedStorage".Desc = v417.Description
								v417 = getgenv()
								"ReplicatedStorage".Reason = v417.Reason
								v417 = getgenv()
								"ReplicatedStorage".BadgeId = v417.BadgeId
								v417 = getgenv()
								"ReplicatedStorage".Category = v417.Category

								for v418, v415 in v408, v414, v416 do
								end

								spawn(function() _u0(nil, "Join") end)
							end

							v414 = game.TweenService:Create(Enum.EasingStyle.Circular, Enum.EasingDirection.In)
							v415 = Vector3.new(0, -20, 0)
							v412 = game.TweenService:Create(game.TweenService, v405, v414, { CFrame = v405.CFrame + v415 })
							v412:Play()
							v414 = game.TweenService:Create(Enum.EasingStyle.Circular, Enum.EasingDirection.In)
							v412 = game.TweenService:Create(game.TweenService, v405.PlaySound, v414, { Volume = 0 })
							v412:Play()
							wait(1)
							v405:Destroy()
						end

					end

				end
	end)

	local function v419()
		wait()
		local v420 = workspace:FindFirstChild("SeekMovingNewClone")

		if v420 then
			v420 = workspace.CurrentRooms:FindFirstChild("50")

			if not v420 then
			else
				_u0()
				do return end
			end

		end

		local v421 = require(game.ReplicatedStorage.ClientModules.Module_Events)
		local v422 = require(game.ReplicatedStorage.CameraShaker)
		local v423 = v422.new(Enum.RenderPriority.Camera.Value, function(a) _u0.CFrame = _u0.CFrame * a end)
		v423:Start()

		function GetTime(a, b)
			return a / b
		end

		local function v424(a)
			spawn(function()
				task.wait(5)
				local v425 = game.TweenService:Create()
				local v426 = game.TweenService:Create(game.TweenService, _u0, v425, { Color = _u0.Color })
				v426:Play()
			end)
		end

		local v427 = Vector3.new(0, 3, 0)
		local v428 = TweenInfo.new(0.5)
		local v429 = Color3.new(0.454902, 0.529412, 1)
		v423:Shake(v422.Presets.Earthquake)
		local v429, v430, v431 = pairs(game.Workspace.CurrentRooms:GetDescendants())

		while true do
			local v433 = v432:IsA("Light")

			if not v433 then
				pcall(v423, v432)
				v433 = game.TweenService:Create(v432, v428, v434)
				v433:Play()

				if v432.Parent.Name == "LightFixture" then
					pcall(v423)
					pcall(function()
						local v436 = _u0.Parent:FindFirstChild("Neon")
						local v437 = game.TweenService:Create(game.TweenService, v436, _u1, _u2)
						v437:Play()
					end)
				end

			end

			for v438, v432 in v429, v430, v431 do
			end

			v429 = _u1:Clone()
			v429.Parent = workspace
			v430 = v429:FindFirstChildWhichIsA("BasePart")
			v430.Rush.Volume = 10
			v430.Rush.RollOffMinDistance = 2
			v430.Rush.RollOffMaxDistance = 150
			v430.Silence:Play()

			local function v431(a, b)
				if _u0 == true then
					do return end
				end

				local v439 = Ray.new(_u1.Position, ((a.HumanoidRootPart.Position - _u1.Position).unit) * b)
				local v440, v441 = workspace:FindPartOnRay(v439, _u1)

				if not v440 then
					local v442 = v440:IsDescendantOf(a)

					if not v442 then
						_u0 = true
						do return true end
					end

					do return false end
				end
			end

			spawn(function()
				wait(3)

				while true do

					if _u0 ~= nil then
						wait(0.2)

						if game.Players.LocalPlayer.Character ~= nil then
							local v443 = game.Players.LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid")
							local v444 = Vector3.new(0, 0, 0)

							if v443.MoveDirection ~= v444 then
								v443 = game.Players.LocalPlayer.Character:GetAttribute("Hiding")

								if v443 then
									v443 = _u1(game.Players.LocalPlayer.Character, 50)

									if not v443 then
									else
										_u0.Rush:Stop()
										DEATHMESSAGE({
											"You died to who you call Cease...",
											"Its tactic is appearing after rush...",
											"It sees through movement and can see anyone in wardrobes.",
										}, "Cease")
										v443 = game.Players.LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid")
										v443:TakeDamage(100)
									end

								end

							end

						end

						if game.Players.LocalPlayer.Character ~= nil then
						end

						v443 = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

						if not v443 then
						end

						v444 = game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

						if (_u0.Position - v444.Position).magnitude < _u2 then
						end

						_u3:ShakeOnce(6, 66, 0, 2, 1, 6)
					end

				end
			end)
			v430.Rush:Play()
			v430.Rush.Pitch = 0.1
			local v435 = game.TweenService:Create()
			v438 = game.TweenService:Create(game.TweenService, v430.Rush, v435, { Volume = 0.8 })
			v438:Play()

			for v445 = 1, game.ReplicatedStorage.GameData.LatestRoom.Value do
				local v446 = workspace.CurrentRooms:FindFirstChild(v445)

				if not v446 then
					print("room " .. v445)
					local v447 = workspace.CurrentRooms[v445]:FindFirstChild("Nodes")

					if not v447 then
						v447 = workspace.CurrentRooms[v445]:FindFirstChild("Nodes")
						local v448 = v447:GetChildren()

						for v449 = 1, #v448 do
							local v450 = v447:FindFirstChild(v449)

							if not v450 then
								local v451 = game.TweenService:Create(99999)
								local v452 = TweenInfo.new(v451, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0)
								local v453 = game.TweenService:Create(game.TweenService, v430, v452, { CFrame = v447[v449].CFrame + v427 })
								v453:Play()
								v453.Completed:Wait()

								if workspace.CurrentRooms[v445].Name == game.ReplicatedStorage.GameData.LatestRoom.Value then
									local v454 = workspace.CurrentRooms[v445]:WaitForChild("Door")
									v454.ClientOpen:FireServer()
								end

							end

						end

					end

				end

			end

			v432 = workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value]:WaitForChild("Door")
			v432.ClientOpen:FireServer()
			v430.Anchored = false
			v430.CanCollide = false
			wait(2)
			v430:Destroy()
	end

	workspace["DescendantRemoving"]:Connect(function(a)
		if a.Name == "RushMoving" then
			_u0 = _u0 + 1

			if _u0 == #_u1 then
				_u0 = 1
			end

			if not _u1[_u0] then

				if _u1[_u0] == true then
					wait(10)
					pcall(_u2)
				end

			end

		end
	end)
	spawn(function()
		local v455 = getgenv()
		v455.death = false
		function()
			while true do
				wait(560)
				local v456 = workspace:FindFirstChild("SeekMovingNewClone")

				if v456 then
					v456 = workspace.CurrentRooms:FindFirstChild("50")

					if not v456 then
					else
						_u0()
						do return end
					end

				end

				v456 = loadstring(game:HttpGet("https://raw.githubusercontent.com/DripCapybara/Test/main/Doors/Backup/Source.lua"))
				v456 = v456()
				local v457 = v456.createEntity({
					Model = "12797525404",
					Speed = 40,
					DelayTime = 0,
					HeightOffset = 0,
					CanKill = true,
					BreakLights = true,
					FlickerLights = v458,
					Cycles = v458,
					CamShake = v458,
					Jumpscare = v458,
					CustomDialog = v458,
				})
				local v462 = require({
					"You died to who you call Silence",
					"Stay as silent as possible when you suspect its coming, so you know when to hide!",
					"Its slow, but hard to hear",
					"so hide!",
				})
				local v463 = v462.new({
					Image1 = "rbxassetid://11394027278",
					Image2 = "rbxassetid://11395249153",
					Shake = true,
					Sound1 = v461,
					Sound2 = v461,
					Flashing = v461,
					Tease = v461,
				}, function(a) _u0.CFrame = _u0.CFrame * a end)
				v457.Debug.OnEntitySpawned = function(a) end
				v457.Debug.OnEntityDespawned = function(a)
					local v464 = getgenv()

					if v464.death == false then
						v464 = getgenv()
						v464.Title = "Eyes Closed Ears open"
						v464 = getgenv()
						v464.Description = "Stay silent or I wont be heard"
						v464 = getgenv()
						v464.Reason = "Encounter Silence"
						v464 = getgenv()
						v464.BadgeId = 2129524598
						v464 = getgenv()
						v464.Category = 10
						v464 = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.RemoteListener.Modules.AchievementUnlock)
						local v465 = debug.getupvalue(v464, 1)
						local v466 = game:GetService("ReplicatedStorage")
						local v468, v467, v466 = pairs(require(v466.Achievements))

						while true do
							local v469 = getgenv()
							"ReplicatedStorage".Title = v469.Title
							v469 = getgenv()
							"ReplicatedStorage".Desc = v469.Description
							v469 = getgenv()
							"ReplicatedStorage".Reason = v469.Reason
							v469 = getgenv()
							"ReplicatedStorage".BadgeId = v469.BadgeId
							v469 = getgenv()
							"ReplicatedStorage".Category = v469.Category

							for v470, v471 in v468, v467, v466 do
							end

							v464(nil, "Join")
						end
				end
				v457.Debug.OnEntityStartMoving = function(a) end
				v457.Debug.OnEntityFinishedRebound = function(a) end
				v457.Debug.OnDeath = function()
					local v472 = getgenv()
					v472.death = true
				end
				v456.runEntity(v457)
			end
		end()
	end)
	spawn(function()
		local function v473()
			while true do
				local v474 = wait(500)

				if not v474 then
					v474 = loadstring(game:HttpGet("https://raw.githubusercontent.com/DripCapybara/Test/main/Doors/Backup/Source.lua"))
					v474 = v474()
					local v475 = v474.createEntity({
						CustomName = "monster2",
						Model = "11914816436",
						Speed = 1500,
						DelayTime = 15,
						HeightOffset = 0.1,
						CanKill = false,
						KillRange = 50,
						BackwardsMovement = true,
						BreakLights = false,
						FlickerLights = v476,
						Cycles = v476,
						CamShake = v476,
						Jumpscare = v476,
						CustomDialog = v476,
					})
					v474.runEntity(v475)
				end

			end

			_u0()
		end
	end)
	spawn(function()
		local v489 = getgenv()
		v489.death = false
		function()
			while true do
				wait(275)
				local v490 = game.ReplicatedStorage.GameData.LatestRoom:GetPropertyChangedSignal("Value")
				v490:Wait()

				function DEATHMESSAGE(a, b)
					spawn(function()
						for v491 = 1, 50 do
							wait()
							local v492 = game:GetService("ReplicatedStorage")
							(((v492.GameStats["Player_" .. game.Players.LocalPlayer.Name]).Total).DeathCause).Value = _u0
							local v493 = game:GetService("ReplicatedStorage")
							local v494 = getconnections(v493.RemotesFolder.DeathHint.OnClientEvent)
							debug.setupvalue(v494[1].Function, 1, _u1, "Blue")
						end
					end)
				end

				v490 = workspace:FindFirstChild("SeekMovingNewClone")

				if v490 then
					v490 = workspace.CurrentRooms:FindFirstChild("50")

					if not v490 then
					else
						_u0()
						do return end
					end

				end

				wait(0.01)

				if game.Players.LocalPlayer.Character then
					local v495 = game.Players.LocalPlayer.CharacterAdded:Wait()
				end

				local v496 = game:GetService("ReplicatedStorage")
				local v498 = require(game.ReplicatedStorage:WaitForChild("CameraShaker"))
				local v497 = v498.new(Enum.RenderPriority.Camera.Value, function(a) _u0.CFrame = _u0.CFrame * a end)
				v497:Start()
				local v500 = Instance.new("Model")
				local v499 = _u1:Clone()
				v499.Parent = workspace
				v500:Destroy()
				local v502, v503, v504 = pairs(v501)

				while true do
					spawn(function() pcall(_u0) end)

					for v505, v506 in v502, v503, v504 do
					end

					v503 = game:GetService("ReplicatedStorage")
					v506 = workspace.CurrentRooms[v503.GameData.LatestRoom.Value].Nodes:GetChildren()
					v505 = math.floor(#v506 / 2)

					if v505 == 0 then

						if workspace.CurrentRooms[v503.GameData.LatestRoom.Value].LightBase then
						else
						end

					end

					local v507 = Vector3.new(0, 11, 0)
					v499.FrostyNew.CFrame = workspace.CurrentRooms[v503.GameData.LatestRoom.Value].Nodes[v505].CFrame + v507
					v506 = Instance.new("ColorCorrectionEffect")
					v507 = game:GetService("Lighting")
					v506.Parent = v507
					v507 = Color3.new(1, 1, 1)
					v506.TintColor = v507
					v506.Enabled = false
					v507 = v497:StartShake(3.6, 55, 5)
					v499.FrostyNew.Attachment.face.Enabled = false
					v499.FrostyNew.Attachment.BlackTrail.Enabled = false
					v499.FrostyNew.Attachment.Heylois.Enabled = false
					v499.FrostyNew.Attachment.smoke.Enabled = true
					v499.FrostyNew.Attachment.BlackTrai3l.Enabled = true
					v499.FrostyNew.Attachment.BlackTrai2l.Enabled = true
					v499.FrostyNew.Part.ParticleEmitter.Enabled = false
					(v499.FrostyNew["Static Effect"]):Play()
					wait(5)
					(v499.FrostyNew["Static Effect"]):Play()
					local v508 = game.TweenService:Create()
					local v509 = game.TweenService:Create(game.TweenService, v499.FrostyNew["Static Effect"], v508, { Pitch = 0 })
					v509:Play()
					v507:StartFadeOut(2.5)
					wait(2)
					v509 = v497:StartShake(v497)
					local v511 = game.TweenService:Create()
					local v512 = Color3.new(0.00784314, 0.188235, 1)
					local v510 = game.TweenService:Create(game.TweenService, v506, v511, { TintColor = v512 })
					v510:Play()
					spawn(function()
						while true do
							local v513 = wait(1)

							if not v513 then

								if not _u0 then
									v513 = _u1:FindFirstChildOfClass("Humanoid")

									if not v513 then
										local v514 = _u1:FindFirstChild("Lighter")

										if not v514 then
											local v515 = v514:FindFirstChild("EffectsHolder")

											if not v515 then
												local v516 = v515.AttachOn:FindFirstChildWhichIsA("ParticleEmitter")

												if v516.Enabled == false then
													v513:TakeDamage(5)
												else
													v513:TakeDamage(5)
												else
													v513:TakeDamage(5)
												end

											end

										end

									end

									if v513.Health < 10 then
									end

									DEATHMESSAGE({
										"You died to who you call Frostbite...",
										"He will spawn in the middle and start freezing the room.",
										"Find something that has heat to keep you warm!",
									}, "FrostBite")
								end

							end

						end
					end)
					v506.Enabled = true
					v499.FrostyNew.Attachment.face.Enabled = true
					v499.FrostyNew.Attachment.BlackTrail.Enabled = true
					v499.FrostyNew.Attachment.Heylois.Enabled = true
					v499.FrostyNew.Attachment.smoke.Enabled = true
					v499.FrostyNew.Attachment.BlackTrai3l.Enabled = true
					v499.FrostyNew.Attachment.BlackTrai2l.Enabled = true
					v499.FrostyNew.Part.ParticleEmitter.Enabled = true
					v499.FrostyNew.Ambience:Play()
					v499.FrostyNew.AmbienceFar:Play()
					local v517 = game:GetService("ReplicatedStorage")
					v517 = v517.GameData.LatestRoom:GetPropertyChangedSignal("Value")
					v517:Wait()
					v509:StartFadeOut(15)
					v507:StartFadeOut(1)
					(v499.FrostyNew["Static Effect"]):Stop()
					v499.FrostyNew.Ambience:Stop()
					v499.FrostyNew.AmbienceFar:Stop()
					v517 = Instance.new("Sound", v499.FrostyNew)
					v508 = Instance.new("FlangeSoundEffect")
					v511 = Instance.new("DistortionSoundEffect")
					local v518 = Instance.new("FlangeSoundEffect")
					FlangeSoundEffect3 = v518
					v517.Name = "ahhhhhh"
					v517.MaxDistance = 500
					v517.Pitch = 0.23999999463558197
					v517.PlaybackSpeed = 0.23999999463558197
					v517.RollOffMode = Enum.RollOffMode.InverseTapered
					v517.SoundId = "rbxassetid://6305809364"
					v508.Parent = v517
					v508.Rate = 0.75
					v508.Depth = 1
					v508.Mix = 0.73000001907348633
					v511.Parent = v517
					v511.Level = 0.98000001907348633
					FlangeSoundEffect3.Parent = v517
					FlangeSoundEffect3.Rate = 0.25
					FlangeSoundEffect3.Depth = 1
					FlangeSoundEffect3.Mix = 1
					v517:Play()
					v499.FrostyNew.Attachment.face.Enabled = false
					v499.FrostyNew.Attachment.BlackTrail.Enabled = false
					v499.FrostyNew.Attachment.Heylois.Enabled = false
					v499.FrostyNew.Attachment.smoke.Enabled = true
					v499.FrostyNew.Attachment.BlackTrai3l.Enabled = true
					v499.FrostyNew.Attachment.BlackTrai2l.Enabled = true
					v499.FrostyNew.Part.ParticleEmitter.Enabled = false
					v517.Ended:Wait()
					v499.FrostyNew.Attachment.BlackTrai3l.Enabled = false
					v499.FrostyNew.Attachment.BlackTrai2l.Enabled = false
					v499.FrostyNew.Attachment.smoke.Enabled = false
					wait(2)
					v499:Destroy()
					local v519 = game.TweenService:Create()
					local v520 = Color3.new(1, 1, 1)
					v518 = game.TweenService:Create(game.TweenService, v506, v519, { TintColor = v520 })
					v518:Play()
				end
		end()
	end)

	function dread()
		local v521 = game.Lighting:FindFirstChild("Ambience_Dread")

		if v521 then
			v521 = Instance.new("ColorCorrectionEffect", game.Lighting)
			v521.Name = "Ambience_Dread"
		end

		local function v521(a)
			local v522, v523 = workspace.CurrentCamera:WorldToViewportPoint(a.Position)

			if not v523 then

				if 0 >= v522.Z then
				end

				local v524 = RaycastParams.new()
				v524.FilterType = Enum.RaycastFilterType.Blacklist
				v524.FilterDescendantsInstances = v525
				local v525 = workspace:Raycast(a.Position, game.Players.LocalPlayer.Character.UpperTorso.Position - a.Position, v524)

				if not false then

					if not v525 then
					end

					if v525.Instance.Parent == game.Players.LocalPlayer.Character then
					else
					end

				end

				return false
		end

		local v526 = require(game.ReplicatedStorage.CameraShaker)
		local v527 = v526.new(Enum.RenderPriority.Camera.Value, function(a) _u0.CFrame = _u0.CFrame * a end)
		v527:Start()
		v527:ShakeOnce(2, 10, 1, 1)
		local v528 = _u0:Clone()
		v528.Parent = workspace
		local v529 = game:GetService("ReplicatedStorage")
		local v530 = workspace.CurrentRooms[v529.GameData.LatestRoom.Value]:FindFirstChild("Nodes")

		if not v530 then
			local v531 = workspace.CurrentRooms[v529.GameData.LatestRoom.Value].Nodes:GetChildren()
			v530 = math.floor(#v531 / 2)
		end

		if v530 == 0 then

			if workspace.CurrentRooms[v529.GameData.LatestRoom.Value][workspace.CurrentRooms[v529.GameData.LatestRoom.Value].Name] then
			else
			end

		end

		v531 = Vector3.new(0, 6, 0)
		v528.RushNew.CFrame = workspace.CurrentRooms[v529.GameData.LatestRoom.Value].Nodes[v530].CFrame + v531
		game.Lighting.Ambience_Dread.Enabled = true
		game.Lighting.Ambience_Dread.Brightness = 0
		game.Lighting.Ambience_Dread.Contrast = 0
		game.Lighting.Ambience_Dread.Saturation = 0
		v530 = game:GetService("TweenService")
		local v532 = v530:Create()
		v530 = v530:Create(v530, game.Lighting.Ambience_Dread, v532, { Brightness = 0.1, Contrast = 0.2, Saturation = -0.7 })
		v530:Play()
		v530 = coroutine.wrap(function()
			while true do
				local v533 = _u0(_u1)

				if not v533 then
					wait(1.5)
					game.Lighting.Ambience_Dread.Enabled = false
					v533 = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game)
					v533.stopcam = true
					workspace.CurrentCamera.CameraType = Enum.CameraType.Scriptable
					local v534 = game:GetService("TweenService")
					local v535 = v534:Create(Enum.EasingStyle.Sine, Enum.EasingDirection.In)
					local v536 = CFrame.lookAt(workspace.CurrentCamera.CFrame.p, _u1.Position)
					v534 = v534:Create(v534, workspace.CurrentCamera, v535, { CFrame = v536 })
					v534:Play()
					wait(0.15)
					local v537 = _u2:Clone()
					c = v537
					c:Play()
					v534:Pause()
					local v537, v538, v535 = pairs(workspace:GetDescendants())

					while true do

						if v536.ClassName == "ParticleEmitter" then
							v536.TimeScale = 0
						end

						for v539, v536 in v537, v538, v535 do
						end

						wait(2)
						game.Lighting.MainColorCorrection.Brightness = -1
						game.Lighting.MainColorCorrection.Contrast = -4
						game.Lighting.MainColorCorrection.Saturation = -1
						local v537, v538, v535 = pairs(_u1:GetDescendants())

						while true do

							if v536.Name == "PointLight" then
								v536:Destroy()
							end

							for v539, v536 in v537, v538, v535 do
							end

							_u3:ShakeOnce(10, 100, 0.1, 1.0435464695476984e+101)
							wait(1)
							v537 = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game)
							v537.stopcam = false
							v537.freemouse = false
							wait(0.4)
							v538 = loadstring(game:HttpGet("https://raw.githubusercontent.com/XAtomMaster339871/dkrsoilcfrkjghfhgrthngnrtuyghrtuhngur/main/erfz", true))
							v538()
							firesignal(game.ReplicatedStorage.RemotesFolder.DeathHint.OnClientEvent, {
								"You died to X-60...",
								"Its presence is summoned when the clock hits 12...",
								"Do not observe it! You may lose your sanity!",
							}, "Blue")
							break
						else
							task.wait(0.5)
						end

					end
		end)
		v530()
		v530 = coroutine.wrap(function()
			local v540 = game:GetService("ReplicatedStorage")
			v540.GameData.LatestRoom.Changed:Wait()
			task.wait()
			v540 = game:GetService("ReplicatedStorage")
			v540.GameData.LatestRoom.Changed:Wait()
			task.wait()
			v540 = game:GetService("ReplicatedStorage")
			v540.GameData.LatestRoom.Changed:Wait()
			_u0:Destroy()
			game.Lighting.Ambience_Dread.Enabled = false
		end)
		v530()
	end

	function a90()
		local v541 = require(game.ReplicatedStorage.CameraShaker)
		local v542 = v541.new(Enum.RenderPriority.Camera.Value, function(a) _u0.CFrame = _u0.CFrame * a end)
		v542:Start()
		local v543 = game:GetService("TweenService")
		local v544 = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game)
		game.SoundService.Main.Volume = 0
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Face.Image = "http://www.roblox.com/asset/?id=12635832722"
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.FaceAngry.Image = "http://www.roblox.com/asset/?id=12635955412"
		game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.RemoteListener.Modules.A90.Spawn.SoundGroup = nil
		game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.RemoteListener.Modules.A90.Hit.SoundGroup = nil
		game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.RemoteListener.Modules.A90.Spawn:Play()
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.BackgroundTransparency = 1
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Face.Visible = true
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.FaceAngry.Visible = false
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Static.Visible = true
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Static2.Visible = true
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Static.ImageTransparency = 1
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Static2.ImageTransparency = 1
		local v545 = Color3.new(0, 0, 0)
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Face.ImageColor3 = v545
		v545 = Random.new()
		v545 = v545:NextNumber(-5, 5)
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Face.Rotation = v545
		local v546 = Random.new()
		v546 = v546:NextNumber(10, 90)
		local v547 = Random.new()
		v547 = v547:NextNumber(10, 90)
		v545 = UDim2.new(v546 / 100, 0, v547 / 100, 0)
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Face.Position = v545
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Visible = true
		task.wait(0.03)
		v545 = Color3.new(1, 1, 1)
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Face.ImageColor3 = v545
		task.wait(0.28)
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.BackgroundTransparency = 0
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Face.Rotation = 0
		v545 = UDim2.new(0.5, 0, 0.49, 0)
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Face.Position = v545
		task.wait(0.03)
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.StopIcon.Visible = true
		local v548 = Color3.new(0, 0, 0)
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.BackgroundColor3 = v548
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.BackgroundTransparency = 1
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Static.ImageTransparency = 0.8
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Static2.ImageTransparency = 0.8
		task.delay(0.2, function()
			_u0.StopIcon.Visible = false

			while true do

				if not _u1 then
					local v549 = math.random(0, 1)
					_u2 = _u2 + 15
					task.wait(0.03)
					local v550 = math.random(0, 100)
					local v551 = math.random(0, 100)
					local v552 = UDim2.new(v550 / 100, 0, v551 / 100, 0)
					_u0.Static.Position = v552
					v552 = math.random(0, 1)
					_u0.Static.Rotation = v552 * 180
					v550 = math.random(0, 100)
					v551 = math.random(0, 100)
					v552 = UDim2.new(v550 / 100, 0, v551 / 100, 0)
					_u0.Static2.Position = v552
					v552 = math.random(0, 1)
					_u0.Static2.Rotation = v552 * 180
					v552 = UDim2.new(0.5)
					_u0.Face.Position = v552
					v550 = Random.new()
					v550 = v550:NextNumber(-(100 + _u2 * 0.5), 100 + _u2 * 0.5)
					v551 = Random.new()
					v551 = v551:NextNumber(-(100 + _u2 * 0.5), 100 + _u2 * 0.5)
					v552 = UDim2.new(0.5 + v550 / 50000)
					_u0.FaceAngry.Position = v552
					v552 = Random.new()
					v552 = v552:NextNumber(-1, 1)
					_u0.FaceAngry.Rotation = v552 * (_u2 * 0.0015)
					v552 = Color3.new(1, v549, v549)
					_u0.FaceAngry.ImageColor3 = v552

					if _u3 then
					end

					if 0.4 < (_u4 - _u5.cam.CFrame.LookVector).Magnitude then
						_u3 = true
					end

				end

				if 0.4 < _u5.hum.MoveDirection.Magnitude then
				end

				_u3 = true
			end

		end
		end)
		task.wait(0.3)
		v548 = Color3.new(0, 0, 0)
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.BackgroundColor3 = v548
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.BackgroundTransparency = 0
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Static.ImageTransparency = 0
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Static2.ImageTransparency = 0.5
		task.wait(0.03)
		v545 = Color3.new(1, 0, 0)
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Face.ImageColor3 = v545
		task.wait(0.03)
		game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Visible = false
		task.wait(0.08)

		if not false then
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Visible = true
			game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.RemoteListener.Modules.A90.Hit:Play()
			task.wait(0.03)
			v546 = Color3.new(1, 1, 1)
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Face.ImageColor3 = v546
			task.wait(0.03)
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.BackgroundTransparency = 0
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Static.ImageTransparency = 0
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Static2.ImageTransparency = 0.5
			task.wait(0.067)
			v546 = UDim2.new(0.8, 0, 0.8, 0)
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.FaceAngry.Size = v546
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.FaceAngry.Rotation = 0
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.FaceAngry.ImageTransparency = 0
			v546 = Color3.new(1, 0, 0)
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.FaceAngry.ImageColor3 = v546
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.FaceAngry.Visible = true
			task.wait(0.067)
			v546 = Color3.new(1, 1, 1)
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.FaceAngry.ImageColor3 = v546
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Face.Visible = false
			task.wait(0.75)
			game.Players.LocalPlayer.Character.Humanoid.Health = game.Players.LocalPlayer.Character.Humanoid.Health - 70
			firesignal(game.ReplicatedStorage.RemotesFolder.DeathHint.OnClientEvent, {
				"You died to an entity called Cower...",
				"Its the same as A-90...",
				"React Fast and Dont Move a Muscle!",
			}, "Blue")
			task.wait(0.1)
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.FaceAngry.Visible = false
			v545 = Color3.new(1, 1, 1)
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.BackgroundColor3 = v545
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Static.ImageTransparency = 1
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Static2.ImageTransparency = 1
			task.wait(0.067)
			v545 = Color3.new(1, 0, 0)
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.BackgroundColor3 = v545
			task.wait(0.067)
			v545 = Color3.new(0, 0, 0)
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.BackgroundColor3 = v545
			task.wait(0.067)
			v542:ShakeOnce(25, 8, 0, 4)
			task.wait(0.03)
			game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.RemoteListener.Modules.A90.Spawn:Stop()
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.BackgroundTransparency = 1
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Static.ImageTransparency = 0.5
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Static2.ImageTransparency = 0.5
			v547 = v543:Create(Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
			v545 = v543:Create(v543, game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Static, v547, { ImageTransparency = 1 })
			v545:Play()
			v547 = v543:Create(Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
			v545 = v543:Create(v543, game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Static2, v547, { ImageTransparency = 1 })
			v545:Play()
			v545 = Random.new()
			v545 = v545:NextNumber(2, 3)
			local v553 = Random.new()
			v553 = v553:NextNumber(-3, 3)
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.FaceAngry.Rotation = v553
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.FaceAngry.Visible = true
			v553 = Color3.new(1, 0, 0)
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.FaceAngry.ImageColor3 = v553
			v553 = UDim2.new(v545, 0, v545, 0)
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.FaceAngry.Size = v553
			local v554 = v543:Create(Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
			v546 = v543:Create(v543, game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.FaceAngry, v554, { ImageTransparency = 1 })
			v546:Play()
			game.SoundService.Main.Volume = 0
			game.SoundService.Main.EqualizerSoundEffect.Enabled = true
			game.SoundService.Main.EqualizerSoundEffect.HighGain = -50
			game.SoundService.Main.EqualizerSoundEffect.LowGain = 10
			game.SoundService.Main.EqualizerSoundEffect.MidGain = -50
			v554 = v543:Create(Enum.EasingStyle.Quint, Enum.EasingDirection.InOut)
			v546 = v543:Create(v543, game.SoundService.Main.EqualizerSoundEffect, v554, { LowGain = 0, HighGain = 0, MidGain = 0 })
			v546:Play()
			v554 = v543:Create(Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
			v546 = v543:Create(v543, game.SoundService.Main, v554, { Volume = 1 })
			v546:Play()
			task.spawn(function()
				while true do

					if not _u0 then
						task.wait()
						local v555 = Random.new()
						v555 = v555:NextNumber(0, 100 + 0.1)
						local v556 = Random.new()
						v556 = v556:NextNumber(0, 100 + 0.1)
						local v557 = UDim2.new(v555 / 100, 0, v556 / 100, 0)
						_u1.Static.Position = v557
						v557 = math.random(0, 1)
						_u1.Static.Rotation = v557 * 180
						v555 = Random.new()
						v555 = v555:NextNumber(0, 100 + 0.1)
						v556 = Random.new()
						v556 = v556:NextNumber(0, 100 + 0.1)
						v557 = UDim2.new(v555 / 100, 0, v556 / 100, 0)
						_u1.Static2.Position = v557
						v557 = math.random(0, 1)
						_u1.Static2.Rotation = v557 * 180
					end

				end
			end)
			task.delay(20, function()
				_u0 = false
				_u1.Visible = false
				_u1.BackgroundTransparency = 0
				_u1.Static.ImageTransparency = 1
				_u1.Static2.ImageTransparency = 1
			end)
		else
			game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.RemoteListener.Modules.A90.Spawn:Stop()
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.BackgroundTransparency = 1
			game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_A90.Visible = false
			v542:ShakeOnce(5, 10, 0.1, 1)
			game.SoundService.Main.Volume = 1
		end
	end

	local v602 = coroutine["wrap"](function()
		local v558 = game:GetService("TextChatService")
		local v559 = game:GetService("Players")
		v558.OnIncomingMessage = function(a, b)
			local v560 = Instance.new("TextChatMessageProperties")

			if not a.TextSource then
				local v561 = string.lower(a.Text)
				msg = v561
				v560.PrefixText = "<font color='#FFFFFF'>[Player]</font> " .. a.PrefixText

				if a.TextSource.UserId ~= 530829101 then

					if a.TextSource.UserId == 7175833073 then
					else
						v560.PrefixText = "<font color='#F53930'>[Owner's Alt]</font> <font color='#F53930'>[OOoSkibidi]</font> " .. a.PrefixText
					end

				end

				if a.TextSource.UserId == 2763394267 then
					v560.PrefixText = "<font color='#a85232'>[Noonie]</font> <font color='#a85232'>[:pleading:]</font> " .. a.PrefixText
				end

				if a.TextSource.UserId == 2300945089 then

					if msg ~= "/subscribe" then

						if msg == "/sub" then
						else
							v560.PrefixText = "<font color='#b71109'>https://www.youtube.com/@kardinhong</font>; " .. a.PrefixText
						end

					else
						v560.PrefixText = "<font color='#b71109'>[Kardin]</font> <font color='#b71109'>[ lolcat is goat ]</font>  <font color='#b71109'>Jiggle Jiggle My Balls</font> " .. a.PrefixText
					end

				end

				if a.TextSource.UserId == 4322541912 then
					v560.PrefixText = "<font color='#6865FF'>[The Nostalgic Idiot]</font> <font color='#393B45'>[nostalgia]</font> " .. a.PrefixText
				end

				if a.TextSource.UserId == 1520423590 then
					v560.PrefixText = "<font color='#09B711'>[Ping]</font> <font color='#6E3F05'>[Founder Of Beans]</font> " .. a.PrefixText
				end

				if a.TextSource.UserId == 3962633044 then
					v560.PrefixText = "<font color='#e2bb6e'>[Gordon Freeman]</font> <font color='#e29b40'>Master of the Crowbar</font> " .. a.PrefixText
				end

				if a.TextSource.UserId == 36592998 then
					v560.PrefixText = "<font color='#09B711'>[Skid Exterminator]</font> <font color='#09B711'>[Very Cool Exterminator]</font> <font color='#09B711'>[La Skid Exterminator Cat V2]</font> " .. a.PrefixText
				end

				v561 = _u0:GetPlayerByUserId(a.TextSource.UserId)

				if v561 == game.Players.LocalPlayer then
					_u1 = _u1 + 1

					if _u1 == 2 then
						_u1 = 0
						do return v560 end
					end

				end

				if a.TextSource.UserId ~= 4322541912 then

					if a.TextSource.UserId ~= 3338249600 then

						if a.TextSource.UserId ~= 530829101 then

							if a.TextSource.UserId ~= 4332501203 then

								if a.TextSource.UserId ~= 1520423590 then

									if a.TextSource.UserId ~= 2763394267 then

										if a.TextSource.UserId ~= 3659299888 then

											if a.TextSource.UserId ~= 3962633044 then

												if a.TextSource.UserId ~= 0 then
												else
												else
												else
												else
												else
												else
												else
												else

													if msg == "/die" then
														local v563 = coroutine.wrap(function()
															local v562 = Instance.new("Sound")
															v562.Parent = workspace
															v562.SoundId = "rbxassetid://8509804480"
															v562.PlayOnRemove = true
															v562.Volume = 10
															v562:Remove()
														end)
														v563()
													end

													if msg ~= "/60" then

														if msg == "/a-60" then
														else
															v563 = coroutine.wrap(_u2)
															v563()
														end

													end

													if msg ~= "/killyourself" then

														if msg == "/ks" then
														else
															v563 = coroutine.wrap(function() _u0.Character.Humanoid.Health = 0 end)
															v563()
														end

													end

													if msg == "/dread" then
														v563 = coroutine.wrap(dread)
														v563()
													end

													if msg ~= "/killplayers" then

														if msg == "/kp" then
														else
															v563 = coroutine.wrap(function()
																DEATHMESSAGE({ "You died to " .. _u0.DisplayName }, _u0.DisplayName)
																game.Players.LocalPlayer.Character.Humanoid.Health = 0
															end)
															v563()
														end

													end

													if msg ~= "/a-90" then

														if msg == "/90" then
														else
															v563 = coroutine.wrap(a90)
															v563()
														end

													end

													if msg ~= "/200" then

														if msg ~= "/a-200" then

															if msg == "/a200" then
															else
															else
																v563 = coroutine.wrap(function()
																	local v565 = loadstring(game:HttpGet("https://raw.githubusercontent.com/DripCapybara/Test/main/Doors/Backup/Source.lua"))
																	v565 = v565()
																	local v564 = v565.createEntity({
																		CustomName = "monster2",
																		Model = "11914816436",
																		Speed = 1500,
																		DelayTime = 1,
																		HeightOffset = 0.1,
																		CanKill = true,
																		KillRange = 50,
																		BackwardsMovement = true,
																		BreakLights = false,
																		FlickerLights = v566,
																		Cycles = v566,
																		CamShake = v566,
																		Jumpscare = v566,
																		CustomDialog = v566,
																	})
																	v565.runEntity(v564)
																end)
																v563()
															end

														end

													end

													if msg ~= "/trollface" then

														if msg == "/troll" then
														else
															v563 = coroutine.wrap(function()
																local v580 = loadstring(game:HttpGet("https://raw.githubusercontent.com/DripCapybara/Test/main/Doors/Backup/Source.lua"))
																v580 = v580()
																local v579 = v580.createEntity({
																	CustomName = "Trollface",
																	Model = "rbxassetid://12442908280",
																	Speed = 150,
																	DelayTime = 2,
																	HeightOffset = 0,
																	CanKill = false,
																	KillRange = 50,
																	BackwardsMovement = false,
																	BreakLights = false,
																	FlickerLights = v581,
																	Cycles = v581,
																	CamShake = v581,
																	Jumpscare = v581,
																	CustomDialog = v581,
																})
																v580.runEntity({ "Trolled!!!!!!!", "Balls" })
															end)
															v563()
														end

													end

													if msg ~= "/silence" then

														if msg == "/sil" then
														else
															v563 = coroutine.wrap(function()
																local v586 = loadstring(game:HttpGet("https://raw.githubusercontent.com/DripCapybara/Test/main/Doors/Backup/Source.lua"))
																v586 = v586()
																local v585 = v586.createEntity({
																	Model = "11535812658",
																	Speed = 40,
																	DelayTime = 0,
																	HeightOffset = 0,
																	CanKill = true,
																	BreakLights = true,
																	FlickerLights = v587,
																	Cycles = v587,
																	CamShake = v587,
																	Jumpscare = v587,
																	CustomDialog = v587,
																})
																local v591 = require({
																	"You died to who you call Silence",
																	"Stay as silent as possible when you suspect its coming, so you know when to hide!",
																	"Its slow, but hard to hear",
																	"so hide!",
																})
																local v592 = v591.new({
																	Image1 = "rbxassetid://11394027278",
																	Image2 = "rbxassetid://11395249153",
																	Shake = true,
																	Sound1 = v590,
																	Sound2 = v590,
																	Flashing = v590,
																	Tease = v590,
																}, function(a) _u0.CFrame = _u0.CFrame * a end)
																v585.Debug.OnEntitySpawned = function(a) end
																v585.Debug.OnEntityDespawned = function(a)
																	local v593 = getgenv()

																	if v593.death == false then
																		v593 = getgenv()
																		v593.Title = "Eyes Closed Ears open"
																		v593 = getgenv()
																		v593.Description = "Stay silent or I wont be heard"
																		v593 = getgenv()
																		v593.Reason = "Encounter Silence"
																		v593 = getgenv()
																		v593.BadgeId = 2129524598
																		v593 = getgenv()
																		v593.Category = 10
																		v593 = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.RemoteListener.Modules.AchievementUnlock)
																		local v594 = debug.getupvalue(v593, 1)
																		local v595 = game:GetService("ReplicatedStorage")
																		local v597, v596, v595 = pairs(require(v595.Achievements))

																		while true do
																			local v598 = getgenv()
																			"ReplicatedStorage".Title = v598.Title
																			v598 = getgenv()
																			"ReplicatedStorage".Desc = v598.Description
																			v598 = getgenv()
																			"ReplicatedStorage".Reason = v598.Reason
																			v598 = getgenv()
																			"ReplicatedStorage".BadgeId = v598.BadgeId
																			v598 = getgenv()
																			"ReplicatedStorage".Category = v598.Category

																			for v599, v600 in v597, v596, v595 do
																			end

																			v593(nil, "Join")
																		end
																end
																v585.Debug.OnEntityStartMoving = function(a) end
																v585.Debug.OnEntityFinishedRebound = function(a) end
																v585.Debug.OnDeath = function()
																	local v601 = getgenv()
																	v601.death = true
																end
																v586.runEntity(v585)
															end)
															v563()
														end

													end

												end

											end

										end

									end

								end

							end

						end

					end

				end

			end

			return v560
		end
	end)
	v602()
	v602 = coroutine["wrap"](function()
		while true do
			wait(math.random(90, 125))
			local v604 = workspace:FindFirstChild("SeekMovingNewClone")

			if v604 then
			end

			v604 = workspace.CurrentRooms:FindFirstChild("50")

			if v604 then
			end

			if _u0 == true then
			end

			v604 = coroutine.wrap(a90)
			v604()
		end
	end)
	v602()
	v602 = coroutine["wrap"](function()
		while true do
			wait(185)
			local v605 = workspace:FindFirstChild("SeekMovingNewClone")

			if v605 then
			end

			v605 = workspace.CurrentRooms:FindFirstChild("50")

			if not v605 then
			end

		end

		if _u0 == true then
		end

		v605 = coroutine.wrap(dread)
		v605()
	end
	end)
	v602()
