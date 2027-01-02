ocal v, v2, v3, v4, v5, v6, v7, v8 = ...
while true do
	wait()
	if game:IsLoaded() and game.Players.LocalPlayer then
		break
	end
end
local settings = {}
local HttpService = game:GetService("HttpService")
local str = game.Players.LocalPlayer.Name .. "-BFPVP.json"
SaveSettings = function(arg, arg2)
	if arg ~= nil then
		settings[arg] = arg2
	end
	if not isfolder("Banana Cat Hub") then
		makefolder("Banana Cat Hub")
	end
	writefile("Banana Cat Hub" .. "/" .. str, HttpService:JSONEncode(settings))
end
if getgenv().Config then
	settings = getgenv().Config
	SaveSettings()
end
ReadSetting = function()
	local ok, result = pcall(function()
		if not isfolder("Banana Cat Hub") then
			makefolder("Banana Cat Hub")
		end
		return HttpService:JSONDecode(readfile("Banana Cat Hub" .. "/" .. str))
	end)
	if ok then
		return result
	end
	SaveSettings()
	return ReadSetting()
end
settings = ReadSetting()
getgenv().Settings = settings
repeat
	wait()
until game:FindFirstChild("CoreGui")
repeat
	wait()
until not game:GetService("Players").LocalPlayer.PlayerGui:FindFirstChild("LoadingScreen")
while true do
	wait()
	if game:IsLoaded() and game.Players.LocalPlayer:FindFirstChild("DataLoaded") then
		break
	end
