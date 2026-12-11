if not game:IsLoaded() then game.Loaded:Wait() end
local g = {}
g.MidnightSources = {
    "https://raw.githubusercontent.com/EnterpriseExperience/Flames_Hub_Games/refs/heads/main/UIs/Midnight.lua",
    "https://gitlab.com/flames2431233/Starter/-/raw/main/UIs/Midnight.lua",
    "https://codeberg.org/talkinboutlol/FlamesHub/raw/branch/main/UIs/Midnight.lua",
}

g.FetchMidnight = function(url)
    local ok, body = pcall(game.HttpGet, game, url, true)
    if not ok or type(body) ~= "string" or #body == 0 then return nil end
    return body
end

local LIB_URL = nil
g.MidnightSrc = nil
for _, url in ipairs(g.MidnightSources) do
    g.MidnightSrc = g.FetchMidnight(url)
    if g.MidnightSrc then
        LIB_URL = url
        break
    end
end

if not g.MidnightSrc then
    warn("Midnight: all sources failed")
    return
end

g.MidnightChunk, g.MidnightLoadErr = loadstring(g.MidnightSrc)
if not g.MidnightChunk then
    warn("Midnight: compile failed — " .. tostring(g.MidnightLoadErr))
    return
end

g.MidnightOk, g.Midnight = pcall(g.MidnightChunk)
if not g.MidnightOk then
    warn("Midnight: module errored — " .. tostring(g.Midnight))
    return
end

if g.Midnight == nil then
    warn("Midnight: module returned nil")
    return
end
g.blank_F = function(...) return ... end
local cloneref = typeof(cloneref) == "function" and cloneref or function(instance) return instance end
local Players = cloneref and cloneref(game:GetService("Players")) or game:GetService("Players")
local ReplicatedStorage = cloneref and cloneref(game:GetService("ReplicatedStorage")) or game:GetService("ReplicatedStorage")
local Workspace = cloneref and cloneref(game:GetService("Workspace")) or game:GetService("Workspace")
local RunService = cloneref and cloneref(game:GetService("RunService")) or game:GetService("RunService")
local CoreGui = cloneref and cloneref(game:GetService("CoreGui")) or game:GetService("CoreGui")
local TweenService = cloneref and cloneref(game:GetService("TweenService")) or game:GetService("TweenService")
local UserInputService = cloneref and cloneref(game:GetService("UserInputService")) or game:GetService("UserInputService")
local StarterPlayer = cloneref and cloneref(game:GetService("StarterPlayer")) or game:GetService("StarterPlayer")
if StarterPlayer.CharacterWalkSpeed < 17 then StarterPlayer.CharacterWalkSpeed = 16 end
local Lighting = cloneref and cloneref(game:GetService("Lighting")) or game:GetService("Lighting")
local ProximityPromptService = cloneref and cloneref(game:GetService("ProximityPromptService")) or game:GetService("ProximityPromptService")
local speaker = Players.LocalPlayer
local LocalPlayer = speaker
local PlayerGui = speaker:FindFirstChildOfClass("PlayerGui") or speaker:FindFirstChildWhichIsA("PlayerGui") or speaker:WaitForChild("PlayerGui")
local PlayerScripts = speaker:FindFirstChildOfClass("PlayerScripts") or speaker:FindFirstChildWhichIsA("PlayerScripts") or speaker:WaitForChild("PlayerScripts")
local Is_Mobile = UserInputService.TouchEnabled and not UserInputService.MouseEnabled
local Raw_Version = "V2.3.3"
local Script_Version = tostring(Raw_Version).."-SWFL(BETA)"
if getgenv().Southwest_Florida_Revamped_Script_Hub_Executed then return end
getgenv().Southwest_Florida_Revamped_Script_Hub_Executed = true
local notify_parent = (typeof(get_hidden_gui) == "function" and get_hidden_gui()) or (typeof(gethui) == "function" and gethui()) or CoreGui
local Notification_Library = (function()
	local lib_name = "Notification Library"
	local library, template_folder, canvas
	local function load()
		local existing = notify_parent:FindFirstChild(lib_name)
		if existing then
			library = existing
			template_folder = library:FindFirstChild("Templates")
			canvas = library:FindFirstChild("list")
			if template_folder and canvas then return true end
		end
		local objects = game:GetObjects("rbxassetid://15133757123")
		if not objects or not objects[1] then
			warn("Notification_Library: failed to load asset.")
			return false
		end
		library = objects[1]
		template_folder = library:FindFirstChild("Templates")
		canvas = library:FindFirstChild("list")
		if not template_folder or not canvas then
			warn("Notification_Library: asset structure invalid.")
			return false
		end
		library.Name = lib_name
		library.Parent = notify_parent
		return true
	end

	local function get_sound_id()
		local platform = UserInputService:GetPlatform()
		if platform == Enum.Platform.IOS then return "rbxassetid://73722479618078" end
		if platform == Enum.Platform.Android then return "rbxassetid://17582299860" end
		if platform == Enum.Platform.Windows then return "rbxassetid://8183296024" end
		return "rbxassetid://18595195017"
	end

	local sound_id = get_sound_id()
	local function play_sound()
		local snd = Instance.new("Sound")
		snd.SoundId = sound_id
		snd.Volume = 1
		snd.Parent = Workspace
		task.wait()
		snd:Play()
		snd.Ended:Once(function() snd:Destroy() end)
	end

	local loaded = load()
	local function send(mode, text, duration)
		if not loaded then
			loaded = load()
			if not loaded then return end
		end
		if not template_folder:FindFirstChild(mode) then
			warn("Notification_Library: invalid mode '" .. tostring(mode) .. "'.")
			return
		end
		task.spawn(function()
			play_sound()
			local ok, err = pcall(function()
				local notif = template_folder:WaitForChild(mode):Clone()
				local filler = notif.Filler
				local bar = notif.bar
				notif.Header.Text = text
				notif.Visible = true
				notif.Parent = canvas
				notif.Size = UDim2.new(0, 0, 0.087, 0)
				filler.Size = UDim2.new(1, 0, 1, 0)
				local t_in   = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				local t_bar  = TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
				local t_out  = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				TweenService:Create(notif, t_in, { Size = UDim2.new(1, 0, 0.087, 0) }):Play()
				task.wait(0.2)
				TweenService:Create(filler, t_out, { Size = UDim2.new(0.011, 0, 1, 0) }):Play()
				TweenService:Create(bar, t_bar, { Size = UDim2.new(1, 0, 0.05, 0) }):Play()
				task.wait(duration)
				TweenService:Create(filler, t_in, { Size = UDim2.new(1, 0, 1, 0) }):Play()
				task.wait(0.25)
				TweenService:Create(notif, t_out, { Size = UDim2.new(0, 0, 0.087, 0) }):Play()
				task.wait(0.25)
				notif:Destroy()
			end)
			if not ok then warn("Notification_Library: runtime error: " .. tostring(err)) end
		end)
	end

	return {send = send,}
end)()

local function Notify(type, text, duration) Notification_Library.send(tostring(type), tostring(text), tonumber(duration) or 5) end
g.notify = Notify
local Midnight = loadstring(game:HttpGet(LIB_URL))()
local Window = Midnight:Window({
	Name = "Flames Hub | Southwest Florida | "..tostring(Script_Version),
})
local function hb(t)
    if not t or t <= 0 then RunService.Heartbeat:Wait(); return end
    local ok = pcall(task.wait, t)
    if not ok then RunService.Heartbeat:Wait() end
end

local loading_gui = PlayerGui:FindFirstChild("Loading")
if loading_gui and loading_gui:IsA("ScreenGui") then
    if g.notify and typeof(g.notify) == "function" then g.notify("Info", "Waiting for game to fully load before continuing...", 5) end
    repeat
        task.wait()
        loading_gui = PlayerGui:FindFirstChild("Loading")
    until not loading_gui or not loading_gui.Parent or loading_gui.Enabled == false
    if g.notify and typeof(g.notify) == "function" then g.notify("Success", "Game loaded, continuing.", 3) end
end
wait(0.1)
g.get_or_set = function(name, value)
    if rawget and rawset and typeof(rawget) == "function" and typeof(rawset) == "function" then
        local existing = rawget(g, name)
        if existing == nil then
            rawset(g, name, value)
            return value
        end
        return existing
    end

    local existing = g[name]
    if existing == nil then
        g[name] = value
        return value
    end

    return existing
end

g.retrieve_executor = function()
    local f = identifyexecutor
    if f and type(f) == "function" then return { Name = f() } end
    return { Name = tostring(f or "Unknown Executor") }
end
g.identify_executor_clean = function() return tostring(g.retrieve_executor().Name) end
local executor_string = g.identify_executor_clean()
g.executor_contains = function(substr) if type(executor_string) ~= "string" then return false end; return string.find(executor_string:lower(), substr:lower(), 1, true) ~= nil end
local Executor_Name = g.identify_executor_clean()
g.low_level_executor = function()
    if Executor_Name == "Solara" or g.executor_contains("JJSploit") or Executor_Name == "Xeno" then
        return true
    else
        return false
    end
end

g.wait_for_datamodel = function(inst)
    if not inst then return false end
    local start_time = os.clock()
    local timeout = Players.RespawnTime + 0.75
    while os.clock() - start_time < timeout do
        local ok, result = pcall(function() return inst.Parent and inst:IsDescendantOf(workspace) and inst:IsDescendantOf(game) end)
        if ok and result then return true end
        hb()
    end
    return false
end

g.wait_for_child_safe = function(parent, name, timeout)
    if not parent or not parent:IsDescendantOf(game) then return nil end
    local existing = parent:FindFirstChild(name)
    if existing then return existing end
    timeout = timeout or 10
    local start_time = os.clock()
    while os.clock() - start_time < timeout do
        if not parent or not parent:IsDescendantOf(game) then break end
        local ok, found = pcall(function() return parent:FindFirstChild(name) end)
        if ok and found then return found end
        hb()
    end
    return nil
end

g.get_char = function(player, time_out)
    time_out = tonumber(time_out) or Players.RespawnTime + 1
    if not player or not player:IsA("Player") then return nil end
    local char = player.Character
    if char and char:IsDescendantOf(workspace) and char:IsDescendantOf(game) then return char end
    local start = os.clock()
    while os.clock() - start < time_out do
        char = player.Character
        if char and g.wait_for_datamodel(char) then return char end
        hb()
    end
    return nil
end

g.get_human = function(player, time_out)
    time_out = tonumber(time_out) or Players.RespawnTime + 1
    local char = g.get_char(player, time_out)
    if not char then return nil end
    local existing = char:FindFirstChildOfClass("Humanoid")
    if existing then return existing end
    return g.wait_for_child_safe(char, "Humanoid", time_out)
end

g.get_root = function(player, time_out)
    time_out = tonumber(time_out) or Players.RespawnTime + 1
    local char = g.get_char(player, time_out)
    if not char then return nil end
    local existing = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
    if existing then return existing end
    return g.wait_for_child_safe(char, "HumanoidRootPart", time_out)
        or g.wait_for_child_safe(char, "UpperTorso", time_out)
        or g.wait_for_child_safe(char, "Torso", time_out)
end

g.get_head = function(player, time_out)
    time_out = tonumber(time_out) or Players.RespawnTime + 1
    local char = g.get_char(player, time_out)
    if not char then return nil end
    local existing = char:FindFirstChild("Head")
    if existing then return existing end
    return g.wait_for_child_safe(char, "Head", time_out)
end
wait(0.1)
g.Noclip_Enabled = false
g.Noclip_Connection = nil
g.noclip_parts = {}

local function refresh_parts()
    table.clear(g.noclip_parts)
    local Character = g.Character or LocalPlayer.Character or g.get_char(LocalPlayer, Players.RespawnTime + 1)
    if not Character then return end
    for _, inst in ipairs(Character:GetDescendants()) do if inst:IsA("BasePart") then table.insert(g.noclip_parts, inst) end end
end

local function noclip_step()
    local parts = g.noclip_parts
    for i = 1, #parts do
        local p = parts[i]
        if p and p.Parent and p.CanCollide then p.CanCollide = false end
    end
end

g.ToggleNoclip = function(state)
    if state == true then
        if g.Noclip_Enabled then
            --if g.notify and typeof(g.notify) == "function" then g.notify("Warning", "Flames Hub | Noclip is already enabled!", 3) end
            return
        end

        if g.Noclip_Connection then pcall(function() g.Noclip_Connection:Disconnect() end) end
        refresh_parts()
        g.Noclip_Connection = RunService.Stepped:Connect(noclip_step)
        g.Noclip_Enabled = true
        if g.notify and typeof(g.notify) == "function" then g.notify("Success", "Flames Hub | Noclip has been enabled.", 3) end
    elseif state == false then
        if not g.Noclip_Enabled then
            --if g.notify and typeof(g.notify) == "function" then g.notify("Error", "Flames Hub | Noclip is not enabled!", 3) end
            return
        end

        if g.Noclip_Connection then
            pcall(function() g.Noclip_Connection:Disconnect() end)
            g.Noclip_Connection = nil
        end

        for i = 1, #g.noclip_parts do
            local part = g.noclip_parts[i]
            if part and part.Parent then part.CanCollide = true end
        end

        table.clear(g.noclip_parts)
        g.Noclip_Enabled = false
        if g.notify and typeof(g.notify) == "function" then g.notify("Success", "Flames Hub | Noclip has been disabled.", 3) end
    else
        if g.notify and typeof(g.notify) == "function" then g.notify("Error", "Invalid arg, expected true/false", 3) end
    end
end

g.Find_Player_Reset_Request_Remote_Event_RS = function()
	for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
		if v:IsA("RemoteEvent") and v.Name:lower():find("player") and v.Name:lower():find("reset") and v.Name:lower():find("request") then
			return v
		end
	end
	return nil
end

g.Get_SWFL_Current_Game_Version_Value = function()
	for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
		if v:IsA("StringValue") and v.Name:lower():find("version") and v.Parent.Name:lower():find("game") and v.Parent:IsA("Configuration") then
			return v
		end
	end
	return nil
end

g.Find_Humanoid_State_Changed_Remote_Event_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("RemoteEvent") and v.Name:lower():find("humanoid") and v.Name:lower():find("state") and v.Name:lower():find("changed") then
            return v
        end
    end
    return nil
end

