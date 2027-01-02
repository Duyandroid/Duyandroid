loadstring(game:HttpGet("https://raw.githubusercontent.com/AnDepZaiHub/AnDepZaiHubBeta/refs/heads/main/Webhook.lua"))()
repeat
	task.wait()
until game:IsLoaded()
if game.PlaceId == 2753915549 then
	AnDepZai1 = true
elseif game.PlaceId == 4442272183 then
	AnDepZai2 = true
elseif game.PlaceId == 7449423635 then
	AnDepZai3 = true
else
	game:GetService("Players").LocalPlayer:Kick(" Con Đĩ Mẹ Mày ")
end
require(game.ReplicatedStorage.Util.CameraShaker):Stop()
print("Phương Cầy = Trốn")
print("Tùng Cầy = Hư tai Nghe")
print("Nam Cầy = Không Có Mic")
if not game:IsLoaded() then
	game.Loaded:Wait()
end
repeat
	wait()
until game.Players
repeat
	wait()
until game.Players.LocalPlayer
repeat
	wait()
until game.ReplicatedStorage
repeat
	wait()
until game.ReplicatedStorage:FindFirstChild("Remotes")
repeat
	wait()
until game.Players.LocalPlayer:FindFirstChild("PlayerGui")
repeat
	wait()
until game:GetService("Players")
_G.Team = "Marine"
if not game:IsLoaded() then
	repeat
		game.Loaded:Wait()
	until game:IsLoaded()
end
pcall(function()
	if game:GetService("Players").LocalPlayer.PlayerGui["Main (minimal)"]:FindFirstChild("ChooseTeam") then
		while true do
			wait()
			if game:GetService("Players").LocalPlayer.PlayerGui:WaitForChild("Main (minimal)").ChooseTeam.Visible == true then
				if _G.Team == "Pirate" then
					for _, value in pairs(getconnections(game:GetService("Players").LocalPlayer.PlayerGui["Main (minimal)"].ChooseTeam.Container.Pirates.Frame.TextButton.Activated)) do
						value.Function()
					end
				elseif _G.Team == "Marine" then
					for _, value in pairs(getconnections(game:GetService("Players").LocalPlayer.PlayerGui["Main (minimal)"].ChooseTeam.Container.Marines.Frame.TextButton.Activated)) do
						value.Function()
					end
				else
					for _, value in pairs(getconnections(game:GetService("Players").LocalPlayer.PlayerGui["Main (minimal)"].ChooseTeam.Container.Pirates.Frame.TextButton.Activated)) do
						value.Function()
					end
				end
			end
			if game.Players.LocalPlayer.Team ~= nil and game:IsLoaded() then
				break
			end
		end
	end
end)
notify = function(title, text, arg)
	game.StarterGui:SetCore("SendNotification", { Title = title, Text = text, Icon = "", Duration = arg or 2 })
end
loadstring(game:HttpGet("https://raw.githubusercontent.com/AnDepZaiHub/AnDepZaiHubBeta/refs/heads/main/Hookfunc.lua"))()
print("an beo")
notify("Join Discord !", "discord.gg/QShmNPT4DW", 2)
ReplicatedStorage = game:GetService("ReplicatedStorage")
Remotes = ReplicatedStorage:WaitForChild("Remotes", 9e9)
CommF = Remotes:WaitForChild("CommF_", 9e9)
local function invokeServer(...)
	return CommF:InvokeServer(...)
end
local function fn(arg)
	invokeServer(arg, true)
	invokeServer(arg)
end
CheckMobCao = function(arg, arg2)
	local flag = arg2 or false
	for _, child in pairs(game.Workspace.Enemies:GetChildren()) do
		if type(arg) == "table" then
			if not (not table.find(arg, child.Name) or not DetectingPart(child) or not (child.Humanoid.Health > 0)) then
				return child
			end
		elseif child.Name == arg and DetectingPart(child) and child.Humanoid.Health > 0 then
			return child
		end
	end
	if flag then
		for _, child in pairs(game.ReplicatedStorage:GetChildren()) do
			if type(arg) == "table" then
				if table.find(arg, child.Name) then
					return child
				end
			elseif child.Name == arg then
				return child
			end
		end
	end
end
CheckBossCake = function()
	for _, child in pairs(game.Workspace.Enemies:GetChildren()) do
		if child.Name == "Cake Prince" or child.Name == "Dough King" and DetectingPart(child) and child.Humanoid.Health > 0 then
			return child
		end
	end
	for _, child in pairs(game.ReplicatedStorage:GetChildren()) do
		if child.Name == "Cake Prince" or child.Name == "Dough King" then
			return child
		end
	end
end
CheckAdmin = function()
	for _, child in pairs(game.Workspace.Enemies:GetChildren()) do
		if child.Name == "rip_indra True Form" and DetectingPart(child) and child.Humanoid.Health > 0 then
			return child
		end
	end
	for _, child in pairs(game.ReplicatedStorage:GetChildren()) do
		if child.Name == "rip_indra True Form" then
			return child
		end
	end
end
EquipWeapon = function()
	local localPlayer = game.Players.LocalPlayer
	local character = game.Players.LocalPlayer.Character or game.Players.LocalPlayer.CharacterAdded:Wait()
	for _, child in pairs(localPlayer.Backpack:GetChildren()) do
		if not (not child:IsA("Tool") or child.ToolTip ~= getgenv().SelectWeapon) then
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if not (not humanoid or humanoid:IsDescendantOf(child)) then
				humanoid:UnequipTools()
				humanoid:EquipTool(child)
				return true
			end
		end
	end
	return false
end
equip = function(arg)
	local localPlayer = game.Players.LocalPlayer
	local character = game.Players.LocalPlayer.Character or game.Players.LocalPlayer.CharacterAdded:Wait()
	for _, child in pairs(localPlayer.Backpack:GetChildren()) do
		if not (not child:IsA("Tool") or child.ToolTip ~= arg) then
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if not (not humanoid or humanoid:IsDescendantOf(child)) then
				humanoid:UnequipTools()
				humanoid:EquipTool(child)
				return true
			end
		end
	end
	return false
end
DetectingPart = function(arg)
	return arg and arg:FindFirstChild("HumanoidRootPart") and arg:FindFirstChild("Humanoid")
end
sendkey = function(arg, seconds)
	game:GetService("VirtualInputManager"):SendKeyEvent(true, arg, false, game)
	wait(seconds)
	game:GetService("VirtualInputManager"):SendKeyEvent(false, arg, true, game)
end
CheckMob = function(arg, arg2)
	for _, child in pairs(game.Workspace.Enemies:GetChildren()) do
		if table.find(arg, child.Name) and child:FindFirstChild("Humanoid") and child:FindFirstChild("HumanoidRootPart") and child.Humanoid.Health > 0 then
			return child
		end
	end
	if arg2 then
		for _, child in pairs(game.ReplicatedStorage:GetChildren()) do
			if table.find(arg, child.Name) and child:FindFirstChild("Humanoid") and child:FindFirstChild("HumanoidRootPart") and child.Humanoid.Health > 0 then
				return child
			end
		end
	end
end
CheckW = function(arg)
	if game:GetService("Workspace")._WorldOrigin:FindFirstChild(arg) then
		return true
	end
	return false
end
CheckBalo = function(arg)
	local flag = game:GetService("Players").LocalPlayer.Backpack:FindFirstChild(arg) ~= nil
	local flag2 = game:GetService("Players").LocalPlayer.Character:FindFirstChild(arg) ~= nil
	return flag or flag2
end
game:GetService("Players").LocalPlayer.Idled:connect(function()
	local VirtualUser = game:GetService("VirtualUser")
	VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
	wait(300)
	local VirtualUser2 = game:GetService("VirtualUser")
	VirtualUser2:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
end)
local value = game:GetService("Players").LocalPlayer.Data.Race.Value
local ReplicatedStorage_ = game:GetService("ReplicatedStorage")
local localPlayer = game:GetService("Players").LocalPlayer
local localPlayer2 = game.Players.LocalPlayer
ReplicatedStorage_:WaitForChild("Remotes", 9e9):WaitForChild("CommF_", 9e9)
local part = Instance.new("Part", workspace)
part.Size = Vector3.new(1, 1, 1)
part.Name = "adz"
part.Anchored = true
part.CanCollide = false
part.CanTouch = false
part.Transparency = 1
local v_ = workspace:FindFirstChild(part.Name)
if v_ and v_ ~= part then
	v_:Destroy()