end
getgenv().ExploitReq = syn and syn.request or identifyexecutor() == "Fluxus" and request or http_request or http.request or requests
local flag = false
local function fn(arg)
	script_key = arg
	local v9 = ExploitReq({ Url = "https://raw.banana-hub.xyz/v2/zc9qphwbns", Method = "GET" })
	if v9.StatusCode == 200 then
		local v10 = nil
		local v11 = nil
		local v12 = nil
		if lrm_load_script then
			lrm_load_script("a96212d940e603065525fc4e0c55207a")
			while wait(1) do
			end
		end
		is_from_loader = { Mode = "fastload" }
		local n = 0.03
		l_fastload_enabled = function(arg2)
			if arg2 == "flush" then
				wait(n)
				n += 2
				local chunk = nil
				local response = nil
				local ok, result = pcall(function()
					response = game:HttpGet("https://api.luarmor.net/files/v3/l/a96212d940e603065525fc4e0c55207a.lua")
					pcall(writefile, "a96212d940e603065525fc4e0c55207a-cache.lua", "-- " .. "This file is licensed with Luarmor. You must use the actual loadstring to execute this script. Do not run this file directly. Always use the loadstring." .. [[

 if not is_from_loader then warn('Use the loadstring, do not run this directly') return end;
 ]] .. response)
					wait(0.1)
					chunk = loadstring(response)
				end)
				if not ok or not chunk then
					pcall(writefile, "lrm-err-loader-log-httpresp.txt", tostring(response))
					warn("Error while executing loader. Err:" .. tostring(result) .. " See lrm-err-loader-log-httpresp.txt in your workspace.")
					return
				end
				local v13, v14, v15 = chunk(is_from_loader)
				v10 = v13
				v11 = v14
				v12 = v15
			elseif arg2 == "rl" then
				pcall(writefile, "a96212d940e603065525fc4e0c55207a-cache.lua", "recache required")
				wait(0.2)
				pcall(delfile, "a96212d940e603065525fc4e0c55207a-cache.lua")
			end
		end
		local lua = nil
		local ok, result = pcall(function()
			lua = readfile("a96212d940e603065525fc4e0c55207a-cache.lua")
			if lua and not (#lua < 5) then
				lua = loadstring(lua)
				return
			end
			lua = nil
		end)
		if not ok or not lua then
			l_fastload_enabled("flush")
		else
			v10, v11, v12 = lua(is_from_loader)
		end
		if v11 == "bcho" and v12 == "bejo" then
			print("whitelist success")
			flag = true
			return
		end
		pcall(delfile, "a96212d940e603065525fc4e0c55207a-cache.lua")
		if v11 then
			return plr:Kick("Data mismatch (" .. tostring(v11) .. ")")
		end
		return plr:Kick("Failed to authenticate via Luarmor\nExecutor not supported?")
	end
	plr:Kick("Error: " .. v9.StatusCode .. "\nMessage: " .. game:GetService("HttpService"):JSONDecode(v9.Body).message)
end
local function fn2()
	local now = tick()
	if not getgenv().Key then
		return warn("send your key pls!")
	end
	if #getgenv().Key ~= 24 then
		return warn("send your key pls!")
	end
	loadstring("--")()
	loadstring("getgenv().ditconmemaythangsvvando = true")()
	if not (getgenv().ditconmemaythangsvvando) then
		while true do
		end
	end
	local request_ = syn and syn.request or identifyexecutor() == "Fluxus" and request or http_request or http.request or requests
	local function fn3()
		local str2 = ""
		for i = 1, 5 do
			str2 ..= string.sub(tostring({}), 18, math.random(-5, -2))
		end
		return str2
	end
	local v9 = request_({
		Url = "https://banana-hub.xyz" .. "/api/v1/ydshgkpuou?a=" .. fn3() .. "&b=" .. getgenv().Key .. "&c=" .. fn3(),
		Method = "GET",
	})
	if v9.StatusCode == 200 then
		return game.Players.LocalPlayer:Kick(v9.Body)
	end
	if v9.Body ~= "c8fe3cdb2634a1686f45010521ec1efb" then
		return game.Players.LocalPlayer:Kick("Fail to get script!")
	end
	local function fn4(arg)
		return arg - arg % 1
	end
	local function fn5(arg, arg2, arg3)
		local n = 1
		while arg2 > 0 do
			if arg2 % 2 == 1 then
				n = n * arg % arg3
			end
			arg = arg * arg % arg3
			arg2 = fn4(arg2 / 2)
		end
		return n
	end
	local function fn6(body, key)
		local list = {}
		local str2 = ("([^%s]+)"):format(key)
		for match in body:gmatch(str2) do
			table.insert(list, match)
		end
		return list
	end
	local function fn7(url)
		local now2 = tick()
		local v10 = nil
		local ok, result = pcall(function()
			v10 = ExploitReq({ Url = url, Method = "GET" })
			if v10.StatusCode == 403 then
				game.Players.LocalPlayer:Kick(v10.Body)
				return
			end
			if not identifyexecutor():find("Swift") and not identifyexecutor():find("Sonar") and not v10.Success then
				while true do
				end
			end
			if v10.Headers then
				return
			end
			while true do
			end
		end)
		if not ok or not (tick() - now2 < 0.001) then
			return v10
		end
		while true do
		end
	end
	local function fn8(...)
		return ...
	end
	local char = string.char
	local v10 = table.create(255)
	for i = 0, 255 do
		local v11 = char(i)
		v10[i] = v11
		v10[v11] = i
	end
	local function fn9(arg)
		local n = 1
		local str2 = ""
		if n <= #arg then
			repeat
				local str3 = string.sub(arg, n, n)
				local n2 = string.sub(arg, n + 1, n + str3) - fn8(79)
				str2 ..= v10[n2]
				n = n + 1 + str3
			until not (n <= #arg)
		end
		return str2
	end
	local function fn10(arg)
		local str2 = ""
		if arg > 0 then
			repeat
				local n = math.fmod(arg, 16) + 1
				arg = math.floor(arg / 16)
				str2 = string.sub("0123456789abcdef", n, n) .. str2
			until not (arg > 0)
			if str2 == "" then
				str2 = "00"
			end
			if #str2 % 2 == 1 then
				str2 = "0" .. str2
			end
		else
			str2 = "00"
			if #str2 % 2 == 1 then
				str2 = "0" .. str2
				return str2
			end
		end
		return str2
	end
	local function fn11(arg)
		return (string.format("%02X", arg))
	end
	local function fn12(arg)
		local str2 = ""
		for i = 1, #arg do
			local v11 = string.byte(arg, i)
			str2 ..= fn11(v11)
		end
		return str2
	end
	local function fn13(arg, arg2)
		if not inv256 then
			inv256 = {}
			for i = 0, 127 do
				local n = -1
				repeat
					n += 2
				until n * (2 * i + 1) % 256 == 1
				inv256[i] = n
			end
		end
		local n = 1272164322303177
		local n2 = 16384 + arg2
		return (arg:gsub(".", function(arg3)
			local n3 = n % 274877906944
			local n4 = (n - n3) / 274877906944
			local n5 = n4 % 128
			local v11 = arg3:byte()
			local n6 = (v11 * inv256[n5] - (n4 - n5) / 128) % 256
			n = n3 * n2 + n4 + n6 + v11
			return fn10(n6)
		end))
	end
	local function fn14(key)
		print("[wl bye van do]: checking...")
		local v11 = fn8(3547)
		local v12 = fn8(73387)
		local v13 = Random.new():NextNumber(100, 9999)
		local v14 = fn5(v11, v13, v12)
		local v15 = fn3()
		local v16 = fn12(v15 .. v14)
		local v17 = select(2, pcall(fn7, "https://banana-hub.xyz" .. "/api/v1/ivhpxfzersxt?a=" .. v15 .. "&b=" .. fn13(game.Players.LocalPlayer.Name, v14) .. "&c=" .. v14 .. "&d=" .. v16 .. "&e=" .. fn13(key, v14)))
		local v18 = nil
		local ok, result = pcall(function()
			v18 = fn6(v17.Body, "-")
		end)
		if not ok then
			game.Players.LocalPlayer:Kick("Fail convert, retry execute! " .. tostring(v17.Body))
		end
		local v19 = fn5(v18[2], v13, v12)
		if fn9(v18[1]) == v19 .. key then
			print(("[wl bye van do]: whitelisted, load %s second"):format(tick() - now))
			flag = true
		end
	end
	fn14(getgenv().Key)
	return
end
if #getgenv().Key == 32 then
	return game.Players.LocalPlayer:Kick("Buy Premium or wait until free again")
end
fn2(getgenv().Key)
repeat
	wait()
until flag == true
if getgenv().LoadScript then
	return print("Double UI")
end
getgenv().LoadScript = true
local localPlayer = game.Players.LocalPlayer
getgenv().getupvalue = debug.getupvalue
getgenv().getupvalues = debug.getupvalues
local VirtualUser = game:GetService("VirtualUser")
game:GetService("Players").LocalPlayer.Idled:connect(function()
	VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
	wait(1)
	VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
end)
local lib = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local str2 = " [ Premium ]"
if getgenv().Key and #getgenv().Key == 32 then
	str2 = " [ Free ]"
end
getgenv().Window = lib:CreateWindow({
	Title = "Banana Cat Hub-Blox Fruit PVP " .. str2,
	SubTitle = "by Obii",
	TabWidth = 125,
	Size = UDim2.fromOffset(500, 350),
	Acrylic = false,
	Theme = "Dark",
	MinimizeKey = Enum.KeyCode.LeftControl,
})
Translate = function(arg)
	return arg
end
local tbl = {
	ShopMain = Window:AddTab({ Title = Translate("Tab Shop"), Icon = "" }),
	PvpTab = Window:AddTab({ Title = "Tab PVP", Icon = "" }),
	TabESPPlayer = Window:AddTab({ Title = "Tab ESP Player", Icon = "" }),
	TabSettingOther = Window:AddTab({ Title = "Tab Setting Other", Icon = "" }),
}
getgenv().Options = lib.Options
Remote = function(arg, arg2, arg3)
	if not arg and arg3 then
		game.ReplicatedStorage.Remotes.CommF_:InvokeServer(arg2, true)
	else
		game.ReplicatedStorage.Remotes.CommF_:InvokeServer(arg, arg2, arg3)
	end
end
tbl.ShopMain:AddParagraph({ Title = "Fighting Shop", Content = "-----" })
Remote = function(arg, arg2, arg3)
	if not arg and arg3 then
		game.ReplicatedStorage.Remotes.CommF_:InvokeServer(arg2, true)
	else
		game.ReplicatedStorage.Remotes.CommF_:InvokeServer(arg, arg2, arg3)
	end
end
tbl.ShopMain:AddButton({
	Title = "Black Leg",
	Description = "",
	Callback = function()
		Remote("BuyBlackLeg", true)
		Remote("BuyBlackLeg")
	end,
})
tbl.ShopMain:AddButton({
	Title = "Fishman Karate",
	Description = "",
	Callback = function()
		Remote("BuyFishmanKarate", true)
		Remote("BuyFishmanKarate")
	end,
})
tbl.ShopMain:AddButton({
	Title = "Electro",
	Description = "",
	Callback = function()
		Remote("BuyElectro", true)
		Remote("BuyElectro")
	end,
})
tbl.ShopMain:AddButton({
	Title = "Dragon Breath",
	Description = "",
	Callback = function()
		game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "1")
		game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
	end,
})
tbl.ShopMain:AddButton({
	Title = "SuperHuman",
	Description = "",
	Callback = function()
		Remote("BuySuperhuman", true)
		Remote("BuySuperhuman")
	end,
})
tbl.ShopMain:AddButton({
	Title = "Death Step",
	Description = "",
	Callback = function()
		Remote("BuyDeathStep", true)
		Remote("BuyDeathStep")
	end,
})
tbl.ShopMain:AddButton({
	Title = "Sharkman Karate",
	Description = "",
	Callback = function()
		Remote("BuySharkmanKarate", true)
		Remote("BuySharkmanKarate")
	end,
})
tbl.ShopMain:AddButton({
	Title = "Electric Claw",
	Description = "",
	Callback = function()
		Remote("BuyElectricClaw", true)
		Remote("BuyElectricClaw")
	end,
})
tbl.ShopMain:AddButton({
	Title = "Dragon Talon",
	Description = "",
	Callback = function()
		Remote("BuyDragonTalon", true)
		Remote("BuyDragonTalon")
	end,
})
tbl.ShopMain:AddButton({
	Title = "God Human",
	Description = "",
	Callback = function()
		Remote("BuyGodhuman", true)
		Remote("BuyGodhuman")
	end,
})
tbl.ShopMain:AddButton({
	Title = "Sanguine Art",
	Description = "",
	Callback = function()
		Remote("BuySanguineArt", true)
		Remote("BuySanguineArt")
	end,
})
tbl.ShopMain:AddParagraph({ Title = "Abilities Shop", Content = "-----" })
tbl.ShopMain:AddButton({
	Title = "Skyjump [ $10,000 Beli ]",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({ "BuyHaki", "Geppo" }))
	end,
})
tbl.ShopMain:AddButton({
	Title = "Buso Haki [ $25,000 Beli ]",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({ "BuyHaki", "Buso" }))
	end,
})
tbl.ShopMain:AddButton({
	Title = "Observation haki [ $750,000 Beli ]",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({ "KenTalk", "Buy" }))
	end,
})
tbl.ShopMain:AddButton({
	Title = "Soru [ $100,000 Beli ]",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({ "BuyHaki", "Soru" }))
	end,
})
tbl.ShopMain:AddParagraph({ Title = "Misc Shop", Content = "-----" })
tbl.ShopMain:AddButton({
	Title = "Buy Dual Flintlock",
	Description = "",
	Callback = function()
		game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyItem", "Dual Flintlock")
	end,
})
tbl.ShopMain:AddButton({
	Title = "Reroll Race",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({ "BlackbeardReward", "Reroll", "2" }))
	end,
})
tbl.ShopMain:AddButton({
	Title = "Reset Stats",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "1")
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "2")
	end,
})
tbl.ShopMain:AddButton({
	Title = "Buy Race Cyborg",
	Description = "",
	Callback = function()
		game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CyborgTrainer", "Buy")
	end,
})
tbl.ShopMain:AddButton({
	Title = "Buy Race Ghoul",
	Description = "",
	Callback = function()
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({ "Ectoplasm", "BuyCheck", 4 }))
		game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer(unpack({ "Ectoplasm", "Change", 4 }))
	end,
})
DetectNamePlayer = function()
	local list = {}
	local v9 = pairs
	local Players = game:GetService("Players")
	for _, child in v9(Players:GetChildren()) do
		if child.Name ~= localPlayer.Name and not table.find(list, child.Name) then
			table.insert(list, child.Name)
		end
	end
	return list