g.Get_Vehicles_Folder_WS = function()
    for _, v in ipairs(Workspace:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("vehicles") then
            return v
        end
    end
    return nil
end

local function find_notif_frame()
    local topbar = PlayerGui:FindFirstChild("TopBar")
    if not topbar or not topbar:IsA("ScreenGui") then return nil end
    for _, obj in topbar:GetDescendants() do
        if obj:IsA("Frame") and obj.Name:lower():find("notification") and obj:FindFirstChildOfClass("UIListLayout") then
            return obj
        end
    end
    return nil
end

local function do_tween(obj, props, t)
    local tw = TweenService:Create(obj, TweenInfo.new(t or 0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), props)
    tw:Play()
    return tw
end

local function fade_out_tile(tile, t)
    local targets = { tile }
    for _, obj in tile:GetDescendants() do
        if obj:IsA("GuiObject") then
            table.insert(targets, obj)
        end
    end
    local completed = false
    for i, obj in ipairs(targets) do
        local props = {}
        if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then props.ImageTransparency = 1 end
        if obj:IsA("TextLabel") or obj:IsA("TextButton") then props.TextTransparency = 1 end
        props.BackgroundTransparency = 1
        local tw = do_tween(obj, props, t or 0.5)
        if i == 1 then
            tw.Completed:Once(function()
                if not completed then
                    completed = true
                    tile:Destroy()
                end
            end)
        end
    end
end

g.findplr = function(args)
    local tbl = Players:GetPlayers()
    if args == "random" then
        local validPlayers = {}
        for _, v in pairs(tbl) do
            if v ~= LocalPlayer then
                table.insert(validPlayers, v)
            end
        end
        return #validPlayers > 0 and validPlayers[math.random(1, #validPlayers)] or nil
    end

    if args == "new" then
        local vAges = {}
        for _, v in pairs(tbl) do
            if v.AccountAge < 30 and v ~= LocalPlayer then
                table.insert(vAges, v)
            end
        end
        return #vAges > 0 and vAges[math.random(1, #vAges)] or nil
    end

    if args == "old" then
        local vAges = {}
        for _, v in pairs(tbl) do
            if v.AccountAge > 30 and v ~= LocalPlayer then
                table.insert(vAges, v)
            end
        end
        return #vAges > 0 and vAges[math.random(1, #vAges)] or nil
    end

    if args == "bacon" then
        local vAges = {}
        for _, v in pairs(tbl) do
            if v ~= LocalPlayer and g.get_char(v, Players.RespawnTime + 1) and (g.get_char(v, Players.RespawnTime + 1):FindFirstChild("Pal Hair") or g.get_char(v, Players.RespawnTime + 1):FindFirstChild("Kate Hair")) then
                table.insert(vAges, v)
            end
        end
        return #vAges > 0 and vAges[math.random(1, #vAges)] or nil
    end

    if args == "friend" then
        local friendList = {}
        for _, v in pairs(tbl) do
            if v:IsFriendsWith(LocalPlayer.UserId) and v ~= LocalPlayer then
                table.insert(friendList, v)
            end
        end
        return #friendList > 0 and friendList[math.random(1, #friendList)] or nil
    end

    if args == "notfriend" then
        local vAges = {}
        for _, v in pairs(tbl) do
            if not v:IsFriendsWith(LocalPlayer.UserId) and v ~= LocalPlayer then
                table.insert(vAges, v)
            end
        end
        return #vAges > 0 and vAges[math.random(1, #vAges)] or nil
    end

    if args == "ally" then
        local vAges = {}
        for _, v in pairs(tbl) do
            if v.Team == LocalPlayer.Team and v ~= LocalPlayer then
                table.insert(vAges, v)
            end
        end
        return #vAges > 0 and vAges[math.random(1, #vAges)] or nil
    end

    if args == "enemy" then
        local vAges = {}
        for _, v in pairs(tbl) do
            if v.Team ~= LocalPlayer.Team and v ~= LocalPlayer then
                table.insert(vAges, v)
            end
        end
        return #vAges > 0 and vAges[math.random(1, #vAges)] or nil
    end

    if args == "near" then
        local vAges = {}
        for _, v in pairs(tbl) do
            if v ~= LocalPlayer then
                local vRootPart = g.get_root(v, 1)
                local cmdlpRootPart = g.HumanoidRootPart or g.get_root(LocalPlayer, Players.RespawnTime + 0.75)
                if vRootPart and cmdlpRootPart then
                    local distance = (vRootPart.Position - cmdlpRootPart.Position).magnitude
                    if distance < 30 then
                        table.insert(vAges, v)
                    end
                end
            end
        end
        return #vAges > 0 and vAges[math.random(1, #vAges)] or nil
    end

    if args == "far" then
        local vAges = {}
        for _, v in pairs(tbl) do
            if v ~= LocalPlayer then
                local vRootPart = g.get_root(v, Players.RespawnTime + 1)
                local cmdlpRootPart = g.HumanoidRootPart or g.get_root(LocalPlayer, Players.RespawnTime + 1)
                if vRootPart and cmdlpRootPart then
                    local distance = (vRootPart.Position - cmdlpRootPart.Position).magnitude
                    if distance > 30 then
                        table.insert(vAges, v)
                    end
                end
            end
        end
        return #vAges > 0 and vAges[math.random(1, #vAges)] or nil
    end

	if typeof(args) ~= "string" or args == "" then return nil end
	for _, v in pairs(tbl) do
		local name, display = v.Name:lower(), v.DisplayName:lower()
		if name:find(args:lower()) or display:find(args:lower()) then
			if v == LocalPlayer then
				if g.notify and typeof(g.notify) == "function" then g.notify("Error", "You cannot target yourself!", 1) end
				return nil
			end
			return v
		end
	end

	return nil
end

g.Send_Notification = function(title, content, duration)
    local frame = find_notif_frame()
    if not frame then warn("Notification frame not found under TopBar."); return end
    local layout = frame:FindFirstChildOfClass("UIListLayout")
    if not layout then warn("UIListLayout not found inside: " .. frame:GetFullName()); return end
    local template = layout:FindFirstChild("Notification")
    if not template or not template:IsA("Frame") then warn("Notification template not found in: " .. layout:GetFullName()); return end
    duration = duration or 5
    local tile = template:Clone()
    tile.Title.Text = title .. (content and ("\n" .. content) or "")
    tile.BackgroundTransparency = 1
    tile.UIShadow.Transparency = 1
    tile.Title.TextTransparency = 1
    tile.IconFrame.Visible = false
    tile.LayoutOrder = tick()
    tile.Parent = frame
    do_tween(tile, { BackgroundTransparency = 0.15 })
    do_tween(tile.UIShadow, { Transparency = 0.5 })
    do_tween(tile.Title, { TextTransparency = 0 })
    task.delay(duration, function() fade_out_tile(tile, 0.5) end)
    return tile
end

g.Toggle_Run_Always = function(state)
    local r = g.Find_Humanoid_State_Changed_Remote_Event_RS()
    if not r or not r:IsA("RemoteEvent") then return end
    local h = g.get_human(speaker)
    if state == true then
        g.Always_Toggling_Run_State = true
        g.Always_Toggling_Run_Thread = task.spawn(function()
            while g.Always_Toggling_Run_State == true do
                pcall(function() h.WalkSpeed = StarterPlayer.CharacterWalkSpeed or 16 end)
                task.wait(0.1)
            end
        end)
    else
        g.Always_Toggling_Run_State = false
        pcall(function() task.cancel(g.Always_Toggling_Run_Thread) end)
        g.Always_Toggling_Run_Thread = nil
        r:FireServer("RUN", nil, nil)
        pcall(function() h.WalkSpeed = StarterPlayer.CharacterWalkSpeed or 16 end)
    end
end

g.Find_Currently_Spawned_Vehicle_Object_Value_LP = function()
    for _, v in ipairs(speaker:GetChildren()) do
        if v:IsA("ObjectValue") and v.Name:lower():find("spawned") and v.Name:lower():find("vehicle") then
            return v
        end
    end
    return nil
end

g.Get_Scripts_Folder_From_PlayerScripts_LP = function()
    for _, v in ipairs(PlayerScripts:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("scripts") then
            return v
        end
    end
    return nil
end

g.Find_Vehicle_Network_ModuleScript_PS = function()
    for _, v in ipairs(PlayerScripts:GetDescendants()) do
        if v:IsA("ModuleScript") and v.Name:lower():find("vehicle") and v.Name:lower():find("network") then
            return v
        end
    end
    return nil
end

g.Find_Replicate_Client_ModuleScript_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("ModuleScript") and v.Name:lower():find("replicate") and v.Name:lower():find("client") then
            return v
        end
    end
    return nil
end

g.Find_Communication_Folder_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("communication") then
            return v
        end
    end
    return nil
end

g.Find_Spawn_Vehicle_Remote_Event_RS = function()
    local f = g.Find_Communication_Folder_RS()
    if not f or not f:IsA("Folder") then return nil end
    for _, v in ipairs(f:GetDescendants()) do
        if v:IsA("RemoteEvent") and v.Name:lower():find("spawn") and v.Name:lower():find("vehicle") then
            return v
        end
    end
    return nil
end

g.Find_Spawn_Boat_Remote_Event_RS = function()
    local f = g.Find_Communication_Folder_RS()
    if not f or not f:IsA("Folder") then return nil end
    for _, v in ipairs(f:GetDescendants()) do
        if v:IsA("RemoteEvent") and v.Name:lower():find("spawn") and v.Name:lower():find("boat") then
            return v
        end
    end
    return nil
end

g.Find_Spawn_Trailer_Remote_Event_RS = function()
    local f = g.Find_Communication_Folder_RS()
    if not f or not f:IsA("Folder") then return nil end
    for _, v in ipairs(f:GetDescendants()) do
        if v:IsA("RemoteEvent") and v.Name:lower():find("spawn") and v.Name:lower():find("trailer") then
            return v
        end
    end
    return nil
end

g.get_current_vehicle = function()
    local spawned_vehicle = g.Find_Currently_Spawned_Vehicle_Object_Value_LP()
    if spawned_vehicle and spawned_vehicle:IsA("ObjectValue") and spawned_vehicle.Value then return spawned_vehicle.Value end
    local v_f = g.Get_Vehicles_Folder_WS()
    if not v_f or not v_f:IsA("Folder") then return nil end
    for _, v in ipairs(v_f:GetChildren()) do
        if v:IsA("Model") then
            local v_seat = v:FindFirstChildOfClass("VehicleSeat") or v:FindFirstChild("DriveSeat")
            if not v_seat or not v_seat:IsA("VehicleSeat") then continue end
            local owner = v_seat:FindFirstChild("Owner") or v_seat:FindFirstChildOfClass("ObjectValue")
            if owner and owner:IsA("ObjectValue") and owner.Value == speaker then return v end
        end
    end

    return nil
end

g.get_lp_vehicle = g.get_current_vehicle
g.get_vehicle = g.get_vehicle or function()
    if g.get_lp_vehicle then return g.get_lp_vehicle() end
    return nil
end

g.get_vehicle_network = function(vehicle)
    vehicle = vehicle or g.get_current_vehicle()
    if not vehicle then return nil end
    local v_n = g.Find_Vehicle_Network_ModuleScript_PS()
    if not v_n or not v_n:IsA("ModuleScript") then return nil end
    local vehicle_network = require and require(v_n)
    if not vehicle_network or typeof(vehicle_network) ~= "table" then return nil end
    return vehicle_network.getNetworkFromVehicle(vehicle)
end

g.get_vehicle_plugin = function(plugin_name, vehicle)
    assert(type(plugin_name) == "string", "plugin_name must be a string")
    local network = g.get_vehicle_network(vehicle)
    if not network then return nil end
    return network.Plugins[plugin_name], network.PluginData[plugin_name]
end

g.get_tracked_vehicles = function()
    local vehicles = {}
    local v_n = g.Find_Vehicle_Network_ModuleScript_PS()
    if not v_n or not v_n:IsA("ModuleScript") then return {} end
    local vehicle_network = require and require(v_n)
    if not vehicle_network or typeof(vehicle_network) ~= "table" then return {} end
    for vehicle, network in pairs(vehicle_network.Vehicles) do
        if not network.Destroying then
            table.insert(vehicles, vehicle)
        end
    end

    return vehicles
end

g.list_garage_vehicles = function(category)
    category = category or "Vehicles"
    assert(category == "Vehicles" or category == "Boats" or category == "Trailers", "category must be Vehicles, Boats, or Trailers")
    local Replicate_Client = g.Find_Replicate_Client_ModuleScript_RS()
    if not Replicate_Client or not Replicate_Client:IsA("ModuleScript") then return {} end
    local replicate_client_r = require and require(Replicate_Client)
    if not replicate_client_r or typeof(replicate_client_r) ~= "table" then return {} end
    local session = replicate_client_r.fromToken(tostring(speaker.UserId) .. "_Session")
    if not session then return {} end
    local records = session.Data[category]
    local result = {}
    for entry_key, record in pairs(records or {}) do
        table.insert(result, {
            key = entry_key,
            vehicle_uid = record.VehicleUID,
        })
    end

    return result
end

g.spawn_vehicle = function(vehicle_key)
    assert(type(vehicle_key) == "string" and vehicle_key ~= "", "vehicle_key must be a nonempty string")
    local spawn_vehicle_event = g.Find_Spawn_Vehicle_Event()
    if not spawn_vehicle_event or not spawn_vehicle_event:IsA("RemoteEvent") then return end
    spawn_vehicle_event:FireServer(vehicle_key)
end

g.spawn_boat = function(boat_key, spawn_on_trailer)
    assert(type(boat_key) == "string" and boat_key ~= "", "boat_key must be a nonempty string")
    local spawn_boat_event = g.Find_Spawn_Boat_Event()
    if not spawn_boat_event or not spawn_boat_event:IsA("RemoteEvent") then return end
    if spawn_on_trailer then
        spawn_boat_event:FireServer(boat_key, true)
    else
        spawn_boat_event:FireServer(boat_key)
    end
end

g.spawn_trailer = function(trailer_key, attach_to_vehicle)
    assert(type(trailer_key) == "string" and trailer_key ~= "", "trailer_key must be a nonempty string")
    local spawn_trailer_event = g.Find_Spawn_Trailer_Event()
    if not spawn_trailer_event or not spawn_trailer_event:IsA("RemoteEvent") then return end
    if attach_to_vehicle then
        spawn_trailer_event:FireServer(trailer_key, true)
    else
        spawn_trailer_event:FireServer(trailer_key)
    end
end

g.Find_Spawned_Prop_Cars_Folder_WS = function()
    for _, v in ipairs(Workspace:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("spawned") and v.Name:lower():find("prop") and v.Name:lower():find("cars") then
            return v
        end
    end
    return nil
end

g.resolve_active_fly_vehicle = function()
    local vehicle = g.get_vehicle and g.get_vehicle()
    if vehicle and vehicle:IsA("Model") and vehicle:IsDescendantOf(game) then return vehicle end
    return nil
end

g.resolve_fly_anchor = function(model, is_trailer)
    if not model or not model:IsA("Model") or not model:IsDescendantOf(game or Workspace) then return nil end
    if is_trailer then
        local body = model and model:FindFirstChild("Body")
        local trailer_weight = body and body:FindFirstChild("Trailer_Weight")
        if trailer_weight and trailer_weight:IsA("BasePart") then return trailer_weight.AssemblyRootPart or trailer_weight end
        local hitch = model:FindFirstChild("Hitch")
        if hitch and hitch:IsA("BasePart") then return hitch.AssemblyRootPart or hitch end
    end

    local body = model:FindFirstChild("Body")
    local weight = body and (body:FindFirstChild("WeightBrick") or body:FindFirstChild("#Weight"))
    if weight and weight:IsA("BasePart") then
        local root = weight.AssemblyRootPart
        if root and root:IsDescendantOf(model) then return root end
        return weight
    end

    if model.PrimaryPart then
        local root = model.PrimaryPart.AssemblyRootPart
        if root and root:IsDescendantOf(model) then return root end
        return model.PrimaryPart
    end

    local drive_seat = model:FindFirstChild("DriveSeat", true)
    if drive_seat and drive_seat:IsA("BasePart") then
        local root = drive_seat.AssemblyRootPart
        if root and root:IsDescendantOf(model) then return root end
        return drive_seat
    end

    local part = model:FindFirstChildWhichIsA("BasePart", true)
    if part then
        local root = part.AssemblyRootPart
        if root and root:IsDescendantOf(model) then return root end
        return part
    end

    return nil
end

g.send_vehicle_fly_notice = function(message)
    if g.Send_Notification and typeof(g.Send_Notification) == "function" then
        g.Send_Notification("Vehicle Fly", message, 3)
    elseif g.notify and typeof(g.notify) == "function" then
        g.notify("Error", message, 3)
    end
end

g.stop_vehicle_fly_after_start_failure = function(message)
    g.vehicle_fly = false
    if g.disable_vehicle_noclip then g.disable_vehicle_noclip() end
    if g.vf_cleanup then g.vf_cleanup() end
    g.send_vehicle_fly_notice(message)
end

local control_module
if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
    local ok, result = pcall(function() return require and require(speaker:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule"):WaitForChild("ControlModule")) end)
    if ok then control_module = result end
end

g.vehicle_fly           = false
g.vehicle_fly_speed     = 3
g.vehiclefly_conns      = {}
g.vehiclefly_control    = {f=0,b=0,l=0,r=0,q=0,e=0}
g.vehiclefly_noclip     = false
g.vehiclefly_collisions = {}
local function resolve_anchor(model, is_trailer)
    if not model or not model:IsDescendantOf(game or Workspace) then return nil end
    if is_trailer then
        local body = model:FindFirstChild("Body")
        if body then
            local tw = body:FindFirstChild("Trailer_Weight")
            if tw and tw:IsA("BasePart") then return tw end
        end
        local hitch = model:FindFirstChild("Hitch")
        if hitch and hitch:IsA("BasePart") then return hitch end
        return model:FindFirstChildWhichIsA("BasePart", true)
    end
    local body = model:FindFirstChild("Body")
    local wt = body and (body:FindFirstChild("WeightBrick") or body:FindFirstChild("#Weight"))
    if wt and wt:IsA("BasePart") then
        local root = wt.AssemblyRootPart
        if root and root:IsDescendantOf(model) then return root end
        return wt
    end
    local primary = model.PrimaryPart
    if primary then
        local ok, root = pcall(function() return primary.AssemblyRootPart end)
        if ok and root and root ~= primary and root:IsDescendantOf(model) then return root end
        return primary
    end
    local seat = model:FindFirstChild("DriveSeat")
    if seat then
        local ok, root = pcall(function() return seat.AssemblyRootPart end)
        if ok and root and root:IsDescendantOf(model) then return root end
        return seat
    end
    local any = model:FindFirstChildWhichIsA("BasePart")
    if any then
        local ok, root = pcall(function() return any.AssemblyRootPart end)
        if ok and root and root:IsDescendantOf(model) then return root end
        return any
    end
    return nil
end

local function resolve_active_car()  return g.get_vehicle() end
g.vf_cleanup = function()
    for _, c in pairs(g.vehiclefly_conns) do pcall(function() c:Disconnect() end) end
    g.vehiclefly_conns = {}
    if g.vehiclefly_bv then
        pcall(function() g.vehiclefly_bv.Velocity = Vector3.zero end)
        pcall(function() g.vehiclefly_bv:Destroy() end)
        g.vehiclefly_bv = nil
    end
    if g.vehiclefly_bg then
        pcall(function() g.vehiclefly_bg:Destroy() end)
        g.vehiclefly_bg = nil
    end
    if g.vehiclefly_trailer_bv then
        pcall(function() g.vehiclefly_trailer_bv.Velocity = Vector3.zero end)
        pcall(function() g.vehiclefly_trailer_bv:Destroy() end)
        g.vehiclefly_trailer_bv = nil
    end
    if g.vehiclefly_trailer_bg then
        pcall(function() g.vehiclefly_trailer_bg:Destroy() end)
        g.vehiclefly_trailer_bg = nil
    end
    if g.vehiclefly_mover_store then
        for mover, saved in pairs(g.vehiclefly_mover_store) do
            if mover and mover.Parent then
                pcall(function() mover.Enabled = saved end)
            end
        end
        g.vehiclefly_mover_store = nil
    end
end

g.vehiclefly_passenger_collisions = {}
g.vehiclefly_seat_conns           = {}
g.vehiclefly_seat_occupants       = {}
local function noclip_char(char)
    if not char or not char:IsDescendantOf(game) then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            if g.vehiclefly_passenger_collisions[part] == nil then
                g.vehiclefly_passenger_collisions[part] = part.CanCollide
            end
            part.CanCollide = false
        end
    end
end

local function restore_char(char)
    if not char then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") and g.vehiclefly_passenger_collisions[part] ~= nil then
            pcall(function() part.CanCollide = g.vehiclefly_passenger_collisions[part] end)
            g.vehiclefly_passenger_collisions[part] = nil
        end
    end
end

local function watch_seats(model)
    for _, desc in ipairs(model:GetDescendants()) do
        if (desc:IsA("Seat") or desc:IsA("VehicleSeat")) and desc.Name == "PS" then
            local seat = desc
            if seat.Occupant and seat.Occupant.Parent then
                g.vehiclefly_seat_occupants[seat] = seat.Occupant.Parent
                noclip_char(seat.Occupant.Parent)
            end
            g.vehiclefly_seat_conns[seat] = seat:GetPropertyChangedSignal("Occupant"):Connect(function()
                local prev_char = g.vehiclefly_seat_occupants[seat]
                local occ       = seat.Occupant
                if occ and occ.Parent and occ.Parent:IsDescendantOf(game) then
                    g.vehiclefly_seat_occupants[seat] = occ.Parent
                    noclip_char(occ.Parent)
                else
                    g.vehiclefly_seat_occupants[seat] = nil
                    if prev_char then restore_char(prev_char) end
                end
            end)
        end
    end
end

local function disable_competing_movers(model, store)
    for _, v in ipairs(model:GetDescendants()) do
        if v:IsA("AlignOrientation") and v.Name == "FlipAlign" then
            store[v] = v.Enabled
            pcall(function() v.Enabled = false end)
        end
    end
end

local function silent_stop_fly()
    g.vehicle_fly = false
    g.disable_vehicle_noclip()
    g.vf_cleanup()
    g.vehiclefly_control = {f=0,b=0,l=0,r=0,q=0,e=0}
    if g.Vehicle_Fly_Toggle_UI then pcall(function() g.Vehicle_Fly_Toggle_UI:Set(false, false) end) end
end

g.enable_vehicle_noclip = function()
    if g.vehiclefly_noclip then return end
    g.vehiclefly_noclip     = true
    g.vehiclefly_collisions = {}
    local car = resolve_active_car()
    if not car or not car:IsA("Model") or not car:IsDescendantOf(game or Workspace) then return end
    if g.ToggleNoclip and typeof(g.ToggleNoclip) == "function" then pcall(g.ToggleNoclip, true) end
    local targets = {car}
    for _, model in ipairs(targets) do
        for _, v in ipairs(model:GetDescendants()) do
            if v:IsA("BasePart") then
                g.vehiclefly_collisions[v] = v.CanCollide
                v.CanCollide = false
            end
        end
        watch_seats(model)
    end
end

g.disable_vehicle_noclip = function()
    if not g.vehiclefly_noclip then return end
    g.vehiclefly_noclip = false
    if g.ToggleNoclip and typeof(g.ToggleNoclip) == "function" then pcall(g.ToggleNoclip, false) end
    for _, conn in pairs(g.vehiclefly_seat_conns) do pcall(function() conn:Disconnect() end) end
    g.vehiclefly_seat_conns = {}
    for part, state in pairs(g.vehiclefly_passenger_collisions) do if part and part.Parent then pcall(function() part.CanCollide = state end) end end
    g.vehiclefly_passenger_collisions = {}
    g.vehiclefly_seat_occupants       = {}
    for part, state in pairs(g.vehiclefly_collisions) do if part and part.Parent then pcall(function() part.CanCollide = state end) end end
    g.vehiclefly_collisions = {}
end

g.send_vehicle_fly_notice = function(message)
    if g.Send_Notification and typeof(g.Send_Notification) == "function" then
        g.Send_Notification("Vehicle Fly", message, 3)
    elseif g.notify then
        g.notify("Error", message, 3)
    end
end

g.start_vehicle_fly = function()
    if g.vehiclefly_bg or g.vehiclefly_bv then return end
    local car = resolve_active_car()
    if not car or not car:IsDescendantOf(game or Workspace) then
        g.vehicle_fly = false
        g.disable_vehicle_noclip()
        g.vf_cleanup()
        g.send_vehicle_fly_notice("Vehicle-Fly: no vehicle found.")
        return
    end

    local anchor = resolve_anchor(car, false)
    if not anchor or not anchor:IsDescendantOf(game) then
        g.vehicle_fly = false
        g.disable_vehicle_noclip()
        g.vf_cleanup()
        g.send_vehicle_fly_notice("Vehicle-Fly: could not resolve anchor Part.")
        return
    end

    local seat = car and car:FindFirstChildOfClass("VehicleSeat")
    local hum = g.get_human(speaker)
    if hum and hum.Parent and hum:IsDescendantOf(game or Workspace) then
        if not hum.Sit and hum.SeatPart ~= seat then
            g.vehicle_fly = false
            g.disable_vehicle_noclip()
            g.vf_cleanup()
            g.notify("Error", "You need to sit in your Vehicle to use Vehicle Fly.", 5)
            return 
        end
    end

    local trailer        = g.get_lp_trailer and g.get_lp_trailer()
    local trailer_anchor = nil
    if trailer and trailer:IsA("Model") and trailer:IsDescendantOf(game or Workspace) then trailer_anchor = resolve_anchor(trailer, true) end
    g.vehiclefly_mover_store = {}
    disable_competing_movers(car, g.vehiclefly_mover_store)
    if trailer then disable_competing_movers(trailer, g.vehiclefly_mover_store) end
    local bg = Instance.new("BodyGyro")
    bg.P         = 1e4
    bg.D         = 1e4
    bg.MaxTorque = Vector3.new(0, 9e9, 0)
    bg.CFrame    = anchor.CFrame
    bg.Parent    = anchor

    local bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
    bv.Velocity = Vector3.zero
    bv.Parent   = anchor

    g.vehiclefly_bg = bg
    g.vehiclefly_bv = bv
    if trailer_anchor then
        local trailer_bg = Instance.new("BodyGyro")
        trailer_bg.P         = 1e4
        trailer_bg.D         = 1e4
        trailer_bg.MaxTorque = Vector3.new(0, 9e9, 0)
        trailer_bg.CFrame    = trailer_anchor.CFrame
        trailer_bg.Parent    = trailer_anchor
        g.vehiclefly_trailer_bg = trailer_bg

        local trailer_bv = Instance.new("BodyVelocity")
        trailer_bv.MaxForce = Vector3.new(9e9, 9e9, 9e9)
        trailer_bv.Velocity = Vector3.zero
        trailer_bv.Parent   = trailer_anchor
        g.vehiclefly_trailer_bv = trailer_bv
    end

    g.vehiclefly_conns.destroy_watch = car.AncestryChanged:Connect(function() if not car:IsDescendantOf(game) then silent_stop_fly() end end)
    g.vehiclefly_conns.render = RunService.Heartbeat:Connect(function()
        if not g.vehicle_fly then
            pcall(function() bv.Velocity = Vector3.zero end)
            if g.vehiclefly_trailer_bv then
                pcall(function() g.vehiclefly_trailer_bv.Velocity = Vector3.zero end)
            end
            g.vehiclefly_control = {f=0,b=0,l=0,r=0,q=0,e=0}
            return
        end

        local car_now = resolve_active_car()
        if not car_now or not car_now:IsDescendantOf(game) then
            g.vehiclefly_control = {f=0,b=0,l=0,r=0,q=0,e=0}
            silent_stop_fly()
            return
        end

        if not anchor.Parent then
            g.vehiclefly_control = {f=0,b=0,l=0,r=0,q=0,e=0}
            silent_stop_fly()
            return
        end

        pcall(function() anchor.AssemblyAngularVelocity = Vector3.zero end)
        if trailer_anchor and trailer_anchor.Parent then pcall(function() trailer_anchor.AssemblyAngularVelocity = Vector3.zero end) end
        local cam   = Workspace.CurrentCamera or Workspace:FindFirstChildOfClass("Camera")
        local speed = 45 * (g.vehicle_fly_speed or 3)
        if UserInputService.TouchEnabled and control_module then
            local ok, mv = pcall(function() return control_module:GetMoveVector() end)
            if ok and mv then
                pcall(function() bg.CFrame = cam.CFrame end)
                local vel = Vector3.zero
                if mv.X ~= 0 then vel = vel + cam.CFrame.RightVector * (mv.X * speed) end
                if mv.Z ~= 0 then vel = vel - cam.CFrame.LookVector * (mv.Z * speed) end
                pcall(function() bv.Velocity = vel end)
                if g.vehiclefly_trailer_bv and trailer_anchor and trailer_anchor.Parent then
                    pcall(function() g.vehiclefly_trailer_bg.CFrame = cam.CFrame end)
                    pcall(function() g.vehiclefly_trailer_bv.Velocity = vel end)
                end
            end
        else
            local look = cam.CFrame.LookVector
            local yaw  = math.atan2(-look.X, -look.Z)
            local ctrl   = g.vehiclefly_control
            local moving = (ctrl.f or 0) ~= 0 or (ctrl.b or 0) ~= 0 or (ctrl.l or 0) ~= 0 or (ctrl.r or 0) ~= 0 or (ctrl.q or 0) ~= 0 or (ctrl.e or 0) ~= 0
            if moving then
                g.vehiclefly_locked_yaw = yaw
            elseif not g.vehiclefly_locked_yaw then
                g.vehiclefly_locked_yaw = yaw
            end

            local active_yaw = g.vehiclefly_locked_yaw
            pcall(function() bg.CFrame = CFrame.new(anchor.Position) * CFrame.Angles(0, active_yaw, 0) end)
            local forward = (ctrl.f or 0) + (ctrl.b or 0)
            local right   = (ctrl.l or 0) + (ctrl.r or 0)
            local up      = (ctrl.q or 0) + (ctrl.e or 0)
            local vel     = (
                cam.CFrame.LookVector  * forward +
                cam.CFrame.RightVector * right   +
                Vector3.new(0, up, 0)
            ) * speed

            pcall(function() bv.Velocity = vel end)
            if g.vehiclefly_trailer_bv and trailer_anchor and trailer_anchor.Parent then
                pcall(function()
                    g.vehiclefly_trailer_bg.CFrame = CFrame.new(trailer_anchor.Position) * CFrame.Angles(0, active_yaw, 0)
                end)
                pcall(function() g.vehiclefly_trailer_bv.Velocity = vel end)
            end
        end
    end)

    if not UserInputService.TouchEnabled then
        g.vehiclefly_conns.down = UserInputService.InputBegan:Connect(function(i, gp)
            if gp then return end
            if i.KeyCode == Enum.KeyCode.W then g.vehiclefly_control.f =  1 end
            if i.KeyCode == Enum.KeyCode.S then g.vehiclefly_control.b = -1 end
            if i.KeyCode == Enum.KeyCode.A then g.vehiclefly_control.l = -1 end
            if i.KeyCode == Enum.KeyCode.D then g.vehiclefly_control.r =  1 end
            if i.KeyCode == Enum.KeyCode.E then g.vehiclefly_control.q =  1 end
            if i.KeyCode == Enum.KeyCode.Q then g.vehiclefly_control.e = -1 end
        end)
        g.vehiclefly_conns.up = UserInputService.InputEnded:Connect(function(i)
            if i.KeyCode == Enum.KeyCode.W then g.vehiclefly_control.f = 0 end
            if i.KeyCode == Enum.KeyCode.S then g.vehiclefly_control.b = 0 end
            if i.KeyCode == Enum.KeyCode.A then g.vehiclefly_control.l = 0 end
            if i.KeyCode == Enum.KeyCode.D then g.vehiclefly_control.r = 0 end
            if i.KeyCode == Enum.KeyCode.E then g.vehiclefly_control.q = 0 end
            if i.KeyCode == Enum.KeyCode.Q then g.vehiclefly_control.e = 0 end
        end)
    end
end

g.stop_vehicle_fly = function()
    g.vehicle_fly = false
    g.vehiclefly_locked_yaw = nil
    g.disable_vehicle_noclip()
    g.vf_cleanup()
    g.vehiclefly_control = {f=0,b=0,l=0,r=0,q=0,e=0}
end

g.toggle_vehicle_fly = function()
    if g.vehicle_fly then
        g.stop_vehicle_fly()
    else
        g.vehicle_fly = true
        g.enable_vehicle_noclip()
        g.start_vehicle_fly()
    end
end

g.find_instance = function(start, instance_name, instance_type, instance_id)
    if typeof(start) ~= "Instance" then error("Argument 1 must be an Instance", 2) end
    if type(instance_name) ~= "string" then error("Instance name must be a string", 2) end
    if instance_type ~= nil and type(instance_type) ~= "string" then error("Instance type must be a string", 2) end
    for _, descendant in ipairs(start:GetDescendants()) do
        if descendant.Name == instance_name
            and (not instance_type or descendant:IsA(instance_type))
            and (instance_id == nil or descendant:GetAttribute("InstanceID") == instance_id) then
            return descendant
        end
    end
    return nil
end

g.wait_for_instance = function(start, instance_name, instance_type, instance_id, timeout)
    if timeout == nil then timeout = 30 end
    if type(timeout) ~= "number" or timeout ~= timeout or timeout < 0 or timeout == math.huge then
        warn("Timeout must be a non-negative number")
        timeout = 10
    end
    wait(0.1)
    local deadline = os.clock() + timeout
    repeat
        local found = g.find_instance(start, instance_name, instance_type, instance_id)
        if found then return found end
        local remaining = deadline - os.clock()
        if remaining <= 0 then
            warn("Timed out waiting for instance: " .. instance_name)
            return nil
        end
        task.wait(math.min(0.05, remaining))
    until false
end

g.Find_NPC_Folder_In_WS = function()
    for _, v in ipairs(Workspace:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("npc") then
            return v
        end
    end
    return nil
end

g.Find_NPC_Queue_Characters_Folder_In_WS = function()
    local npc_folder = g.Find_NPC_Folder_In_WS()
    if not npc_folder or not npc_folder:IsA("Folder") then return nil end
    for _, v in ipairs(npc_folder:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("npc") and v.Name:lower():find("queue") and v.Name:lower():find("character") then
            return v
        end
    end
    return nil
end

g.Find_NPC_Chat_ModuleScript_In_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("ModuleScript") and v.Name:lower():find("npc") and v.Name:lower():find("chat") then
            return v
        end
    end
    return nil
end

g.Get_Random_NPC_From_Queue_Characters_Folder_WS = function()
    local npc_queue_characters_folder = g.Find_NPC_Queue_Characters_Folder_In_WS()
    if not npc_queue_characters_folder or not npc_queue_characters_folder:IsA("Folder") then return nil end
    local npc_models = {}
    for _, npc in ipairs(npc_queue_characters_folder:GetChildren()) do
        if npc:IsA("Model") and npc:IsDescendantOf(game or Workspace) then
            table.insert(npc_models, npc)
        end
    end
    task.wait()
    if #npc_models == 0 then return nil end
    return npc_models[math.random(1, #npc_models)]
end

g.Spawn_NPC_Bubble = function(head_or_char, text, name, timeout, random_npc)
    if random_npc ~= nil and type(random_npc) ~= "boolean" then return false end
    if random_npc then
        if type(g.Get_Random_NPC_From_Queue_Characters_Folder_WS) ~= "function" then return false end
        head_or_char = g.Get_Random_NPC_From_Queue_Characters_Folder_WS()
    end

    if type(timeout) ~= "number" and type(timeout) ~= "string" then
        timeout = nil
    else
        timeout = tonumber(timeout)
    end
    if type(timeout) ~= "number" or timeout ~= timeout or timeout == math.huge or timeout == -math.huge or timeout <= 0 then timeout = 15 end
    if typeof(head_or_char) ~= "Instance" or not head_or_char:IsDescendantOf(game) then return false end
    wait(0.1)
    local adornee
    if head_or_char:IsA("Model") then
        adornee = head_or_char:FindFirstChild("Head", true) or head_or_char.PrimaryPart
    elseif head_or_char:IsA("BasePart") or head_or_char:IsA("Attachment") then
        adornee = head_or_char
    else
        return false
    end
    wait(0.1)
    if not adornee or not adornee.Parent or not adornee:IsDescendantOf(game) then return false end
    if type(text) ~= "string" or text:match("^%s*$") then text = "Flames Hub | NPC: " .. tostring(head_or_char) end
    if type(g.Find_NPC_Chat_ModuleScript_In_RS) ~= "function" then return false end
    local found, npc_chat = pcall(g.Find_NPC_Chat_ModuleScript_In_RS)
    if not found or typeof(npc_chat) ~= "Instance" or not npc_chat:IsA("ModuleScript") or not npc_chat:IsDescendantOf(game) then return false end
    local loaded, npc_chat_module = pcall(require, npc_chat)
    if not loaded or type(npc_chat_module) ~= "table" or type(npc_chat_module.CreateBubble) ~= "function" then return false end
    local created = pcall(function()
        npc_chat_module:CreateBubble({
            Message = text,
            Timeout = timeout,
            Adornee = adornee,
            Prefix = type(name) == "string" and name or "Aura",
            RevealDuration = 1,
        })
    end)
    return created
end

g.Find_Is_Engine_On_Vehicle_Bool_Value = function() -- Find engine toggle BoolValue.
    local veh = g.get_vehicle()
    if not veh or not veh:IsA("Model") then return nil end
    for _, v in ipairs(veh:GetDescendants()) do
        if v:IsA("BoolValue") and v.Name:lower():find("is") and v.Name:lower():find("on") and v.Parent:IsA("VehicleSeat") then
            return v
        end
    end
    return nil
end

g.Find_Customization_Purchase_Remote_Function_RS = function() -- Once bypassed, going to be used for Rainbow Vehicle.
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("RemoteFunction") and v.Name:lower():find("customization") and v.Name:lower():find("purchase") then
            return v
        end
    end
    return nil
end

-- [[ Job locations table, used for automatically teleporting to a job via Character:PivotTo / Vehicle:PivotTo. ]] --
local Map_Locations = {
    daisytea = Vector3.new(461.747, 12.06, 35.532),
    sussys = Vector3.new(492.828, 15.43, 1785.629),
    stilhaus = Vector3.new(5993.344, 29.087, -15587.769),
    sunset = Vector3.new(6794.072, 15.412, -15802.441),
    jeffspizza = Vector3.new(5611.015, 14.776, -15912.93),
    shop = Vector3.new(6788.448, 12.169, -17485.424),
    mbi = Vector3.new(6639.534, 14.102, -16263.926),
    fd = Vector3.new(6207.273, 19.61, -15099.393),
    pd = Vector3.new(-604.159, 23.303, 2025.298),
    hospital = Vector3.new(5578.386, 18.208, -15158.511),
    valleycorner = Vector3.new(90.415, 17.793, 1547.868),
    wave = Vector3.new(163.943, 15.915, 1168.45),
    bom = Vector3.new(35.122, 17.991, 41.804),
    edys = Vector3.new(1548.563, 16.593, -72.217),
    jays = Vector3.new(1996.695, 11.686, 290.334),
    apartment = Vector3.new(2773.709, 33.331, -14.582),
    mirage = Vector3.new(-1169.833, 15.285, 1245.756),
    fintech = Vector3.new(-1325.536, 13.483, 731.52),
    dweller = Vector3.new(11431.173, 17.187, -10486.369),
    dealer = Vector3.new(2059.69, 18.712, -116.74),
    spawn = Vector3.new(5854.321, 8.685, -15616.644)
}

g.Teleport_To_Map_Location = function(location_name)
    local location = Map_Locations[location_name:lower()]
    if not location then return end
    local character = speaker.Character or g.get_char(speaker)
    local speaker_humanoid = character and character:FindFirstChildOfClass("Humanoid") or g.get_human(speaker)
    if not speaker_humanoid or not speaker_humanoid.Parent or not speaker_humanoid:IsDescendantOf(game or Workspace) then return end
    local vehicle = g.get_current_vehicle and g.get_current_vehicle()
    if vehicle and typeof(vehicle) == "Instance" and vehicle:IsA("Model") and vehicle:IsDescendantOf(game or Workspace) then
        local seat = vehicle:FindFirstChildOfClass("VehicleSeat")
        local occupant_humanoid = seat and seat.Occupant
        local occupant_character = occupant_humanoid and occupant_humanoid.Parent
        if seat and occupant_humanoid and occupant_humanoid:IsA("Humanoid")
            and occupant_humanoid.Parent and occupant_humanoid:IsDescendantOf(game or Workspace)
            and occupant_character == character
            and occupant_humanoid == speaker_humanoid
        then
            vehicle:PivotTo(CFrame.new(location) + Vector3.new(0, 3, 0))
            return
        end
    end

    if not character or not character:IsDescendantOf(game or Workspace) then return end
    if not character:FindFirstChild("HumanoidRootPart") then return end
    character:PivotTo(CFrame.new(location) + Vector3.new(0, 3, 0))
end

-- [[ Uses: IsOn BoolValue to automatically toggle engine to bypass Hold. ]] --
g.auto_start_engine_enabled = false
g.auto_start_engine_connection = nil
g.auto_start_engine_value = nil
g.auto_start_engine_attempt = function()
    if not g.auto_start_engine_enabled then return false end
    local spawned_vehicle_value = g.auto_start_engine_value
    local vehicle = spawned_vehicle_value and spawned_vehicle_value.Value
    if not vehicle or not vehicle:IsA("Model") or g.get_current_vehicle() ~= vehicle then return false end
    local engine_value = g.Find_Is_Engine_On_Vehicle_Bool_Value()
    if not engine_value or not engine_value:IsDescendantOf(vehicle) then return false end
    if not engine_value.Value then engine_value.Value = true end
    return true
end

g.stop_auto_start_engine = function()
    g.auto_start_engine_enabled = false
    if g.auto_start_engine_connection then
        pcall(function() g.auto_start_engine_connection:Disconnect() end)
        g.auto_start_engine_connection = nil
    end
    g.auto_start_engine_value = nil
end

g.start_engine_vehicle = function()
    local vehicle = g.get_current_vehicle and g.get_current_vehicle()
    if not vehicle or not vehicle:IsA("Model") or not vehicle:IsDescendantOf(game or Workspace) then return false end
    local engine_value = g.Find_Is_Engine_On_Vehicle_Bool_Value()
    if not engine_value or not engine_value:IsDescendantOf(vehicle) then return false end
    engine_value.Value = true
    return true
end

g.shut_off_engine_vehicle = function()
    local vehicle = g.get_current_vehicle and g.get_current_vehicle()
    if not vehicle or not vehicle:IsA("Model") or not vehicle:IsDescendantOf(game or Workspace) then return false end
    local engine_value = g.Find_Is_Engine_On_Vehicle_Bool_Value()
    if not engine_value or not engine_value:IsDescendantOf(vehicle) then return false end
    engine_value.Value = false
    g.stop_auto_start_engine()
    return true
end

g.auto_start_engine = function(enabled)
    if enabled == nil then enabled = not g.auto_start_engine_enabled end
    if type(enabled) ~= "boolean" then return false end
    g.stop_auto_start_engine()
    if not enabled then return true end
    local spawned_vehicle_value = g.Find_Currently_Spawned_Vehicle_Object_Value_LP()
    if not spawned_vehicle_value or not spawned_vehicle_value:IsA("ObjectValue") then return false end
    g.auto_start_engine_enabled = true
    g.auto_start_engine_value = spawned_vehicle_value
    g.auto_start_engine_connection = spawned_vehicle_value:GetPropertyChangedSignal("Value"):Connect(g.auto_start_engine_attempt)
    g.auto_start_engine_attempt()
    return true
end

local current_version = g.Get_SWFL_Current_Game_Version_Value()
if current_version and current_version:IsA("StringValue") then
    if current_version.Value ~= "1.0.0" then
        if g.Send_Notification and typeof(g.Send_Notification) == "function" then
            g.Send_Notification("Flames Hub", "[Ignore]: This script was designed for game version: V1.0.0, it is currently: "..tostring(current_version.Value)..", update will be soon.", 10)
        else
            if g.notify and typeof(g.notify) == "function" then
                g.notify("Info", "[Ignore]: This script was designed for game version: V1.0.0, it is currently: "..tostring(current_version.Value)..", update will be soon.", 10)
            end
        end
    end
end

g.Find_Inventory_Controller_ModuleScript_PG = function()
    for _, v in ipairs(PlayerGui:GetDescendants()) do
        if v:IsA("ModuleScript") and v.Name:lower():find("inventory") and v.Name:lower():find("controller") then
            return v
        end
    end
    return nil
end

-- [[ Internal Backpack functionality / usage. ]] --
g.find_inventory_item = function(name)
    if type(name) ~= "string" or name == "" then return end
    local module = g.Find_Inventory_Controller_ModuleScript_PG()
    if not module or not module:IsA("ModuleScript") then return end
    local controller = require and require(module)
    if not controller or typeof(controller) ~= "table" then return end
    local replica = controller.Replica
    if replica and typeof(replica) ~= "table" then return end
    local inventory = replica and replica.Data and replica.Data.Inventory
    if not inventory or not inventory.Slots then return end
    local search_name = string.lower(name)
    for i = 1, inventory.MaxSlots do
        local slot = inventory.Slots[tostring(i)]
        if slot then
            local item = controller:FindToolDataFromToolID(slot.ToolID)
            local display_name = item and item.DisplayName
            if type(display_name) == "string" and string.find(string.lower(display_name), search_name, 1, true) then return item end
        end
    end
    return nil
end

g.Find_Phone_Call_Back_Function_Remote_Function_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("RemoteFunction") and v.Name:lower():find("phone") and v.Name:lower():find("callback") and v.Name:lower():find("function") then
            return v
        end
    end
    return nil
end

g.Resolve_Player_Argument = function(player_arg)
    if typeof(player_arg) == "Instance" then
        if player_arg:IsA("Player") and player_arg.Parent == Players then return player_arg end
        return nil
    end

    local user_id
    if type(player_arg) == "number" then
        user_id = player_arg
    elseif type(player_arg) == "string" then
        local value = string.match(player_arg, "^%s*(.-)%s*$")
        if value == "" then return nil end
        if string.match(value, "^%d+$") then
            user_id = tonumber(value)
        else
            if type(g.findplr) ~= "function" then return nil end
            local ok, target = pcall(g.findplr, value)
            if ok and typeof(target) == "Instance" and target:IsA("Player") and target.Parent == Players then
                return target
            end
            return nil
        end
    else
        return nil
    end

    if not user_id or user_id <= 0 or user_id % 1 ~= 0 then return nil end
    local ok, target = pcall(function() return Players:GetPlayerByUserId(user_id) end)
    if ok and target and target:IsA("Player") and target.Parent == Players then return target end
    return nil
end

g.Call_Player = function(player_arg)
    local player = typeof(player_arg) == "Instance" and player_arg:IsA("Player") and player_arg or g.findplr(player_arg)
    if not player then g.Send_Notification("Error", "That Player was not found.", 5); return end
    local remote = g.Find_Phone_Call_Back_Function_Remote_Function_RS()
    if remote and remote:IsA("RemoteFunction") then
        pcall(function()
            remote:InvokeServer("OutgoingCall", {
                TargetPlayer = player
            })
        end)
    end
end

g.End_Call_With_Player = function(player_arg)
    local player = typeof(player_arg) == "Instance" and player_arg:IsA("Player") and player_arg or g.findplr(player_arg)
    if not player then g.Send_Notification("Error", "That Player was not found.", 5); return end
    local remote = g.Find_Phone_Call_Back_Function_Remote_Function_RS()
    if remote and remote:IsA("RemoteFunction") then
        pcall(function()
            remote:InvokeServer("EndCall", {
                Caller = player,
                Cancel = true
            })
        end)
    end
end

g.Annoy_Player = function(player_arg)
    local player = g.findplr(player_arg)
    if not player then g.Send_Notification("Error", "That Player was not found.", 5); return end
    local remote = g.Find_Phone_Call_Back_Function_Remote_Function_RS()
    if not remote or not remote:IsA("RemoteFunction") then g.Send_Notification("Error", "RemoteFunction: PhoneCallbackFunction not found or is not a RemoteFunction (patched?).", 6); return end
    g.Annoying_Player = true
    g.Annoy_Player_Task_Thread = task.spawn(function()
        while g.Annoying_Player == true do
            task.wait(0)
            g.Call_Player(player)
            task.wait(0)
            g.End_Call_With_Player(player)
        end
    end)
end

g.float_connections = {}
g.Vehicle_Float_Running = false
g.vehicle_float_height = 0
g.vehicle_float_base_y = nil
g.vehicle_float_part = nil
g.vehicle_float_max_height = 200
g.vehicle_float_speed = 6
local float_name = "VehFloat_Active"
local float_mobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local float_inc = false
local float_dec = false
local function send_float_notice(message, duration)
    if g.Send_Notification and typeof(g.Send_Notification) == "function" then
        g.Send_Notification("Vehicle Float", message, duration or 3)
    end
end

local function resolve_float_anchor(model)
    if not model or not model:IsA("Model") or not model:IsDescendantOf(Workspace) then return nil end
    local body = model:FindFirstChild("Body")
    local weight = body and (body:FindFirstChild("WeightBrick") or body:FindFirstChild("#Weight"))
    if weight and weight:IsA("BasePart") then
        local root = weight.AssemblyRootPart
        if root and root:IsDescendantOf(model) then return root end
        return weight
    end

    if model.PrimaryPart then return model.PrimaryPart end
    local seat = model:FindFirstChild("DriveSeat", true)
    if seat and seat:IsA("BasePart") then return seat end
    return model:FindFirstChildWhichIsA("BasePart", true)
end

local function get_float_bounds(car)
    local min_x, min_y, min_z = math.huge, math.huge, math.huge
    local max_x, max_z = -math.huge, -math.huge
    for _, part in ipairs(car:GetDescendants()) do
        if part:IsA("BasePart") and part.CanCollide then
            local cf = part.CFrame
            local pos = cf.Position
            local half = part.Size * 0.5
            local right = cf.RightVector
            local up = cf.UpVector
            local look = cf.LookVector
            local extent_x = math.abs(right.X) * half.X + math.abs(up.X) * half.Y + math.abs(look.X) * half.Z
            local extent_y = math.abs(right.Y) * half.X + math.abs(up.Y) * half.Y + math.abs(look.Y) * half.Z
            local extent_z = math.abs(right.Z) * half.X + math.abs(up.Z) * half.Y + math.abs(look.Z) * half.Z
            min_x = math.min(min_x, pos.X - extent_x)
            max_x = math.max(max_x, pos.X + extent_x)
            min_y = math.min(min_y, pos.Y - extent_y)
            min_z = math.min(min_z, pos.Z - extent_z)
            max_z = math.max(max_z, pos.Z + extent_z)
        end
    end

    if min_x == math.huge then return nil end
    return (min_x + max_x) * 0.5, (min_z + max_z) * 0.5, max_x - min_x + 2, max_z - min_z + 2, min_y
end

local function get_float_vehicle()
    local car = g.get_current_vehicle and g.get_current_vehicle()
    if not car or not car:IsA("Model") or not car:IsDescendantOf(Workspace) then return nil end
    return car
end

local function stop_float_connections()
    for _, name in ipairs({
        "vehicle_float_input_began",
        "vehicle_float_input_ended",
        "vehicle_float_heartbeat",
        "vehicle_float_destroy_watch"
    }) do
        local connection = g.float_connections[name]
        if connection then
            connection:Disconnect()
            g.float_connections[name] = nil
        end
    end
end

local function silent_stop_float()
    g.Vehicle_Float_Running = false
    g.vehicle_float_height = 0
    g.vehicle_float_base_y = nil
    float_inc = false
    float_dec = false
    stop_float_connections()
    local fp = g.vehicle_float_part
    if fp and fp.Parent then fp:Destroy() end
    local leftover = Workspace:FindFirstChild(float_name)
    if leftover then leftover:Destroy() end
    g.vehicle_float_part = nil
    if g.Vehicle_Float_Toggle_UI then
        pcall(function()
            g.Vehicle_Float_Toggle_UI:Set(false, false)
        end)
    end
end

g.start_vehicle_float = function()
    if g.Vehicle_Float_Running then
        send_float_notice("Vehicle float is already active.", 3)
        return false
    end

    local car = get_float_vehicle()
    if not car then
        send_float_notice("No current vehicle was detected.", 3)
        return false
    end

    local anchor = resolve_float_anchor(car)
    if not anchor then
        send_float_notice("Could not resolve the vehicle anchor.", 3)
        return false
    end

    local _, _, size_x, size_z, base_y = get_float_bounds(car)
    if not base_y then
        send_float_notice("No collidable vehicle parts were found.", 3)
        return false
    end

    local old_part = Workspace:FindFirstChild(float_name)
    if old_part then old_part:Destroy() end
    local fp = Instance.new("Part")
    fp.Name = float_name
    fp.Size = Vector3.new(size_x, 1, size_z)
    fp.Transparency = 1
    fp.Anchored = true
    fp.CanCollide = true
    fp.CanTouch = false
    fp.CanQuery = false
    fp.CastShadow = false
    fp.Parent = Workspace

    g.vehicle_float_part = fp
    g.vehicle_float_base_y = base_y
    g.vehicle_float_height = 0
    g.Vehicle_Float_Running = true
    float_inc = false
    float_dec = false
    g.float_connections.vehicle_float_destroy_watch = car.AncestryChanged:Connect(function()
        if not car:IsDescendantOf(Workspace) then
            silent_stop_float()
        end
    end)

    if not float_mobile then
        g.float_connections.vehicle_float_input_began = UserInputService.InputBegan:Connect(function(input, processed)
            if processed then return end
            if input.KeyCode == Enum.KeyCode.Y then float_inc = true end
            if input.KeyCode == Enum.KeyCode.T then float_dec = true end
        end)

        g.float_connections.vehicle_float_input_ended = UserInputService.InputEnded:Connect(function(input)
            if input.KeyCode == Enum.KeyCode.Y then float_inc = false end
            if input.KeyCode == Enum.KeyCode.T then float_dec = false end
        end)
    end

    g.float_connections.vehicle_float_heartbeat = RunService.Heartbeat:Connect(function(dt)
        if not g.Vehicle_Float_Running then return end
        local current_car = get_float_vehicle()
        local fp_now = g.vehicle_float_part
        if current_car ~= car or not fp_now or not fp_now.Parent then
            silent_stop_float()
            return
        end

        if not resolve_float_anchor(current_car) then
            silent_stop_float()
            return
        end

        local move_up = float_inc
        local move_down = float_dec
        if float_mobile and control_module then
            local ok, move_vector = pcall(function() return control_module:GetMoveVector() end)
            if ok and move_vector then
                move_up = move_vector.Z < -0.1
                move_down = move_vector.Z > 0.1
            end
        end

        if move_up then
            g.vehicle_float_height = math.min(
                g.vehicle_float_max_height,
                g.vehicle_float_height + g.vehicle_float_speed * dt
            )
        elseif move_down then
            g.vehicle_float_height = math.max(
                0,
                g.vehicle_float_height - g.vehicle_float_speed * dt
            )
        end

        local cx, cz, sx, sz = get_float_bounds(current_car)
        if not cx or not cz or not sx or not sz then
            silent_stop_float()
            return
        end

        fp_now.Size = Vector3.new(sx, 1, sz)
        local target_y = g.vehicle_float_base_y + g.vehicle_float_height - fp_now.Size.Y * 0.5 - 0.05
        fp_now.CFrame = CFrame.new(cx, target_y, cz)
    end)

    if float_mobile then
        send_float_notice("Vehicle float active. Forward raises it; back lowers it.", 5)
    else
        send_float_notice("Vehicle float active. Y raises it; T lowers it.", 5)
    end
    return true
end

g.stop_vehicle_float = function()
    if not g.Vehicle_Float_Running then
        send_float_notice("Vehicle float is not active.", 3)
        return false
    end

    silent_stop_float()
    send_float_notice("Vehicle float disabled.", 3)
    return true
end

g.toggle_vehicle_float = function()
    if g.Vehicle_Float_Running then return g.stop_vehicle_float() end
    return g.start_vehicle_float()
end

g._Set_WalkSpeed = function(speed)
    local char = speaker.Character or g.get_char(speaker)
    if not char or not char:IsDescendantOf(game or Workspace) then return end
    local human = char and char:FindFirstChildOfClass("Humanoid") or g.get_human(speaker)
    if not human or not human.Parent or not human:IsDescendantOf(game or Workspace) then return end
    pcall(function() human.WalkSpeed = speed end)
end

g._Set_Jump_Power_Height = function(value)
    if not value or value == " " or not tonumber(value) then value = StarterPlayer.CharacterJumpPower end
    local char = speaker.Character or g.get_char(speaker)
    if not char or not char:IsDescendantOf(game or Workspace) then return end
    local human = char and char:FindFirstChildOfClass("Humanoid") or g.get_human(speaker)
    if not human or not human.Parent or not human:IsDescendantOf(game or Workspace) then return end
    local _Use_Jump_Power = StarterPlayer.CharacterUseJumpPower
    if _Use_Jump_Power then
        pcall(function() human.JumpPower = value end)
    else
        pcall(function() human.JumpHeight = value end)
    end
end

g._Set_Gravity = function(value)
    if not value or value == " " or not tonumber(value) then value = Workspace.Gravity end
    Workspace.Gravity = value
end

g.Jump_Bypass_Running = false

g.Bypass_Jump_Cooldown = function()
    local char = speaker.Character or g.get_char(speaker)
    if not char or not char:IsDescendantOf(game or Workspace) then return false end
    local human = char:FindFirstChildOfClass("Humanoid") or g.get_human(speaker)
    if not human or not human.Parent or not human:IsDescendantOf(game or Workspace) then return false end
    local _Use_Jump_Power = StarterPlayer.CharacterUseJumpPower
    if _Use_Jump_Power then
        pcall(function() human.JumpPower = StarterPlayer.CharacterJumpPower end)
    else
        pcall(function() human.JumpHeight = StarterPlayer.CharacterJumpHeight end)
    end

    pcall(function()
        human:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
        human.AutoJumpEnabled = true
        human.Jump = false
    end)

    local player_module = PlayerScripts and PlayerScripts:FindFirstChild("PlayerModule")
    if player_module and player_module:IsA("ModuleScript") then
        local loaded, controls = pcall(function() return require(player_module):GetControls() end)
        if loaded and controls then pcall(function() controls:Enable() end) end
    end
    return true
end

g.Start_Jump_Bypass_Loop = function()
    if g.Jump_Bypass_Running then return end
    g.Jump_Bypass_Running = true
    task.spawn(function()
        while g.Jump_Bypass_Running == true do
            g.Bypass_Jump_Cooldown()
            task.wait(0.1)
        end
    end)
end

g.Stop_Jump_Bypass_Loop = function() g.Jump_Bypass_Running = false end
g.Is_Jump_Bypass_Running = function() return g.Jump_Bypass_Running == true end
local navigation_env = getgenv()
if navigation_env.Standalone_Navigation_Heartbeat then
    navigation_env.Standalone_Navigation_Heartbeat:Disconnect()
    navigation_env.Standalone_Navigation_Heartbeat = nil
end
navigation_env.Currently_Navigating = false
local old_route_folder = Workspace:FindFirstChild("StandaloneNavigationRoute")
if old_route_folder then old_route_folder:Destroy() end
g.Find_Navigation_Model_WS = function()
    for _, v in ipairs(Workspace:GetChildren()) do
        if v:IsA("Model") and v.Name:lower():find("navigation") then
            return v
        end
    end
    return nil
end

local endpoint_names = {
    daisytea = "DaisyTea", sussys = "SusAuto", stilhaus = "Stilhaus", sunset = "SunsetTuning",
    jeffspizza = "JeffPizza", mbi = "MBI", fd = "FireDept", pd = "PoliceStation",
    hospital = "UrgentCare", valleycorner = "ValleyCorner", wave = "WavePhones", bom = "BankMoney",
    edys = "EdyGuns", jays = "JaysFood", apartment = "BayResidences", mirage = "ClubMirage",
    fintech = "Fintech", dweller = "DwellerMarine", dealer = "SparrowDealer"
}

g.navigation_folder = g.Find_Navigation_Model_WS()
g.nav_endpoints = g.navigation_folder and g.navigation_folder:FindFirstChild("NavEndpoints")
g.route_folder = Instance.new("Folder")
g.route_folder.Name = "StandaloneNavigationRoute"
g.route_folder.Parent = Workspace
g.route_beam = nil
g.navigation_active = false
g.navigation_mode = nil
g.navigation_destination = nil
g.navigation_destination_part = nil
g.navigation_arrival_distance = 75
g.nav_raycast_params = RaycastParams.new()
g.nav_raycast_params.FilterType = Enum.RaycastFilterType.Exclude
g.nav_raycast_params.IgnoreWater = true
g.Resolve_Navigation_Destination = function(destination)
    if typeof(destination) == "Vector3" then return destination, "custom", nil end
    if typeof(destination) == "Instance" then
        if destination:IsA("BasePart") and destination:IsDescendantOf(Workspace) then return destination.Position, destination.Name, destination end
        return nil
    end

    if type(destination) ~= "string" then return nil end
    local key = string.lower(destination):match("^%s*(.-)%s*$")
    if not key or key == "" then return nil end
    local endpoint_name = endpoint_names[key]
    local endpoint = endpoint_name and g.nav_endpoints and g.nav_endpoints:FindFirstChild(endpoint_name)
    if endpoint and endpoint:IsA("BasePart") then return endpoint.Position, key, endpoint end
    local position = Map_Locations[key]
    if position then return position, key, nil end
    return nil
end

g.Get_Navigation_Root = function(mode)
    if mode == "car" then
        if type(g.get_current_vehicle) ~= "function" then return nil end
        local vehicle = g.get_current_vehicle()
        if typeof(vehicle) ~= "Instance" or not vehicle:IsA("Model") or not vehicle:IsDescendantOf(Workspace) then return nil end
        local seat = vehicle:FindFirstChild("DriveSeat", true) or vehicle:FindFirstChildWhichIsA("VehicleSeat", true)
        if seat and seat:IsA("BasePart") then return seat.AssemblyRootPart or seat, vehicle end
        local weight = vehicle:FindFirstChild("WeightBrick", true) or vehicle:FindFirstChild("#Weight", true)
        if weight and weight:IsA("BasePart") then return weight.AssemblyRootPart or weight, vehicle end
        local part = vehicle.PrimaryPart or vehicle:FindFirstChildWhichIsA("BasePart", true)
        if part then return part.AssemblyRootPart or part, vehicle end
        return nil
    end

    local character = speaker.Character or g.get_char(speaker)
    if not character or not character:IsDescendantOf(game or Workspace) then return nil end
    local root = character and character:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    if not root or not root.Parent then return end
    if root and root.Parent and root:IsA("BasePart") then return root, character end
    return nil
end

g.Create_Route_Beam = function()
    local part0 = Instance.new("Part")
    part0.Name = "RoutePoint0"
    part0.Anchored = true
    part0.Transparency = 1
    part0.CanCollide = false
    part0.CanTouch = false
    part0.CanQuery = false
    part0.CastShadow = false
    part0.Size = Vector3.new(0.1, 0.1, 0.1)
    part0.Parent = g.route_folder

    local part1 = part0:Clone()
    part1.Name = "RoutePoint1"
    part1.Parent = g.route_folder

    local attachment0 = Instance.new("Attachment")
    attachment0.Parent = part0

    local attachment1 = Instance.new("Attachment")
    attachment1.Parent = part1

    local beam = Instance.new("Beam")
    beam.Attachment0 = attachment0
    beam.Attachment1 = attachment1
    beam.Width0 = 1.2
    beam.Width1 = 1.2
    beam.Color = ColorSequence.new(Color3.fromRGB(140, 255, 140))
    beam.Transparency = NumberSequence.new(0.15)
    beam.FaceCamera = true
    beam.LightEmission = 0.6
    beam.Segments = 1
    beam.Enabled = false
    beam.Parent = part0
    return { part0 = part0, part1 = part1, beam = beam }
end

g.Clamp_Beam_To_Wall = function(from_position, to_position)
    local direction = to_position - from_position
    local result = Workspace:Raycast(from_position, direction, g.nav_raycast_params)
    if result then return result.Position - direction.Unit * 1.5 end
    return to_position
end

g.Render_Navigation_Route = function(root_position)
    if not g.route_beam then g.route_beam = g.Create_Route_Beam() end
    local origin = root_position + Vector3.new(0, 2, 0)
    local target = g.navigation_destination + Vector3.new(0, 2, 0)
    g.route_beam.part0.Position = origin
    g.route_beam.part1.Position = g.Clamp_Beam_To_Wall(origin, target)
    g.route_beam.beam.Enabled = true
end

g.Highlight_Destination = function()
    if not g.navigation_destination_part then return end
    local highlight = Instance.new("Highlight")
    highlight.FillColor = Color3.fromRGB(140, 255, 140)
    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    highlight.FillTransparency = 0.5
    highlight.Adornee = g.navigation_destination_part.Parent or g.navigation_destination_part
    highlight.Parent = g.navigation_destination_part
    task.delay(3, function() if highlight then highlight:Destroy() end end)
end

g.Navigate_To = function(destination, mode)
    local destination_position, _, destination_part = g.Resolve_Navigation_Destination(destination)
    if not destination_position then return false end
    if mode ~= "car" and mode ~= "walk" then return false end
    local root = g.Get_Navigation_Root(mode)
    if not root then return false end
    g.nav_raycast_params.FilterDescendantsInstances = { g.route_folder, root.Parent }
    g.navigation_mode = mode
    g.navigation_destination = destination_position
    g.navigation_destination_part = destination_part
    g.navigation_active = true
    navigation_env.Currently_Navigating = true
    g.Render_Navigation_Route(root.Position)
    g.Start_Navigation_Loop()
    return true
end

g.End_Navigation = function(arrived)
    g.navigation_active = false
    navigation_env.Currently_Navigating = false
    g.navigation_mode = nil
    g.navigation_destination = nil
    g.navigation_destination_part = nil
    if g.route_beam then g.route_beam.beam.Enabled = false end
    if arrived then
        g.Highlight_Destination()
        g.Send_Notification("[GPS]", "You have arrived at your destination.", 3)
    end
end

g.Is_Navigating = function() return g.navigation_active end
g.Start_Navigation_Loop = function()
    if navigation_env.Standalone_Navigation_Heartbeat then return end
    task.spawn(function()
        while navigation_env.Currently_Navigating == true do
            if not g.navigation_active then break end
            local root = g.Get_Navigation_Root(g.navigation_mode)
            if not root then
                g.End_Navigation(false)
                break
            end
            if (root.Position - g.navigation_destination).Magnitude <= g.navigation_arrival_distance then
                g.End_Navigation(true)
                break
            end
            g.Render_Navigation_Route(root.Position)
            task.wait(math.random(30, 75) / 100)
        end
    end)
end

g.Stop_Navigation_Loop = function()
    navigation_env.Currently_Navigating = false
    g.End_Navigation(false)
end

g.Destroy_Navigation = function()
    g.Stop_Navigation_Loop()
    if g.route_folder then
        g.route_folder:Destroy()
        g.route_folder = nil
    end
    g.route_beam = nil
end

g.Change_Paint_Color_Car = function(index_n)
    local Event = g.Find_Customization_Purchase_Remote_Function_RS()
    if not Event or not Event:IsA("RemoteFunction") then return end
    local current_car = g.get_current_vehicle()
    if not current_car or not current_car:IsA("Model") then g.Send_Notification("Flames Hub", "No Vehicle spawned, please spawn one.", 3); return end
    Event:InvokeServer(
        tostring(current_car:GetAttribute("data_key")),
        {
            {
                Type = "Paint",
                Values = {
                    FactoryPaintIndex = index_n
                },
                Tags = {},
                ID = "FactoryPaint",
                Price = 0,
                DisplayName = "Factory Paint Respray"
            }
        }
    )
end

g.Respawn_Current_Vehicle = function()
    getgenv().Respawn_Vehicle_Cooldown = false
    local current_car = g.get_current_vehicle()
    if not current_car or not current_car:IsA("Model") then g.Send_Notification("Flames Hub", "No Vehicle spawned, please spawn one.", 3); return end
    local char = speaker.Character or g.get_char(speaker)
    if not char or not char:IsA("Model") then g.Send_Notification("Flames Hub", "No Character found.", 3); return end
    local human = char and char:FindFirstChildWhichIsA("Humanoid") or g.get_human(speaker)
    if not human or not human.Parent or not human:IsDescendantOf(game or Workspace) then g.Send_Notification("Flames Hub", "No Humanoid found.", 2); return end
    if human and human.Parent and human.Sit and human.SeatPart == current_car:FindFirstChildOfClass("VehicleSeat") then
        human:ChangeState(3)
        task.wait(0.2)
    else
        g.Send_Notification("Flames Hub", "You must be seated in your vehicle to respawn it.", 3)
        return
    end

    local data_key = current_car:GetAttribute("data_key")
    if not data_key then
        g.Send_Notification("Flames Hub", "Could not resolve vehicle data_key.", 3)
        return
    end
    local r = g.Find_Spawn_Vehicle_Remote_Event_RS()
    if not r or not r:IsA("RemoteEvent") then g.Send_Notification("Flames Hub", "Spawn Vehicle Remote Event not found.", 3); return end
    r:FireServer(tostring(data_key))
end

g.Find_Databases_Folder_In_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("databases") then
            return v
        end
    end
    return nil
end

local function get_long_bracket_end(source_text, start_index)
    if string.sub(source_text, start_index, start_index) ~= "[" then return nil end
    local index = start_index + 1
    while string.sub(source_text, index, index) == "=" do index += 1 end
    if string.sub(source_text, index, index) ~= "[" then return nil end
    local equals_count = index - start_index - 1
    local closing = "]" .. string.rep("=", equals_count) .. "]"
    local _, closing_end = string.find(source_text, closing, index + 1, true)
    return closing_end and closing_end + 1 or #source_text + 1
end

local function _strip_comments(source_text) -- not used rn.
    local output = {}
    local index = 1
    while index <= #source_text do
        local char = string.sub(source_text, index, index)
        if char == "\"" or char == "'" then
            local start_index = index
            index += 1
            while index <= #source_text do
                local current = string.sub(source_text, index, index)
                if current == "\\" then
                    index += 2
                elseif current == char then
                    index += 1
                    break
                else
                    index += 1
                end
            end

            table.insert(output, string.sub(source_text, start_index, index - 1))
        elseif char == "[" then
            local long_end = get_long_bracket_end(source_text, index)
            if long_end then
                table.insert(output, string.sub(source_text, index, long_end - 1))
                index = long_end
            else
                table.insert(output, char)
                index += 1
            end
        elseif char == "-" and string.sub(source_text, index + 1, index + 1) == "-" then
            local long_end = get_long_bracket_end(source_text, index + 2)
            if long_end then
                local comment_text = string.sub(source_text, index, long_end - 1)
                table.insert(output, (string.gsub(comment_text, "[^\r\n]", "")))
                index = long_end
            else
                while index <= #source_text do
                    local current = string.sub(source_text, index, index)
                    if current == "\n" or current == "\r" then break end
                    index += 1
                end
            end
        else
            table.insert(output, char)
            index += 1
        end
    end

    return table.concat(output)
end

local global_env = getgenv()
local databases_folder = g.Find_Databases_Folder_In_RS()
if databases_folder and databases_folder:IsA("Folder") then
    local function load_dump(name)
        local module = databases_folder:FindFirstChild(name)
        if not module or not module:IsA("ModuleScript") then return nil end
        local loaded, database = pcall(require, module)
        if not loaded or type(database) ~= "table" or type(database.Dump) ~= "function" then return nil end
        local dumped, values = pcall(database.Dump, database)
        if not dumped or type(values) ~= "table" then return nil end
        return values
    end

    local vehicle_restrictions = load_dump("TuningRestrictions")
    local part_database = load_dump("PartDatabase")
    local conversions = load_dump("Conversions")
    local aspiration_presets = load_dump("AspirationPresets")
    local vehicle_catalog = load_dump("Dealership")
    if vehicle_restrictions and part_database and conversions and aspiration_presets and vehicle_catalog then
        local vehicles = {}
        for vehicle_uid, catalog_entry in pairs(vehicle_catalog) do
            vehicles[vehicle_uid] = {
                catalog = catalog_entry,
                restrictions = vehicle_restrictions[vehicle_uid]
            }
        end

        for vehicle_uid, restrictions in pairs(vehicle_restrictions) do
            if not vehicles[vehicle_uid] then
                vehicles[vehicle_uid] = {
                    restrictions = restrictions
                }
            end
        end

        local vehicle_count = 0
        for _ in pairs(vehicles) do vehicle_count += 1 end
        global_env.vehicle_tuning_data = {
            vehicles = vehicles,
            catalog = vehicle_catalog,
            restrictions = vehicle_restrictions,
            parts = part_database,
            conversions = conversions,
            aspiration_presets = aspiration_presets,
            vehicle_count = vehicle_count,
            place_id = game.PlaceId
        }
    else
        g.Send_Notification("Flames Hub", "Vehicle tuning cache: one or more database tables could not be loaded, falling back to static table.", 15)

    end
end

g.Fully_Upgrade_Vehicle = function()
    local current_car = g.get_current_vehicle()
    if not current_car or not current_car:IsA("Model") then g.Send_Notification("Flames Hub", "No Vehicle spawned, please spawn one.", 3); return end
    local Event = g.Find_Customization_Purchase_Remote_Function_RS()
    if not Event or not Event:IsA("RemoteFunction") then return end
    Event:InvokeServer(
        tostring(current_car:GetAttribute("data_key")),
        {
            {
                Type = "TuningPart",
                Values = {
                    ButtonName = "STAGE 3",
                    ButtonIcon = "DefaultGear",
                    Values = 1,
                    Category = "Engine",
                    ListName = "Stage 3 Engine Package",
                    LayoutOrder = 3,
                    Price = 0,
                    Subcategory = "Engine"
                },
                Tags = {},
                ID = "Engine_3",
                Price = 0,
                DisplayName = "Stage 3 Engine Package"
            },
            {
                Type = "TuningPart",
                Values = {
                    ButtonName = "SUPERCHARGER",
                    ButtonIcon = "Supercharger",
                    Values = {
                        Turbochargers = 1,
                        Superchargers = 1
                    },
                    Category = "Engine",
                    ListName = "Supercharger Swap",
                    LayoutOrder = 3,
                    Price = 0,
                    Subcategory = "Aspiration"
                },
                Tags = {},
                ID = "Supercharger",
                Price = 0,
                DisplayName = "Supercharger Swap"
            },
            {
                Type = "TuningPart",
                Values = {
                    ButtonName = "4L Roots",
                    ButtonIcon = "Supercharger",
                    Values = {
                        S_PeakBoost = 25,
                        S_Response = 0.90000000000000002,
                        BlowerPitch = 1.3140000000000001,
                        SuperchargerType = "Roots",
                        S_EfficiencyLossRPM = 4000,
                        S_EfficiencyCurve = 0.32000000000000001,
                        S_EfficiencyLoss = 7,
                        S_Efficiency = 15,
                        BlowerVolume = 0.34999999999999998
                    },
                    Category = "Engine",
                    ListName = "4L Roots",
                    LayoutOrder = 36,
                    Price = 0,
                    Subcategory = "AspirationPresets"
                },
                Tags = {},
                ID = "4LSupercharger",
                Price = 0,
                DisplayName = "4L Roots"
            },
            {
                Type = "TuningPart",
                Values = {
                    ButtonName = "STREET LOWERING",
                    ButtonIcon = "DefaultGear",
                    Values = 0.10000000000000001,
                    Category = "Chassis",
                    ListName = "Street Height Suspension",
                    LayoutOrder = 1,
                    Price = 0,
                    Subcategory = "Suspension"
                },
                Tags = {},
                ID = "SuspensionHeight_1",
                Price = 0,
                DisplayName = "Street Height Suspension"
            },
            {
                Type = "TuningPart",
                Values = {
                    ButtonName = "STAGE 3",
                    ButtonIcon = "Weight",
                    Values = 150,
                    Category = "Body",
                    ListName = "Max Weight Reduction",
                    LayoutOrder = 3,
                    Price = 0,
                    Subcategory = "WeightReduction"
                },
                Tags = {},
                ID = "Weight_3",
                Price = 0,
                DisplayName = "Max Weight Reduction"
            }
        }
    )
end

g.Sussys_Auto_Parts_Positions = {
    Sussys_Cashier_Counter_1_Position = Vector3.new(487, 6, 1747),
    Sussys_Cashier_Counter_2_Position = Vector3.new(498, 6, 1738),
    Sussys_Cashier_Computer_1_Position = Vector3.new(490, 6, 1744),
    Sussys_Cashier_Computer_2_Position = Vector3.new(495, 6, 1741),
}

g.sussys_auto_scan_running = false
g.sussys_prompt_activation_distance = 15
g.sussys_patrol_wait = 0.5
g.sussys_dispatch_thread = nil
g.sussys_connections = {}
getgenv().sussys_debug_log = {}
g.Sussys_Debug_Log_Line = function(line)
	table.insert(getgenv().sussys_debug_log, string.format("[%.2f] %s", os.clock(), tostring(line)))
end

g.Dump_Sussys_Debug = function()
	local ok = pcall(function() setclipboard(table.concat(getgenv().sussys_debug_log, "\n")) end)
	if g.notify and typeof(g.notify) == "function" then
		g.notify(ok and "Success" or "Error", ok and "Sussys debug log copied to clipboard." or "Clipboard copy failed.", 3)
	end
end

local function teleport_char(pos, label)
	local char = speaker.Character or (g.get_char and g.get_char(speaker))
	if not char or not char:IsDescendantOf(game) or not char:FindFirstChild("HumanoidRootPart") then
		g.Sussys_Debug_Log_Line("teleport failed, no character: " .. tostring(label))
		return false
	end
	if not pos then
		g.Sussys_Debug_Log_Line("teleport failed, no pos: " .. tostring(label))
		return false
	end
	pcall(function() char:PivotTo(CFrame.new(pos + Vector3.new(0, 3, 0))) end)
	g.Sussys_Debug_Log_Line("teleported: " .. tostring(label))
	return true
end

local function job_check_ok()
	local is_working_ok, is_working = pcall(function() return LocalPlayer:GetAttribute("IsWorking") end)
	local current_job_ok, current_job = pcall(function() return LocalPlayer:GetAttribute("CurrentJob") end)
	return is_working_ok and is_working == true and current_job_ok and current_job == "Sussys"
end

local function get_cashier_folder()
	local job_misc = Workspace:FindFirstChild("JobLocations")
	job_misc = job_misc and job_misc:FindFirstChild("Sussys")
	job_misc = job_misc and job_misc:FindFirstChild("JobMisc")
	job_misc = job_misc and job_misc:FindFirstChild("Interaction")
	return job_misc and job_misc:FindFirstChild("Cashiers")
end

local function get_cashier_instance(index)
	local folder = get_cashier_folder()
	return folder and folder:FindFirstChild("Cashier" .. tostring(index))
end

local function fire_prompt_safe(prompt, label)
	if not (fireproximityprompt and typeof(fireproximityprompt) == "function") then
		g.Sussys_Debug_Log_Line("fireproximityprompt missing")
		return false
	end
	if not prompt or not prompt.Parent then
		g.Sussys_Debug_Log_Line("fire skipped, prompt gone: " .. tostring(label))
		return false
	end
	local ok = pcall(fireproximityprompt, prompt)
	g.Sussys_Debug_Log_Line(string.format("fire %s: %s (%s)", ok and "ok" or "FAILED", label, prompt.Name))
	return ok
end

local function fire_prompt_until_gone(prompt, label, max_attempts)
	max_attempts = max_attempts or 500
	local fired = 0
	while g.sussys_auto_scan_running and prompt and prompt.Parent and prompt.Enabled and fired < max_attempts do
		if not fire_prompt_safe(prompt, label) then break end
		fired = fired + 1
		task.wait()
	end
	g.Sussys_Debug_Log_Line(string.format("fired %d times: %s", fired, label))
	if fired >= max_attempts then
		g.Sussys_Debug_Log_Line("HIT MAX ATTEMPTS, prompt still enabled: " .. label)
	end
end

local function find_task_progress_label()
	for _, v in ipairs(PlayerGui:GetDescendants()) do
		if v:IsA("TextLabel") and v.Name:lower():find("percentage") and v.Parent and v.Parent.Name:lower():find("task") and v.Parent:IsA("Frame") then
			return v
		end
	end
	return nil
end

local function parse_progress_done(text)
	if type(text) ~= "string" then return false end
	local num, den = text:match("(%d+)%s*/%s*(%d+)")
	if num and den then
		local n, d = tonumber(num), tonumber(den)
		if n and d and d > 0 and n >= d then return true end
	end
	local pct = text:match("(%d+)%%")
	if pct then
		local p = tonumber(pct)
		if p and p >= 100 then return true end
	end
	return false
end

local function wait_for_task_done_or_gone(timeout)
	timeout = timeout or 30
	local deadline = os.clock() + timeout
	while os.clock() < deadline and g.sussys_auto_scan_running do
		local label = find_task_progress_label()
		if not label then return true end
		if parse_progress_done(label.Text) then return true end
		task.wait()
	end
	g.Sussys_Debug_Log_Line("task wait timed out")
	return false
end

local function service_cashier(index)
	local cashier_instance = get_cashier_instance(index)
	if not cashier_instance then
		g.Sussys_Debug_Log_Line("no cashier instance for index " .. tostring(index))
		return
	end

	local counter_pos = index == 1 and g.Sussys_Auto_Parts_Positions.Sussys_Cashier_Counter_1_Position or g.Sussys_Auto_Parts_Positions.Sussys_Cashier_Counter_2_Position
	local computer_pos = index == 1 and g.Sussys_Auto_Parts_Positions.Sussys_Cashier_Computer_1_Position or g.Sussys_Auto_Parts_Positions.Sussys_Cashier_Computer_2_Position

	teleport_char(counter_pos, "counter " .. index)
	local asset_holding = cashier_instance:FindFirstChild("AssetHolding")
	if asset_holding then
		for _, item_model in ipairs(asset_holding:GetChildren()) do
			if not g.sussys_auto_scan_running then return end
			local scan_prompt = item_model:FindFirstChild("ScanItem")
			if scan_prompt and scan_prompt.Parent and scan_prompt.Enabled then
				scan_prompt.HoldDuration = 0
				scan_prompt.MaxActivationDistance = g.sussys_prompt_activation_distance
				fire_prompt_until_gone(scan_prompt, "scan item " .. index)
			end
		end
	end

	teleport_char(computer_pos, "computer " .. index)
	local interactions = cashier_instance:FindFirstChild("Interactions")
	local confirm_folder = interactions and interactions:FindFirstChild("ConfirmPurchase")
	local confirm_prompt = confirm_folder and confirm_folder:FindFirstChild("ConfirmPurchase")
	if confirm_prompt and confirm_prompt.Parent and confirm_prompt.Enabled then
		confirm_prompt.HoldDuration = 0
		confirm_prompt.MaxActivationDistance = g.sussys_prompt_activation_distance
		fire_prompt_until_gone(confirm_prompt, "confirm purchase " .. index)
	end

	wait_for_task_done_or_gone(30)
end

local function sussys_patrol_loop()
	local current_index = 1
	g.Sussys_Debug_Log_Line("patrol loop started")
	while g.sussys_auto_scan_running do
		if not LocalPlayer or not LocalPlayer.Parent then
			g.sussys_auto_scan_running = false
			break
		end
		if not job_check_ok() then
			g.Sussys_Debug_Log_Line("job check failed, waiting")
			task.wait(1)
		else
			pcall(service_cashier, current_index)
			current_index = current_index == 1 and 2 or 1
			task.wait()
		end
	end
	g.Sussys_Debug_Log_Line("patrol loop stopped")
	g.sussys_dispatch_thread = nil
end

local function on_prompt_shown(prompt, input_type)
	if not prompt or typeof(prompt) ~= "Instance" or not prompt:IsA("ProximityPrompt") then return end
	g.Sussys_Debug_Log_Line("shown: " .. prompt.Name .. " " .. tostring(input_type))
end

local function on_prompt_hidden(prompt)
	if not prompt or typeof(prompt) ~= "Instance" then return end
	g.Sussys_Debug_Log_Line("hidden: " .. prompt.Name)
end

local function on_prompt_triggered(prompt, player)
	if not prompt or typeof(prompt) ~= "Instance" then return end
	g.Sussys_Debug_Log_Line("triggered: " .. prompt.Name .. " by " .. tostring(player and player.Name))
end

local function on_trigger_ended(prompt, player)
	if not prompt or typeof(prompt) ~= "Instance" then return end
	g.Sussys_Debug_Log_Line("trigger ended: " .. prompt.Name .. " by " .. tostring(player and player.Name))
end

g.Teardown_Sussys_Prompt_Connections = function()
	for _, conn in pairs(g.sussys_connections) do pcall(function() conn:Disconnect() end) end
	g.sussys_connections = {}
end

g.Setup_Sussys_Prompt_Connections = function()
	g.Teardown_Sussys_Prompt_Connections()
	g.sussys_connections.prompt_shown = ProximityPromptService.PromptShown:Connect(on_prompt_shown)
	g.sussys_connections.prompt_hidden = ProximityPromptService.PromptHidden:Connect(on_prompt_hidden)
	g.sussys_connections.prompt_triggered = ProximityPromptService.PromptTriggered:Connect(on_prompt_triggered)
	g.sussys_connections.trigger_ended = ProximityPromptService.PromptTriggerEnded:Connect(on_trigger_ended)
end

g.Toggle_Sussys_Auto_Scan = function(state)
	if state == g.sussys_auto_scan_running then return end
	g.sussys_auto_scan_running = state
	if state then
		g.sussys_dispatch_thread = task.spawn(sussys_patrol_loop)
		if g.notify and typeof(g.notify) == "function" then g.notify("Success", "Sussys auto-scan enabled.", 3) end
	else
		if g.notify and typeof(g.notify) == "function" then g.notify("Success", "Sussys auto-scan disabled.", 3) end
	end
end

g.Setup_Sussys_Prompt_Connections()
g.FlyEnabled = g.FlyEnabled or false
g.FlySpeed = g.FlySpeed or 1
g.FlyKeyDown = g.FlyKeyDown or nil
g.FlyKeyUp = g.FlyKeyUp or nil
g.MobileFlyConn = g.MobileFlyConn or nil
g.PcFlyConn = g.PcFlyConn or nil
g.EnableFly = function(state, speed, vfly)
    if g.FlyEnabled then
        local converted_speed = tonumber(speed)
        if converted_speed then
            g.FlySpeed = converted_speed
            g.notify("Success", "Fly speed updated to: " .. tostring(g.FlySpeed), 3)
            return
        end
        g.notify("Warning", "Fly is already enabled! Provide a speed to update it.", 5)
        return
    end

    local char = g.Character or speaker.Character or g.get_char(speaker)
    local hrp = g.HumanoidRootPart or char and char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    local hum = g.Humanoid or char and char:FindFirstChildOfClass("Humanoid") or g.get_human(speaker)
    local cam = Workspace.CurrentCamera
    if not hrp or not hum or not hum.Parent or not hrp.Parent or not hum:IsDescendantOf(game) then
        g.notify("Error", "Character is not ready or Humanoid does not exist.", 5)
        return
    end

    if not state then g.DisableFly(); return end
    local converted_speed = tonumber(speed)
    if converted_speed then g.FlySpeed = converted_speed end
    g.FlyEnabled = true
    if g.FlyKeyDown then g.FlyKeyDown:Disconnect(); g.FlyKeyDown = nil end
    if g.FlyKeyUp then g.FlyKeyUp:Disconnect(); g.FlyKeyUp = nil end
    if g.PcFlyConn then g.PcFlyConn:Disconnect(); g.PcFlyConn = nil end
    if g.MobileFlyConn then g.MobileFlyConn:Disconnect(); g.MobileFlyConn = nil end
    if hrp:FindFirstChild("FlyGyro") then hrp.FlyGyro:Destroy() end
    if hrp:FindFirstChild("FlyVelocity") then hrp.FlyVelocity:Destroy() end

    LocalPlayer:SetAttribute("Flying", true)

    local body_gyro = Instance.new("BodyGyro")
    body_gyro.P = 9e4
    body_gyro.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
    body_gyro.CFrame = hrp.CFrame
    body_gyro.Name = "FlyGyro"
    body_gyro.Parent = hrp

    local body_velocity = Instance.new("BodyVelocity")
    body_velocity.MaxForce = Vector3.new(9e9, 9e9, 9e9)
    body_velocity.Velocity = Vector3.zero
    body_velocity.Name = "FlyVelocity"
    body_velocity.Parent = hrp

    hum.PlatformStand = true

    if not Is_Mobile then
        local control = { forward = 0, back = 0, left = 0, right = 0, up = 0, down = 0 }
        g.PcFlyConn = RunService.RenderStepped:Connect(function()
            if not g.FlyEnabled then return end
            if not cam or not hrp or not hum then return end
            local speed_now = ((vfly and (g.VehicleFlySpeed or g.FlySpeed)) or g.FlySpeed) * 50
            local look = cam.CFrame
            local move_vec = ((look.LookVector * (control.forward + control.back)) + ((look * CFrame.new(control.left + control.right, (control.up + control.down) * 0.2, 0)).Position - look.Position))
            if move_vec.Magnitude > 0 then
                move_vec = move_vec.Unit
                body_velocity.Velocity = move_vec * speed_now
            else
                body_velocity.Velocity = body_velocity.Velocity * 0.9
            end

            body_gyro.CFrame = cam.CFrame
        end)

        g.FlyKeyDown = UserInputService.InputBegan:Connect(function(input, game_processed)
            if game_processed then return end
            if input.KeyCode == Enum.KeyCode.W then control.forward = 1 end
            if input.KeyCode == Enum.KeyCode.S then control.back = -1 end
            if input.KeyCode == Enum.KeyCode.A then control.left = -1 end
            if input.KeyCode == Enum.KeyCode.D then control.right = 1 end
            pcall(function() cam.CameraType = Enum.CameraType.Track end)
        end)

        g.FlyKeyUp = UserInputService.InputEnded:Connect(function(input)
            if input.KeyCode == Enum.KeyCode.W then control.forward = 0 end
            if input.KeyCode == Enum.KeyCode.S then control.back = 0 end
            if input.KeyCode == Enum.KeyCode.A then control.left = 0 end
            if input.KeyCode == Enum.KeyCode.D then control.right = 0 end
        end)

        g.notify("Success", "Fly enabled (PC) | Speed: " .. tostring(g.FlySpeed), 5)
        return
    end

    local ok, control_module = pcall(function()
        return require(speaker:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule"):WaitForChild("ControlModule"))
    end)
    if not ok or not control_module then
        g.notify("Warning", "ControlModule unavailable; using simple touch fallback.", 5)
        g.MobileFlyConn = RunService.RenderStepped:Connect(function()
            if not g.FlyEnabled then return end
            body_gyro.CFrame = cam.CFrame
            body_velocity.Velocity = Vector3.zero
        end)
        return
    end

    g.MobileFlyConn = RunService.RenderStepped:Connect(function()
        if not g.FlyEnabled then return end
        if not hrp or not hum or not cam then return end
        body_gyro.CFrame = cam.CFrame
        local direction = control_module:GetMoveVector()
        local speed_scaled = ((vfly and (g.VehicleFlySpeed or g.FlySpeed)) or g.FlySpeed) * 50
        if direction.Magnitude > 0 then
            body_velocity.Velocity = (cam.CFrame.LookVector * -direction.Z + cam.CFrame.RightVector * direction.X) * speed_scaled
        else
            body_velocity.Velocity = Vector3.zero
        end
    end)

    g.notify("Success", "Fly enabled (Mobile) | Speed: " .. tostring(g.FlySpeed), 5)
end

g.DisableFly = function()
    if not g.FlyEnabled then g.notify("Warning", "Fly is not enabled!", 3); return end
    g.FlyEnabled = false
    if g.FlyKeyDown then g.FlyKeyDown:Disconnect(); g.FlyKeyDown = nil end
    if g.FlyKeyUp then g.FlyKeyUp:Disconnect(); g.FlyKeyUp = nil end
    if g.PcFlyConn then g.PcFlyConn:Disconnect(); g.PcFlyConn = nil end
    if g.MobileFlyConn then g.MobileFlyConn:Disconnect(); g.MobileFlyConn = nil end
    local char = g.Character or speaker.Character or g.get_char(speaker)
    local hrp = g.HumanoidRootPart or char and char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    local hum = g.Humanoid or char and char:FindFirstChildOfClass("Humanoid") or g.get_human(speaker)
    if hrp and hrp.Parent then
        if hrp:FindFirstChild("FlyGyro") then hrp.FlyGyro:Destroy() end
        if hrp:FindFirstChild("FlyVelocity") then hrp.FlyVelocity:Destroy() end
    end

    if hum and hum.Parent and hum:IsDescendantOf(game) then hum.PlatformStand = false end
    LocalPlayer:SetAttribute("Flying", false)
    g.notify("Success", "Fly is now disabled.", 3)
end

-- [[ Vehicle ESP ]] --
g.vehicle_esp_enabled = false
g.vehicle_esp_rgb_enabled = false
g.vehicle_esp_highlights = {}
g.vehicle_esp_connections = {}
-- [[ Prop Car ESP ]] --
g.prop_esp_enabled = false
g.prop_esp_rgb_enabled = false
g.prop_esp_range = 100
g.prop_esp_highlights = {}
g.prop_esp_connections = {}
local function Is_Own_Vehicle(vehicle)
    local own = g.get_current_vehicle and g.get_current_vehicle()
    return own ~= nil and own == vehicle
end

local function Add_Vehicle_Highlight(vehicle)
    if g.vehicle_esp_highlights[vehicle] then return end
    if Is_Own_Vehicle(vehicle) then return end
    local highlight = Instance.new("Highlight")
    highlight.FillColor = Color3.fromRGB(139, 0, 0)
    highlight.OutlineColor = Color3.fromRGB(255, 0, 0)
    highlight.FillTransparency = 0.5
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Adornee = vehicle
    highlight.Parent = vehicle
    g.vehicle_esp_highlights[vehicle] = highlight
end

local function Remove_Vehicle_Highlight(vehicle)
    local highlight = g.vehicle_esp_highlights[vehicle]
    if highlight then
        highlight:Destroy()
        g.vehicle_esp_highlights[vehicle] = nil
    end
end

local function Refresh_Own_Vehicle_Exclusion()
    for vehicle, highlight in pairs(g.vehicle_esp_highlights) do
        if Is_Own_Vehicle(vehicle) then
            highlight:Destroy()
            g.vehicle_esp_highlights[vehicle] = nil
        end
    end
    local vehicles_folder = g.Get_Vehicles_Folder_WS()
    if vehicles_folder and vehicles_folder:IsA("Folder") then
        for _, vehicle in ipairs(vehicles_folder:GetChildren()) do
            if vehicle:IsA("Model") then Add_Vehicle_Highlight(vehicle) end
        end
    end
end

g.enable_vehicle_esp = function()
    if g.vehicle_esp_enabled then return end
    g.vehicle_esp_enabled = true
    local vehicles_folder = g.Get_Vehicles_Folder_WS()
    if not vehicles_folder or not vehicles_folder:IsA("Folder") then
        g.Send_Notification("Flames Hub", "Vehicles folder not found.", 3)
        g.vehicle_esp_enabled = false
        return
    end

    for _, vehicle in ipairs(vehicles_folder:GetChildren()) do
        if vehicle:IsA("Model") then
            Add_Vehicle_Highlight(vehicle)
        end
    end

    g.vehicle_esp_connections.added = vehicles_folder.ChildAdded:Connect(function(vehicle)
        if vehicle:IsA("Model") then
            Add_Vehicle_Highlight(vehicle)
        end
    end)

    g.vehicle_esp_connections.removed = vehicles_folder.ChildRemoved:Connect(function(vehicle)
        Remove_Vehicle_Highlight(vehicle)
    end)

    g.vehicle_esp_connections.own_vehicle_watch = RunService.Heartbeat:Connect(function()
        Refresh_Own_Vehicle_Exclusion()
    end)
end

g.disable_vehicle_esp = function()
    if not g.vehicle_esp_enabled then return end
    g.vehicle_esp_enabled = false
    for _, conn in pairs(g.vehicle_esp_connections) do conn:Disconnect() end
    g.vehicle_esp_connections = {}
    for vehicle in pairs(g.vehicle_esp_highlights) do Remove_Vehicle_Highlight(vehicle) end
    g.vehicle_esp_highlights = {}
end

g.toggle_vehicle_esp = function(state)
    if state then
        g.enable_vehicle_esp()
    else
        g.disable_vehicle_esp()
    end
end

g.enable_vehicle_esp_rgb = function()
    if g.vehicle_esp_rgb_enabled then return end
    g.vehicle_esp_rgb_enabled = true
    g.vehicle_esp_connections.rgb = RunService.Heartbeat:Connect(function(delta_time)
        local hue = (tick() * 0.15) % 1
        local color = Color3.fromHSV(hue, 1, 1)
        for _, highlight in pairs(g.vehicle_esp_highlights) do
            highlight.FillColor = color
            highlight.OutlineColor = color
        end
    end)
end

g.disable_vehicle_esp_rgb = function()
    if not g.vehicle_esp_rgb_enabled then return end
    g.vehicle_esp_rgb_enabled = false
    if g.vehicle_esp_connections.rgb then
        g.vehicle_esp_connections.rgb:Disconnect()
        g.vehicle_esp_connections.rgb = nil
    end
    for _, highlight in pairs(g.vehicle_esp_highlights) do
        highlight.FillColor = Color3.fromRGB(139, 0, 0)
        highlight.OutlineColor = Color3.fromRGB(255, 0, 0)
    end
end

g.toggle_vehicle_esp_rgb = function(state)
    if state then
        g.enable_vehicle_esp_rgb()
    else
        g.disable_vehicle_esp_rgb()
    end
end

local function Get_Prop_ESP_Root_Position()
    local character = speaker.Character or g.get_char(speaker)
    local root = character and character:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    if root and root.Parent then return root.Position end
    return nil
end

local function Get_Prop_Position(prop)
    if prop.PrimaryPart then return prop.PrimaryPart.Position end
    local part = prop:FindFirstChildWhichIsA("BasePart", true)
    if part then return part.Position end
    return nil
end

local function In_Prop_ESP_Range(prop)
    local origin = Get_Prop_ESP_Root_Position()
    local prop_position = Get_Prop_Position(prop)
    if not origin or not prop_position then return false end
    return (prop_position - origin).Magnitude <= g.prop_esp_range
end

local function Add_Prop_Highlight(prop)
    if g.prop_esp_highlights[prop] then return end
    if not In_Prop_ESP_Range(prop) then return end
    local highlight = Instance.new("Highlight")
    highlight.FillColor = Color3.fromRGB(0, 120, 255)
    highlight.OutlineColor = Color3.fromRGB(0, 200, 255)
    highlight.FillTransparency = 0.5
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Adornee = prop
    highlight.Parent = prop
    g.prop_esp_highlights[prop] = highlight
end

local function Remove_Prop_Highlight(prop)
    local highlight = g.prop_esp_highlights[prop]
    if highlight then
        highlight:Destroy()
        g.prop_esp_highlights[prop] = nil
    end
end

local function Refresh_Prop_ESP_Range()
    local folder = g.Find_Spawned_Prop_Cars_Folder_WS()
    if not folder or not folder:IsA("Folder") then return end
    for _, prop in ipairs(folder:GetChildren()) do
        if prop:IsA("Model") then
            if In_Prop_ESP_Range(prop) then
                Add_Prop_Highlight(prop)
            else
                Remove_Prop_Highlight(prop)
            end
        end
    end
end

g.enable_prop_esp = function()
    if g.prop_esp_enabled then return end
    g.prop_esp_enabled = true
    local folder = g.Find_Spawned_Prop_Cars_Folder_WS()
    if not folder or not folder:IsA("Folder") then
        g.Send_Notification("Flames Hub", "Spawned Prop Cars folder not found.", 3)
        g.prop_esp_enabled = false
        return
    end

    for _, prop in ipairs(folder:GetChildren()) do
        if prop:IsA("Model") then
            Add_Prop_Highlight(prop)
        end
    end

    g.prop_esp_connections.added = folder.ChildAdded:Connect(function(prop)
        if prop:IsA("Model") then
            Add_Prop_Highlight(prop)
        end
    end)

    g.prop_esp_connections.removed = folder.ChildRemoved:Connect(function(prop)
        Remove_Prop_Highlight(prop)
    end)

    g.prop_esp_connections.range_watch = RunService.Heartbeat:Connect(function()
        Refresh_Prop_ESP_Range()
    end)
end

g.disable_prop_esp = function()
    if not g.prop_esp_enabled then return end
    g.prop_esp_enabled = false
    for _, conn in pairs(g.prop_esp_connections) do conn:Disconnect() end
    g.prop_esp_connections = {}
    for prop in pairs(g.prop_esp_highlights) do Remove_Prop_Highlight(prop) end
    g.prop_esp_highlights = {}
end

g.toggle_prop_esp = function(state)
    if state then
        g.enable_prop_esp()
    else
        g.disable_prop_esp()
    end
end

g.set_prop_esp_range = function(value)
    local converted = tonumber(value)
    if converted then g.prop_esp_range = converted end
end

g.enable_prop_esp_rgb = function()
    if g.prop_esp_rgb_enabled then return end
    g.prop_esp_rgb_enabled = true
    g.prop_esp_connections.rgb = RunService.Heartbeat:Connect(function()
        local hue = (tick() * 0.15) % 1
        local color = Color3.fromHSV(hue, 1, 1)
        for _, highlight in pairs(g.prop_esp_highlights) do
            highlight.FillColor = color
            highlight.OutlineColor = color
        end
    end)
end

g.disable_prop_esp_rgb = function()
    if not g.prop_esp_rgb_enabled then return end
    g.prop_esp_rgb_enabled = false
    if g.prop_esp_connections.rgb then
        g.prop_esp_connections.rgb:Disconnect()
        g.prop_esp_connections.rgb = nil
    end
    for _, highlight in pairs(g.prop_esp_highlights) do
        highlight.FillColor = Color3.fromRGB(0, 120, 255)
        highlight.OutlineColor = Color3.fromRGB(0, 200, 255)
    end
end

g.toggle_prop_esp_rgb = function(state)
    if state then
        g.enable_prop_esp_rgb()
    else
        g.disable_prop_esp_rgb()
    end
end

g.fullbright_connections = {}
g.fullbright_toggle = function(state)
	g.fullbright_enabled = state
	if state then
        Lighting.ClockTime = 12
		Lighting.Brightness = 3
        Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        g.fullbright_connections.clock = Lighting:GetPropertyChangedSignal("ClockTime"):Connect(function() if g.fullbright_enabled and Lighting.ClockTime ~= 12 then Lighting.ClockTime = 12 end end)
        g.fullbright_connections.brightness = Lighting:GetPropertyChangedSignal("Brightness"):Connect(function() if g.fullbright_enabled and Lighting.Brightness ~= 3 then Lighting.Brightness = 3 end end)
        g.fullbright_connections.ambient = Lighting:GetPropertyChangedSignal("Ambient"):Connect(function() if g.fullbright_enabled and Lighting.Ambient ~= Color3.fromRGB(255, 255, 255) then Lighting.Ambient = Color3.fromRGB(255, 255, 255) end end)
        local blur = Lighting:FindFirstChild("FULLBRIGHT_Blur")
        if not blur then
            blur = Instance.new("BlurEffect")
            blur.Name = "FULLBRIGHT_Blur"
            blur.Parent = Lighting
        end
        blur.Size = 5
	else
        for key, conn in pairs(g.fullbright_connections) do
            pcall(function() conn:Disconnect() end)
            g.fullbright_connections[key] = nil
        end
        Lighting.Brightness = 1
        Lighting.Ambient = Color3.fromRGB(70, 70, 70)

        local blur = Lighting:FindFirstChild("FULLBRIGHT_Blur")
        if blur then blur:Destroy() end
	end
end

g.graphics_enhancer_active = g.graphics_enhancer_active or false
g.graphics_enhancer_original = g.graphics_enhancer_original or nil
g.graphics_enhancer_instances = g.graphics_enhancer_instances or nil
g.night_enhancer_active = g.night_enhancer_active or false
g.night_enhancer_original = g.night_enhancer_original or nil
g.night_enhancer_instances = g.night_enhancer_instances or nil
local preset = {
    ClockTime               = 14,
    Brightness              = 4,
    Ambient                 = Color3.fromRGB(0, 0, 0),
    OutdoorAmbient          = Color3.fromRGB(112, 117, 128),
    ExposureCompensation    = 0.15,
    ColorShift_Top          = Color3.fromRGB(20, 20, 30),
    ColorShift_Bottom       = Color3.fromRGB(0, 0, 0),
    GlobalShadows           = true,
    ShadowSoftness          = 0.12,
    FogEnd                  = 100000,
    FogColor                = Color3.fromRGB(132, 132, 132),
    cc_brightness           = 0.1,
    cc_contrast             = 0.15,
    cc_saturation           = 0.25,
    cc_tint                 = Color3.fromRGB(255, 191, 185),
    bloom_intensity         = 0.1,
    bloom_size              = 32,
    bloom_threshold         = 1,
    sunrays_intensity       = 3,
    sunrays_spread          = 5,
    blur_size               = 5,
    atmosphere_density      = 0.06,
    atmosphere_color        = Color3.fromRGB(180, 210, 255),
    atmosphere_decay        = Color3.fromRGB(255, 220, 180),
    atmosphere_glare        = 0.1,
    atmosphere_haze         = 0.2,
    sky_sun_angular_size    = 21,
    sky_moon_angular_size   = 11,
    sky_star_count          = 0,
    sky_celestial_bodies    = true,
    terrain_water_color         = Color3.fromRGB(10, 10, 24),
    terrain_water_wave_size     = 0.15,
    terrain_water_wave_speed    = 22,
    terrain_water_transparency  = 1,
    terrain_water_reflectance   = 0.05,
}

local night_preset = {
    ClockTime               = 3,
    Brightness              = 2,
    Ambient                 = Color3.fromRGB(0, 0, 0),
    OutdoorAmbient          = Color3.fromRGB(70, 75, 110),
    ExposureCompensation    = 0.3,
    ColorShift_Top          = Color3.fromRGB(30, 30, 60),
    ColorShift_Bottom       = Color3.fromRGB(10, 10, 20),
    GlobalShadows           = true,
    ShadowSoftness          = 0.2,
    FogEnd                  = 80000,
    FogColor                = Color3.fromRGB(20, 20, 40),
    bloom_intensity         = 0.3,
    bloom_size              = 32,
    bloom_threshold         = 0.9,
    sunrays_intensity       = 0.0,
    sunrays_spread          = 0.0,
    blur_size               = 2.5,
    atmosphere_density      = 0.2,
    atmosphere_color        = Color3.fromRGB(17, 17, 46),
    atmosphere_decay        = Color3.fromRGB(28, 28, 39),
    atmosphere_glare        = 0.0,
    atmosphere_haze         = 0.4,
    sky_sun_angular_size    = 0,
    sky_moon_angular_size   = 18,
    sky_star_count          = 5000,
    sky_celestial_bodies    = true,
    terrain_water_color         = Color3.fromRGB(5, 5, 20),
    terrain_water_wave_size     = 0.1,
    terrain_water_wave_speed    = 15,
    terrain_water_transparency  = 0.8,
    terrain_water_reflectance   = 0.2,
}

local function Capture_Original()
    local snap = {
        ClockTime            = Lighting.ClockTime,
        Brightness           = Lighting.Brightness,
        Ambient              = Lighting.Ambient,
        OutdoorAmbient       = Lighting.OutdoorAmbient,
        ExposureCompensation = Lighting.ExposureCompensation,
        ColorShift_Top       = Lighting.ColorShift_Top,
        ColorShift_Bottom    = Lighting.ColorShift_Bottom,
        GlobalShadows        = Lighting.GlobalShadows,
        ShadowSoftness       = Lighting.ShadowSoftness,
        FogEnd               = Lighting.FogEnd,
        FogColor             = Lighting.FogColor,
    }
    local atmo = Lighting:FindFirstChildOfClass("Atmosphere")
    if atmo then
        snap.atmo_density = atmo.Density
        snap.atmo_color   = atmo.Color
        snap.atmo_decay   = atmo.Decay
        snap.atmo_glare   = atmo.Glare
        snap.atmo_haze    = atmo.Haze
    end
    local sky = Lighting:FindFirstChildOfClass("Sky")
    if sky then
        snap.sky_sun_angular_size  = sky.SunAngularSize
        snap.sky_moon_angular_size = sky.MoonAngularSize
        snap.sky_star_count        = sky.StarCount
        snap.sky_celestial_bodies  = sky.CelestialBodiesShown
        snap.sky_existed           = true
    else
        snap.sky_existed = false
    end
    local ter = Workspace.Terrain
    snap.terrain_water_color        = ter.WaterColor
    snap.terrain_water_wave_size    = ter.WaterWaveSize
    snap.terrain_water_wave_speed   = ter.WaterWaveSpeed
    snap.terrain_water_transparency = ter.WaterTransparency
    snap.terrain_water_reflectance  = ter.WaterReflectance
    return snap
end

local function Kill_Existing_Effects()
    for _, child in ipairs(Lighting:GetChildren()) do
        local n = child.Name
        if n == "GFX_ColorCorrection"
        or n == "GFX_Bloom"
        or n == "GFX_SunRays"
        or n == "GFX_Blur"
        or n == "GFX_Atmosphere"
        or n == "GFX_Sky" then
            child:Destroy()
        end
    end
end

local function Build_Effects()
    Kill_Existing_Effects()
    local cc = Instance.new("ColorCorrectionEffect")
    cc.Name       = "GFX_ColorCorrection"
    cc.Brightness = preset.cc_brightness
    cc.Contrast   = preset.cc_contrast
    cc.Saturation = preset.cc_saturation
    cc.TintColor  = preset.cc_tint
    cc.Parent     = Lighting

    local bloom = Instance.new("BloomEffect")
    bloom.Name      = "GFX_Bloom"
    bloom.Intensity = preset.bloom_intensity
    bloom.Size      = preset.bloom_size
    bloom.Threshold = preset.bloom_threshold
    bloom.Parent    = Lighting

    local sun = Instance.new("SunRaysEffect")
    sun.Name      = "GFX_SunRays"
    sun.Intensity = preset.sunrays_intensity
    sun.Spread    = preset.sunrays_spread
    sun.Parent    = Lighting

    local blur = Instance.new("BlurEffect")
    blur.Name   = "GFX_Blur"
    blur.Size   = preset.blur_size
    blur.Parent = Lighting

    local existing_atmo = Lighting:FindFirstChildOfClass("Atmosphere")
    local atmo = existing_atmo or Instance.new("Atmosphere")
    atmo.Name    = "GFX_Atmosphere"
    atmo.Density = preset.atmosphere_density
    atmo.Color   = preset.atmosphere_color
    atmo.Decay   = preset.atmosphere_decay
    atmo.Glare   = preset.atmosphere_glare
    atmo.Haze    = preset.atmosphere_haze
    if not existing_atmo then atmo.Parent = Lighting end

    local existing_sky = Lighting:FindFirstChildOfClass("Sky")
    local sky = existing_sky or Instance.new("Sky")
    sky.Name                = "GFX_Sky"
    sky.SunAngularSize      = preset.sky_sun_angular_size
    sky.MoonAngularSize     = preset.sky_moon_angular_size
    sky.StarCount           = preset.sky_star_count
    sky.CelestialBodiesShown = preset.sky_celestial_bodies
    if not existing_sky then sky.Parent = Lighting end

    local ter = Workspace.Terrain
    ter.WaterColor        = preset.terrain_water_color
    ter.WaterWaveSize     = preset.terrain_water_wave_size
    ter.WaterWaveSpeed    = preset.terrain_water_wave_speed
    ter.WaterTransparency = preset.terrain_water_transparency
    ter.WaterReflectance  = preset.terrain_water_reflectance
    return { cc = cc, bloom = bloom, sun = sun, blur = blur, atmo = atmo, sky = sky }
end

g.graphics_enhancer_connections = {}
local function Lock_Properties()
    g.graphics_enhancer_connections.clock = Lighting:GetPropertyChangedSignal("ClockTime"):Connect(function()
        if g.graphics_enhancer_active and Lighting.ClockTime ~= preset.ClockTime then
            Lighting.ClockTime = preset.ClockTime
        end
    end)
    g.graphics_enhancer_connections.brightness = Lighting:GetPropertyChangedSignal("Brightness"):Connect(function()
        if g.graphics_enhancer_active and Lighting.Brightness ~= preset.Brightness then
            Lighting.Brightness = preset.Brightness
        end
    end)
    g.graphics_enhancer_connections.ambient = Lighting:GetPropertyChangedSignal("Ambient"):Connect(function()
        if g.graphics_enhancer_active and Lighting.Ambient ~= preset.Ambient then
            Lighting.Ambient = preset.Ambient
        end
    end)
    g.graphics_enhancer_connections.outdoor_ambient = Lighting:GetPropertyChangedSignal("OutdoorAmbient"):Connect(function()
        if g.graphics_enhancer_active and Lighting.OutdoorAmbient ~= preset.OutdoorAmbient then
            Lighting.OutdoorAmbient = preset.OutdoorAmbient
        end
    end)
    g.graphics_enhancer_connections.fog_end = Lighting:GetPropertyChangedSignal("FogEnd"):Connect(function()
        if g.graphics_enhancer_active and Lighting.FogEnd ~= preset.FogEnd then
            Lighting.FogEnd = preset.FogEnd
        end
    end)
end

local function Unlock_Properties()
    for key, conn in pairs(g.graphics_enhancer_connections) do
        pcall(function() conn:Disconnect() end)
        g.graphics_enhancer_connections[key] = nil
    end
end

local function Restore_Original()
    local orig = g.graphics_enhancer_original
    if not orig then return end
    Lighting.ClockTime            = orig.ClockTime
    Lighting.Brightness           = orig.Brightness
    Lighting.Ambient              = orig.Ambient
    Lighting.OutdoorAmbient       = orig.OutdoorAmbient
    Lighting.ExposureCompensation = orig.ExposureCompensation
    Lighting.ColorShift_Top       = orig.ColorShift_Top
    Lighting.ColorShift_Bottom    = orig.ColorShift_Bottom
    Lighting.GlobalShadows        = orig.GlobalShadows
    Lighting.ShadowSoftness       = orig.ShadowSoftness
    Lighting.FogEnd               = orig.FogEnd
    Lighting.FogColor             = orig.FogColor
    local atmo = Lighting:FindFirstChild("GFX_Atmosphere") or Lighting:FindFirstChildOfClass("Atmosphere")
    if atmo and orig.atmo_density ~= nil then
        atmo.Density = orig.atmo_density
        atmo.Color   = orig.atmo_color
        atmo.Decay   = orig.atmo_decay
        atmo.Glare   = orig.atmo_glare
        atmo.Haze    = orig.atmo_haze
    end
    local sky = Lighting:FindFirstChild("GFX_Sky") or Lighting:FindFirstChildOfClass("Sky")
    if sky then
        if orig.sky_existed then
            sky.SunAngularSize       = orig.sky_sun_angular_size
            sky.MoonAngularSize      = orig.sky_moon_angular_size
            sky.StarCount            = orig.sky_star_count
            sky.CelestialBodiesShown = orig.sky_celestial_bodies
            sky.Name                 = "Sky"
        else
            sky:Destroy()
        end
    end
    local ter = Workspace.Terrain
    ter.WaterColor        = orig.terrain_water_color
    ter.WaterWaveSize     = orig.terrain_water_wave_size
    ter.WaterWaveSpeed    = orig.terrain_water_wave_speed
    ter.WaterTransparency = orig.terrain_water_transparency
    ter.WaterReflectance  = orig.terrain_water_reflectance
end

g.Toggle_Graphics_Enhancer = function(state)
    if g.fullbright_enabled then
        g.fullbright_toggle(false)
        if g.FullBright_Main_Toggle_UI then g.FullBright_Main_Toggle_UI:Set(false, false) end
    end
    if g.night_enhancer_active then
        g.Toggle_Night_Enhancer(false)
        if g.Night_Enhancer_Main_Toggle_UI then g.Night_Enhancer_Main_Toggle_UI:Set(false, false) end
    end
    if state == g.graphics_enhancer_active then return false, "already_in_requested_state" end
    if state then
        g.graphics_enhancer_original  = Capture_Original()
        Lighting.ClockTime            = preset.ClockTime
        Lighting.Brightness           = preset.Brightness
        Lighting.Ambient              = preset.Ambient
        Lighting.OutdoorAmbient       = preset.OutdoorAmbient
        Lighting.ExposureCompensation = preset.ExposureCompensation
        Lighting.ColorShift_Top       = preset.ColorShift_Top
        Lighting.ColorShift_Bottom    = preset.ColorShift_Bottom
        Lighting.GlobalShadows        = preset.GlobalShadows
        Lighting.ShadowSoftness       = preset.ShadowSoftness
        Lighting.FogEnd               = preset.FogEnd
        Lighting.FogColor             = preset.FogColor
        g.graphics_enhancer_instances = Build_Effects()
        Lock_Properties()
        g.graphics_enhancer_active = true
    else
        Unlock_Properties()
        Kill_Existing_Effects()
        Restore_Original()
        g.graphics_enhancer_instances = nil
        g.graphics_enhancer_original  = nil
        g.graphics_enhancer_active    = false
    end
    return true
end

g.Set_Graphics_Enhancer_Value = function(key, value)
    if preset[key] == nil then return false, "unknown_key" end
    preset[key] = value
    if g.graphics_enhancer_active then
        g.Toggle_Graphics_Enhancer(false)
        g.Toggle_Graphics_Enhancer(true)
    end
    return true
end

local function Night_Capture_Original()
    local snap = {
        ClockTime            = Lighting.ClockTime,
        Brightness           = Lighting.Brightness,
        Ambient              = Lighting.Ambient,
        OutdoorAmbient       = Lighting.OutdoorAmbient,
        ExposureCompensation = Lighting.ExposureCompensation,
        ColorShift_Top       = Lighting.ColorShift_Top,
        ColorShift_Bottom    = Lighting.ColorShift_Bottom,
        GlobalShadows        = Lighting.GlobalShadows,
        ShadowSoftness       = Lighting.ShadowSoftness,
        FogEnd               = Lighting.FogEnd,
        FogColor             = Lighting.FogColor,
    }
    local atmo = Lighting:FindFirstChildOfClass("Atmosphere")
    if atmo then
        snap.atmo_density = atmo.Density
        snap.atmo_color   = atmo.Color
        snap.atmo_decay   = atmo.Decay
        snap.atmo_glare   = atmo.Glare
        snap.atmo_haze    = atmo.Haze
    end
    local sky = Lighting:FindFirstChildOfClass("Sky")
    if sky then
        snap.sky_sun_angular_size  = sky.SunAngularSize
        snap.sky_moon_angular_size = sky.MoonAngularSize
        snap.sky_star_count        = sky.StarCount
        snap.sky_celestial_bodies  = sky.CelestialBodiesShown
        snap.sky_existed           = true
    else
        snap.sky_existed = false
    end
    local ter = Workspace.Terrain
    snap.terrain_water_color        = ter.WaterColor
    snap.terrain_water_wave_size    = ter.WaterWaveSize
    snap.terrain_water_wave_speed   = ter.WaterWaveSpeed
    snap.terrain_water_transparency = ter.WaterTransparency
    snap.terrain_water_reflectance  = ter.WaterReflectance
    return snap
end

local function Night_Kill_Effects()
    for _, child in ipairs(Lighting:GetChildren()) do
        local n = child.Name
        if n == "NIGHT_Bloom"
        or n == "NIGHT_SunRays"
        or n == "NIGHT_Blur"
        or n == "NIGHT_Atmosphere"
        or n == "NIGHT_Sky" then
            child:Destroy()
        end
    end
end

local function Night_Build_Effects()
    Night_Kill_Effects()
    local bloom = Instance.new("BloomEffect")
    bloom.Name      = "NIGHT_Bloom"
    bloom.Intensity = night_preset.bloom_intensity
    bloom.Size      = night_preset.bloom_size
    bloom.Threshold = night_preset.bloom_threshold
    bloom.Parent    = Lighting

    local sun = Instance.new("SunRaysEffect")
    sun.Name      = "NIGHT_SunRays"
    sun.Intensity = night_preset.sunrays_intensity
    sun.Spread    = night_preset.sunrays_spread
    sun.Parent    = Lighting

    local blur = Instance.new("BlurEffect")
    blur.Name   = "NIGHT_Blur"
    blur.Size   = night_preset.blur_size
    blur.Parent = Lighting

    local existing_atmo = Lighting:FindFirstChildOfClass("Atmosphere")
    local atmo = existing_atmo or Instance.new("Atmosphere")
    atmo.Name    = "NIGHT_Atmosphere"
    atmo.Density = night_preset.atmosphere_density
    atmo.Color   = night_preset.atmosphere_color
    atmo.Decay   = night_preset.atmosphere_decay
    atmo.Glare   = night_preset.atmosphere_glare
    atmo.Haze    = night_preset.atmosphere_haze
    if not existing_atmo then atmo.Parent = Lighting end

    local existing_sky = Lighting:FindFirstChildOfClass("Sky")
    local sky = existing_sky or Instance.new("Sky")
    sky.Name                 = "NIGHT_Sky"
    sky.SunAngularSize       = night_preset.sky_sun_angular_size
    sky.MoonAngularSize      = night_preset.sky_moon_angular_size
    sky.StarCount            = night_preset.sky_star_count
    sky.CelestialBodiesShown = night_preset.sky_celestial_bodies
    if not existing_sky then sky.Parent = Lighting end

    local ter = Workspace.Terrain
    ter.WaterColor        = night_preset.terrain_water_color
    ter.WaterWaveSize     = night_preset.terrain_water_wave_size
    ter.WaterWaveSpeed    = night_preset.terrain_water_wave_speed
    ter.WaterTransparency = night_preset.terrain_water_transparency
    ter.WaterReflectance  = night_preset.terrain_water_reflectance
    return {bloom = bloom, sun = sun, blur = blur, atmo = atmo, sky = sky }
end

g.night_enhancer_connections = {}
local function Night_Lock_Properties()
    g.night_enhancer_connections.clock = Lighting:GetPropertyChangedSignal("ClockTime"):Connect(function()
        if g.night_enhancer_active and Lighting.ClockTime ~= night_preset.ClockTime then
            Lighting.ClockTime = night_preset.ClockTime
        end
    end)
    g.night_enhancer_connections.brightness = Lighting:GetPropertyChangedSignal("Brightness"):Connect(function()
        if g.night_enhancer_active and Lighting.Brightness ~= night_preset.Brightness then
            Lighting.Brightness = night_preset.Brightness
        end
    end)
    g.night_enhancer_connections.ambient = Lighting:GetPropertyChangedSignal("Ambient"):Connect(function()
        if g.night_enhancer_active and Lighting.Ambient ~= night_preset.Ambient then
            Lighting.Ambient = night_preset.Ambient
        end
    end)
    g.night_enhancer_connections.outdoor_ambient = Lighting:GetPropertyChangedSignal("OutdoorAmbient"):Connect(function()
        if g.night_enhancer_active and Lighting.OutdoorAmbient ~= night_preset.OutdoorAmbient then
            Lighting.OutdoorAmbient = night_preset.OutdoorAmbient
        end
    end)
    g.night_enhancer_connections.fog_end = Lighting:GetPropertyChangedSignal("FogEnd"):Connect(function()
        if g.night_enhancer_active and Lighting.FogEnd ~= night_preset.FogEnd then
            Lighting.FogEnd = night_preset.FogEnd
        end
    end)
end

local function Night_Unlock_Properties()
    for key, conn in pairs(g.night_enhancer_connections) do
        pcall(function() conn:Disconnect() end)
        g.night_enhancer_connections[key] = nil
    end
end

local function Night_Restore_Original()
    local orig = g.night_enhancer_original
    if not orig then return end
    Lighting.ClockTime            = orig.ClockTime
    Lighting.Brightness           = orig.Brightness
    Lighting.Ambient              = orig.Ambient
    Lighting.OutdoorAmbient       = orig.OutdoorAmbient
    Lighting.ExposureCompensation = orig.ExposureCompensation
    Lighting.ColorShift_Top       = orig.ColorShift_Top
    Lighting.ColorShift_Bottom    = orig.ColorShift_Bottom
    Lighting.GlobalShadows        = orig.GlobalShadows
    Lighting.ShadowSoftness       = orig.ShadowSoftness
    Lighting.FogEnd               = orig.FogEnd
    Lighting.FogColor             = orig.FogColor
    local atmo = Lighting:FindFirstChild("NIGHT_Atmosphere") or Lighting:FindFirstChildOfClass("Atmosphere")
    if atmo and orig.atmo_density ~= nil then
        atmo.Density = orig.atmo_density
        atmo.Color   = orig.atmo_color
        atmo.Decay   = orig.atmo_decay
        atmo.Glare   = orig.atmo_glare
        atmo.Haze    = orig.atmo_haze
    end
    local sky = Lighting:FindFirstChild("NIGHT_Sky") or Lighting:FindFirstChildOfClass("Sky")
    if sky then
        if orig.sky_existed then
            sky.SunAngularSize       = orig.sky_sun_angular_size
            sky.MoonAngularSize      = orig.sky_moon_angular_size
            sky.StarCount            = orig.sky_star_count
            sky.CelestialBodiesShown = orig.sky_celestial_bodies
            sky.Name                 = "Sky"
        else
            sky:Destroy()
        end
    end
    local ter = Workspace.Terrain
    ter.WaterColor        = orig.terrain_water_color
    ter.WaterWaveSize     = orig.terrain_water_wave_size
    ter.WaterWaveSpeed    = orig.terrain_water_wave_speed
    ter.WaterTransparency = orig.terrain_water_transparency
    ter.WaterReflectance  = orig.terrain_water_reflectance
end

g.Toggle_Night_Enhancer = function(state)
    if g.fullbright_enabled then
        g.fullbright_toggle(false)
        if g.FullBright_Main_Toggle_UI then g.FullBright_Main_Toggle_UI:Set(false, false) end
    end
    if g.graphics_enhancer_active then
        g.Toggle_Graphics_Enhancer(false)
        if g.Graphics_Enhancer_Main_Toggle_UI then g.Graphics_Enhancer_Main_Toggle_UI:Set(false, false) end
    end
    if state == g.night_enhancer_active then return false, "already_in_requested_state" end
    if state then
        g.night_enhancer_original      = Night_Capture_Original()
        Lighting.ClockTime             = night_preset.ClockTime
        Lighting.Brightness            = night_preset.Brightness
        Lighting.Ambient               = night_preset.Ambient
        Lighting.OutdoorAmbient        = night_preset.OutdoorAmbient
        Lighting.ExposureCompensation  = night_preset.ExposureCompensation
        Lighting.ColorShift_Top        = night_preset.ColorShift_Top
        Lighting.ColorShift_Bottom     = night_preset.ColorShift_Bottom
        Lighting.GlobalShadows         = night_preset.GlobalShadows
        Lighting.ShadowSoftness        = night_preset.ShadowSoftness
        Lighting.FogEnd                = night_preset.FogEnd
        Lighting.FogColor              = night_preset.FogColor
        g.night_enhancer_instances     = Night_Build_Effects()
        Night_Lock_Properties()
        g.night_enhancer_active = true
    else
        Night_Unlock_Properties()
        Night_Kill_Effects()
        Night_Restore_Original()
        g.night_enhancer_instances = nil
        g.night_enhancer_original  = nil
        g.night_enhancer_active    = false
    end
    return true
end

g.Set_Night_Enhancer_Value = function(key, value)
    if night_preset[key] == nil then return false, "unknown_key" end
    night_preset[key] = value
    if g.night_enhancer_active then
        g.Toggle_Night_Enhancer(false)
        g.Toggle_Night_Enhancer(true)
    end
    return true
end

g.Determine_Fuel_Grade = function(tune)
    local octane = tune and tune.MinFuelOctane
    if type(octane) ~= "number" then return "Regular" end
    if octane >= 91 then return "Premium" end
    if octane >= 89 then return "Plus" end
    return "Regular"
end

g.Fuel_Up_Vehicle = function(fuel_type)
    local vehicle = g.get_current_vehicle and g.get_current_vehicle()
    if not vehicle or not vehicle:IsA("Model") or not vehicle:IsDescendantOf(game or Workspace) then
        g.Send_Notification("Flames Hub", "No Vehicle spawned, please spawn one.", 3)
        return false
    end

    local data_key = vehicle and vehicle:GetAttribute("data_key")
    if not data_key then
        g.Send_Notification("Flames Hub", "Could not resolve vehicle data_key.", 3)
        return false
    end

    local seat = vehicle:FindFirstChildOfClass("VehicleSeat") or vehicle:FindFirstChild("DriveSeat")
    local vehicle_data = seat and seat:FindFirstChild("VehicleData")
    local fuel_amount = vehicle_data and vehicle_data:FindFirstChild("FuelAmount")
    if not fuel_amount or not fuel_amount:IsA("NumberValue") then
        g.Send_Notification("Flames Hub", "Could not find FuelAmount value on this vehicle.", 3)
        return false
    end

    local tune_module = vehicle:FindFirstChild("Tune", true)
    if not tune_module or not tune_module:IsA("ModuleScript") then
        g.Send_Notification("Flames Hub", "Could not find Tune ModuleScript on this vehicle.", 3)
        return false
    end

    local loaded, tune = pcall(require, tune_module)
    if not loaded or type(tune) ~= "table" or type(tune.FuelCapacity) ~= "number" or tune.FuelCapacity <= 0 then
        g.Send_Notification("Flames Hub", "Could not read FuelCapacity from Tune.", 3)
        return false
    end

    local missing_fraction = math.clamp(1 - (fuel_amount.Value / tune.FuelCapacity), 0, 1)
    if missing_fraction <= 0 then
        g.Send_Notification("Flames Hub", "Tank is already full.", 3)
        return false
    end

    local Event = ReplicatedStorage:FindFirstChild("Communication") and ReplicatedStorage.Communication:FindFirstChild("Vehicles") and ReplicatedStorage.Communication.Vehicles:FindFirstChild("FuelPurchase")
    if not Event or not Event:IsA("RemoteFunction") then
        g.Send_Notification("Flames Hub", "FuelPurchase RemoteFunction not found.", 3)
        return false
    end

    local grade = fuel_type or g.Determine_Fuel_Grade(tune)
    local ok, result = pcall(function() return Event:InvokeServer(data_key, missing_fraction, grade) end)
    return ok and result
end

g.vehicle_spin_running    = false
g.vehicle_spin_speed      = 10
g.vehicle_spin_connection = nil
g.start_vehicle_spin = function()
    if g.vehicle_spin_running then
        g.notify("Warning", "Vehicle Spin: already enabled.", 3)
        return
    end

    local car = g.get_current_vehicle and g.get_current_vehicle()
    if not car or not car:IsDescendantOf(game or Workspace) then
        g.notify("Error", "Vehicle Spin: no vehicle found.", 3)
        return
    end

    local anchor = car.PrimaryPart
    if not anchor then for _, v in ipairs(car:GetDescendants()) do if v:IsA("VehicleSeat") then anchor = v; break end end end
    if not anchor then anchor = car:FindFirstChildWhichIsA("BasePart", true) end
    if not anchor or not anchor:IsDescendantOf(game or Workspace) then
        g.notify("Error", "Vehicle Spin: could not resolve anchor.", 3)
        return
    end

    local existing = anchor:FindFirstChild("VehicleSpinBAV")
    if existing then existing:Destroy() end
    local bav = Instance.new("BodyAngularVelocity")
    bav.Name            = "VehicleSpinBAV"
    bav.MaxTorque       = Vector3.new(0, math.huge, 0)
    bav.AngularVelocity = Vector3.new(0, g.vehicle_spin_speed, 0)
    bav.Parent          = anchor

    g.vehicle_spin_running = true
    g._vehicle_spin_bav    = bav
    g._vehicle_spin_anchor = anchor

    if g.vehicle_spin_connection then pcall(function() g.vehicle_spin_connection:Disconnect() end) end
    g.vehicle_spin_connection = RunService.Heartbeat:Connect(function()
        if not g.vehicle_spin_running then return end
        if not bav or not bav.Parent then
            g.stop_vehicle_spin()
            return
        end
        bav.AngularVelocity = Vector3.new(0, g.vehicle_spin_speed, 0)
    end)

    g.notify("Success", "Vehicle Spin: enabled.", 3)
end

g.stop_vehicle_spin = function()
    g.vehicle_spin_running = false
    if g.vehicle_spin_connection then
        pcall(function() g.vehicle_spin_connection:Disconnect() end)
        g.vehicle_spin_connection = nil
    end
    if g._vehicle_spin_bav and g._vehicle_spin_bav.Parent then pcall(function() g._vehicle_spin_bav:Destroy() end) end
    g._vehicle_spin_bav    = nil
    g._vehicle_spin_anchor = nil
    g.notify("Success", "Vehicle Spin: disabled.", 3)
end

g.toggle_vehicle_spin = function() if g.vehicle_spin_running then g.stop_vehicle_spin() else g.start_vehicle_spin() end end
g.Find_Change_Job_Remote_Event_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("RemoteEvent") and v.Name:lower():find("change") and v.Name:lower():find("job") then
            return v
        end
    end
    return nil
end

g.Change_Job = function(job_id)
    if type(job_id) ~= "string" or job_id == "" then
        g.Send_Notification("Flames Hub", "No job selected.", 2)
        return false
    end

    local event = g.Find_Change_Job_Remote_Event_RS()
    if not event or not event:IsA("RemoteEvent") then
        g.Send_Notification("Flames Hub", "ChangeJob RemoteEvent not found or is not a RemoteEvent.", 3)
        return false
    end

    local fired_ok, res = pcall(function() event:FireServer(job_id) end)
    if not fired_ok then
        g.Send_Notification("Flames Hub", "Failed to fire ChangeJob remote, got: "..tostring(res), 5)
        return false
    end

    local confirmed = false
    local connection
    connection = LocalPlayer:GetAttributeChangedSignal("CurrentJob"):Connect(function()
        if LocalPlayer:GetAttribute("CurrentJob") == job_id then confirmed = true end
    end)

    local waited = 0
    while waited < 3 and not confirmed do
        task.wait(0.1)
        waited += 0.1
    end

    connection:Disconnect()
    if confirmed then
        g.Send_Notification("Flames Hub", "Job changed to: " .. job_id, 3)
    else
        g.Send_Notification("Flames Hub", "Job change not confirmed (server may have rejected it).", 4)
    end
    return confirmed
end

getgenv().SWFL_UI_Cache = {}
local UI_Cache = getgenv().SWFL_UI_Cache
local VehiclesPage = Window:Page({
    Name = "Vehicles",
    Icon = "rbxassetid://7368471234",
    Columns = 2,
})

local PlayerPage = Window:Page({
    Name = "Player",
    Icon = "rbxassetid://7368471234",
    Columns = 2,
})

local NavPage = Window:Page({
    Name = "Navigation",
    Icon = "rbxassetid://7368471234",
    Columns = 2,
})

local LightingPage = Window:Page({
    Name = "Lighting",
    Icon = "rbxassetid://7368471234",
    Columns = 2,
})

local JobsPage = Window:Page({
    Name = "Jobs",
    Icon = "rbxassetid://7368471234",
    Columns = 2,
})

local PlayersPage = Window:Page({
    Name = "Players",
    Icon = "rbxassetid://7368471234",
    Columns = 2,
})

local UIPage = Window:Page({
    Name = "UI",
    Icon = "rbxassetid://7368471234",
    Columns = 2,
})

local Spawn = VehiclesPage:Section({
    Name = "Vehicles",
    Side = 1,
})

local Fly = VehiclesPage:Section({
    Name = "Vehicle Fly",
    Side = 2,
})

local Engine = VehiclesPage:Section({
    Name = "Engine",
    Side = 2,
})

local LocalPlayerSection = PlayerPage:Section({
    Name = "LocalPlayer",
    Side = 1,
})

local Movement = PlayerPage:Section({
    Name = "Movement",
    Side = 1,
})

local Teleport = NavPage:Section({
    Name = "Teleport",
    Side = 1,
})

local Nav = NavPage:Section({
    Name = "PathFinding",
    Side = 2,
})

local ESP = VehiclesPage:Section({
    Name = "ESP",
    Side = 2,
})

local LightingSection = LightingPage:Section({
    Name = "Visuals",
    Side = 1,
})

local SussysSection = JobsPage:Section({
    Name = "Sussy's Auto Parts",
    Side = 1,
})

local PlayersSection = PlayersPage:Section({
    Name = "Players",
    Side = 1,
})

local UISection = UIPage:Section({
    Name = "UI",
    Side = 1,
})

Spawn:Button():Add("Respawn Vehicle", function()
    g.Respawn_Current_Vehicle()
end)

Spawn:Button():Add("Fully Upgrade Vehicle", function()
    g.Fully_Upgrade_Vehicle()
end)

Spawn:Slider({
Name = "Paint Index",
Flag = "PaintIndex",
Min = 1,
Max = 5,
Default = 1,
Decimals = 0,
Suffix = "",
Callback = function(value)
    UI_Cache.PaintIndex = value
end,})

Spawn:Button():Add("Fuel Vehicle (FE)", function()
    g.Fuel_Up_Vehicle()
end)

Spawn:Button():Add("Apply Paint (FE)", function()
    g.Change_Paint_Color_Car(UI_Cache.PaintIndex)
    g.Send_Notification("Success", "You will need to respawn your Vehicle for the paint to apply successfully.", 5)
end)

Fly:Toggle({
Name = "Vehicle Fly (FE)",
Flag = "VehicleFlyToggleUI",
Default = false,
Callback = function(value)
    if value ~= g.vehicle_fly then g.toggle_vehicle_fly() end
end,})

Fly:Slider({
Name = "Vehicle Fly Speed",
Flag = "VehicleFlySpeedSliderUI",
Min = 1,
Max = 50,
Default = 3,
Decimals = 0,
Suffix = "",
Callback = function(value)
    g.vehicle_fly_speed = value
end,})

Fly:Toggle({
Name = "Vehicle Fly NoClip",
Flag = "VehicleFlyNoClipToggleUI",
Default = false,
Callback = function(state)
    if state == true then
        g.enable_vehicle_noclip()
    else
        g.disable_vehicle_noclip()
    end
end,})

LocalPlayerSection:Toggle({
Name = "Noclip (FE)",
Flag = "NoclipToggleUI",
Default = false,
Callback = function(state)
    g.ToggleNoclip(state)
end,})

Fly:Toggle({
Name = "Vehicle Float (FE)",
Flag = "VehicleFloat",
Default = false,
Callback = function(value)
    if value ~= g.Vehicle_Float_Running then g.toggle_vehicle_float() end
end,})

Engine:Button():Add("Start Engine (FE)", function()
    g.start_engine_vehicle()
end)

Engine:Button():Add("Shut Off Engine (FE)", function()
    g.shut_off_engine_vehicle()
end)

Engine:Toggle({
Name = "Auto Start Engine (FE)",
Flag = "AutoStartEngine",
Default = false,
Callback = function(value)
    g.auto_start_engine(value)
end,})

ESP:Toggle({
Name = "Vehicle ESP",
Flag = "VehicleESP",
Default = false,
Callback = function(value)
    g.toggle_vehicle_esp(value)
end,})

ESP:Toggle({
Name = "Vehicle ESP RGB",
Flag = "VehicleESPRGB",
Default = false,
Callback = function(value)
    g.toggle_vehicle_esp_rgb(value)
end,})

ESP:Toggle({
Name = "Prop Car ESP",
Flag = "PropESP",
Default = false,
Callback = function(value)
    g.toggle_prop_esp(value)
end,})

ESP:Toggle({
Name = "Prop Car ESP RGB",
Flag = "PropESPRGB",
Default = false,
Callback = function(value)
    g.toggle_prop_esp_rgb(value)
end,})

ESP:Slider({
Name = "Prop ESP Range",
Flag = "PropESPRangeUI",
Min = 10,
Max = 1000,
Default = g.prop_esp_range,
Callback = function(value)
    g.set_prop_esp_range(value)
end,})

Movement:Slider({
Name = "WalkSpeed",
Flag = "WalkSpeed",
Min = 16,
Max = 500,
Default = StarterPlayer.CharacterWalkSpeed or 16,
Decimals = 0,
Suffix = "",
Callback = function(value)
    g._Set_WalkSpeed(value)
end,})

local function Get_Player_Display_Names()
    local names = {}
    g.phone_name_map = g.phone_name_map or {}
    table.clear(g.phone_name_map)
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            table.insert(names, p.DisplayName)
            g.phone_name_map[p.DisplayName] = p.Name
        end
    end
    return names
end

local PhoneTargetDropdown = PlayersSection:Dropdown({
Name = "Phone Annoy Target",
Flag = "PhoneTargetDropdownUI",
Items = Get_Player_Display_Names(),
Default = nil,
Callback = function(value)
    g.AnnoyWithPhoneTarget = g.phone_name_map[value]
end,})

g.phone_dropdown_connections = {}
g.phone_dropdown_connections.added = Players.PlayerAdded:Connect(function(p)
    if p ~= LocalPlayer then
        g.phone_name_map[p.DisplayName] = p.Name
        PhoneTargetDropdown:Add(p.DisplayName)
    end
end)

g.phone_dropdown_connections.removing = Players.PlayerRemoving:Connect(function(p)
    if PhoneTargetDropdown.Options[p.DisplayName] then
        PhoneTargetDropdown:Remove(p.DisplayName)
    end
    g.phone_name_map[p.DisplayName] = nil
end)

PlayersSection:Button():Add("Call Player", function()
    g.Call_Player(g.AnnoyWithPhoneTarget)
end)

PlayersSection:Button():Add("End Call", function()
    g.End_Call_With_Player(g.AnnoyWithPhoneTarget)
end)

PlayersSection:Toggle({
Name = "Annoy Player Call (Phone, FE)",
Flag = "AnnoyPlayerToggleUI",
Default = false,
Callback = function(value)
    if value then
        g.Annoy_Player(g.AnnoyWithPhoneTarget)
    else
        g.Annoying_Player = false
        if g.Annoy_Player_Task_Thread then
            pcall(function() task.cancel(g.Annoy_Player_Task_Thread) end)
            g.Annoy_Player_Task_Thread = nil
        end
    end
end,})

Spawn:Toggle({
Name = "Vehicle Spin (FE)",
Flag = "VehicleSpinToggleUI",
Default = false,
Callback = function(value)
    if value then
        g.start_vehicle_spin()
    else
        g.stop_vehicle_spin()
    end
end,})

Spawn:Slider({
Name = "Vehicle Spin Speed",
Flag = "VehicleSpinSpeedUI",
Min = -100,
Max = 100,
Default = g.vehicle_spin_speed,
Decimals = 0,
Suffix = "",
Callback = function(value)
    g.vehicle_spin_speed = value
end,})

Movement:Slider({
Name = "JumpPower / JumpHeight",
Flag = "JumpPowerJumpHeightSliderUI",
Min = 0,
Max = 500,
Default = StarterPlayer.CharacterUseJumpPower and StarterPlayer.CharacterJumpPower or StarterPlayer.CharacterJumpHeight,
Decimals = 0,
Suffix = "",
Callback = function(value)
    g._Set_Jump_Power_Height(value)
end,})

Movement:Slider({
Name = "Gravity",
Flag = "Gravity",
Min = 0,
Max = 300,
Default = Workspace.Gravity or 196.2,
Decimals = 1,
Suffix = "",
Callback = function(value)
    g._Set_Gravity(value)
end,})

Movement:Toggle({
Name = "Always Run (FE)",
Flag = "AlwaysRun",
Default = false,
Callback = function(value)
    g.Toggle_Run_Always(value)
end,})

Movement:Toggle({
Name = "Bypass Jump Cooldown (FE)",
Flag = "JumpBypass",
Default = false,
Callback = function(value)
    if value then
        g.Start_Jump_Bypass_Loop()
    else
        g.Stop_Jump_Bypass_Loop()
    end
end,})

g.Fly_Main_Toggle_UI = Movement:Toggle({
Name = "Fly (FE)",
Flag = "FlyToggleUI",
Default = false,
Callback = function(value)
    if value then
        g.EnableFly(true, g.FlySpeed)
    else
        g.DisableFly()
    end
end,})

Movement:Slider({
Name = "Fly Speed",
Flag = "FlySpeedUI",
Min = 1,
Max = 100,
Default = g.FlySpeed,
Callback = function(value)
    local converted_speed = tonumber(value)
    if converted_speed then g.FlySpeed = converted_speed end
end,})

LightingSection:Toggle({
Name = "Fullbright",
Flag = "Fullbright",
Default = false,
Callback = function(value)
    g.fullbright_toggle(value)
end,})

LightingSection:Toggle({
Name = "Graphics Enhancer",
Flag = "GraphicsEnhancer",
Default = false,
Callback = function(value)
    g.Send_Notification("Flames Hub", "Graphics Enhancer is now: ".. (value and "Enabled" or "Disabled"), 1)
    g.Toggle_Graphics_Enhancer(value)
end,})

LightingSection:Slider({
Name = "Enhancer Clock Time",
Flag = "GfxClockTime",
Min = 6.4,
Max = 17.5,
Default = preset.ClockTime,
Callback = function(value)
    g.Set_Graphics_Enhancer_Value("ClockTime", value)
end,})

LightingSection:Slider({
Name = "Enhancer Brightness",
Flag = "GfxBrightness",
Min = 0,
Max = 5,
Default = preset.Brightness,
Callback = function(value)
    g.Set_Graphics_Enhancer_Value("Brightness", value)
end,})

LightingSection:Slider({
Name = "Enhancer Fog End",
Flag = "GfxFogEnd",
Min = 100,
Max = 100000,
Default = preset.FogEnd,
Callback = function(value)
    g.Set_Graphics_Enhancer_Value("FogEnd", value)
end,})

LightingSection:Toggle({
Name = "Night Enhancer",
Flag = "NightEnhancer",
Default = false,
Callback = function(value)
    g.Send_Notification("Flames Hub", "Night Time Enhancer is now: ".. (value and "Enabled" or "Disabled"), 1)
    g.Toggle_Night_Enhancer(value)
end,})

LightingSection:Slider({
Name = "Night Clock Time",
Flag = "NightClockTime",
Min = 0,
Max = 6.2,
Default = night_preset.ClockTime,
Callback = function(value)
    g.Set_Night_Enhancer_Value("ClockTime", value)
end,})

LightingSection:Slider({
Name = "Night Brightness",
Flag = "NightBrightness",
Min = 0,
Max = 5,
Default = night_preset.Brightness,
Callback = function(value)
    g.Set_Night_Enhancer_Value("Brightness", value)
end,})

LightingSection:Slider({
Name = "Night Fog End",
Flag = "NightFogEnd",
Min = 100,
Max = 100000,
Default = night_preset.FogEnd,
Callback = function(value)
    g.Set_Night_Enhancer_Value("FogEnd", value)
end,})

SussysSection:Toggle({
Name = "Auto Scan (FE)",
Flag = "SussysAutoScanToggleUI",
Default = false,
Callback = function(value)
    g.Toggle_Sussys_Auto_Scan(value)
end,})

SussysSection:Slider({
Name = "Prompt Activation Distance",
Flag = "SussysPromptDistanceUI",
Min = 5,
Max = 50,
Default = g.sussys_prompt_activation_distance,
Decimals = 0,
Suffix = "",
Callback = function(value)
    g.sussys_prompt_activation_distance = value
end,})

SussysSection:Button():Add("Reset Scan Counter", function()
    getgenv().Sussys_Items_Scanned_Total = 0
    if g.Send_Notification and typeof(g.Send_Notification) == "function" then g.Send_Notification("Flames Hub", "Sussys scan counter reset.", 3) end
end)

Teleport:Dropdown({
Name = "Teleport Location",
Flag = "TeleportLocationDropdownUI",
Items = { "daisytea", "sussys", "stilhaus", "sunset", "jeffspizza", "shop", "mbi", "fd", "pd", "hospital", "valleycorner", "wave", "bom", "edys", "jays", "apartment", "mirage", "fintech", "dweller", "dealer", "spawn" },
Default = "spawn",
Callback = function(value)
    UI_Cache.TeleportLocation = value
end,})

Teleport:Button():Add("TP To Loc", function()
    g.Teleport_To_Map_Location(UI_Cache.TeleportLocation)
end)

Nav:Dropdown({
Name = "Teleport Destination",
Flag = "NavDestination",
Items = { "daisytea", "sussys", "stilhaus", "sunset", "jeffspizza", "mbi", "fd", "pd", "hospital", "valleycorner", "wave", "bom", "edys", "jays", "apartment", "mirage", "fintech", "dweller", "dealer" },
Default = "daisytea",
Callback = function(value)
    UI_Cache.NavDestination = value
end,})

Nav:Dropdown({
Name = "Navigation Mode",
Flag = "NavMode",
Items = { "walk", "car" },
Default = "walk",
Callback = function(value)
    UI_Cache.NavMode = value
end,})

Nav:Button():Add("Navigate", function()
    g.Navigate_To(UI_Cache.NavDestination, UI_Cache.NavMode)
end)

Nav:Button():Add("Stop Navigation", function()
    g.End_Navigation()
end)

UISection:Button():Add("Destroy UI", function()
    pcall(function() Midnight:Unload() end)
    getgenv().Southwest_Florida_Revamped_Script_Hub_Executed = false
    getgenv().SWFL_UI_Cache = {}
    g.disable_vehicle_esp()
    g.disable_vehicle_esp_rgb()
    g.disable_prop_esp()
    g.disable_prop_esp_rgb()
    g.disable_vehicle_noclip()
    g.stop_vehicle_fly()
    g.Toggle_Graphics_Enhancer(false)
    g.Toggle_Night_Enhancer(false)
    g.fullbright_toggle(false)
    g.Toggle_Run_Always(false)
    g.stop_vehicle_float()
    g.Stop_Jump_Bypass_Loop()
    g.DisableFly()
    g.End_Navigation()
    g.Toggle_Sussys_Auto_Scan(false)
    pcall(function() task.cancel(g.Annoy_Player_Task_Thread) end)
    pcall(function() g.Annoy_Player_Task_Thread = nil end)
    g.Annoying_Player = false
    for _, conn in pairs(g.phone_dropdown_connections) do pcall(function() conn:Disconnect() end) end
    g.phone_dropdown_connections = {}
end)