end
task.spawn(function()
	while task.wait() do
		if not part or part.Parent ~= workspace then
			getgenv().OnFarm = false
		elseif not FarmBone and not FarmCake and not CakePrince and not bay and not attrial and not _G.Kill_V4 and not Train and not Saber and not Saber and not Pole and not Bartilo and not EvoRace and not PullLv and not StartKit and not ca and not Ca and not Admin and not pirateraid and not hakiquansat and not FrozenDimension and not Heart and not _G.KillLeviathan and not Mirage and not CacBuoi and not DragonHunter and not findvolcano and not findleviatthan and not pathvolcano and not DinoBone and not CakeMas and not FindWithFriend and not AutoNextIsland then
			getgenv().OnFarm = false
		else
			getgenv().OnFarm = true
		end
	end
end)
task.spawn(function()
	while true do
		task.wait()
		if localPlayer.Character and localPlayer.Character.PrimaryPart then
			break
		end
	end
	part.CFrame = localPlayer.Character.PrimaryPart.CFrame
	while task.wait() do
		pcall(function()
			if getgenv().OnFarm then
				if part and part.Parent == workspace then
					local primaryPart = localPlayer.Character and localPlayer.Character.PrimaryPart
					if not primaryPart or not ((primaryPart.Position - part.Position).Magnitude <= 200) then
						part.CFrame = primaryPart.CFrame
					else
						primaryPart.CFrame = part.CFrame
					end
				end
				local character = localPlayer.Character
				if character then
					for _, child in pairs(character:GetChildren()) do
						if child:IsA("BasePart") then
							child.CanCollide = false
						end
					end
					if character:FindFirstChild("Stun") and character.Stun.Value ~= 0 then
						character.Stun.Value = 0
					end
					if character:FindFirstChild("Busy") and character.Busy.Value then
						character.Busy.Value = false
					end
				end
			else
				local character = localPlayer.Character
				if character then
					for _, child in pairs(character:GetChildren()) do
						if child:IsA("BasePart") then
							child.CanCollide = true
						end
					end
				end
			end
		end)
	end
end)
task.spawn(function()
	local tbl = {}
	if AnDepZai1 then
		tbl = {
			Vector3.new(-4652, 873, -1754),
			Vector3.new(-7895, 5547, -380),
			Vector3.new(61164, 5, 1820),
			Vector3.new(3865, 5, -1926),
		}
	elseif AnDepZai2 then
		tbl = {
			Vector3.new(-317, 331, 597),
			Vector3.new(2283, 15, 867),
			Vector3.new(923, 125, 32853),
			Vector3.new(-6509, 83, -133),
		}
	elseif AnDepZai3 then
		tbl = {
			Vector3.new(-12471, 374, -7551),
			Vector3.new(5756, 610, -282),
			Vector3.new(-5058.77490234375, 314.5155029296875, -3155.88330078125),
			Vector3.new(-12001, 332, -8861),
			Vector3.new(5319, 23, -93),
			Vector3.new(5314.58203, 22.5364361, -125.942276, 1, 2.14762768e-08, -1.99111154e-13, -2.14762768e-08, 1, -3.0510602e-08, 1.98455903e-13, 3.0510602e-08, 1),
			Vector3.new(28286, 14897, 103),
		}
	end
	GetTPPos = function(arg)
		local huge = math.huge
		local vector = Vector3.new()
		table.foreach(tbl, function(arg2, arg3)
			if (arg3 - arg).Magnitude <= huge then
				huge = (arg3 - arg).Magnitude
				vector = arg3
			end
		end)
		return vector
	end
end)
local TweenService = game:GetService("TweenService")
local p = nil
local tween = nil
local function fn2(cFrame)
	p = cFrame.p
	local primaryPart = localPlayer.Character and localPlayer.Character.PrimaryPart
	if not primaryPart then
		return
	end
	local magnitude = (primaryPart.Position - cFrame.p).Magnitude
	local v_2 = GetTPPos(cFrame.p)
	if not (not (cFrame.p.Y < primaryPart.Position.Y) or not TweenFast) then
		primaryPart.CFrame = CFrame.new(primaryPart.Position.X, cFrame.p.Y, primaryPart.Position.Z)
	elseif primaryPart.Position.Y < cFrame.p.Y and TweenFast then
		primaryPart.CFrame = CFrame.new(primaryPart.Position.X, cFrame.p.Y, primaryPart.Position.Z)
	end
	local n
	if (cFrame.p - v_2).Magnitude + 250 < magnitude then
		if TweenFast then
			primaryPart.CFrame = CFrame.new(v_2)
			part.CFrame = CFrame.new(v_2)
			task.wait(1)
		elseif part then
			n = magnitude / 350
			if magnitude <= 150 then
				game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = cFrame
			end
			if tween then
				tween:Pause()
			end
			tween = TweenService:Create(part, TweenInfo.new(n, Enum.EasingStyle.Linear), { CFrame = cFrame })
			tween:Play()
		end
	elseif part then
		n = magnitude / 350
		if magnitude <= 150 then
			game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = cFrame
		end
		if tween then
			tween:Pause()
		end
		tween = TweenService:Create(part, TweenInfo.new(n, Enum.EasingStyle.Linear), { CFrame = cFrame })
		tween:Play()
	end
end
CheckMobInRaid = function()
	for _, child in pairs(game.workspace.Enemies:GetChildren()) do
		if child:FindFirstChild("HumanoidRootPart") and (child.HumanoidRootPart.Position - localPlayer2.Character.HumanoidRootPart.Position).magnitude <= 280 and child.Humanoid.Health > 0 then
			return child
		end
	end
	return false
end
AutoHaki = function()
	if not game:GetService("Players").LocalPlayer.Character:FindFirstChild("HasBuso") then
		invokeServer("Buso")
	end
end
GanGear = function()
	fn2(CFrame.new(29539, 15068, -86))
end
local localPlayer3 = game.Players.LocalPlayer
checkboat = function()
	local v_2 = next
	local children, v_3 = game:GetService("Workspace").Boats:GetChildren()
	for _, value2 in v_2, children, v_3 do
		if (not (not value2:IsA("Model") or not value2:FindFirstChild("Owner"))) and tostring(value2.Owner.Value) == localPlayer3.Name and value2.Humanoid.Value > 0 then
			return value2
		end
	end
	return false
end
Racedoor = function()
	if value == "Human" then
		fn2(CFrame.new(29238, 14893, -202))
	elseif value == "Skypiea" then
		fn2(CFrame.new(28966, 14925, 234))
	elseif value == "Fishman" then
		fn2(CFrame.new(28222, 14891, -215))
	elseif value == "Cyborg" then
		fn2(CFrame.new(28490, 14898, -426))
	elseif value == "Ghoul" then
		fn2(CFrame.new(28677, 14890, 456))
	elseif value == "Mink" then
		fn2(CFrame.new(29022, 14891, -376))
	end
end
EquipTool = function(arg)
	if game.Players.LocalPlayer.Backpack:FindFirstChild(arg) then
		Tool = game.Players.LocalPlayer.Backpack:FindFirstChild(arg)
		wait()
		game.Players.LocalPlayer.Character.Humanoid:EquipTool(Tool)
	end
end
wait(0.09)
Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/AnDepZaiHub/AnDepZaiHubBeta/refs/heads/main/AnDepZaiHubW-azureSoucre.txt"))()
AnDepZaiHubLibrary = Library:AddWindows()
Tab1 = AnDepZaiHubLibrary:AddTab({ Name = "Main" })
Tab2 = AnDepZaiHubLibrary:AddTab({ Name = "Item Farm" })
Tab3 = AnDepZaiHubLibrary:AddTab({ Name = "Sea Events" })
Tab4 = AnDepZaiHubLibrary:AddTab({ Name = "Race V4" })
Tab5 = AnDepZaiHubLibrary:AddTab({ Name = "Visual" })
Tab9 = AnDepZaiHubLibrary:AddTab({ Name = "Shop" })
Main1 = Tab1:AddSection("Left", { Name = "Main" })
MainTab2 = Tab2:AddSection("Left", { Name = "item Sea 1" })
MainTab2Duoi = Tab2:AddSection("Left", { Name = "item & Quest Sea 2" })
MainTab2Phai = Tab2:AddSection("Right", { Name = "🐢 Auto Farming 🐢" })
VolcanoEvent = Tab3:AddSection("Left", { Name = "🌋 Volcano Event 🌋" })
SeaEventTren = Tab3:AddSection("Right", { Name = "Sea Events" })
Racev4 = Tab4:AddSection("Left", { Name = "Race Trial" })
gatcan = Tab4:AddSection("Right", { Name = "Pull Lever & Mirage" })
Sett = Tab4:AddSection("Left", { Name = "Settings Skill Trial" })
MainDuoi = Tab1:AddSection("Left", { Name = "Farm Bone" })
ShopLon = Tab9:AddSection("Left", { Name = "Visual" })
Fru = Tab9:AddSection("Right", { Name = "Fruits" })
MainDuoi2 = Tab1:AddSection("Left", { Name = "Farm Cake Prince" })
Main2 = Tab1:AddSection("Right", { Name = "⚙️ Settings ⚙️" })
Lag = Tab5:AddSection("Left", { Name = "Game Server" })
ESP = Tab5:AddSection("Left", { Name = "Game Server" })
Raid = Tab5:AddSection("Right", { Name = "Esp" })
Vi = Tab5:AddSection("Right", { Name = "⚔️ PVP ⚔️" })
local paragraph = MainDuoi2:AddParagraph({ Name = "Status Cake Prince", Description = "" })
spawn(function()
	while wait() do
		pcall(function()
			if FarmCake or CakeMas then
				local CakePrinceSpawner = invokeServer("CakePrinceSpawner")
				if string.len(CakePrinceSpawner) == 88 then
					paragraph:Set({ Name = "Kill Cake Prince: " .. string.sub(CakePrinceSpawner, 39, 41) .. "" })
				elseif string.len(CakePrinceSpawner) == 87 then
					paragraph:Set({ Name = "Kill Cake Prince: " .. string.sub(CakePrinceSpawner, 39, 40) .. "" })
				elseif string.len(CakePrinceSpawner) == 86 then
					paragraph:Set({ Name = "Kill Cake Prince : " .. string.sub(CakePrinceSpawner, 39, 39) .. "" })
				else
					paragraph:Set({ Name = "Status : 🟢" })
				end
			end
		end)
	end
end)
local localPlayer4 = game.Players.LocalPlayer
GetDistance = function(arg, arg2)
	if arg2 == nil then
		arg2 = localPlayer4.Character.HumanoidRootPart.Position
	end
	if typeof(arg) == "CFrame" then
		return (arg.Position - arg2).Magnitude
	end
	if typeof(arg) == "Vector3" then
		return (arg - arg2).Magnitude
	end
end
GetMobPosition = function(arg)
	local position = nil
	local count = 0
	for _, child in pairs(workspace.Enemies:GetChildren()) do
		if child.Name == arg then
			if position then
				position += child.HumanoidRootPart.Position
			else
				position = child.HumanoidRootPart.Position
			end
			count += 1
		end
	end
	return position / count
end
BringMob = function(arg)
	if arg then
		for _, child in pairs(workspace.Enemies:GetChildren()) do
			if child:FindFirstChild("Humanoid") and child.Humanoid.Health > 0 and child.Parent and child:FindFirstChild("HumanoidRootPart") and (child.HumanoidRootPart.Position - localPlayer4.Character.HumanoidRootPart.Position).Magnitude <= BringMobDiss then
				local v_2 = GetMobPosition(child.Name)
				local cframe = v_2 and CFrame.new(v_2) or v_2.CFrame
				if child:GetPrimaryPartCFrame() ~= cframe then
					child:SetPrimaryPartCFrame(cframe)
				end
				child.HumanoidRootPart.CanCollide = false
				child.Head.CanCollide = false
				child.Humanoid.WalkSpeed = 0
				child.Humanoid.JumpPower = 0
				child.Humanoid.AutoRotate = true
				child.Humanoid:ChangeState(14)
				sethiddenproperty(localPlayer4, "SimulationRadius", math.huge)
			end
		end
	end
end
require(game:GetService("ReplicatedStorage").Modules.WeaponData).electricclaw.HitboxMagnitude = 200
loadstring(game:HttpGet("https://raw.githubusercontent.com/AnDepZaiHub/AnDepZaiHubBeta/refs/heads/main/Protected_4517479488397304.txt"))()
AttackMob = function(arg)
	fn2(arg.HumanoidRootPart.CFrame * CFrame.new(0, 35, 5))
	EquipWeapon(getgenv().SelectWeapon)
	BringMob(true)
	AutoHaki()
end
AttackMob2 = function(arg)
	EquipWeapon(getgenv().SelectWeapon)
	fn2(arg.HumanoidRootPart.CFrame * CFrame.new(0, 35, 5))
	AutoHaki()