end
tbl.PvpTab:AddDropdown("Select Player PVP", {
	Title = Translate("Select Player PVP"),
	Values = DetectNamePlayer(),
	Multi = false,
	Default = settings["Select Player PVP"],
	Callback = function(arg)
		SaveSettings("Select Player PVP", arg)
	end,
})
tbl.PvpTab:AddDropdown("Select Aliies Player", {
	Title = Translate("Select Aliies Player"),
	Values = DetectNamePlayer(),
	Multi = true,
	Default = settings["Select Aliies Player"] or {},
	Callback = function(arg)
		SaveSettings("Select Aliies Player", arg)
	end,
})
tbl.PvpTab:AddButton({
	Title = Translate("Refresh List Player"),
	Callback = function()
		Options["Select Player PVP"]:SetValues(DetectNamePlayer())
		Options["Select Aliies Player"]:SetValues(DetectNamePlayer())
	end,
})
local circle = Drawing.new("Circle")
circle.Thickness = 1
circle.NumSides = 100
circle.Radius = settings["Radius FOV"] or 10
circle.Filled = false
circle.Visible = false
circle.ZIndex = 999
circle.Transparency = 1
circle.Color = Color3.fromRGB(237, 5, 5)
if settings["Select Method Target"] and settings["Select Method Target"] == "FOV" then
	circle.Visible = true
end
local pvpTab = tbl.PvpTab
local v9 = pvpTab
local addDropdown = pvpTab.AddDropdown
local str3 = "Select Method Target"
addDropdown(v9, str3, {
	Title = Translate("Select Method Target"),
	Values = { "Select Player", "Target nearest Player", "FOV" },
	Multi = false,
	Default = settings["Select Method Target"] or "",
	Callback = function(arg)
		if arg == "FOV" then
			circle.Visible = true
		else
			circle.Visible = false
		end
		SaveSettings("Select Method Target", arg)
	end,
})
tbl.PvpTab:AddButton({
	Title = Translate("Refresh List Player"),
	Callback = function()
		Options["Select Player PVP"]:SetValues(DetectNamePlayer())
	end,
})
local function fn3()
	local v10 = pairs
	local Players = game:GetService("Players")
	for _, child in v10(Players:GetChildren()) do
		if child.Name == settings["Select Player PVP"] then
			return child
		end
	end
end
TeleportPlayer = fn3
local pvpTab2 = tbl.PvpTab
local v10 = pvpTab2
local addInput = pvpTab2.AddInput
local str4 = "Radius FOV"
local options = {
	Title = Translate("Radius FOV"),
	Default = settings["Radius FOV"] or 300,
	Numeric = true,
	Finished = false,
}
local function callback(arg)
	circle.Radius = tonumber(arg)
	SaveSettings("Radius FOV", tonumber(arg))