end
Main1:AddToggle({
	Name = "Auto Farm Level [ coming soon ]",
	Default = false,
	Callback = function(arg)
		FarmLevel = arg
	end,
})
MainDuoi:AddToggle({
	Name = "Auto Farm Bone",
	Default = false,
	Callback = function(arg)
		Bone2 = arg
		FarmBone = arg
	end,
})
MainDuoi2:AddToggle({
	Name = "Auto Farm Cake Prince",
	Default = false,
	Callback = function(arg)
		Cake2 = arg
		FarmCake = arg
	end,
})
MainDuoi2:AddToggle({
	Name = "Mastery Fruits",
	Default = false,
	Callback = function(arg)
		CakeMas = arg
	end,
})
MainDuoi2:AddToggle({
	Name = "Auto Attack Boss",
	Default = false,
	Callback = function(arg)
		CakePrince = arg
	end,
})
Main2:AddDropdown({
	Name = "Select Weapon",
	Options = { "Melee", "Sword", "Gun", "Blox Fruit" },
	Default = "Melee",
	Callback = function(selectWeapon)
		getgenv().SelectWeapon = selectWeapon
	end,
})
Main2:AddDropdown({
	Name = "Distance Bring",
	Options = { "100", "150", "200", "300" },
	Default = "150",
	Callback = function(arg)
		DistanceMob = arg
	end,
})
spawn(function()
	while task.wait() do
		if DistanceMob == "100" then
			BringMobDiss = 100
		elseif DistanceMob == "150" then
			BringMobDiss = 150
		elseif DistanceMob == "200" then
			BringMobDiss = 200
		elseif DistanceMob == "300" then
			BringMobDiss = 300
		end
	end
end)
Main2:AddToggle({
	Name = "Bring Mob",
	Default = true,
	Callback = function(arg)
		StartMagnet = arg
	end,
})
Main2:AddToggle({
	Name = "Get Quest When Farm",
	Default = true,
	Callback = function(arg)
		GetQuestWhenFarm = arg
	end,
})
Main2:AddToggle({
	Name = "Enable Race V3",
	Default = false,
	Callback = function(arg)
		Racev3 = arg
	end,
})
Main2:AddToggle({
	Name = "Enable Race V4",
	Default = false,
	Callback = function(arg)
		Racev4 = arg
	end,
})
Main2:AddToggle({
	Name = "Tween Fast",
	Default = false,
	Callback = function(arg)
		TweenFast = arg
	end,
})
spawn(function()
	while task.wait() do
		if FarmBone == true then
			GetQuestTitle = game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title
			GetQuest = game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest
			MyLevel = game.Players.LocalPlayer.Data.Level.Value
			LevelFarm = 1
			Monster = "Living Zombie [Lv. 2000]"
			NameQuest = "HauntedQuest1"
			LevelQuest = 2
			NameCheckQuest = "Living Zombie"
			CFrameMyMon = CFrame.new(-10144, 140, 5932)
			CFrameQuest = CFrame.new(-9482, 142, 5567)
			if not string.find(GetQuestTitle.Text, NameCheckQuest) and GetQuestWhenFarm == true then
				invokeServer("AbandonQuest")
			end
			if GetQuest.Visible == false and GetQuestWhenFarm == true then
				Questtween = fn2(CFrameQuest)
				if (CFrameQuest.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude <= 150 then
					if Questtween then
						Questtween:Stop()
					end
					game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrameQuest
					task.wait(0.1)
					invokeServer("StartQuest", NameQuest, LevelQuest)
				end
			elseif GetQuest.Visible == true or GetQuestWhenFarm == false then
				local tbl = { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy" }
				if CheckMobCao(tbl) then
					local v_2 = CheckMobCao(tbl)
					if DetectingPart(v_2) and v_2.Humanoid.Health > 0 then
						pcall(function()
							repeat
								task.wait()
								AttackMob(v_2)
							until not FarmBone or v_2.Humanoid.Health <= 0
						end)
					end
				else
					fn2(CFrame.new(-9506, 172, 6117))
				end
			end
		end
	end
end)
task.spawn(function()
	while true do
		if not task.wait() then
			return
		end
		if FarmCake == true then
			local title = game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title
			local quest = game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest
			CFrame.new(-2365, 38, -12099)
			local cframe = CFrame.new(-2020, 38, -12025)
			if not string.find(title.Text, "Cookie Crafter") and AutoQuest == true then
				invokeServer("AbandonQuest")
			end
			if quest.Visible == false and GetQuestWhenFarm == true and not CheckBossCake() then
				Questtween = fn2(cframe)
				if (cframe.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude <= 150 then
					if Questtween then
						Questtween:Stop()
					end
					game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = cframe
					task.wait(0.95)
					invokeServer("StartQuest", "CakeQuest1", 1)
				end
			elseif quest.Visible == true or GetQuestWhenFarm == false then
				local tbl = { "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker" }
				if CheckBossCake() then
					if game:GetService("Workspace").Map.CakeLoaf.BigMirror.Other.Transparency == 0 and (CFrame.new(-1990.672607421875, 4532.99951171875, -14973.6748046875).Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 500 then
						game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2151.82153, 149.315704, -12404.9053) * CFrame.new(math.random(-5, 5), math.random(-5, 5), math.random(-5, 5))
						continue
					end
					local v_2 = CheckBossCake()
					if DetectingPart(v_2) and v_2.Humanoid.Health > 0 then
						pcall(function()
							repeat
								task.wait()
								AutoHaki()
								EquipWeapon(getgenv().SelectWeapon)
								if not CheckW("Ring") and not CheckW("Fist") then
									fn2(v_2.HumanoidRootPart.CFrame * CFrame.new(0, 35, 3))
								else
									fn2(v_2.HumanoidRootPart.CFrame * CFrame.new(0, -42, 3))
								end
							until not v_2:FindFirstChild("Humanoid") or not v_2:FindFirstChild("HumanoidRootPart") or v_2.Humanoid.Health <= 0 or FarmCake == false
							if v_2.Humanoid.Health <= 0 and Lon then
								Lon:Stop()
							end
						end)
					end
				elseif CheckMobCao(tbl) then
					local v_2 = CheckMobCao(tbl)
					if DetectingPart(v_2) and v_2.Humanoid.Health > 0 then
						pcall(function()
							repeat
								task.wait()
								AttackMob(v_2)
							until not v_2 or not v_2:FindFirstChild("Humanoid") or not v_2:FindFirstChild("HumanoidRootPart") or v_2.Humanoid.Health <= 0 or FarmCake == false
						end)
					end
				else
					fn2(CFrame.new(-2091, 70, -12142))
				end
			end
		end
	end
end)
task.spawn(function()
	while true do
		if not task.wait() then
			return
		end
		if CakeMas == true then
			local title = game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title
			local quest = game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest
			CFrame.new(-2365, 38, -12099)
			local cframe = CFrame.new(-2020, 38, -12025)
			if not string.find(title.Text, "Cookie Crafter") and AutoQuest == true then
				invokeServer("AbandonQuest")
			end
			if quest.Visible == false and GetQuestWhenFarm == true and not CheckBossCake() then
				Questtween = fn2(cframe)
				if (cframe.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude <= 150 then
					if Questtween then
						Questtween:Stop()
					end
					game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = cframe
					task.wait(0.95)
					invokeServer("StartQuest", "CakeQuest1", 1)
				end
			elseif quest.Visible == true or GetQuestWhenFarm == false then
				local tbl = { "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker" }
				if CheckBossCake() then
					if game:GetService("Workspace").Map.CakeLoaf.BigMirror.Other.Transparency == 0 and (CFrame.new(-1990.672607421875, 4532.99951171875, -14973.6748046875).Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 500 then
						game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2151.82153, 149.315704, -12404.9053) * CFrame.new(math.random(-5, 5), math.random(-5, 5), math.random(-5, 5))
						continue
					end
					local v_2 = CheckBossCake()
					if DetectingPart(v_2) and v_2.Humanoid.Health > 0 then
						pcall(function()
							repeat
								task.wait()
								AutoHaki()
								EquipWeapon(getgenv().SelectWeapon)
								if not CheckW("Ring") and not CheckW("Fist") then
									fn2(v_2.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
								else
									fn2(v_2.HumanoidRootPart.CFrame * CFrame.new(0, 250, 3))
								end
							until not v_2:FindFirstChild("Humanoid") or not v_2:FindFirstChild("HumanoidRootPart") or v_2.Humanoid.Health <= 0 or FarmCake == false
							if v_2.Humanoid.Health <= 0 and Lon then
								Lon:Stop()
							end
						end)
					end
				elseif CheckMobCao(tbl) then
					local v_2 = CheckMobCao(tbl)
					if DetectingPart(v_2) and v_2.Humanoid.Health > 0 then
						pcall(function()
							repeat
								task.wait()
								AutoHaki()
								EquipTool("Blox Fruit")
								fn2(v_2.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
								BringMob(true)
							until not v_2 or not v_2:FindFirstChild("Humanoid") or not v_2:FindFirstChild("HumanoidRootPart") or v_2.Humanoid.Health <= 0 or FarmCake == false
						end)
					end
				else
					fn2(CFrame.new(-2091, 70, -12142))
				end
			end
		end
	end
end)
spawn(function()
	while true do
		if not task.wait() then
			return
		end
		if CakePrince == true and CheckBossCake() then
			if game:GetService("Workspace").Map.CakeLoaf.BigMirror.Other.Transparency == 0 and (CFrame.new(-1990.672607421875, 4532.99951171875, -14973.6748046875).Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude > 500 then
				game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2151.82153, 149.315704, -12404.9053) * CFrame.new(math.random(-5, 5), math.random(-5, 5), math.random(-5, 5))
				continue
			end
			local v_2 = CheckBossCake()
			if not DetectingPart(v_2) or not (v_2.Humanoid.Health > 0) then
				fn2(CFrame.new(-2091.911865234375, 200, -12142.8359375))
			else
				pcall(function()
					repeat
						task.wait()
						if Bone2 then
							FarmBone = false
						end
						AutoHaki()
						EquipWeapon(getgenv().SelectWeapon)
						if not CheckW("Ring") and not CheckW("Fist") then
							fn2(v_2.HumanoidRootPart.CFrame * CFrame.new(0, 35, 3))
						else
							fn2(v_2.HumanoidRootPart.CFrame * CFrame.new(0, -42, 3))
						end
					until not v_2:FindFirstChild("Humanoid") or not v_2:FindFirstChild("HumanoidRootPart") or v_2.Humanoid.Health <= 0 or CakePrince == false
					if Bone2 then
						FarmBone = true
					end
				end)
			end
		end
	end
end)
spawn(function()
	while task.wait() do
		if Racev3 then
			game:GetService("ReplicatedStorage").Remotes.CommE:FireServer("ActivateAbility")
		end
	end
end)
spawn(function()
	while task.wait() do
		if Racev4 and game.Players.LocalPlayer.Character:FindFirstChild("RaceEnergy") and game.Players.LocalPlayer.Character.RaceEnergy.Value >= 1 and not game.Players.LocalPlayer.Character.RaceTransformed.Value then
			local VirtualInputManager = game:service("VirtualInputManager")
			VirtualInputManager:SendKeyEvent(true, "Y", false, game)
			task.wait()
			VirtualInputManager:SendKeyEvent(false, "Y", false, game)
		end
	end
end)
MainTab2:AddToggle({
	Name = "Auto Saber",
	Default = false,
	Callback = function(arg)
		Saber = arg
	end,
})
MainTab2:AddToggle({
	Name = "Auto Pole",
	Default = false,
	Callback = function(arg)
		Pole = arg
	end,
})
MainTab2Duoi:AddToggle({
	Name = "Auto Bartilo Quest",
	Default = false,
	Callback = function(arg)
		Bartilo = arg
	end,
})
MainTab2Duoi:AddToggle({
	Name = "Auto Evo Race",
	Default = false,
	Callback = function()
		EvoRace = v7
	end,
})
MainTab2Phai:AddToggle({
	Name = "Auto Factory",
	Default = false,
	Callback = function(arg)
		Factory = arg
	end,
})
MainTab2Phai:AddToggle({
	Name = "Auto Rip_Indra",
	Default = false,
	Callback = function(arg)
		Admin2 = arg
		Admin = arg
	end,
})
MainTab2Phai:AddToggle({
	Name = "Auto Dough King",
	Default = false,
	Callback = function(arg)
		Ca = arg
	end,
})
MainTab2Phai:AddToggle({
	Name = "Auto Pirates Raid",
	Default = false,
	Callback = function(arg)
		pirateraid = arg
	end,
})
MainTab2Phai:AddToggle({
	Name = "Auto Farm Observation",
	Default = false,
	Callback = function(arg)
		hakiquansat = arg
	end,
})
MainTab2Phai:AddToggle({
	Name = "Auto Observation V2",
	Default = false,
	Callback = function(arg)
		Auto_Observation_V2 = arg
	end,
})
spawn(function()
	while task.wait() do
		pcall(function()
			if Admin and CheckAdmin() then
				local v_2 = CheckAdmin()
				if v_2 and DetectingPart(v_2) and v_2.Humanoid.Health > 0 then
					repeat
						task.wait()
						AttackMob2(v_2)
						if Bone2 then
							FarmBone = false
						end
						if Cake2 then
							FarmCake = false
						end
					until not Admin or v_2.Humanoid.Health <= 0
					if Bone2 then
						FarmBone = true
					end
					if Cake2 then
						FarmCake = true
					end
				end
			end
		end)
	end
end)
spawn(function()
	while task.wait() do
		pcall(function()
			if Auto_Observation_V2 then
				if game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Visible == false then
					repeat
						fn2(CFrame.new(-12444, 332, -7673))
						wait()
					until not Auto_Observation_V2 or (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-12444, 332, -7673)).Magnitude <= 10
					wait(0.5)
					invokeServer("CitizenQuestProgress", "Citizen")
					wait(1)
					invokeServer("StartQuest", "CitizenQuest", 1)
				elseif not (not CheckBalo("Banana") or not CheckBalo("Apple") or not CheckBalo("Pineapple")) then
					repeat
						fn2(CFrame.new(-12444, 332, -7673))
						wait()
					until not Auto_Observation_V2 or (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-12444, 332, -7673)).Magnitude <= 10
					wait(0.5)
					invokeServer("CitizenQuestProgress", "Citizen")
				elseif CheckBalo("Fruit Bowl") then
					repeat
						fn2(CFrame.new(-10920, 624, -10266))
						wait()
					until not Auto_Observation_V2 or (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-10920, 624, -10266)).Magnitude <= 10
					wait(0.5)
					invokeServer("KenTalk2", "Start")
					wait(1)
					invokeServer("KenTalk2", "Buy")
				elseif string.find(game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Defeat 50 Forest Pirates") then
					if CheckMobCao("Forest Pirate") then
						local v_2 = CheckMobCao("Forest Pirate")
						if not v_2 or not DetectingPart(v_2) or not (v_2.Humanoid.Health > 0) then
							repeat
								fn2(CFrame.new(-13277, 370, -7821))
								wait()
							until not Auto_Observation_V2 or (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-13277, 370, -7821)).Magnitude <= 10
						else
							repeat
								task.wait()
								fn2(v_2.HumanoidRootPart.CFrame * CFrame.new(0, 35, 0))
								AutoHaki()
								EquipWeapon(getgenv().SelectWeapon)
							until not Auto_Observation_V2 or v_2.Humanoid.Health <= 0
						end
					end
				elseif game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text ~= "Defeat Captain Elephant (0/1)" then
					for _, descendant in pairs(game.Workspace:GetDescendants()) do
						if descendant.Name == "Apple" or descendant.Name == "Banana" or descendant.Name == "Pineapple" then
							fn2(descendant.Handle.CFrame)
							wait()
							firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, descendant.Handle, 0)
							wait()
						end
					end
				elseif CheckMobCao("Captain Elephant") then
					local v_2 = CheckMobCao("Captain Elephant")
					if not v_2 or not DetectingPart(v_2) or not (v_2.Humanoid.Health > 0) then
						repeat
							fn2(CFrame.new(-13493, 318, -8373))
							wait()
						until not Auto_Observation_V2 or (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-13493, 318, -8373)).Magnitude <= 10
					else
						repeat
							wait()
							AttackMob2(v_2)
						until not Auto_Observation_V2 or v_2.Humanoid.Health <= 0
					end
				end
			end
		end)
	end
end)
spawn(function()
	while task.wait() do
		if hakiquansat then
			pcall(function()
				notify("Adz Hub", "Haki Value: " .. game:GetService("Players").LocalPlayer.VisionRadius.Value, 2)
				if game.Players.LocalPlayer.PlayerGui.ScreenGui:FindFirstChild("ImageLabel") then
					local v_2 = CheckMobCao({ "Marine Commodore" })
					if not v_2 or not DetectingPart(v_2) or not (v_2.Humanoid.Health > 0) then
						fn2(CFrame.new(2326, 73, -7326))
					else
						while true do
							task.wait()
							fn2(v_2.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
							if not hakiquansat or v_2.Humanoid.Health <= 0 then
								break
							end
							if not (game.Players.LocalPlayer.PlayerGui.ScreenGui:FindFirstChild("ImageLabel")) then
								break
							end
						end
					end
				else
					game:GetService("VirtualInputManager"):SendKeyEvent(true, "E", false, game)
					game:GetService("VirtualInputManager"):SendKeyEvent(false, "E", false, game)
					task.wait(3)
					if not game.Players.LocalPlayer.PlayerGui.ScreenGui:FindFirstChild("ImageLabel") then
						game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
					end
				end
			end)
		end
	end
end)
DetectMobRaidCastle = function()
	for _, child in pairs(game.workspace.Enemies:GetChildren()) do
		if child:FindFirstChild("HumanoidRootPart") and (child.HumanoidRootPart.Position - Vector3.new(-5543.5327148438, 313.80062866211, -2964.2585449219)).magnitude <= 1000 and not string.find(child.Name, "Boss") and child.Humanoid.Health > 0 then
			return child
		end
	end
end
spawn(function()
	while task.wait() do
		pcall(function()
			if pirateraid and DetectMobRaidCastle() then
				local v_2 = DetectMobRaidCastle()
				RaidCastleStart = true
				local now = tick()
				repeat
					task.wait()
					AttackMob2(v_2)
					if DetectMobRaidCastle() then
						now = tick()
					end
					if Bone2 then
						FarmBone = false
					end
					if Cake2 then
						FarmCake = false
					end
				until not (not (tick() - now >= 5) and pirateraid)
				RaidCastleStart = false
				if Bone2 then
					FarmBone = true
				end
				if Cake2 then
					FarmCake = true
				end
			end
		end)
	end
end)
spawn(function()
	while task.wait() do
		if Saber == true and game.Players.LocalPlayer.Data.Level.Value >= 200 and AnDepZai1 then
			pcall(function()
				if game:GetService("Workspace").Map.Jungle.Final.Part.Transparency == 0 then
					if game:GetService("Workspace").Map.Jungle.QuestPlates.Door.Transparency == 0 then
						if (CFrame.new(-1612, 36, 148).Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 100 then
							fn2(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.CFrame)
							wait(0.2)
							game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game:GetService("Workspace").Map.Jungle.QuestPlates.Plate1.Button.CFrame
							wait(0.2)
							game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game:GetService("Workspace").Map.Jungle.QuestPlates.Plate2.Button.CFrame
							wait(0.2)
							game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game:GetService("Workspace").Map.Jungle.QuestPlates.Plate3.Button.CFrame
							wait(0.2)
							game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game:GetService("Workspace").Map.Jungle.QuestPlates.Plate4.Button.CFrame
							wait(0.2)
							game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game:GetService("Workspace").Map.Jungle.QuestPlates.Plate5.Button.CFrame
							wait(0.2)
						else
							fn2(CFrame.new(-1612.55884, 36.9774132, 148.719543))
						end
					elseif game:GetService("Workspace").Map.Desert.Burn.Part.Transparency == 0 then
						if not CheckBalo("Torch") and not CheckBalo("Torch") then
							fn2(CFrame.new(-1610.00757, 11.5049858, 164.001587))
						else
							EquipTool("Torch")
							fn2(CFrame.new(1114.61475, 5.04679728, 4350.22803))
						end
					elseif invokeServer("ProQuestProgress", "SickMan") ~= 0 then
						invokeServer("ProQuestProgress", "GetCup")
						wait(0.5)
						EquipTool("Cup")
						wait(0.5)
						invokeServer("ProQuestProgress", "FillCup", game:GetService("Players").LocalPlayer.Character.Cup)
						wait(0)
						invokeServer("ProQuestProgress", "SickMan")
					elseif invokeServer("ProQuestProgress", "RichSon") == nil then
						invokeServer("ProQuestProgress", "RichSon")
					elseif invokeServer("ProQuestProgress", "RichSon") == 0 then
						local tbl = { "Mob Leader" }
						if CheckMobCao(tbl) then
							local v_2 = CheckMobCao(tbl)
							if not DetectingPart(v_2) or not (v_2.Humanoid.Health > 0) then
								fn2(CFrame.new(-2967.59521, -4.91089821, 5328.70703))
								if game:GetService("ReplicatedStorage"):FindFirstChild("Mob Leader") then
									fn2(game:GetService("ReplicatedStorage"):FindFirstChild("Mob Leader").HumanoidRootPart.CFrame * Pos)
								end
							else
								repeat
									task.wait()
									AttackMob2(v_2)
								until not (not (v_2.Humanoid.Health <= 0) and Saber)
							end
						end
					elseif invokeServer("ProQuestProgress", "RichSon") == 1 then
						invokeServer("ProQuestProgress", "RichSon")
						wait(0.5)
						EquipTool("Relic")
						wait(0.5)
						fn2(CFrame.new(-1404.91504, 29.9773273, 3.80598116))
					end
				elseif game:GetService("Workspace").Enemies:FindFirstChild("Saber Expert") then
					for _, child in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
						if child:FindFirstChild("Humanoid") and child:FindFirstChild("HumanoidRootPart") and child.Humanoid.Health > 0 and child.Name == "Saber Expert" then
							repeat
								task.wait()
								EquipWeapon(getgenv().SelectWeapon)
								fn2(child.HumanoidRootPart.CFrame * CFrame.new(0, 35, 0))
							until not (not (child.Humanoid.Health <= 0) and Saber)
							if child.Humanoid.Health <= 0 then
								invokeServer("ProQuestProgress", "PlaceRelic")
							end
						end
					end
				elseif game:GetService("ReplicatedStorage"):FindFirstChild("Saber Expert") then
					for _, child in pairs(game:GetService("Workspace").Enemies:GetChildren()) do
						if child:FindFirstChild("Humanoid") and child:FindFirstChild("HumanoidRootPart") and child.Humanoid.Health > 0 and child.Name == "Saber Expert" then
							repeat
								task.wait()
								EquipWeapon(getgenv().SelectWeapon)
								fn2(child.HumanoidRootPart.CFrame * CFrame.new(0, 35, 0))
							until not (not (child.Humanoid.Health <= 0) and Saber)
							if child.Humanoid.Health <= 0 then
								invokeServer("ProQuestProgress", "PlaceRelic")
							end
						end
					end
				end
			end)
		end
	end
end)
spawn(function()
	while task.wait() do
		if Pole == true then
			local tbl = { "Thunder God" }
			if CheckMobCao(tbl) then
				local v_2 = CheckMobCao(tbl)
				if not v_2 or not DetectingPart(v_2) or not (v_2.Humanoid.Health > 0) then
					fn2(CFrame.new(-7748, 5606, -2305))
				else
					pcall(function()
						repeat
							task.wait()
							AutoHaki()
							EquipWeapon(getgenv().SelectWeapon)
							if not CheckW("ThorCloud") and not CheckW("Dust") then
								fn2(v_2.HumanoidRootPart.CFrame * CFrame.new(0, 35, 3))
							else
								fn2(v_2.HumanoidRootPart.CFrame * CFrame.new(0, 170, 3))
							end
						until not (not (v_2.Humanoid.Health <= 0) and Pole)
					end)
				end
			end
		end
	end
end)
spawn(function()
	pcall(function()
		while true do
			if not task.wait() then
				return
			end
			if Bartilo == true and AnDepZai2 then
				if game:GetService("Players").LocalPlayer.Data.Level.Value >= 800 and invokeServer("BartiloQuestProgress", "Bartilo") == 0 then
					if string.find(game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "Swan Pirates") and string.find(game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text, "50") and game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Visible == true then
						local tbl = { "Swan Pirate" }
						if CheckMobCao(tbl) then
							local v_2 = CheckMobCao(tbl)
							if not (not v_2 or not DetectingPart(v_2) or not (v_2.Humanoid.Health > 0)) then
								pcall(function()
									while true do
										task.wait()
										AttackMob(v_2)
										if not v_2.Parent or v_2.Humanoid.Health <= 0 or not Bartilo == false then
											break
										end
										if game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Visible == false then
											break
										end
									end
								end)
							end
						end
					else
						while true do
							fn2(CFrame.new(932, 156, 1180))
							task.wait()
							if not Bartilo then
								break
							end
							if (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(932, 156, 1180)).Magnitude <= 10 then
								break
							end
						end
					end
				elseif game:GetService("Players").LocalPlayer.Data.Level.Value >= 800 and invokeServer("BartiloQuestProgress", "Bartilo") == 1 then
					local tbl = { "Jeremy" }
					if CheckMobCao(tbl) then
						local v_2 = CheckMobCao(tbl)
						if v_2 and DetectingPart(v_2) and v_2.Humanoid.Health > 0 then
							pcall(function()
								repeat
									task.wait()
									AttackMob2(v_2)
								until not v_2.Parent or v_2.Humanoid.Health <= 0 or not Bartilo == false
							end)
						end
					elseif game:GetService("ReplicatedStorage"):FindFirstChild("Jeremy [Lv. 850] [Boss]") then
						while true do
							fn2(CFrame.new(-456, 73, 299))
							print("Bartilo")
							wait()
							if not Bartilo then
								break
							end
							if (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-456, 73, 299)).Magnitude <= 10 then
								break
							end
						end
						wait(1.1)
						invokeServer("BartiloQuestProgress", "Bartilo")
						taskwait(1)
						while true do
							fn2(CFrame.new(2099, 448, 648))
							wait()
							if not Bartilo then
								break
							end
							if (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(2099, 448, 648)).Magnitude <= 10 then
								break
							end
						end
						wait(2)
					else
						while true do
							fn2(CFrame.new(2099, 448, 648))
							task.wait()
							if not Bartilo then
								break
							end
							if (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(2099, 448, 648)).Magnitude <= 10 then
								break
							end
						end
					end
				elseif game:GetService("Players").LocalPlayer.Data.Level.Value >= 800 and invokeServer("BartiloQuestProgress", "Bartilo") == 2 then
					while true do
						fn2(CFrame.new(-1850, 13, 1750))
						task.wait()
						if not Bartilo then
							break
						end
						if (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-1850, 13, 1750)).Magnitude <= 10 then
							break
						end
					end
					wait(1)
					while true do
						fn2(CFrame.new(-1858, 19, 1712))
						task.wait()
						if not Bartilo then
							break
						end
						if (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-1858, 19, 1712)).Magnitude <= 10 then
							break
						end
					end
					wait(1)
					while true do
						fn2(CFrame.new(-1803, 16, 1750))
						task.wait()
						if not Bartilo then
							break
						end
						if (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-1803, 16, 1750)).Magnitude <= 10 then
							break
						end
					end
					wait(1)
					while true do
						fn2(CFrame.new(-1858, 16, 1724))
						task.wait()
						if not Bartilo then
							break
						end
						if (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-1858, 16, 1724)).Magnitude <= 10 then
							break
						end
					end
					wait(1)
					while true do
						fn2(CFrame.new(-1869, 15, 1681))
						task.wait()
						if not Bartilo then
							break
						end
						if (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-1869, 15, 1681)).Magnitude <= 10 then
							break
						end
					end
					wait(1)
					while true do
						fn2(CFrame.new(-1800, 16, 1684))
						task.wait()
						if not Bartilo then
							break
						end
						if (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-1800, 16, 1684)).Magnitude <= 10 then
							break
						end
					end
					task.wait(1)
					while true do
						fn2(CFrame.new(-1819, 14, 1717))
						task.wait()
						if not Bartilo then
							break
						end
						if (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-1819, 14, 1717)).Magnitude <= 10 then
							break
						end
					end
					task.wait(0.05)
					while true do
						fn2(CFrame.new(-1813, 14, 1724))
						task.wait()
						if not Bartilo then
							break
						end
						if (game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position - Vector3.new(-1813, 14, 1724)).Magnitude <= 10 then
							break
						end
					end
				end
			end
		end
	end)