end
options.Callback = callback
addInput(v10, str4, options)
local v11 = localPlayer
local mouse = v11:GetMouse()
local function fn4(arg, arg2)
	return (arg - arg2).magnitude
end
checkPlayersInFOV = function()
	local radiusFov = settings["Radius FOV"] or 300
	local character = nil
	for _, player in ipairs(game.Players:GetPlayers()) do
		if player ~= v11 and player.Character and (not (not player.Character:FindFirstChild("HumanoidRootPart") or Options["Select Aliies Player"].Value[player.Name])) then
			local v12 = workspace.CurrentCamera:WorldToScreenPoint(player.Character.HumanoidRootPart.Position)
			local v13 = fn4(Vector2.new(game:GetService("UserInputService"):GetMouseLocation().X, game:GetService("UserInputService"):GetMouseLocation().Y), Vector2.new(v12.X, v12.Y))
			if v13 < radiusFov then
				radiusFov = v13
				character = player.Character
			end
		end
	end
	if character then
		getgenv().CheckPlayerFOV = true
		return character
	end
	getgenv().CheckPlayerFOV = false
	return
end
mouse.Move:Connect(function()
	if settings["Select Method Target"] == "FOV" then
		local v12 = game
		circle.Position = game:GetService("UserInputService").GetMouseLocation(v12:GetService("UserInputService"))
	end
end)
local Mouse = require(game:GetService("ReplicatedStorage").Mouse)
tbl.PvpTab:AddToggle("Auto Aimbot", {
	Title = "Auto Aimbot",
	Default = settings["Auto Aimbot"] or false,
	Callback = function(arg)
		if arg then
			spawn(function()
				while task.wait() and settings["Auto Aimbot"] do
					pcall(function()
						if settings["Select Method Target"] == "Select Player" then
							local target = game.Workspace.Characters[settings["Select Player PVP"]]
							Mouse.Hit = target.HumanoidRootPart.CFrame
							Mouse.Target = target
							getgenv().AimPos = CFrame.new(target.HumanoidRootPart.CFrame.p, target.HumanoidRootPart.Position + target.HumanoidRootPart.Velocity / 0.5)
						elseif settings["Select Method Target"] == "FOV" then
							local target = checkPlayersInFOV()
							if target then
								Mouse.Hit = target.HumanoidRootPart.CFrame
								Mouse.Target = target
								getgenv().AimPos = CFrame.new(target.HumanoidRootPart.CFrame.p, target.HumanoidRootPart.Position + target.HumanoidRootPart.Velocity / 0.5)
							end
						else
							local target = ClosestPartaimbot()
							Mouse.Hit = target.HumanoidRootPart.CFrame
							Mouse.Target = target
							getgenv().AimPos = CFrame.new(target.HumanoidRootPart.CFrame.p, target.HumanoidRootPart.Position + target.HumanoidRootPart.Velocity / 0.5)
						end
					end)
				end
			end)
		end
		SaveSettings("Auto Aimbot", arg)
	end,
})
tbl.PvpTab:AddToggle("Auto Aimbot Gun", {
	Title = "Auto Aimbot Gun",
	Default = settings["Auto Aimbot Gun"] or false,
	Callback = function(arg)
		SaveSettings("Auto Aimbot Gun", arg)
	end,
})
tbl.PvpTab:AddToggle("Aimbot Soru", {
	Title = "Aimbot Soru",
	Default = settings["Aimbot Soru"] or false,
	Callback = function(arg)
		SaveSettings("Aimbot Soru", arg)
	end,
})
tbl.PvpTab:AddToggle("No Stun", {
	Title = "No Stun",
	Default = settings["No Stun"] or false,
	Callback = function(arg)
		SaveSettings("No Stun", arg)
	end,
})
local BodyMover = require(game:GetService("ReplicatedStorage").Util.BodyMover)
local create = getupvalues(BodyMover.new)[4].Create
getupvalues(BodyMover.new)[4].Create = function(arg, arg2, arg3)
	if settings["No Stun"] then
		arg3.Duration = 0
	end
	return create(arg, arg2, arg3)
end
local getTargetPosition = require(game:GetService("ReplicatedStorage").Modules.CombatUtil).GetTargetPosition
require(game:GetService("ReplicatedStorage").Modules.CombatUtil).GetTargetPosition = function(arg, arg2, arg3, arg4, arg5)
	if settings["Auto Aimbot Gun"] then
		local v12
		if settings["Select Method Target"] == "Select Player" then
			v12 = game.Workspace.Characters[settings["Select Player PVP"]]
		elseif settings["Select Method Target"] == "FOV" then
			v12 = checkPlayersInFOV()
		else
			v12 = ClosestPartaimbot()
		end
		if v12 and v12:FindFirstChild("HumanoidRootPart") then
			return v12.HumanoidRootPart.Position
		end
	end
	return getTargetPosition(arg, arg2, arg3, arg4, arg5)
end
tbl.PvpTab:AddToggle("Dash no Cd", {
	Title = "Dash no Cd",
	Default = settings["Dash no Cd"] or false,
	Callback = function(arg)
		spawn(function()
			if arg then
				for _, value in pairs(getgc()) do
					local skip = false
					if typeof(value) == "function" and tostring(getfenv(value).script) == "Dodge" then
						for k, value2 in pairs(debug.getconstants(value)) do
							if type(value2) == "number" and value2 > 0.3 and value2 <= 0.4 then
								local v12 = value2
								debug.setconstant(value, k, 0)
								while true do
									wait()
									if not settings["Dash no Cd"] then
										debug.setconstant(value, k, v12)
										skip = true
										break
									end
								end
								if skip then
									break
								end
							end
						end
					end
				end
			end
			return
		end)
		SaveSettings("Dash no Cd", arg)
	end,
})
tbl.PvpTab:AddToggle("Inf Soru", {
	Title = "Inf Soru",
	Default = settings["Inf Soru"] or false,
	Callback = function(arg)
		spawn(function()
			if arg then
				local v12 = next
				local v13, v14 = getgc()
				for _, value in v12, v13, v14 do
					if getfenv(value).script == game.Players.LocalPlayer.Character:WaitForChild("Soru") then
						spawn(function()
							for k, value2 in pairs(debug.getupvalues(value)) do
								if type(value2) == "table" then
									local skip = false
									for k2 in pairs(value2) do
										if string.find(k2, "LastUse") then
											skip = true
											break
										end
									end
									if skip then
										repeat
											wait()
											setupvalue(value, k, { LastAfter = 0, LastUse = tick() - 15 })
										until not settings["Inf Soru"]
									end
								end
							end
						end)
					end
				end
			end
		end)
		SaveSettings("Inf Soru", arg)
	end,
})
tbl.PvpTab:AddToggle("Inf Geppo", {
	Title = "Inf Geppo",
	Default = settings["Inf Geppo"] or false,
	Callback = function(arg)
		local function fn5()
			if arg then
				for _, value in pairs(getgc()) do
					if typeof(value) == "function" and tostring(getfenv(value).script) == "Skyjump" then
						for k, value2 in pairs(debug.getconstants(value)) do
							if type(value2) == "number" and value2 == 1 then
								local v12 = value2
								debug.setconstant(value, k, 0)
								repeat
									wait()
								until not settings["Inf Geppo"]
								debug.setconstant(value, k, v12)
							end
						end
					end
				end
			end
		end
		spawn(fn5)
		SaveSettings("Inf Geppo", arg)
	end,
})
tbl.PvpTab:AddToggle("Walk On Water", {
	Title = "Walk On Water",
	Default = settings["Walk On Water"] or true,
	Callback = function(arg)
		if arg then
			if not game.Workspace:FindFirstChild("WaterWalk") then
				platform = Instance.new("Part")
				platform.Name = "WaterWalk"
				platform.Size = Vector3.new(math.huge, 1, math.huge)
				platform.Transparency = 1
				platform.Anchored = true
				platform.Parent = game.workspace
			end
			spawn(function()
				while task.wait() and settings["Walk On Water"] do
					pcall(function()
						platform.CanCollide = true
						local v12 = game
						local v13 = game
						platform.Position = Vector3.new(game:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position.X, v12:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position.Y * 0 - 5, v13:GetService("Players").LocalPlayer.Character.HumanoidRootPart.Position.Z)
					end)
				end
			end)
		end
		SaveSettings("Walk On Water", arg)
	end,
})
tbl.PvpTab:AddButton({
	Title = "infinite Range observation [ Haki Ken ]",
	Description = "",
	Callback = function()
		game:GetService("Players").LocalPlayer.VisionRadius.Value = math.huge
	end,
})
tbl.PvpTab:AddToggle("Change WalkSpeed", {
	Title = Translate("Change WalkSpeed"),
	Default = settings["Change WalkSpeed"] or false,
	Callback = function(arg)
		SaveSettings("Change WalkSpeed", arg)
	end,
})
tbl.PvpTab:AddInput("Input WalkSpeed", {
	Title = Translate("Input WalkSpeed"),
	Default = settings["Input WalkSpeed"] or 100,
	Numeric = true,
	Finished = false,
	Callback = function(arg)
		SaveSettings("Input WalkSpeed", arg)
	end,
})
tbl.PvpTab:AddToggle("Change JumpPower", {
	Title = Translate("Change JumpPower"),
	Default = settings["Change JumpPower"] or false,
	Callback = function(arg)
		SaveSettings("Change JumpPower", arg)
	end,
})
tbl.PvpTab:AddInput("Input JumpPower", {
	Title = Translate("Input JumpPower"),
	Default = settings["Input JumpPower"] or 100,
	Numeric = true,
	Finished = false,
	Callback = function(arg)
		SaveSettings("Input JumpPower", arg)
	end,
})
ClosestPartaimbot = function()
	local huge = math.huge
	local v12 = nil
	for _, child in pairs(game.Workspace.Characters:GetChildren()) do
		if child:IsA("Model") and child.Name ~= localPlayer.Name and not Options["Select Aliies Player"].Value[child.Name] and (game.Players.LocalPlayer.Team == game.Teams.Marines and game.Players[child.Name].Team ~= game.Teams.Marines or game.Players.LocalPlayer.Team ~= game.Teams.Marines) then
			local magnitude = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - child.HumanoidRootPart.Position).Magnitude
			if magnitude < huge then
				huge = magnitude
				v12 = child
			end
		end
	end
	return v12