end)
spawn(function()
	pcall(function()
		while task.wait() and AnDepZai2 do
			if EvoRace == true and not game:GetService("Players").LocalPlayer.Data.Race:FindFirstChild("Evolved") then
				if invokeServer("Alchemist", "1") == 0 then
					fn2(CFrame.new(-2779, 72, -3574))
					print("Evo Race")
					local v_2 = game
					if (Vector3.new(-2779, 72, -3574) - v_2:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 4 then
						wait(1.3)
						invokeServer("Alchemist", "2")
					end
				elseif invokeServer("Alchemist", "1") == 1 then
					pcall(function()
						if not CheckBalo("Flower 1") and not CheckBalo("Flower 1") then
							fn2(game:GetService("Workspace").Flower1.CFrame)
						elseif not CheckBalo("Flower 2") and not CheckBalo("Flower 2") then
							fn2(game:GetService("Workspace").Flower2.CFrame)
						elseif not CheckBalo("Flower 3") and not CheckBalo("Flower 3") then
							local tbl = { "Ship Officer", "Ship Steward", "Ship Engineer", "Ship Deckhand" }
							if CheckMobCao(tbl) then
								local v_2 = CheckMobCao(tbl)
								if v_2 and DetectingPart(v_2) and v_2.Humanoid.Health > 0 then
									pcall(function()
										repeat
											task.wait()
											AttackMob2(v_2)
										until not EvoRace or not v_2.Parent or v_2.Humanoid.Health <= 0
									end)
								end
							end
						else
							fn2(CFrame.new(911, 125, 33159))
						end
					end)
				elseif invokeServer("Alchemist", "1") == 2 then
					invokeServer("Alchemist", "3")
				end
			end
		end
	end)
end)
spawn(function()
	while wait() do
		pcall(function()
			if Factory == true and AnDepZai2 then
				local tbl = { "Core" }
				if CheckMobCao(tbl) then
					local v_2 = CheckMobCao(tbl)
					if not v_2 or not DetectingPart(v_2) or not (v_2.Humanoid.Health > 0) then
						fn2(CFrame.new(448, 199, -441))
					else
						pcall(function()
							repeat
								task.wait()
								AttackMob2(v_2)
							until v_2.Humanoid.Health <= 0 or Factory == false
						end)
					end
				end
			end
		end)
	end
end)
spawn(function()
	while task.wait() do
		if Ca == true then
			local tbl = { "Dough King" }
			if CheckMobCao(tbl) then
				local v_2 = CheckMobCao(tbl)
				if v_2 and DetectingPart(v_2) and v_2.Humanoid.Health > 0 then
					pcall(function()
						repeat
							task.wait()
							AttackMob2(v_2)
						until not v_2 or not Ca or v_2.Humanoid.Health <= 0
					end)
				end
			end
		end
	end
end)
DestroyLava = function()
	for _, descendant in pairs(game.Workspace:GetDescendants()) do
		if descendant.Name == "Lava" then
			descendant:Destroy()
		end
	end
	for _, descendant in pairs(game.ReplicatedStorage:GetDescendants()) do
		if descendant.Name == "Lava" then
			descendant:Destroy()
		end
	end
	local interiorLava = workspace.Map.PrehistoricIsland.Core:FindFirstChild("InteriorLava")
	if interiorLava then
		interiorLava:Destroy()
	end
end
PlayerLon = function()
	local list = {}
	local v_2 = pairs
	local Players = game:GetService("Players")
	for _, player in v_2(Players:GetPlayers()) do
		table.insert(list, player.Name)
	end
	return list
end
PlayerMain = VolcanoEvent:AddDropdown({
	Name = "Select Player",
	Options = PlayerLon(),
	Default = "AnBeo",
	Callback = function(arg)
		withfriend = arg
	end,
})
VolcanoEvent:AddButton({
	Name = "Refresh Player",
	Callback = function()
		PlayerMain:Refresh(PlayerLon())
	end,
})
VolcanoEvent:AddButton({
	Name = "Destroy Lava",
	Callback = function()
		DestroyLava()
	end,
})
VolcanoEvent:AddToggle({
	Name = "Find Prehistoric Island",
	Default = false,
	Callback = function(arg)
		findvolcano = arg
	end,
})
VolcanoEvent:AddToggle({
	Name = "Find Prehistoric With Friend",
	Default = false,
	Callback = function(arg)
		FindWithFriend = arg
	end,
})
spawn(function()
	while task.wait() do
		if FindWithFriend then
			if not (not game.Players:FindFirstChild(withfriend) or CheckDao()) then
				fn2(game.Players[withfriend].Character.HumanoidRootPart.CFrame * CFrame.new(0, 50, 0))
			elseif game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") and game:GetService("Workspace").Map.PrehistoricIsland:FindFirstChild("Core") and game:GetService("Workspace").Map.PrehistoricIsland.Core:FindFirstChild("PrehistoricRelic") and game:GetService("Workspace").Map.PrehistoricIsland.Core.PrehistoricRelic:FindFirstChild("Skull") then
				fn2(CFrame.new(game:GetService("Workspace").Map.PrehistoricIsland.Core.PrehistoricRelic.Skull.Position))
			end
		end
	end
end)
VolcanoEvent:AddToggle({
	Name = "Path Volcano Island",
	Default = false,
	Callback = function(arg)
		pathvolcano = arg
	end,
})
VolcanoEvent:AddToggle({
	Name = "Collect Dino Bone",
	Default = false,
	Callback = function(arg)
		DinoBone = arg
	end,
})
spawn(function()
	while task.wait() do
		if DinoBone and workspace:FindFirstChild("DinoBone") and not game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible == true then
			fn2(workspace:FindFirstChild("DinoBone").CFrame)
		end
	end
end)
VolcanoEvent:AddToggle({
	Name = "Kill Aura",
	Default = false,
	Callback = function(killAura)
		_G.Kill_Aura = killAura
	end,
})
SeaEventTren:AddToggle({
	Name = "Find Leviathan",
	Default = false,
	Callback = function(arg)
		findleviatthan = arg
	end,
})
spawn(function()
	pcall(function()
		while wait() do
			if _G.Kill_Aura then
				for _, descendant in pairs(game:GetService("Workspace").Enemies:GetDescendants()) do
					if descendant:FindFirstChild("Humanoid") and descendant:FindFirstChild("HumanoidRootPart") and descendant.Humanoid.Health > 0 then
						pcall(function()
							repeat
								wait()
								descendant.Humanoid.Health = 0
								descendant.Humanoid:ChangeState(14)
								descendant.HumanoidRootPart.CanCollide = false
								descendant.Humanoid.JumpPower = 0
								descendant.Humanoid.WalkSpeed = 0
								descendant.HumanoidRootPart.Size = Vector3.new(50, 50, 50)
							until not _G.Kill_Aura or not descendant.Parent or descendant.Humanoid.Health <= 0
						end)
					end
				end
			end
		end
	end)
end)
spawn(function()
	while task.wait() do
		pcall(function()
			if pathvolcano == true then
				for _, child in pairs(workspace.Map.PrehistoricIsland.Core.VolcanoRocks:GetChildren()) do
					if child.Name == "Rock" then
						for _, child2 in pairs(child:GetChildren()) do
							if child2.Name == "volcanorock" and child2.BrickColor == BrickColor.new("Bright red") then
								repeat
									task.wait()
									fn2(child2.CFrame)
								until not pathvolcano
							end
						end
					end
				end
			end
		end)
	end
end)
SeaEventTren:AddToggle({
	Name = "Tween To Frozen Dimension",
	Default = false,
	Callback = function(arg)
		FrozenDimension = arg
	end,
})
SeaEventTren:AddToggle({
	Name = "Tween To Heart Leviathan",
	Default = false,
	Callback = function(arg)
		Heart = arg
	end,
})
SeaEventTren:AddToggle({
	Name = "Auto Leviathan",
	Default = false,
	Callback = function(killLeviathan)
		_G.KillLeviathan = killLeviathan
	end,
})
SeaEventTren:AddButton({
	Name = "Teleport Boat",
	Callback = function()
		BoatTP()
	end,
})
spawn(function()
	while task.wait() do
		pcall(function()
			if Heart and game:GetService("Workspace").Map.FrozenHeart:FindFirstChild("Cube") then
				fn2(game:GetService("Workspace").Map.FrozenHeart:FindFirstChild("Cube").CFrame)
			end
		end)
	end
end)
Racev4:AddDropdown({
	Name = "Select Mode",
	Options = { "Acient One", "Race Door", "Clock" },
	Default = "Race Door",
	Callback = function(arg)
		SelectModeTween = arg
	end,
})
Racev4:AddToggle({
	Name = "Start Teleport",
	Default = false,
	Callback = function(arg)
		bay = arg
	end,
})
Racev4:AddToggle({
	Name = "Auto Trial",
	Default = false,
	Callback = function(arg)
		attrial = arg
	end,
})
Racev4:AddToggle({
	Name = "Auto Reset After Trial",
	Default = false,
	Callback = function(arg)
		Autodieafter = arg
	end,
})
spawn(function()
	while task.wait(1) do
		if Autodieafter then
			local templeOfTime = game:GetService("Workspace").Map["Temple of Time"]
			local localPlayer5 = game:GetService("Players").LocalPlayer
			if templeOfTime.FFABorder.Forcefield.Transparency < 1 and localPlayer5.PlayerGui.Main.Timer.Visible then
				local humanoid = localPlayer5.Character:FindFirstChild("Humanoid")
				if humanoid then
					humanoid.Health = 0
				end
			end
		end
	end
end)
Racev4:AddToggle({
	Name = "Auto Turn Race V3",
	Default = false,
	Callback = function(arg)
		AutoTurnRace = arg
	end,
})
CheckMultiAccount = function()
	local tbl = {}
	local v_2 = pairs
	local Players = game:GetService("Players")
	for _, child in v_2(Players:GetChildren()) do
		if child.Name ~= localPlayer4.Name then
			tbl[child.Name] = child.Data.Race.Value
		end
	end
	return tbl
end
spawn(function()
	while task.wait() do
		if AutoTurnRace then
			pcall(function()
				local v_2 = next
				local v_3, v_4 = CheckMultiAccount()
				for k, value2 in v_2, v_3, v_4 do
					local v_5 = next
					local children, v_6 = game.Workspace.Characters:GetChildren()
					for _, value3 in v_5, children, v_6 do
						if k == value3.Name and value3.HumanoidRootPart:FindFirstChild("LightningActive") and (value3.HumanoidRootPart.Position - game:GetService("Workspace").Map["Temple of Time"][value2 .. "Corridor"].Door.Door.RightDoor.Union.Position).Magnitude <= 1000 then
							print("Me May Beo")
							game:GetService("VirtualInputManager"):SendKeyEvent(true, "T", false, game)
							task.wait()
							game:GetService("VirtualInputManager"):SendKeyEvent(false, "T", false, game)
						end
					end
				end
			end)
		end
	end
end)
Racev4:AddToggle({
	Name = "Auto Train",
	Default = false,
	Callback = function(arg)
		Train = arg
	end,
})
Racev4:AddToggle({
	Name = "Auto Choose Gear",
	Default = false,
	Callback = function(arg)
		ChooseGear = arg
	end,
})
Racev4:AddToggle({
	Name = "Auto Kill After Trial",
	Default = false,
	Callback = function(killV4)
		_G.Kill_V4 = killV4
	end,
})
Racev4:AddToggle({
	Name = "Auto Buy Train",
	Default = false,
	Callback = function(arg)
		BuyTrain = arg
	end,
})
Sett:AddToggle({
	Name = "Skill Z",
	Default = false,
	Callback = function(arg)
		z = arg
	end,
})
Sett:AddToggle({
	Name = "Skill X",
	Default = false,
	Callback = function(arg)
		x = arg
	end,
})
Sett:AddToggle({
	Name = "Skill C",
	Default = false,
	Callback = function(arg)
		c = arg
	end,
})
gatcan:AddButton({
	Name = "No Fog",
	Callback = function()
		NoFog()
	end,
})
gatcan:AddButton({
	Name = "Remove Effect Race",
	Callback = function()
		RemoveRace()
	end,
})
gatcan:AddToggle({
	Name = "Auto Mirage",
	Default = false,
	Callback = function(arg)
		Mirage = arg
	end,
})
gatcan:AddToggle({
	Name = "Auto Pull Level",
	Default = false,
	Callback = function(arg)
		PullLv = arg
	end,
})
DetectGearUp = function()
	local v_2 = next
	local children, v_3 = workspace.Map["Temple of Time"].InnerClock:GetChildren()
	for _, value2 in v_2, children, v_3 do
		if value2:IsA("MeshPart") and value2:FindFirstChild("Highlight") and value2.Highlight.FillTransparency == 1 then
			return value2.Name
		end
	end
end
spawn(function()
	while task.wait() do
		pcall(function()
			if ChooseGear then
				local TempleClock = invokeServer("TempleClock", "Check")
				if not TempleClock or not TempleClock.HadPoint then
					if game:GetService("Players").LocalPlayer.PlayerGui.TempleGui.Enabled then
						getsenv(game:GetService("Players").LocalPlayer.PlayerGui.TempleGui.LocalScriptTemple):EaseOut()
					end
				elseif DetectGearUp() then
					invokeServer("TempleClock", "SpendPoint", DetectGearUp(), "Omega")
					invokeServer("TempleClock", "SpendPoint", DetectGearUp(), "Alpha")
				else
					getsenv(game:GetService("Players").LocalPlayer.PlayerGui.TempleGui.LocalScriptTemple):EaseIn()
				end
			end
		end)
	end
end)
RemoveRace = function()
	loadstring(game:HttpGet("https://raw.githubusercontent.com/AnDepZaiHub/AnDepZaiHubBeta/refs/heads/main/Cccc.lua"))()
end
NoFog = function()
	local lighting = game.Lighting
	lighting.FogEnd = 100000
	for _, descendant in pairs(lighting:GetDescendants()) do
		if descendant:IsA("Atmosphere") then
			descendant:Destroy()
		end
	end
end
Acient = function()
	fn2(CFrame.new(28981, 14888, -120))
end
spawn(function()
	while task.wait() do
		if game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible == false then
			if SelectModeTween == "Race Door" and bay and AnDepZai3 then
				Racedoor()
			elseif SelectModeTween == "Clock" and bay and AnDepZai3 then
				GanGear()
			elseif SelectModeTween == "Acient One" and bay and AnDepZai3 then
				Acient()
			end
		end
	end
end)
game:GetService("VirtualInputManager")
CFrame.new(-20021, 10090, -16)
spawn(function()
	while task.wait() do
		pcall(function()
			if MethodWeapon and attrial and game:GetService("Workspace").Map:FindFirstChild("FishmanTrial") then
				for _, child in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
					if child.ClassName == "Tool" and child.Name ~= "Water Body" and child.Name ~= "Summon Sea Beast" then
						EquipTool(child.Name)
						task.wait(1.5)
					end
				end
			end
		end)
	end
end)
UseSkillTrial = function()
	sendkey("Z", 0.01)
	sendkey("X", 0.01)
	sendkey("C", 0.01)
	sendkey("F", 0.01)
end
spawn(function()
	while task.wait() do
		pcall(function()
			if attrial == true then
				pcall(function()
					if value == "Human" or value == "Ghoul" then
						for _, descendant in pairs(game.Workspace.Enemies:GetDescendants()) do
							if descendant:FindFirstChild("Humanoid") and descendant:FindFirstChild("HumanoidRootPart") and descendant.Humanoid.Health > 0 then
								pcall(function()
									repeat
										task.wait()
										descendant.Humanoid.Health = 0
										descendant.Humanoid.JumpPower = 0
										descendant.Humanoid.WalkSpeed = 0
										descendant.HumanoidRootPart.Size = Vector3.new(50, 50, 50)
									until not attrial or not descendant.Parent or descendant.Humanoid.Health <= 0
								end)
							end
						end
					elseif value == "Fishman" and game:GetService("Workspace").Map:FindFirstChild("FishmanTrial") then
						pcall(function()
							for _, child in pairs(game:GetService("Workspace").SeaBeasts:GetChildren()) do
								if child:FindFirstChild("HumanoidRootPart") and (child:FindFirstChild("HumanoidRootPart").Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 800 then
									fn2(child:FindFirstChild("HumanoidRootPart").CFrame * CFrame.new(0, 450, 0))
									MethodWeapon = true
									UseSkillTrial()
								end
							end
						end)
					elseif value == "Mink" then
						pcall(function()
							local v_2 = pairs
							local Workspace = game:GetService("Workspace")
							for _, child in v_2(Workspace:GetChildren()) do
								if child.Name == "StartPoint" and (child.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 3000 then
									game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = child.CFrame
								end
							end
						end)
					elseif value == "Skypiea" then
						pcall(function()
							for _, descendant in pairs(game:GetService("Workspace").Map.SkyTrial.Model:GetDescendants()) do
								if descendant.Name == "snowisland_Cylinder.081" and (descendant.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 3000 then
									game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = descendant.CFrame
								end
							end
						end)
					elseif value == "Cyborg" and game:GetService("Workspace").Map:FindFirstChild("CyborgTrial") then
						pcall(function()
							if (game:GetService("Workspace").Map:FindFirstChild("CyborgTrial"):GetModelCFrame().Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 1000 then
								fn2(game:GetService("Workspace").Map.CyborgTrial:GetModelCFrame() * CFrame.new(1, 80, 0))
							end
						end)
					end
					return
				end)
			end
		end)
	end
end)
local tbl = { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy" }
spawn(function()
	while task.wait() do
		if Train == true then
			GetQuestTitle = game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest.Container.QuestTitle.Title
			GetQuest = game:GetService("Players").LocalPlayer.PlayerGui.Main.Quest
			MyLevel = game.Players.LocalPlayer.Data.Level.Value
			LevelFarm = 1
			Monster = "Living Zombie [Lv. 2000]"
			NameQuest = "HauntedQuest1"
			LevelQuest = 2
			NameCheckQuest = "Living Zombie"
			CFrameMyMon = CFrame.new(-10144, 140, 5932)
			CFrameQuest = CFrame.new(-9482, 142, 5567)
			if not string.find(GetQuestTitle.Text, NameCheckQuest) and GetQuestWhenFarm == true then
				invokeServer("AbandonQuest")
			end
			if GetQuest.Visible == false and GetQuestWhenFarm == true then
				Questtween = fn2(CFrameQuest)
				if (CFrameQuest.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).magnitude <= 150 then
					if Questtween then
						Questtween:Stop()
					end
					game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrameQuest
					task.wait(0.1)
					invokeServer("StartQuest", NameQuest, LevelQuest)
				end
			elseif GetQuest.Visible == true or GetQuestWhenFarm == false then
				if CheckMobCao(tbl) then
					local v_2 = CheckMobCao(tbl)
					if DetectingPart(v_2) and v_2.Humanoid.Health > 0 then
						pcall(function()
							repeat
								task.wait()
								AttackMob(v_2)
								Racev4 = true
								BuyTrain = true
							until not Train or v_2.Humanoid.Health <= 0
							BuyTrain = false
							Racev4 = false
						end)
					end
				else
					Racev4 = false
					BuyTrain = false
					fn2(CFrame.new(-9506, 172, 6117))
				end
			end
		end
	end
end)
spawn(function()
	pcall(function()
		while wait(5) do
			if BuyTrain then
				invokeServer("UpgradeRace", "Buy")
			end
		end
	end)
end)
spawn(function()
	while task.wait() do
		if _G.Kill_V4 and AnDepZai3 then
			pcall(function()
				if game:GetService("Workspace").Map["Temple of Time"].FFABorder.Forcefield.Transparency < 1 and game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible == true then
					for _, child in pairs(game.Workspace.Characters:GetChildren()) do
						if child.Name ~= game.Players.LocalPlayer.Name and child.Humanoid.Health > 0 and child:FindFirstChild("HumanoidRootPart") and child.Parent and (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - child.HumanoidRootPart.Position).Magnitude <= 230 then
							repeat
								task.wait()
								AutoHaki()
								EquipWeapon(getgenv().SelectWeapon)
								fn2(child.HumanoidRootPart.CFrame * CFrame.new(1, 1, 2))
								if z then
									sendkey("Z", 0.01)
								end
								if x then
									sendkey("X", 0.01)
								end
								if c then
									sendkey("X", 0.01)
								end
							until _G.Kill_V4 == false or child.Humanoid.Health <= 0 or not child.Parent or not child:FindFirstChild("HumanoidRootPart") or not child:FindFirstChild("Humanoid")
						end
					end
				end
			end)
		end
	end
end)
function7 = function()
	local clockTime = game.Lighting.ClockTime
	local str
	if not (clockTime >= 18) and not (clockTime < 5) then
		str = "Day"
	else
		str = "Night"
	end
	return str
end
spawn(function()
	while task.wait() do
		pcall(function()
			if Mirage then
				fn2(game:GetService("Workspace").Map:FindFirstChild("MysticIsland").WorldPivot * CFrame.new(0, 500, 0))
			end
		end)
	end
end)
spawn(function()
	while task.wait() do
		pcall(function()
			if PullLv and not game:GetService("ReplicatedStorage"):WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("CheckTempleDoor") then
				local RaceV4Progress = invokeServer("RaceV4Progress", "Check")
				if RaceV4Progress == 1 then
					invokeServer("RaceV4Progress", "Teleport")
				elseif RaceV4Progress == 2 then
					fn2(CFrame.new(2956.78, 2281.85, -7217.63))
					if (CFrame.new(2956.78, 2281.85, -7217.63).Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude < 8 then
						invokeServer("RaceV4Progress", "TeleportBack")
					end
				elseif RaceV4Progress == 3 then
					invokeServer("RaceV4Progress", "Continue")
				elseif game:GetService("Workspace").Map:FindFirstChild("MysticIsland") then
					local n = game:GetService("Workspace").Map:FindFirstChild("MysticIsland").WorldPivot * CFrame.new(0, 500, 0)
					if (n.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude <= 25 then
						task.wait(0.01)
						if function7() == "Night" then
							game.Lighting.Sky.MoonAngularSize = 100
							workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, game:GetService("Lighting"):GetMoonDirection() + workspace.CurrentCamera.CFrame.Position)
							wait(1)
							sendkey("T", 1)
							for _, child in pairs(game:GetService("Workspace").Map.MysticIsland:GetChildren()) do
								if child.ClassName == "MeshPart" and child.Name == "Part" and child.Transparency == 0 then
									repeat
										wait(0.2)
										fn2(child.CFrame)
										wait(0.5)
										sendkey("Space", 0.5)
									until child.Transparency == 1
									wait(0.5)
									invokeServer("CheckTempleDoor")
								end
							end
						end
					else
						fn2(n)
					end
				end
			end
		end)
	end
end)
spawn(function()
	pcall(function()
		while task.wait() do
			if FrozenDimension and game.Workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") then
				fn2(workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension").CFrame * CFrame.new(0, 250, 0))
			end
		end
	end)
end)
spawn(function()
	while wait() do
		pcall(function()
			for _, child in pairs(game:GetService("Workspace").Boats:GetChildren()) do
				for _, descendant in pairs(game:GetService("Workspace").Boats[child.Name]:GetDescendants()) do
					if descendant:IsA("BasePart") then
						if not findvolcano and not findleviatthan then
							descendant.CanCollide = true
						else
							descendant.CanCollide = false
						end
					end
				end
			end
		end)
	end
end)
CheckDao = function()
	if not game.Workspace._WorldOrigin.Locations:FindFirstChild("Frozen Dimension") and not game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") then
		return false
	end
	return true
end
spawn(function()
	while task.wait() do
		if findvolcano then
			if not checkboat() and not CheckDao() then
				local cframe = CFrame.new(-16924, 9, 434)
				if (cframe.Position - localPlayer4.Character.HumanoidRootPart.Position).Magnitude > 8 then
					fn2(cframe)
				elseif not checkboat() then
					invokeServer("BuyBoat", "PirateGrandBrigade")
				end
			elseif not localPlayer4.Character.Humanoid.Sit and not CheckDao() then
				fn2(checkboat().VehicleSeat.CFrame)
			elseif localPlayer4.Character.Humanoid.Sit == true and not CheckDao() then
				for _, child in pairs(game:GetService("Workspace").Boats:GetChildren()) do
					if child:FindFirstChild("VehicleSeat") then
						child.VehicleSeat.MaxSpeed = 350
						game:GetService("VirtualInputManager"):SendKeyEvent(true, "W", false, game)
					end
				end
			elseif not (not CheckDao() or localPlayer4.Character.Humanoid.Sit ~= true) then
				game:GetService("VirtualInputManager"):SendKeyEvent(true, "Space", false, game)
				wait(0.05)
				game:GetService("VirtualInputManager"):SendKeyEvent(false, "Space", false, game)
			elseif game:GetService("Workspace").Map:FindFirstChild("PrehistoricIsland") and game:GetService("Workspace").Map.PrehistoricIsland:FindFirstChild("Core") and game:GetService("Workspace").Map.PrehistoricIsland.Core:FindFirstChild("PrehistoricRelic") and game:GetService("Workspace").Map.PrehistoricIsland.Core.PrehistoricRelic:FindFirstChild("Skull") then
				fn2(CFrame.new(game:GetService("Workspace").Map.PrehistoricIsland.Core.PrehistoricRelic.Skull.Position))
			end
		end
	end
end)
spawn(function()
	while task.wait() do
		if findleviatthan then
			if not checkboat() and not CheckDao() then
				local cframe = CFrame.new(-16924, 9, 434)
				if (cframe.Position - localPlayer4.Character.HumanoidRootPart.Position).Magnitude > 8 then
					fn2(cframe)
				else
					invokeServer("BuyBoat", "PirateGrandBrigade")
					task.wait(3)
				end
			elseif not localPlayer4.Character.Humanoid.Sit and not CheckDao() then
				fn2(checkboat().VehicleSeat.CFrame)
			elseif localPlayer4.Character.Humanoid.Sit == true and not CheckDao() then
				for _, child in pairs(game:GetService("Workspace").Boats:GetChildren()) do
					if child:FindFirstChild("VehicleSeat") then
						child.VehicleSeat.MaxSpeed = 350
						game:GetService("VirtualInputManager"):SendKeyEvent(true, "W", false, game)
					end
				end
			end
		end
	end
end)
BoatTP = function()
	game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = checkboat().VehicleSeat.CFrame
end
spawn(function(...)
	local v_2 = getrawmetatable(game)
	local namecall = v_2.__namecall
	setreadonly(v_2, false)
	v_2.__namecall = newcclosure(function(...)
		local v_3 = getnamecallmethod()
		local tbl2 = { ... }
		if not (tostring(v_3) == "FireServer" and tostring(tbl2[1]) == "RemoteEvent" and tostring(tbl2[2]) ~= "true" and tostring(tbl2[2]) ~= "false" and UseSkill) then
			return namecall(...)
		end
		if type(tbl2[2]) == "vector" then
			tbl2[2] = PositionMob
		else
			tbl2[2] = CFrame.new(PositionMob)
		end
		return namecall(unpack(tbl2))
	end)
end)
spawn(function()
	while wait() do
		if _G.KillLeviathan then
			pcall(function()
				for _, child in pairs(game:GetService("Workspace").SeaBeasts:GetChildren()) do
					if child.Name == "Leviathan Segment" and child:FindFirstChild("HumanoidRootPart") then
						repeat
							task.wait()
							fn2(child.HumanoidRootPart.CFrame * CFrame.new(0, 180, 0))
							AutoHaki()
							MethodWeapon = true
							PositionMob = child.HumanoidRootPart
							UseSkill = true
							UseSkillTrial()
						until not child:FindFirstChild("HumanoidRootPart") or not _G.KillLeviathan
						UseSkill = false
					elseif child.Name == "Leviathan" and child:FindFirstChild("HumanoidRootPart") then
						repeat
							wait()
							fn2(child.HumanoidRootPart.CFrame * CFrame.new(0, 180, 0))
							AutoHaki()
							MethodWeapon = true
							PositionMob = child.HumanoidRootPart
							UseSkill = true
							UseSkillTrial()
						until not child:FindFirstChild("HumanoidRootPart") or not _G.KillLeviathan
						UseSkill = false
					end
				end
			end)
		end
	end
end)
Lag:AddToggle({
	Name = "Disable Damage",
	Default = true,
	Callback = function(arg)
		removedame = arg
	end,
})
Lag:AddToggle({
	Name = "Disable Notifications",
	Default = false,
	Callback = function(arg)
		removenotify = arg
	end,
})
spawn(function()
	while task.wait() do
		if removedame then
			game:GetService("ReplicatedStorage").Assets.GUI.DamageCounter.Enabled = false
		else
			game:GetService("ReplicatedStorage").Assets.GUI.DamageCounter.Enabled = true
		end
		if removenotify then
			game.Players.LocalPlayer.PlayerGui.Notifications.Enabled = false
		else
			game.Players.LocalPlayer.PlayerGui.Notifications.Enabled = true
		end
	end
end)
loadstring(game:HttpGet("https://raw.githubusercontent.com/AnDepZaiHub/AnDepZaiHubBeta/refs/heads/main/Protected_4412206212262220.txt"))()
ESP:AddToggle({
	Name = "Esp Fruit",
	Default = false,
	Callback = function(arg)
		DevilFruitESP = arg
		while DevilFruitESP do
			task.wait()
			UpdateDevilChams()
		end
	end,
})
SelectChip = selectraids or ""
Raidslist = {}
RaidsModule = require(game.ReplicatedStorage.Raids)
for _, raid in pairs(RaidsModule.raids) do
	table.insert(Raidslist, raid)
end
for _, advancedRaid in pairs(RaidsModule.advancedRaids) do
	table.insert(Raidslist, advancedRaid)
end
Raid:AddDropdown({
	Name = "Select Chip",
	Options = Raidslist,
	Default = "AnBeo",
	Callback = function(arg)
		SelectChip = arg
	end,
})
Raid:AddToggle({
	Name = "Auto Buy Chip",
	Default = false,
	Callback = function(arg)
		Chip = arg
	end,
})
Raid:AddToggle({
	Name = "Auto Start Raid",
	Default = false,
	Callback = function(arg)
		StartRaid = arg
	end,
})
Raid:AddToggle({
	Name = "Auto Raid",
	Default = false,
	Callback = function(arg)
		AutoNextIsland = arg
	end,
})
Raid:AddToggle({
	Name = "Auto Awakening Fruit",
	Default = false,
	Callback = function(arg)
		Awakening = arg
	end,
})
Raid:AddToggle({
	Name = "Auto Unstore Fruit Under 1M",
	Default = false,
	Callback = function(arg)
		UnstoreFruit1M = arg
	end,
})
spawn(function()
	while task.wait() do
		if Awakening then
			invokeServer("Awakener", "Awaken")
		end
	end
end)
spawn(function()
	while wait() do
		if StartRaid and game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible == false and (not game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Island 1") and CheckBalo("Special Microchip") or CheckBalo("Special Microchip")) then
			if AnDepZai2 then
				fireclickdetector(game:GetService("Workspace").Map.CircleIsland.RaidSummon2.Button.Main.ClickDetector)
			elseif AnDepZai3 then
				fireclickdetector(game:GetService("Workspace").Map["Boat Castle"].RaidSummon2.Button.Main.ClickDetector)
			end
		end
	end
end)
Check_Fruit_Inventory = function()
	local localPlayer5 = game.Players.LocalPlayer
	local children = localPlayer5.Backpack:GetChildren()
	for i = 1, #children do
		if children[i].Name:lower():find("fruit") then
			return true
		end
	end
	local children2 = localPlayer5.Character:GetChildren()
	local n = 1
	local n2 = #children2
	local n3 = 1
	local n4 = n2 + 0
	local n5 = n - n3
	n5 += n3
	if n <= n2 then
		local v_2 = n
		while true do
			local v_3 = children2[v_2]
			if v_3:IsA("Tool") and v_3.Name:lower():find("fruit") then
				break
			end
			n5 += n3
			if not (n5 <= n4) then
				return
			end
			v_2 = n5
		end
		return true
	end
end
spawn(function()
	while task.wait() do
		if not (not UnstoreFruit1M or Check_Fruit_Inventory()) then
			for _, value2 in pairs(invokeServer("getInventory")) do
				if value2.Type == "Blox Fruit" and not Check_Fruit_Inventory() and value2.Rarity and not Check_Fruit_Inventory() and value2.Rarity <= 2 and not Check_Fruit_Inventory() then
					invokeServer("LoadFruit", value2.Name)
					task.wait(2)
				end
			end
		end
	end
end)
spawn(function()
	while wait() do
		if Chip then
			if CheckBalo("Special Microchip") then
				if CheckBalo("Special Microchip") then
					continue
				end
				if game:GetService("Workspace")._WorldOrigin.Locations:FindFirstChild("Island 1") then
					continue
				end
			end
			invokeServer("RaidsNpc", "Select", SelectChip)
		end
	end
end)
spawn(function()
	while task.wait() do
		if AutoNextIsland and game:GetService("Players").LocalPlayer.PlayerGui.Main.TopHUDList.RaidTimer.Visible == true then
			pcall(function()
				Island = game:GetService("Workspace")._WorldOrigin.Locations
				v = CheckMobInRaid()
				if v then
					if v and DetectingPart(v) and v.Humanoid.Health > 0 then
						repeat
							task.wait()
							AttackMob2(v)
						until not v or not AutoNextIsland or v.Humanoid.Health <= 0
					end
				elseif Island:FindFirstChild("Island 5") then
					fn2(Island:FindFirstChild("Island 5").CFrame * CFrame.new(0, 70, 100))
				elseif Island:FindFirstChild("Island 4") then
					fn2(Island:FindFirstChild("Island 4").CFrame * CFrame.new(0, 70, 100))
				elseif Island:FindFirstChild("Island 3") then
					fn2(Island:FindFirstChild("Island 3").CFrame * CFrame.new(0, 70, 100))
				elseif Island:FindFirstChild("Island 2") then
					fn2(Island:FindFirstChild("Island 2").CFrame * CFrame.new(0, 70, 100))
				elseif Island:FindFirstChild("Island 1") then
					fn2(Island:FindFirstChild("Island 1").CFrame * CFrame.new(0, 70, 100))
				end
			end)
		end
	end
end)
Vi:AddToggle({
	Name = "WalkSpeed",
	Default = false,
	Callback = function(arg)
		WalkspeedToggle = arg
	end,
})
Vi:AddSlider({
	Name = "Walkspeed Slider",
	Max = 1000,
	Min = 100,
	Default = 300,
	Callback = function(arg)
		walkspeed = arg
	end,
})
task.spawn(function()
	local v_2 = nil
	v_2 = hookmetamethod(game.Players.LocalPlayer, "__newindex", function(arg, arg2, arg3)
		if tostring(arg) == "Humanoid" and arg2 == "WalkSpeed" then
			return v_2(arg, arg2, WalkspeedToggle and walkspeed or arg3)
		end
		return v_2(arg, arg2, arg3)
	end)
end)
ShopLon:AddToggle({
	Name = "Buy Haki Legendary",
	Default = false,
	Callback = function(arg)
		BuyHaki = arg
		task.spawn(function()
			while BuyHaki do
				task.wait(0.5)
				pcall(function()
					invokeServer("ColorsDealer", "1")
					invokeServer("ColorsDealer", "2")
				end)
			end
		end)
	end,
})
ShopLon:AddToggle({
	Name = "Auto Random Bone",
	Default = false,
	Callback = function(arg)
		BoneRd = arg
		task.spawn(function()
			while BoneRd do
				task.wait(0.5)
				pcall(function()
					invokeServer("Bones", "Buy", 1, 1)
				end)
			end
		end)
	end,
})
ShopLon:AddToggle({
	Name = "Auto Buy Sword Legendary",
	Default = false,
	Callback = function(arg)
		SwordLegend = arg
		task.spawn(function()
			while SwordLegend do
				task.wait(0.5)
				pcall(function()
					invokeServer("LegendarySwordDealer", "1")
					invokeServer("LegendarySwordDealer", "2")
					invokeServer("LegendarySwordDealer", "3")
				end)
			end
		end)
	end,
})
Fru:AddToggle({
	Name = "Auto Random Fruit",
	Default = false,
	Callback = function(arg)
		SwordLegend = arg
		task.spawn(function()
			if SwordLegend then
				repeat
					task.wait(0.5)
					invokeServer("Cousin", "Buy")
				until not SwordLegend
			end
		end)
	end,
})
loadstring(game:HttpGet("https://raw.githubusercontent.com/AnDepZaiHub/AnDepZaiHubBeta/refs/heads/main/Cccccc.lua"))()