end
loadstring([[    local MT = getrawmetatable(game)
    local OldNameCall = MT.__namecall
    setreadonly(MT, false)
    MT.__namecall = newcclosure(function(self, ...)
    local Method = getnamecallmethod()
    local Args = {...}
    local env = getgenv()
    if Method == 'FireServer' and self.Name == 'RemoteEvent' and AimPos 
    and tostring(AimPos.X) ~= "nan" 
    and (Settings["Select Method Target"] == "FOV" and env.CheckPlayerFOV or Settings["Select Method Target"] ~= "FOV") and env.dontAimbot then
        if  #Args == 1 and typeof(Args[1]) == "Vector3" then
            Args[1] = AimPos.Position
        end
        if #Args == 1 and typeof(Args[1]) == "CFrame" then
            Args[1] = AimPos
        end
    end
    return OldNameCall(self, unpack(Args))
end)
setreadonly(MT, true)]])()
DetectPlayerESP = function()
	for _, child in pairs(game.Workspace.Characters:GetChildren()) do
		if child.Name ~= localPlayer.Name and not child:FindFirstChild("Ignored") then
			return child
		end
	end
end
local function fn5()
	local v12 = DetectPlayerESP()
	if v12 then
		local intValue = Instance.new("IntValue", v12)
		intValue.Name = "Ignored"
		local text = Drawing.new("Text")
		text.Visible = false
		text.Transparency = 1
		text.Text = v12.Name
		text.Color = Color3.fromRGB(255, 255, 255)
		text.Size = 20
		text.Outline = true
		text.OutlineColor = Color3.fromRGB(0, 0, 0)
		text.Center = true
		text.Font = 1
		spawn(function()
			repeat
				task.wait()
				local str5 = ""
				if settings["Check Player Turn on Ken"] then
					if game.Players[v12.Name]:GetAttribute("KenActive") then
						str5 = "\nKen : ON"
					else
						str5 = "\nKen : OFF"
					end
				end
				local v13, v14 = game.workspace.CurrentCamera:WorldToViewportPoint(v12.HumanoidRootPart.Position)
				if v14 then
					text.Text = v12.Name .. " (" .. math.round(localPlayer:DistanceFromCharacter(v12.HumanoidRootPart.Position)) .. ")" .. "\n" .. v12.Humanoid.Health .. " / " .. v12.Humanoid.MaxHealth .. str5
					text.Position = Vector2.new(v13.X, v13.Y - 20)
					text.Visible = true
				else
					text.Visible = false
				end
			until not v12 or not v12.Parent or not settings["ESP Player"]
			text:Remove()
			if v12.Parent then
				intValue:Destroy()
			end
		end)
	end
end
ESPPlayer = fn5
tbl.TabESPPlayer:AddToggle("Check Player Turn on Ken", {
	Title = Translate("Check Player Turn on Ken"),
	Default = settings["Check Player Turn on Ken"] or false,
	Callback = function(arg)
		SaveSettings("Check Player Turn on Ken", arg)
	end,
})
tbl.TabESPPlayer:AddToggle("ESP Player", {
	Title = Translate("ESP Player"),
	Default = settings["ESP Player"] or false,
	Callback = function(arg)
		if arg then
			spawn(function()
				while settings["ESP Player"] and wait() do
					pcall(function()
						ESPPlayer()
					end)
				end
			end)
		end
		SaveSettings("ESP Player", arg)
	end,
})
tbl.TabSettingOther:AddButton({
	Title = Translate("Fix UI Button Game"),
	Description = "but you will die for Fix Button",
	Callback = function()
		local function isMobile()
			return true
		end
		require(game:GetService("ReplicatedStorage").Modules.LastInput).IsMobile = isMobile
		wait(0.5)
		localPlayer.Character.Humanoid.Health = 0
	end,
})
game:GetService("RunService").RenderStepped:connect(function()
	pcall(function()
		if settings["Auto Aimbot"] then
			task.spawn(function()
				if settings["Select Method Target"] == "Select Player" then
					local target = game.Workspace.Characters[settings["Select Player PVP"]]
					Mouse.Hit = target.HumanoidRootPart.CFrame
					Mouse.Target = target
					getgenv().AimPos = CFrame.new(target.HumanoidRootPart.CFrame.p, target.HumanoidRootPart.Position + target.HumanoidRootPart.Velocity / 0.5)
				elseif settings["Select Method Target"] == "FOV" then
					local target = checkPlayersInFOV()
					if target then
						Mouse.Hit = target.HumanoidRootPart.CFrame
						Mouse.Target = target
						getgenv().AimPos = CFrame.new(target.HumanoidRootPart.CFrame.p, target.HumanoidRootPart.Position + target.HumanoidRootPart.Velocity / 0.5)
					end
				else
					local target = ClosestPartaimbot()
					Mouse.Hit = target.HumanoidRootPart.CFrame
					Mouse.Target = target
					getgenv().AimPos = CFrame.new(target.HumanoidRootPart.CFrame.p, target.HumanoidRootPart.Position + target.HumanoidRootPart.Velocity / 0.5)
				end
			end)
		end
		if settings["Change WalkSpeed"] then
			game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = typeof(settings["Input WalkSpeed"]) == "string" and tonumber(settings["Input WalkSpeed"]) or settings["Input WalkSpeed"]
		end
		if settings["Change JumpPower"] then
			game.Players.LocalPlayer.Character.Humanoid.JumpPower = typeof(settings["Input JumpPower"]) == "string" and tonumber(settings["Input JumpPower"]) or settings["Input JumpPower"]
		end
	end)
end)
spawn(function()
	getgenv().UIToggled = true
	HideGui = Instance.new("ScreenGui")
	HideGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	HideGui.Name = "Banana Cat Hub Btn"
	HideGui.Enabled = true
	HideGui.Parent = game:GetService("CoreGui")
	local frame = Instance.new("Frame", HideGui)
	frame.AnchorPoint = Vector2.new(0, 1)
	frame.Size = UDim2.new(0, 50, 0, 50)
	frame.Position = UDim2.new(0, 15, 0.2, 5)
	frame.Name = "dut dit"
	frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	frame.BackgroundTransparency = getgenv().UIToggled and 0 or 0.25
	local textButton = Instance.new("TextButton", frame)
	textButton.BackgroundTransparency = 1
	textButton.Text = ""
	textButton.Size = UDim2.new(1, 0, 1, 0)
	local imageLabel = Instance.new("ImageLabel", frame)
	imageLabel.AnchorPoint = Vector2.new(0, 0)
	imageLabel.Image = "rbxassetid://5009915795"
	imageLabel.BackgroundTransparency = 1
	imageLabel.Size = UDim2.new(0, getgenv().UIToggled and 40 or 30, 0, getgenv().UIToggled and 40 or 30)
	imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
	imageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
	local uiCorner = Instance.new("UICorner")
	uiCorner.Parent = frame
	uiCorner.CornerRadius = UDim.new(1, 0)
	textButton.MouseButton1Click:Connect(function()
		getgenv().UIToggled = not getgenv().UIToggled
		local n = getgenv().UIToggled and 40 or 30
		game:GetService("TweenService"):Create(imageLabel, TweenInfo.new(0.25), { Size = UDim2.new(0, n, 0, n) }):Play()
		game:GetService("TweenService"):Create(frame, TweenInfo.new(0.25), { BackgroundTransparency = getgenv().UIToggled and 0 or 0.25 }):Play()
		game:service("VirtualInputManager"):SendKeyEvent(true, "LeftControl", false, game)
		task.wait()
		game:service("VirtualInputManager"):SendKeyEvent(false, "LeftControl", false, game)
	end)
end)
return
