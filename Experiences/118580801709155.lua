if not game:IsLoaded() then
    local msg_instance = Instance.new("Message")
    local hint_instance = Instance.new("Hint")
    msg_instance.Text = "Flames Hub is waiting for the current experience to load fully."
    hint_instance.Text = "Flames Hub is currently waiting for the game to load."
    msg_instance.Parent = workspace
    hint_instance.Parent = workspace
    game.Loaded:Wait()
    task.wait(0.1)
    msg_instance:Destroy()
    hint_instance:Destroy()
end

local game_id = "10768677773"
local In_Studio = game:GetService("RunService"):IsStudio()
local g: {[string]: any} = {}
task.wait(0.25)
if game:GetService("RunService"):IsServer() then
    warn("This script can only be run on the client.")
    return
end

if tostring(game.GameId) ~= game_id then
    warn("This game is not supported. Run this on Carolina Leaners only.")
    return
end
task.wait(0.1)
if getgenv().Carolina_Leaners_Script_Hub_Executed then
    warn("Carolina Leaners Script Hub is already running, please click 'Destroy GUI' at the bottom of the script to exit the menu.")
    return
end
getgenv().Carolina_Leaners_Script_Hub_Executed = true
wait(0.1)
local cloneref = typeof(cloneref) == "function" and cloneref or function(instance) return instance end

if In_Studio then
    g.http_get = function(...) return ... end
else
    g.http_get = function(url)
        local ok, result = pcall(function() return game:HttpGet(url) end)
        if ok then return result end
        local ok2, result2 = pcall(function() return game:GetService("HttpService"):GetAsync(url) end)
        if ok2 then return result2 end
        warn("Http request failed for: " .. tostring(url))
        return nil
    end
end
wait(0.1)
local Workspace = cloneref and cloneref(game:GetService("Workspace")) or game:GetService("Workspace")
local Players = cloneref and cloneref(game:GetService("Players")) or game:GetService("Players")
local ReplicatedStorage = cloneref and cloneref(game:GetService("ReplicatedStorage")) or game:GetService("ReplicatedStorage")
local RunService = cloneref and cloneref(game:GetService("RunService")) or game:GetService("RunService")
local UserInputService = cloneref and cloneref(game:GetService("UserInputService")) or game:GetService("UserInputService")
local StarterPlayer = cloneref and cloneref(game:GetService("StarterPlayer")) or game:GetService("StarterPlayer")
local TweenService = cloneref and cloneref(game:GetService("TweenService")) or game:GetService("TweenService")
local Lighting = cloneref and cloneref(game:GetService("Lighting")) or game:GetService("Lighting")
local StarterGui = cloneref and cloneref(game:GetService("StarterGui")) or game:GetService("StarterGui")
local HttpService = cloneref and cloneref(game:GetService("HttpService")) or game:GetService("HttpService")
local TeleportService = cloneref and cloneref(game:GetService("TeleportService")) or game:GetService("TeleportService")
g.Workspace, g.Players, g.ReplicatedStorage, g.RunService, g.UserInputService = Workspace, Players, ReplicatedStorage, RunService, UserInputService
g.StarterPlayer, g.TweenService, g.Lighting, g.StarterGui, g.HttpService, g.TeleportService = StarterPlayer, TweenService, Lighting, StarterGui, HttpService, TeleportService
local speaker = Players.LocalPlayer or Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
g.LocalPlayer = speaker
local PlayerGui = speaker:FindFirstChildOfClass("PlayerGui") or speaker:FindFirstChildWhichIsA("PlayerGui")
g.PlayerGui = PlayerGui
local IsMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local is_mobile = IsMobile
local Raw_Version = "V3.0.0"
g.Script_Version = tostring(Raw_Version).."-CL"
g._vehicle_light_cache = {}
g.fullbright_enabled = false
g._vehicle_light_writing = false
g.all_vehicles = {}

local FL: {[string]: any} = {}
FL._connections = {}
FL.connect = function(name, connection)
    if type(name) ~= "string" or typeof(connection) ~= "RBXScriptConnection" then return end
    FL.disconnect(name)
    FL._connections[name] = {connection}
    return connection
end

FL.disconnect = function(name)
    if type(name) ~= "string" then return end
    local list = FL._connections[name]
    FL._connections[name] = nil
    if type(list) ~= "table" then return end
    local current = coroutine.running()
    for _, item in ipairs(list) do
        if typeof(item) == "RBXScriptConnection" then
            if item.Connected then pcall(item.Disconnect, item) end
        elseif type(item) == "thread" then
            if item ~= current and coroutine.status(item) ~= "dead" then pcall(task.cancel, item) end
        end
    end
end
FL.spawn = function(name, mode, ...)
    if type(name) ~= "string" or type(mode) ~= "string" then return end
    if FL._connections[name] ~= nil then FL.disconnect(name) end
    local args = table.pack(...)
    local thread
    if mode == "spawn" or mode == "defer" or mode == "wrap" then
        local func = args[1]
        if mode == "spawn" then
            thread = task.spawn(func, table.unpack(args, 2, args.n))
        elseif mode == "defer" then
            thread = task.defer(func, table.unpack(args, 2, args.n))
        else
            thread = coroutine.create(func)
            coroutine.resume(thread, table.unpack(args, 2, args.n))
        end
    elseif mode == "delay" then
        local delay_time, func = args[1], args[2]
        local rest_count = args.n - 2
        thread = rest_count > 0 and task.delay(delay_time, func, table.unpack(args, 3, args.n)) or task.delay(delay_time, func)
    else
        warn(("[FL.spawn] unknown mode '%s'"):format(tostring(mode)))
    end
    local bucket = FL._connections[name]
    if type(bucket) ~= "table" then bucket = {}; FL._connections[name] = bucket end
    table.insert(bucket, thread)
    return thread
end
FL.wait = function(t)
    if not t or t <= 0 then RunService.Heartbeat:Wait(); return end
    local ok = pcall(task.wait, t)
    if not ok then RunService.Heartbeat:Wait() end
end
local lib = FL
local FlamesLibrary = FL
g.lib = FL
wait(0.1)

local has_gethui = (typeof(gethui) == "function")
local notify_parent = (typeof(get_hidden_gui) == "function" and get_hidden_gui()) or (has_gethui and gethui()) or game:GetService("CoreGui")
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

local function Notify(mode, text, duration) Notification_Library.send(tostring(mode), tostring(text), tonumber(duration) or 5) end
g.notify = Notify
wait(0.1)

local function hb(t)
    if not t or t <= 0 then RunService.Heartbeat:Wait(); return end
    local ok = pcall(task.wait, t)
    if not ok then RunService.Heartbeat:Wait() end
end

g.wait_for_datamodel = function(inst)
    if not inst then return false end
    local start_time = os.clock()
    local timeout = Players.RespawnTime + 0.75
    while os.clock() - start_time < timeout do
        local ok, result = pcall(function() return inst.Parent and inst:IsDescendantOf(Workspace) and inst:IsDescendantOf(game) end)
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
    if char and char:IsDescendantOf(Workspace) and char:IsDescendantOf(game) then return char end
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
local function kill_gui(gui)
    FL.spawn("group_bonus_kill_" .. gui:GetDebugId(), "defer", function()
        while gui and gui.Parent do
            pcall(function() gui.Enabled = false end)
            FL.wait(0.05)
        end
    end)
end

for _, child in ipairs(PlayerGui:GetChildren()) do
    if child:IsA("ScreenGui") and child.Name == "GroupBonusGui" then
        kill_gui(child)
    end
end

FL.connect("group_bonus_gui_watch", PlayerGui.ChildAdded:Connect(function(child)
    if child:IsA("ScreenGui") and child.Name == "GroupBonusGui" then
        kill_gui(child)
    end
end))
if g.notify and typeof(g.notify) == "function" then g.notify("Success", "Gathering Vehicle names, one moment...", 3) end
local function Find_Vehicle_Catalog_Remote_Function()
    local cache = g.Vehicle_Catalog_Remote_Function_Found
    if cache and cache.Parent and cache:IsA("RemoteFunction") then return cache end
    for _, v in ipairs(ReplicatedStorage:GetChildren()) do
        if v:IsA("RemoteFunction") and v.Name:lower():find("get") and v.Name:lower():find("vehicle") and v.Name:lower():find("catalog") then
            g.Vehicle_Catalog_Remote_Function_Found = v
            return v
        end
    end
    return nil
end
wait(0.1)
if not g.Vehicle_Catalog_Remote_Function_Found then pcall(function() Find_Vehicle_Catalog_Remote_Function() end) end
if g.notify and typeof(g.notify) == "function" then g.notify("Success", "Sweeping Vehicle names, one moment...", 3) end
task.wait(0.15)
task.spawn(function()
    local V_Catalog = g.Vehicle_Catalog_Remote_Function_Found or Find_Vehicle_Catalog_Remote_Function()
    if not V_Catalog or not V_Catalog.Parent or not V_Catalog:IsA("RemoteFunction") then return end
    local ok, hit = pcall(function() return V_Catalog:InvokeServer() end)
    if not ok or type(hit) ~= "table" then return end
    local function sweep_catalog(tbl)
        for k, v in pairs(tbl) do
            if k == "label" and type(v) == "string" then
                table.insert(g.all_vehicles, v)
            elseif type(v) == "table" then
                sweep_catalog(v)
            end
        end
    end
    sweep_catalog(hit)
end)

function Validate_Number(str)
	if tonumber(str) ~= nil or str == 'inf' then return true end
	return false
end

local executor_string = nil
local function executor_contains(substr)
    if type(executor_string) ~= "string" then return false end
    return string.find(string.lower(executor_string), string.lower(substr), 1, true) ~= nil
end

local function retrieve_executor()
    local name
    if identifyexecutor then name = identifyexecutor() end
    return { Name = name or "Unknown Executor" }
end

local function identify_executor()
    local executorinfo = retrieve_executor()
    return tostring(executorinfo.Name)
end

executor_string = identify_executor()
function low_level_client()
    if executor_contains("solara") then return true end
    if executor_contains("jjsploit") then return true end
    if executor_contains("xeno") then return true end
    return false
end

g.all_available_colors = {
    ["Paint_white"]    = "#FFFFFF",
    ["Paint_silver"]   = "#C0C0C0",
    ["Paint_gray"]     = "#808080",
    ["Paint_charcoal"] = "#363636",
    ["Paint_black"]    = "#1B1B1B",
    ["Paint_red_1"]    = "#FFBFBF",
    ["Paint_red_2"]    = "#F77C7C",
    ["Paint_red_3"]    = "#E02D2D",
    ["Paint_red_4"]    = "#9E0808",
    ["Paint_red_5"]    = "#5C0000",
    ["Paint_orange_1"] = "#FFDCBF",
    ["Paint_orange_2"] = "#F7B37C",
    ["Paint_orange_3"] = "#E07E2D",
    ["Paint_orange_4"] = "#9E4B08",
    ["Paint_orange_5"] = "#5C2900",
    ["Paint_yellow_1"] = "#FFF3BF",
    ["Paint_yellow_2"] = "#F7E07C",
    ["Paint_yellow_3"] = "#E0BE2D",
    ["Paint_yellow_4"] = "#9E8208",
    ["Paint_yellow_5"] = "#5C4A00",
    ["Paint_green_1"]  = "#C1FFBF",
    ["Paint_green_2"]  = "#7EF77C",
    ["Paint_green_3"]  = "#30E02D",
    ["Paint_green_4"]  = "#0B9E08",
    ["Paint_green_5"]  = "#025C00",
    ["Paint_blue_1"]   = "#BFE0FF",
    ["Paint_blue_2"]   = "#7CBCF7",
    ["Paint_blue_3"]   = "#2D8AE0",
    ["Paint_blue_4"]   = "#08569E",
    ["Paint_blue_5"]   = "#00305C",
    ["Paint_purple_1"] = "#E3BFFF",
    ["Paint_purple_2"] = "#C17CF7",
    ["Paint_purple_3"] = "#912DE0",
    ["Paint_purple_4"] = "#5C089E",
    ["Paint_purple_5"] = "#33005C",
}

local function Find_Roads_Folder_WS()
    local cache = g.Roads_Folder_Found_WS
    if cache and cache:IsA("Folder") then return cache end
    for _, v in ipairs(Workspace:GetChildren()) do
        if typeof(v) == "Instance" and v:IsA("Folder") and v.Name:lower():find("roads") then
            g.Roads_Folder_Found_WS = v
            return v
        end
    end
    return nil
end
wait(0.1)
if not g.Roads_Folder_Found_WS then pcall(function() Find_Roads_Folder_WS() end) end

local function Find_Buildings_Folder_WS()
    local cache = g.Buildings_Folder_Found_WS
    if cache and cache:IsA("Folder") then return cache end
    for _, v in ipairs(Workspace:GetChildren()) do
        if typeof(v) == "Instance" and v:IsA("Folder") and v.Name:lower():find("buildings") then
            g.Buildings_Folder_Found_WS = v
            return v
        end
    end
    return nil
end
wait(0.1)
if not g.Buildings_Folder_Found_WS then pcall(function() Find_Buildings_Folder_WS() end) end

g.Pole_Collision_Cache = g.Pole_Collision_Cache or {}
local function scan(folder, vpos)
    if not folder or not folder:IsA("Folder") then return end
    for _, model in ipairs(folder:GetChildren()) do
        if model:IsA("Model") then
            for _, part in ipairs(model:GetDescendants()) do
                if part:IsA("BasePart") and (part.Position - vpos).Magnitude < 60 then
                    if not g.Pole_Collision_Cache[part] then
                        g.Pole_Collision_Cache[part] = {
                            CanCollide = part.CanCollide,
                            CanQuery   = part.CanQuery,
                            CanTouch   = part.CanTouch,
                        }
                    end
                    part.CanCollide = false
                    part.CanQuery   = false
                    part.CanTouch   = false
                end
            end
        end
    end
end

local function revert_out_of_range(vpos)
    for part, original in pairs(g.Pole_Collision_Cache) do
        if not part or not part.Parent then
            g.Pole_Collision_Cache[part] = nil
        elseif (part.Position - vpos).Magnitude > 80 then
            part.CanCollide = original.CanCollide
            part.CanQuery   = original.CanQuery
            part.CanTouch   = original.CanTouch
            g.Pole_Collision_Cache[part] = nil
        end
    end
end

g.Disable_Pole_Collision = function(state)
    g.Disable_Pole_Collision_State = state
    if state then
        g.Pole_Collision_Cache = {}
        lib.connect("pole_collision_disable", RunService.Heartbeat:Connect(function()
            local vehicle = g.get_lp_vehicle and g.get_lp_vehicle()
            if not vehicle or not vehicle.PrimaryPart then
                g.Disable_Pole_Collision(false)
                if g.Disable_Pole_Collision_Toggle_UI then g.Disable_Pole_Collision_Toggle_UI:Set(false, false) end
                return
            end
            local vpos = vehicle.PrimaryPart.Position
            scan(g.Roads_Folder_Found_WS or Find_Roads_Folder_WS(), vpos)
            scan(g.Buildings_Folder_Found_WS or Find_Buildings_Folder_WS(), vpos)
            revert_out_of_range(vpos)
        end))
    else
        lib.disconnect("pole_collision_disable")
        for part, original in pairs(g.Pole_Collision_Cache) do
            if part and part.Parent then
                part.CanCollide = original.CanCollide
                part.CanQuery   = original.CanQuery
                part.CanTouch   = original.CanTouch
            end
        end
        g.Pole_Collision_Cache = {}
    end
end

local function find_remotes_folder()
    local cache = g.Remotes_Folder_Found_RS
    if cache and cache:IsA("Folder") then return cache end
    for _, v in ipairs(ReplicatedStorage:GetChildren()) do
        if typeof(v) == "Instance" and v:IsA("Folder") and v.Name:lower():find("remotes") then
            g.Remotes_Folder_Found_RS = v
            return v
        end
    end
    return nil
end
wait(0.1)
if not g.Remotes_Folder_Found_RS then pcall(function() find_remotes_folder() end) end

local function Find_Reward_Action_Remote_Event()
    local cache = g.Reward_Action_Remote_Event_Found_RS
    if cache and cache:IsA("RemoteEvent") then return cache end
    local remotes = g.Remotes_Folder_Found_RS or find_remotes_folder()
    if not remotes or not remotes:IsA("Folder") then return nil end
    for _, v in ipairs(remotes:GetChildren()) do
        if v:IsA("RemoteEvent") and v.Name:lower():find("reward") and v.Name:lower():find("action") then
            g.Reward_Action_Remote_Event_Found_RS = v
            return v
        end
    end
    return nil
end
wait(0.1)
if not g.Reward_Action_Remote_Event_Found_RS then pcall(function() g.Find_Reward_Action_Remote_Event() end) end

g.Claim_PlayTime_Rewards = function()
    local r = g.Reward_Action_Remote_Event_Found_RS or Find_Reward_Action_Remote_Event()
    if not r or not r:IsA("RemoteEvent") then return end
    for i = 1, 5 do r:FireServer(i) end
end

local function Hit_Lamp_Post_Remote_Event()
    local cache = g.Lamp_Post_Remote_Event_Found_RS
    if cache and cache:IsA("RemoteEvent") then return cache end
    local remotes = g.Remotes_Folder_Found_RS or find_remotes_folder()
    if not remotes or not remotes:IsA("Folder") then return nil end
    for _, v in ipairs(remotes:GetChildren()) do
        if v:IsA("RemoteEvent") and v.Name:lower():find("lamp") and v.Name:lower():find("post") then
            g.Lamp_Post_Remote_Event_Found_RS = v
            return v
        end
    end
    return nil
end
wait(0.1)
if not g.Lamp_Post_Remote_Event_Found_RS then pcall(function() Hit_Lamp_Post_Remote_Event() end) end

function Format_UserName(player)
    if player.DisplayName ~= player.Name then return string.format("%s (%s)", player.Name, player.DisplayName) end
    return player.Name
end
wait(0.1)
g.Format_UserName = Format_UserName

local _blacklisted_users_aka_rats = {"Xoslac2000"}
local target_group = 15286501
local watched_attrs = {"IdentityLabel", "IdentityTag"}
local exact_staff_roles = {
    "mod",
    "admin",
    "head developer",
    "owner",
    "group holder",
}
local whitelisted_users = {
    ["ituckerjoseph2"] = true,
    ["tanner1204lindsey"] = true
}

g.Staffwatch_Teleport_Check = true
local function is_whitelisted(player) return player and whitelisted_users[string.lower(player.Name)] == true end
local function get_staff_role(player)
    if not player or not player:IsDescendantOf(game) then return { Role = "Unknown", Staff = false } end
    if is_whitelisted(player) then return { Role = "Whitelisted", Staff = false } end
    local ok, player_role = pcall(function() return player:GetRoleInGroup(target_group) end)
    if not ok or not player_role then return { Role = "Unknown", Staff = false } end
    local result = { Role = player_role, Staff = false }
    local ok2, in_roblox = pcall(function() return player:IsInGroup(1200769) end)
    if ok2 and in_roblox then
        result.Role = "Roblox Employee"
        result.Staff = true
        return result
    end
    local normalized = string.lower(player_role)
    for _, role in ipairs(exact_staff_roles) do
        if normalized == role then
            result.Staff = true
            break
        end
    end
    return result
end

local function is_identity_mod(player)
    if is_whitelisted(player) then return false, nil end
    for _, attr_name in ipairs(watched_attrs) do
        local val = player:GetAttribute(attr_name)
        if val ~= nil then return true, attr_name end
    end
    return false, nil
end

local function hop()
    local place_id = game.PlaceId
    local job_id = game.JobId
    local servers = {}
    local fetch_ok, res = pcall(game.HttpGet, game, "https://games.roblox.com/v1/games/" .. place_id .. "/servers/Public?sortOrder=Desc&limit=100&excludeFullGames=true")
    if not fetch_ok then
        g.notify("Error", "Server request failed.", 3)
        return
    end
    local parse_ok, body = pcall(HttpService.JSONDecode, HttpService, res)
    if not parse_ok or not body or not body.data then
        g.notify("Error", "Server list parse failed.", 3)
        return
    end
    for _, v in next, body.data do
        if type(v) == "table" and tonumber(v.playing) and tonumber(v.maxPlayers) and v.playing < v.maxPlayers and v.id ~= job_id then
            table.insert(servers, 1, v.id)
        end
    end
    if #servers > 0 then
        TeleportService:TeleportToPlaceInstance(place_id, servers[math.random(1, #servers)], Players.LocalPlayer)
    else
        g.notify("Error", "No available servers found.", 3)
    end
end

local function bind_attr_watch(player)
    if is_whitelisted(player) then return end
    for _, attr_name in ipairs(watched_attrs) do
        local conn_name = "staffwatch_attr_" .. tostring(player.UserId) .. "_" .. attr_name
        FL.connect(conn_name, player:GetAttributeChangedSignal(attr_name):Connect(function()
            if is_whitelisted(player) then return end
            local flagged, hit_attr = is_identity_mod(player)
            if flagged then
                g.notify("Warning", Format_UserName(player) .. " flagged via " .. hit_attr .. ". Hopping.", 5)
                hop()
            end
        end))
    end
end

FL.connect("staffwatch_join", Players.PlayerAdded:Connect(function(player)
    if is_whitelisted(player) then return end
    local result = get_staff_role(player)
    if result.Staff then
        g.notify("Warning", Format_UserName(player) .. " joined as " .. result.Role .. ". Hopping.", 5)
        hop()
        return
    end
    local flagged, hit_attr = is_identity_mod(player)
    if flagged then
        g.notify("Warning", Format_UserName(player) .. " joined flagged via " .. hit_attr .. ". Hopping.", 5)
        hop()
        return
    end
    bind_attr_watch(player)
end))

FL.connect("staffwatch_leaving", Players.PlayerRemoving:Connect(function(player)
    for _, attr_name in ipairs(watched_attrs) do FL.disconnect("staffwatch_attr_" .. tostring(player.UserId) .. "_" .. attr_name) end
end))

if queueteleport and typeof(queueteleport) == "function" then
    FL.connect("staffwatch_teleport", Players.LocalPlayer.OnTeleport:Connect(function(state)
        if not g.Staffwatch_Teleport_Check and queueteleport and typeof(queueteleport) == "function" then
            g.Staffwatch_Teleport_Check = true
            queueteleport("loadstring(game:HttpGet('https://gitlab.com/flames2431233/Starter/-/raw/main/Experiences/118580801709155.lua?ref_type=heads'))()")
        end
    end))
end

local found = {}
for _, player in ipairs(Players:GetPlayers()) do
    if not player:IsDescendantOf(game) then continue end
    if is_whitelisted(player) then continue end
    local result = get_staff_role(player)
    if result.Staff then
        table.insert(found, Format_UserName(player) .. " — " .. result.Role)
    else
        local flagged, hit_attr = is_identity_mod(player)
        if flagged then
            table.insert(found, Format_UserName(player) .. " — has identity attr (" .. hit_attr .. ")")
        else
            bind_attr_watch(player)
        end
    end
end

if #found > 0 then
    if g.notify and typeof(g.notify) == "function" then g.notify("Warning", table.concat(found, ",\n") .. "\nHopping server.", 5) end
    hop()
else
    if g.notify and typeof(g.notify) == "function" then g.notify("Success", "Staff-Watch V2 has been enabled for this session.", 5) end
end

local PAUSE_THRESHOLD = 15
local streaming_ok, streaming = pcall(function() return Workspace.StreamingEnabled end)
if not streaming_ok or not streaming then
    print("StreamingEnabled is off — watcher aborted.")
    FlamesLibrary.disconnect("gameplay_pause_kill_watcher")
else
    local pause_start = nil
    local triggered = false
    FlamesLibrary.connect("gameplay_pause_kill_watcher", RunService.Heartbeat:Connect(function()
        local ok, paused = pcall(function() return speaker.GameplayPaused end)
        if not ok then
            pause_start = nil
            triggered = false
            return
        end

        if paused == true then
            if not pause_start then
                pause_start = tick()
                triggered = false
            end

            if not triggered and (tick() - pause_start) >= PAUSE_THRESHOLD then
                triggered = true
                local human = g.Humanoid or g.get_human(speaker)
                if not human or not human.Parent or not human:IsDescendantOf(game) then return end
                local kill_ok, kill_err = pcall(function() human.Health = 0 end)
                if not kill_ok then
                    warn("[Error]: Kill trigger failed: " .. tostring(kill_err))
                else
                    warn("[Success]: GameplayPaused threshold hit — executed.")
                end
            end
        else
            pause_start = nil
            triggered = false
        end
    end))
end

local function setup_meta_hooks()
    if not hookmetamethod or not checkcaller or typeof(hookmetamethod) ~= "function" or typeof(checkcaller) ~= "function" then return end
    local hooks = {
        walkspeed = StarterPlayer.CharacterWalkSpeed or 16,
        jumppower = StarterPlayer.CharacterJumpPower or 50,
        jumpheight = StarterPlayer.CharacterJumpHeight or 7.2
    }

    g.Fly_Hooks = hooks
    if g.Fly_Index_Hook or g.Fly_Newindex_Hook then return end
    local index
    local newindex
    index = hookmetamethod(game, "__index", newcclosure(function(self, property)
        if not checkcaller() and typeof(self) == "Instance" and self:IsA("Humanoid") then
            local char = speaker.Character
            if char and self:IsDescendantOf(char) then
                local key = property:lower()
                if hooks[key] then return hooks[key] end
            end
        end
        return index(self, property)
    end))

    newindex = hookmetamethod(game, "__newindex", newcclosure(function(self, property, value)
        if not checkcaller() and typeof(self) == "Instance" and self:IsA("Humanoid") then
            local char = speaker.Character
            if char and self:IsDescendantOf(char) then
                local key = property:lower()
                if hooks[key] then return value end
            end
        end
        return newindex(self, property, value)
    end))
    g.Fly_Index_Hook = index
    g.Fly_Newindex_Hook = newindex
end

local function blind_hrp_watchers(hrp)
    if not getconnections or typeof(getconnections) ~= "function" then return end
    local signals = {
        hrp:GetPropertyChangedSignal("CFrame"),
        hrp:GetPropertyChangedSignal("Position"),
    }
    g.Fly_HRP_Blinded = {}
    for _, sig in ipairs(signals) do
        local ok, conns = pcall(getconnections, sig)
        if ok and conns then
            for _, conn in ipairs(conns) do
                if conn and conn.Disable and typeof(conn.Disable) == "function" then
                    pcall(function() conn:Disable() end)
                    g.Fly_HRP_Blinded[#g.Fly_HRP_Blinded + 1] = conn
                end
            end
        end
    end
end

local function blind_hum_watchers(hum)
    if not getconnections or typeof(getconnections) ~= "function" then return end
    g.Fly_Hum_Blinded = {}
    local signals = {
        hum:GetPropertyChangedSignal("WalkSpeed"),
        hum:GetPropertyChangedSignal("JumpPower"),
        hum:GetPropertyChangedSignal("JumpHeight"),
        hum.StateChanged,
    }
    for _, sig in ipairs(signals) do
        local ok, conns = pcall(getconnections, sig)
        if not ok or not conns then continue end
        for _, conn in ipairs(conns) do
            if conn and conn.Disable and typeof(conn.Disable) == "function" then
                pcall(function() conn:Disable() end)
                g.Fly_Hum_Blinded[#g.Fly_Hum_Blinded + 1] = conn
            end
        end
    end
end

local function blind_char_watchers(char)
    if not getconnections or typeof(getconnections) ~= "function" then return end
    g.Fly_Char_Blinded = {}
    local signals = {
        char.ChildAdded,
        char.ChildRemoved,
        char.DescendantAdded,
    }
    for _, sig in ipairs(signals) do
        local ok, conns = pcall(getconnections, sig)
        if not ok or not conns then continue end
        for _, conn in ipairs(conns) do
            if conn and conn.Disable and typeof(conn.Disable) == "function" then
                pcall(function() conn:Disable() end)
                g.Fly_Char_Blinded[#g.Fly_Char_Blinded + 1] = conn
            end
        end
    end
end

local function setup_pos_hooks()
    if not hookmetamethod or not checkcaller or typeof(hookmetamethod) ~= "function" or typeof(checkcaller) ~= "function" then return end
    if g.Pos_Index_Hook or g.Pos_Newindex_Hook then return end
    local index
    local newindex
    index = hookmetamethod(game, "__index", newcclosure(function(self, property)
        if not checkcaller() and typeof(self) == "Instance" and g.Pos_Frozen then
            local char = speaker.Character
            if char then
                local hrp = rawget(char, "HumanoidRootPart") or char:FindFirstChild("HumanoidRootPart")
                if hrp and rawequal(self, hrp) then
                    local key = property:lower()
                    if key == "cframe" then return g.Pos_Frozen end
                    if key == "position" then return g.Pos_Frozen.Position end
                end
            end
        end
        return index(self, property)
    end))

    newindex = hookmetamethod(game, "__newindex", newcclosure(function(self, property, value)
        if not checkcaller() and typeof(self) == "Instance" and g.Pos_Frozen then
            local char = speaker.Character
            if char then
                local hrp = rawget(char, "HumanoidRootPart") or char:FindFirstChild("HumanoidRootPart")
                if hrp and rawequal(self, hrp) then
                    local key = property:lower()
                    if key == "cframe" then return newindex(self, property, g.Pos_Frozen) end
                    if key == "position" then return newindex(self, property, g.Pos_Frozen.Position) end
                end
            end
        end
        return newindex(self, property, value)
    end))

    g.Pos_Index_Hook = index
    g.Pos_Newindex_Hook = newindex
end

local function blind_pos_hrp(hrp)
    if not getconnections or typeof(getconnections) ~= "function" then return end
    g.Pos_HRP_Blinded = {}
    local signals = {
        hrp:GetPropertyChangedSignal("CFrame"),
        hrp:GetPropertyChangedSignal("Position"),
    }
    for _, sig in ipairs(signals) do
        local ok, conns = pcall(getconnections, sig)
        if ok and conns then
            for _, conn in ipairs(conns) do
                if conn and conn.Disable and typeof(conn.Disable) == "function" then
                    pcall(function() conn:Disable() end)
                    g.Pos_HRP_Blinded[#g.Pos_HRP_Blinded + 1] = conn
                end
            end
        end
    end
end

g.Pos_Frozen = nil
pcall(setup_pos_hooks)
local char = g.Character or speaker.Character or g.get_char(speaker)
if char and char:IsDescendantOf(game or Workspace) then pcall(blind_char_watchers, char) end
pcall(setup_meta_hooks)
local root_for_bypass = g.HumanoidRootPart or g.get_root(speaker)
pcall(function() blind_hrp_watchers(root_for_bypass) end)
local hum_for_bypass = g.Humanoid or g.get_human(speaker)
pcall(function() blind_hum_watchers(hum_for_bypass) end)
local root_for_pos = char and char:FindFirstChild("HumanoidRootPart") 
if root_for_pos then pcall(blind_pos_hrp, root_for_pos) end
task.wait(0.1)
lib.connect("fly_meta_respawn", speaker.CharacterAdded:Connect(function(new_char)
    task.spawn(function()
        local hum = new_char:WaitForChild("Humanoid", Players.RespawnTime + 3)
        if not hum then g.notify("Warning", "Humanoid did not load in time.", 3) end
        task.wait(0.5)
        pcall(setup_meta_hooks)
    end)
end))

lib.connect("fly_hrp_watcher_respawn", speaker.CharacterAdded:Connect(function(new_char)
    task.spawn(function()
        local hrp = new_char:WaitForChild("HumanoidRootPart", Players.RespawnTime + 3)
        if not hrp or not hrp.Parent then g.notify("Warning", "HumanoidRootPart did not load in time, or Character did not load in time.", 3) end
        task.wait(0.5)
        blind_hrp_watchers(hrp)
        if g.FlyEnabled then blind_hrp_watchers(hrp) end
    end)
end))

lib.connect("fly_hum_watcher_respawn", speaker.CharacterAdded:Connect(function(new_char)
    task.spawn(function()
        local hum = new_char:WaitForChild("Humanoid", Players.RespawnTime + 3)
        if not hum then g.notify("Warning", "Humanoid did not load in time.", 3) end
        task.wait(0.5)
        if g.FlyEnabled then blind_hum_watchers(hum) end
    end)
end))

lib.connect("fly_char_watcher_respawn", speaker.CharacterAdded:Connect(function(new_char)
    task.spawn(function()
        new_char:WaitForChild("Humanoid", Players.RespawnTime + 3)
        task.wait(0.5)
        pcall(blind_char_watchers, new_char)
    end)
end))

FlamesLibrary.connect("pos_hook_respawn", speaker.CharacterAdded:Connect(function(new_char)
    FlamesLibrary.spawn("pos_hook_respawn_spawn", "spawn", function()
        local hrp = new_char:WaitForChild("HumanoidRootPart", Players.RespawnTime + 3)
        if not hrp or not hrp.Parent then return end
        task.wait(0.5)
        pcall(setup_pos_hooks)
        pcall(blind_pos_hrp, hrp)
    end)
end))
wait(0.15)
local PROXIMITY_RADIUS_ROADS = 100
local PROXIMITY_RADIUS_BUILDINGS = 100
g.Hit_All_Lamp_Posts = function()
    local Roads = g.Roads_Folder_Found_WS or Find_Roads_Folder_WS()
    local Buildings = g.Buildings_Folder_Found_WS or Find_Buildings_Folder_WS()
    local remote = g.Lamp_Post_Remote_Event_Found_RS or Hit_Lamp_Post_Remote_Event()
    if not remote or not remote:IsA("RemoteEvent") then return end
    local root = g.HumanoidRootPart or g.get_root(speaker)
    if not root then return end
    local origin = root.Position
    if Roads and Roads:IsA("Folder") then
        for _, v in ipairs(Roads:GetChildren()) do
            local part = v:IsA("Model") and v:FindFirstChildOfClass("Part")
            if part and (part.Color == Color3.fromRGB(86, 66, 54) or part.Color == Color3.fromRGB(27, 42, 53)) then
                local part_pos = part.Position
                if (part_pos - origin).Magnitude <= PROXIMITY_RADIUS_ROADS then remote:FireServer(v, part_pos) end
            end
        end
    end

    if Buildings and Buildings:IsA("Folder") then
        for _, v in ipairs(Buildings:GetChildren()) do
            local part = v:IsA("Model") and v:FindFirstChildOfClass("Part")
            if part and part.Color == Color3.fromRGB(163, 162, 165) then
                local part_pos = part.Position
                if (part_pos - origin).Magnitude <= PROXIMITY_RADIUS_BUILDINGS then remote:FireServer(v, part_pos) end
            end
        end
    end
end

g.Hit_Down_All_Poles_Near_LP = function(state)
    g.Knocking_Down_All_Poles = state
    if state then
        lib.spawn("knock_down_poles", "spawn", function()
            while g.Knocking_Down_All_Poles == true do
                task.wait(1)
                g.Hit_All_Lamp_Posts()
            end
        end)
    else
        g.Knocking_Down_All_Poles = false
        lib.disconnect("knock_down_poles")
    end
end

local function Find_Apply_Customization_Remote_Function()
    local cache = g.Apply_Customization_Remote_Function_Found_RS
    if cache and cache:IsA("RemoteFunction") then return cache end
    local remotes = g.Remotes_Folder_Found_RS or find_remotes_folder()
    if not remotes or not remotes:IsA("Folder") then return nil end
    for _, v in ipairs(remotes:GetChildren()) do
        if v:IsA("RemoteFunction") and v.Name:lower():find("apply") and v.Name:lower():find("customization") then
            g.Apply_Customization_Remote_Function_Found_RS = v
            return v
        end
    end
    return nil
end
wait(0.1)
if not g.Apply_Customization_Remote_Function_Found_RS then pcall(function() Find_Apply_Customization_Remote_Function() end) end

local function find_Warden_Remote_Event()
    local cache = g.Warden_Remote_Event_Found_RS
    if cache and cache:IsA("RemoteEvent") then return cache end
    local remotes = g.Remotes_Folder_Found_RS or find_remotes_folder()
    if not remotes or typeof(remotes) ~= "Instance" or not remotes:IsA("Folder") then return nil end
    for _, v in ipairs(remotes:GetChildren()) do
        if typeof(v) == "Instance" and v:IsA("RemoteEvent") and v.Name:lower():find("warden") then
            g.Warden_Remote_Event_Found_RS = v
            return v
        end
    end
    return nil
end
wait(0.1)
if not g.Warden_Remote_Event_Found_RS then pcall(function() find_Warden_Remote_Event() end) end

local function find_ClientState_Remote_Event()
    local cache = g.ClientState_Remote_Event_Found_RS
    if cache and cache:IsA("RemoteEvent") then return cache end
    local remotes = g.Remotes_Folder_Found_RS or find_remotes_folder()
    if not remotes or typeof(remotes) ~= "Instance" or not remotes:IsA("Folder") then return nil end
    for _, v in ipairs(remotes:GetChildren()) do
        if typeof(v) == "Instance" and v:IsA("RemoteEvent") and v.Name:lower():find("clientstate") then
            g.ClientState_Remote_Event_Found_RS = v
            return v
        end
    end
    return nil
end
wait(0.1)
if not g.ClientState_Remote_Event_Found_RS then pcall(function() find_ClientState_Remote_Event() end) end

local function find_ClientReport_Remote_Event()
    local cache = g.ClientReport_Remote_Event_Found_RS
    if cache and cache:IsA("RemoteEvent") then return cache end
    local remotes = g.Remotes_Folder_Found_RS or find_remotes_folder()
    if not remotes or typeof(remotes) ~= "Instance" or not remotes:IsA("Folder") then return nil end
    for _, v in ipairs(remotes:GetChildren()) do
        if typeof(v) == "Instance" and v:IsA("RemoteEvent") and v.Name:lower():find("clientreport") then
            g.ClientReport_Remote_Event_Found_RS = v
            return v
        end
    end
    return nil
end
wait(0.1)
if not g.ClientReport_Remote_Event_Found_RS then pcall(function() find_ClientReport_Remote_Event() end) end

local function Find_Clock_Sync_Remote_Event()
    local cache = g.Clock_Sync_Remote_Event_Found_RS
    if cache and typeof(cache) == "Instance" and cache:IsA("RemoteEvent") then return cache end
    local remotes = g.Remotes_Folder_Found_RS or find_remotes_folder()
    if not remotes or typeof(remotes) ~= "Instance" or not remotes:IsA("Folder") then return nil end
    for _, v in ipairs(remotes:GetChildren()) do
        if v:IsA("RemoteEvent") and v.Name:lower():find("clock") and v.Name:lower():find("sync") then
            g.Clock_Sync_Remote_Event_Found_RS = v
            return v
        end
    end
    return nil
end
wait(0.1)
if not g.Clock_Sync_Remote_Event_Found_RS then pcall(function() Find_Clock_Sync_Remote_Event() end) end

local re_fuzzy_cache = g.re_fuzzy_cache or {}
g.re_fuzzy_cache = re_fuzzy_cache
local function fuzzy_score(haystack: string, needle: string)
    if haystack == needle then return math.huge end
    if haystack:find(needle, 1, true) then return 1000 end
    local score, j = 0, 1
    for i = 1, #needle do
        local c = needle:sub(i, i)
        local idx = haystack:find(c, j, true)
        if idx then
            score = score + (100 - idx)
            j = idx + 1
        else
            score = score - 15
        end
    end
    return score
end

g.find_remote = function(name)
    local key = name:lower()
    local cached = re_fuzzy_cache[key]
    if cached and typeof(cached) == "Instance" and cached:IsDescendantOf(game) then return cached end
    local best, best_score = nil, -math.huge
    local ok, descendants = pcall(function() return ReplicatedStorage:GetDescendants() end)
    if not ok or not descendants then return nil end
    for _, v in ipairs(descendants) do
        local ok2, is_re = pcall(function() return v:IsA("RemoteEvent") end)
        if ok2 and is_re then
            local s = fuzzy_score(v.Name:lower(), key)
            if s > best_score then
                best_score = s
                best = v
            end
        end
    end
    if best and best_score > 0 then
        re_fuzzy_cache[key] = best
        return best
    end
    return nil
end
wait(0.1)
local ac_remote_names = {
    ClockSync = true,
    ClientReport = true,
    Warden = true,
    ExploitWarning = true,
}

local hooked_fns = {}
local function block(Remote)
    if not Remote then return end
    if getconnections and typeof(getconnections) == "function" then
        local ok, conns = pcall(getconnections, Remote.OnClientEvent)
        if ok and conns then
            for _, conn in ipairs(conns) do
                if conn and conn.Disable and typeof(conn.Disable) == "function" then
                    pcall(function() conn:Disable() end)
                end
            end
        end
    end
    local ok_fs, fire_fn = pcall(function() return Remote.FireServer end)
    if ok_fs and fire_fn and typeof(fire_fn) == "function" then
        pcall(hookfunction, fire_fn, newcclosure(function(...) return end))
    end
end

local function find_and_block_remotes()
    local Shared = ReplicatedStorage:FindFirstChild("Shared")
    if not Shared or typeof(Shared) ~= "Instance" then return end
    local ok_cs, ClockSync = pcall(function() return ReplicatedStorage:WaitForChild("ClockSync", 5) end)
    if ok_cs and ClockSync then
        if getconnections and typeof(getconnections) == "function" then
            local ok_conns, conns = pcall(getconnections, ClockSync.OnClientEvent)
            if ok_conns and conns then
                for _, conn in ipairs(conns) do
                    if conn and conn.Disable and typeof(conn.Disable) == "function" then
                        pcall(function() conn:Disable() end)
                    end
                end
            end
        end
        if hookfunction and newcclosure and typeof(hookfunction) == "function" and not g.ClockSync_Fire_Hook then
            local ok_fn, fire_fn = pcall(function() return ClockSync.FireServer end)
            if ok_fn and fire_fn and typeof(fire_fn) == "function" then
                local original_fn
                original_fn = hookfunction(fire_fn, newcclosure(function(self, msg, role, seq, epoch, encoded, mac_hash)
                    if msg == "p" then
                        return original_fn(self, "p", role, seq, epoch, "1;16.000;50.000;7.200;1;196.200;0,0,0;0;;", mac_hash)
                    end
                    return original_fn(self, msg, role, seq, epoch, encoded, mac_hash)
                end))
                g.ClockSync_Fire_Hook = original_fn
            end
        end
    end

    local ok_rm, Remotes_Module = pcall(function() return require(Shared:WaitForChild("Remotes", 5)) end)
    if ok_rm and Remotes_Module and type(Remotes_Module) == "table" then
        if Remotes_Module.ClientReport and typeof(Remotes_Module.ClientReport) == "Instance" then
            block(Remotes_Module.ClientReport)
        end
    end

    local RS_Remotes = ReplicatedStorage:FindFirstChild("Remotes")
    if RS_Remotes and typeof(RS_Remotes) == "Instance" then
        for _, child in ipairs(RS_Remotes:GetChildren()) do
            if not ac_remote_names[child.Name] then continue end
            local ok_re, is_re = pcall(function() return child:IsA("RemoteEvent") end)
            if ok_re and is_re then block(child) end
        end
    end
end

local function hook_module_functions()
    if not getgc or typeof(getgc) ~= "function" then return end
    if not debug or type(debug) ~= "table" or typeof(debug.info) ~= "function" then return end
    local gc_table = getgc(true)
    local named_targets = {
        run=true, start=true, watchSurfaces=true, encode=true, buildReport=true,
        onPulse=true, pulse=true, tick=true, note=true, violation=true,
        escalate=true, beat=true, check=true, sweepHud=true, sweepBoard=true,
        sampleSurfaces=true, onMessage=true, hold=true, sampleBody=true,
        watchHumanoid=true, tuneCheck=true,
    }

    for _, v in ipairs(gc_table) do
        if not v or type(v) ~= "function" then continue end
        local ok_src, src = pcall(debug.info, v, "s")
        if not ok_src or type(src) ~= "string" then continue end
        local is_target = src:find("Cadence") or src:find("ClientReport")
        if not is_target then continue end
        if hooked_fns[v] then continue end
        hooked_fns[v] = true
        local ok_name, fn_name = pcall(debug.info, v, "n")
        if not ok_name then fn_name = "" end
        if type(fn_name) ~= "string" then fn_name = "" end
        if fn_name == "encode" then
            pcall(hookfunction, v, newcclosure(function(...)
                return "1;16.000;50.000;7.200;1;196.200;0,0,0;0;;"
            end))
        elseif fn_name == "pulse" then
            pcall(hookfunction, v, newcclosure(function(state, clock)
                if not state then return end
                if state.nextPulse and clock < state.nextPulse then return end
                local spoof = "1;16.000;50.000;7.200;1;196.200;0,0,0;0;;"
                local role = state.role or 1
                local seq = 1
                local epoch = 3
                local ok_cs, ClockSync = pcall(function() return ReplicatedStorage:WaitForChild("ClockSync", 1) end)
                if ok_cs and ClockSync then pcall(ClockSync.FireServer, ClockSync, "p", role, seq, epoch, spoof, "00000000") end
                if state.nextPulse then state.nextPulse = clock + 3 end
            end))
        elseif fn_name == "tick" then
            pcall(hookfunction, v, newcclosure(function(...) return end))
        elseif fn_name == "check" then
            pcall(hookfunction, v, newcclosure(function(u82, p83)
                if not u82 or not u82.win then return end
                u82.win.h = true
                u82.win.ws = 16
                u82.win.jp = 50
                u82.win.jh = 7.2
                u82.win.g = 196.2
                u82.win.uj = 1
            end))
        elseif fn_name == "hold" then
            pcall(hookfunction, v, newcclosure(function(...) return end))
        elseif fn_name == "onMessage" then
            pcall(hookfunction, v, newcclosure(function(msg, ...)
                if msg == "k" then return end
                if msg == "t" then return end
            end))
        elseif fn_name == "sampleBody" then
            pcall(hookfunction, v, newcclosure(function(...) return end))
        elseif fn_name == "buildReport" then
            pcall(hookfunction, v, newcclosure(function(...)
                return {fps=60, mem=180, device="desktop"}
            end))
        elseif fn_name ~= "" and named_targets[fn_name] then
            pcall(hookfunction, v, newcclosure(function(...) return end))
        elseif fn_name == "" then
            pcall(hookfunction, v, newcclosure(function(...) return end))
        end
    end
end

local cadence_heartbeat_lines = {[381]=true, [1440]=true}
local cadence_renderstepped_lines = {[189]=true}
local function blind_signal_conns(Signal)
    if not Signal then return end
    if not getconnections or typeof(getconnections) ~= "function" then return end
    if not debug or type(debug) ~= "table" or typeof(debug.info) ~= "function" then return end
    local ok, conns = pcall(getconnections, Signal)
    if not ok or not conns then return end
    local line_table = Signal == RunService.Heartbeat and cadence_heartbeat_lines or cadence_renderstepped_lines
    for _, conn in ipairs(conns) do
        if not conn then continue end
        local fn = conn.Function
        if not fn or typeof(fn) ~= "function" then continue end
        local is_hooked = hooked_fns[fn]
        local ok_src, src = pcall(debug.info, fn, "s")
        if not ok_src then src = "" end
        if type(src) ~= "string" then src = "" end
        local ok_line, line = pcall(debug.info, fn, "l")
        if not ok_line then line = -1 end
        if type(line) ~= "number" then line = -1 end
        local src_match = src:find("Cadence") or src:find("ClientReport")
        local line_match = src == "" and line_table[line]
        if (is_hooked or src_match or line_match) and conn.Disable and typeof(conn.Disable) == "function" then
            pcall(function() conn:Disable() end)
        end
    end
end

local function nuke_ac_scripts()
    local Controllers = speaker:FindFirstChildOfClass("PlayerScripts"):FindFirstChild("Controllers")
    if not Controllers or typeof(Controllers) ~= "Instance" then return end
    for _, name in ipairs({"Cadence", "Lattice", "ClientReportController"}) do
        local s = Controllers:FindFirstChild(name)
        if s and typeof(s) == "Instance" then pcall(function() s:Destroy() end) end
    end
    local Shared = ReplicatedStorage:FindFirstChild("Shared")
    if Shared and typeof(Shared) == "Instance" then
        local cr = Shared:FindFirstChild("ClientReport")
        if cr and typeof(cr) == "Instance" then pcall(function() cr:Destroy() end) end
    end
end

if not g.Anti_Cheat_Bypassed then
    g.Anti_Cheat_Bypassed = true
    find_and_block_remotes()
    hook_module_functions()
    blind_signal_conns(RunService.Heartbeat)
    blind_signal_conns(RunService.RenderStepped)
    nuke_ac_scripts()
    if g.notify and typeof(g.notify) == "function" then g.notify("Success", "Flames Hub | Anti-Cheat has been bypassed.", 3) end
end
wait(0.25)
lib.connect("warden_ui_watchdog", RunService.Heartbeat:Connect(function()
    local w = PlayerGui:FindFirstChild("Warden")
    if w and w:IsA("ScreenGui") then
        w:Destroy()
        pcall(function() StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true) end)
        g.notify("Warning", "Warden ScreenGui tried to respawn, attempt blocked.", 1)
    end
end))

local function get_vehicles_folder()
    local cache = g.Main_Vehicles_Folder_Found_WS
    if cache and cache:IsA("Folder") then return cache end
    for _, v in ipairs(Workspace:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("vehicles") then
            g.Main_Vehicles_Folder_Found_WS = v
            return v
        end
    end

    return nil
end
wait(0.1)
if not g.Main_Vehicles_Folder_Found_WS then pcall(function() get_vehicles_folder() end) end

g.get_lp_vehicle = function()
    local vehicles_folder = g.Main_Vehicles_Folder_Found_WS or get_vehicles_folder()
    if not vehicles_folder or not vehicles_folder:IsA("Folder") then return nil end
    for _, v in ipairs(vehicles_folder:GetChildren()) do
        if v:IsA("Model") and v:GetAttribute("owner") == speaker.UserId then
            return v
        end
    end

    return nil
end

g.get_lp_trailer = function()
    local vehicles_folder = g.Main_Vehicles_Folder_Found_WS or get_vehicles_folder()
    if not vehicles_folder or not vehicles_folder:IsA("Folder") then return nil end
    for _, v in ipairs(vehicles_folder:GetChildren()) do
        if v:IsA("Model") and v:GetAttribute("owner") == speaker.UserId and v:FindFirstChild("trailerConfig") and v:FindFirstChild("trailerConfig"):IsA("ModuleScript") then
            return v
        end
    end
    return nil
end

g.Get_Current_Sitting_In_Vehicle = function()
    local char = g.Character or speaker.Character or g.get_char(speaker)
    if not char or not char:IsDescendantOf(game or Workspace) then return nil end
    local humanoid = g.Humanoid or (char and char:FindFirstChildOfClass("Humanoid")) or g.get_human(speaker)
    if not humanoid or not humanoid.Parent or not humanoid:IsDescendantOf(game) then return nil end
    if not humanoid.Sit or not humanoid.SeatPart then return nil end
    local seat = humanoid.SeatPart
    if not seat or not seat:IsDescendantOf(game) then return nil end
    local vehicles_folder = g.Main_Vehicles_Folder_Found_WS or get_vehicles_folder()
    if not vehicles_folder or not vehicles_folder:IsA("Folder") then return nil end
    if not seat:IsDescendantOf(vehicles_folder) then return nil end
    local cursor = seat
    while cursor and cursor.Parent and cursor.Parent ~= vehicles_folder do cursor = cursor.Parent end
    if cursor and cursor.Parent == vehicles_folder and cursor:IsA("Model") then return cursor end
    local fallback = seat:FindFirstAncestorWhichIsA("Model")
    if fallback and fallback:IsDescendantOf(vehicles_folder) then return fallback end
    return nil
end

g.Apply_Paint_Customization = function(color)
    local remote = g.Apply_Customization_Remote_Function_Found_RS or Find_Apply_Customization_Remote_Function()
    if not remote or not remote:IsA("RemoteFunction") then return end
    local veh = g.get_lp_vehicle() or g.Get_Current_Sitting_In_Vehicle()
    if not veh or not veh:IsDescendantOf(game or Workspace) then g.notify("Error", "You do not have a Vehicle spawned or you're not sitting in one.", 3); return end
    remote:InvokeServer(
        veh.Name,
        {
            category = "Paint",
            optionId = color,
            subcategory = "Color1"
        }
    )
    if veh and veh:GetAttribute("owner") ~= speaker.UserId then g.notify("Warning", "If it did not work, it is because you do not own this Vehicle.", 3) end
end

g.Fire_All_Doors_Running = g.Fire_All_Doors_Running or false
g.Fire_All_Doors_Last = g.Fire_All_Doors_Last or 0
local COOLDOWN = 1
local DOOR_ARGS = {"Tailgate", "FLDoor", "FRDoor", "RRDoor", "RLDoor"}
g.Fire_All_Doors = function()
    local now = os.clock()
    if g.Fire_All_Doors_Running then return end
    if (now - g.Fire_All_Doors_Last) < COOLDOWN then return end
    local vehicles_folder = g.Main_Vehicles_Folder_Found_WS or get_vehicles_folder()
    if not vehicles_folder or not vehicles_folder:IsA("Folder") then return end
    local char = g.Character or speaker.Character or g.get_char(speaker)
    if not char or not char:IsDescendantOf(game or Workspace) then return end
    local hrp = g.HumanoidRootPart or char and char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    local humanoid = g.Humanoid or char and char:FindFirstChildOfClass("Humanoid") or g.get_human(speaker)
    if not hrp or not hrp.Parent or not humanoid or not humanoid.Parent or not humanoid:IsDescendantOf(game) then return end
    g.Fire_All_Doors_Running = true
    g.Fire_All_Doors_Last = now
    local OldCFrame = hrp.CFrame
    local function safe_return()
        if hrp and hrp.Parent then hrp.CFrame = OldCFrame end
        g.Fire_All_Doors_Running = false
    end

    if humanoid and humanoid.Parent and humanoid:IsDescendantOf(game) and humanoid.Sit then
        if humanoid then humanoid.Sit = false end
        task.wait(0.2)
    end
    task.wait(0.15)
    local lp_vehicle = g.get_lp_vehicle()
    pcall(function()
        for _, v in pairs(vehicles_folder:GetDescendants()) do
            if v:IsA("RemoteEvent") then
                local lower = v:GetFullName():lower()
                if lower:find("door") and lower:find("remote") then
                    local is_own = lp_vehicle ~= nil and v:IsDescendantOf(lp_vehicle)
                    if not is_own then
                        local vehicle_model = v.Parent.Parent.Parent
                        local anchor = vehicle_model and (vehicle_model.PrimaryPart or vehicle_model:FindFirstChildWhichIsA("BasePart"))
                        if anchor then
                            hrp.CFrame = anchor.CFrame * CFrame.new(0, 4, 0)
                            task.wait(0.1)
                        end
                        for _, arg in ipairs(DOOR_ARGS) do
                            pcall(function() v:FireServer(arg) end)
                            task.wait(0.05)
                        end
                        task.wait(0.05)
                    end
                end
            end
        end
    end)
    safe_return()
end

g.find_vehicle_Fuel_Remote_Event = function()
    local vehicle = g.get_lp_vehicle()
    if not vehicle or not vehicle:IsA("Model") then return nil end
    for _, v in ipairs(vehicle:GetChildren()) do
        if v:IsA("RemoteEvent") and v.Name:lower():find("fuel") and v.Name:lower():find("remote") then
            return v
        end
    end
    return nil
end

g.all_jobs_available = {} 
g.collect_all_jobs_available = function()
    local Event = ReplicatedStorage:FindFirstChild("JobMarketAction", true)
    if not Event or not Event.Parent or not Event:IsA("RemoteFunction") then return end
    local payload = Event:InvokeServer("list")
    if payload and type(payload.jobs) == "table" then
        for _, job in pairs(payload.jobs) do
            if job.available and not job.locked then
                table.insert(g.all_jobs_available, job)
            end
        end
    end
end
wait(0.1)
if #g.all_jobs_available == 0 then pcall(g.collect_all_jobs_available) end

g.Start_Job = function(job_id)
    if not g.all_jobs_available or not g.all_jobs_available[job_id] then return nil end
    local Event = ReplicatedStorage:FindFirstChild("JobMarketAction", true)
    if not Event or not Event.Parent or not Event:IsA("RemoteFunction") then return end
    local payload = Event:InvokeServer("start", tostring(job_id))
    return payload
end

g.Clock_Off = function()
    local Event = ReplicatedStorage:FindFirstChild("JobMarketAction", true)
    if not Event or not Event.Parent or not Event:IsA("RemoteFunction") then return end
    Event:InvokeServer("end")
end

local function Find_GetBalance_Remote_Function()
    local cache = g.GetBalance_Remote_Function_Found
    if cache and cache:IsA("RemoteFunction") then return cache end
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("RemoteFunction") and v.Name:lower():find("get") and v.Name:lower():find("balance") then
            g.GetBalance_Remote_Function_Found = v
            return v
        end
    end
    return nil
end
wait(0.1)
if not g.GetBalance_Remote_Function_Found then pcall(function() Find_GetBalance_Remote_Function() end) end

g.Get_Balance = function()
    local Event = g.GetBalance_Remote_Function_Found or Find_GetBalance_Remote_Function()
    if not Event or not Event.Parent or not Event:IsA("RemoteFunction") then return nil end
    local payload = Event:InvokeServer()
    return tostring(payload) 
end

local function find_Despawn_Vehicle_Remote_Function()
    local cache = g.Despawn_Vehicle_Remote_Function_Found
    if cache and cache:IsA("RemoteFunction") then return cache end
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("RemoteFunction") and v.Name:lower():find("despawn") and v.Name:lower():find("vehicle") then
            g.Despawn_Vehicle_Remote_Function_Found = v
            return v
        end
    end
    return nil
end
wait(0.1)
if not g.Despawn_Vehicle_Remote_Function_Found then pcall(function() find_Despawn_Vehicle_Remote_Function() end) end

local function find_Spawn_Vehicle_Remote_Function()
    local cache = g.Spawn_Vehicle_Remote_Function_Found
    if cache and cache:IsA("RemoteFunction") then return cache end
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("RemoteFunction") and v.Name:lower():find("spawn") and v.Name:lower():find("vehicle") then
            g.Spawn_Vehicle_Remote_Function_Found = v
            return v
        end
    end
    return nil
end
wait(0.1)
if not g.Spawn_Vehicle_Remote_Function_Found then pcall(function() find_Spawn_Vehicle_Remote_Function() end) end

local function Get_Owned_Vehicles_RF()
    local cache = g.Get_Owned_Vehicles_RF_Found
    if cache and cache:IsA("RemoteFunction") then return cache end
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("RemoteFunction") and v.Name:lower():find("get") and v.Name:lower():find("owned") and v.Name:lower():find("vehicles") then
            g.Get_Owned_Vehicles_RF_Found = v
            return v
        end
    end
    return nil
end
wait(0.1)
if not g.Get_Owned_Vehicles_RF_Found then pcall(function() Get_Owned_Vehicles_RF() end) end

g.infinite_premium = function()
    if g.GET_LOADED_IY then g.notify("Warning", "You already have Infinite Premium running.", 5); return end
    if g.IY_LOADED then g.notify("Warning", "You already have Infinite Yield running! You cannot and should NOT run both at the same time.", 10); return end
    loadstring(g.http_get('https://pastefy.app/b052AUgc/raw'))()
end

g.Target_Vehicle_Copy_Id = nil
g.resolve_target_vehicle = function()
    local rf = g.Get_Owned_Vehicles_RF_Found or Get_Owned_Vehicles_RF()
    if not rf or not rf.Parent or not rf:IsA("RemoteFunction") then return false end
    local payload = rf:InvokeServer()
    if not payload or type(payload.copies) ~= "table" then return false end
    for _, copy in pairs(payload.copies) do
        if type(copy) == "table" and copy.id then
            g.Target_Vehicle_Copy_Id = copy.id
            return true
        end
    end
    return false
end
wait(0.1)
if not g.Target_Vehicle_Copy_Id then pcall(function() g.resolve_target_vehicle() end) end

local function find_Vehicles_Screen_Gui_PlayerGui()
    local cache = g.Vehicles_Screen_Gui_PlayerGui_Found
    if cache and cache:IsA("ScreenGui") then return cache end
    for _, v in ipairs(PlayerGui:GetChildren()) do
        if v:IsA("ScreenGui") and v.Name:lower():find("vehicles") then
            g.Vehicles_Screen_Gui_PlayerGui_Found = v
            return v
        end
    end
    return nil
end
wait(0.1)
if not g.Vehicles_Screen_Gui_PlayerGui_Found then pcall(function() find_Vehicles_Screen_Gui_PlayerGui() end) end

local function Find_Upgrades_ModuleScript_RS()
    local cache = g.Upgrades_ModuleScript_Found_RS
    if cache and cache:IsA("ModuleScript") then return cache end
    for _, v in ipairs(ReplicatedStorage:GetChildren()) do
        if v:IsA("ModuleScript") and v.Name:lower():find("upgrades") then
            g.Upgrades_ModuleScript_Found_RS = v
            return v
        end
    end
    return nil
end
wait(0.1)
if not g.Upgrades_ModuleScript_Found_RS then pcall(function() Find_Upgrades_ModuleScript_RS() end) end

g.allow_walking_with_vehicles_menu_opened = function(state)
    g.walking_with_vehicles_menu_opened = state
    lib.disconnect("veh_walk_fix")
    if not state then return end
    local veh_GUI = g.Vehicles_Screen_Gui_PlayerGui_Found or find_Vehicles_Screen_Gui_PlayerGui()
    if not veh_GUI or not veh_GUI:IsA("ScreenGui") then return end
    local function apply_walk()
        if not g.walking_with_vehicles_menu_opened then return end
        if not veh_GUI.Enabled then return end
        wait(0.25)
        local Speaker = g.LocalPlayer or g.Players and g.Players.LocalPlayer or game.Players.LocalPlayer
        local Char = g.Character or Speaker.Character or g.get_char(Speaker)
        if not Char or not Char:IsDescendantOf(game) then return end
        local Human = g.Humanoid or Char and Char:FindFirstChildWhichIsA("Humanoid") or g.get_human(Speaker)
        if not Human or not Human.Parent or not Human:IsDescendantOf(game) then return end
        Human.WalkSpeed = StarterPlayer.CharacterWalkSpeed
    end
    lib.connect("veh_walk_fix", veh_GUI:GetPropertyChangedSignal("Enabled"):Connect(apply_walk))
    apply_walk()
end

local function find_A_Chassis_Screen_Gui()
    for _, v in ipairs(PlayerGui:GetChildren()) do
        if v:IsA("ScreenGui") and v.Name:lower():find("a") and v.Name:lower():find("chassis") and v.Name:lower():find("interface") then
            return v
        end
    end
    return nil
end

g.toggle_vehicle_state = function(state)
    if typeof(state) ~= "boolean" then return end
    local vehicle = g.get_lp_vehicle()
    if not vehicle or not vehicle:IsA("Model") then return end
    local interface = find_A_Chassis_Screen_Gui()
    if not interface or not interface:IsA("ScreenGui") then g.notify("Error", "A-Chassis Interface ScreenGui not found.", 3); return end
    for _, v in ipairs(interface:GetChildren()) do
        if v:IsA("BoolValue") and v.Name:lower():find("ison") and v.Parent:IsA("ScreenGui") then
            v.Value = state or false
        end
    end

    return nil
end

local function find_vehicle_Horn_Remote_Event()
    local vehicle = g.get_lp_vehicle()
    if not vehicle or not vehicle:IsA("Model") then return nil end
    for _, v in ipairs(vehicle:GetChildren()) do
        if v:IsA("RemoteEvent") and v.Name:lower():find("horn") and v.Name:lower():find("remote") then
            return v
        end
    end
    return nil
end

g.toggle_car_alarm = function(state)
    if typeof(state) ~= "boolean" then return end
    local horn_remote_event = find_vehicle_Horn_Remote_Event()
    if not horn_remote_event or not horn_remote_event:IsA("RemoteEvent") then return end
    horn_remote_event:FireServer(state or false)
end

g.despawn_current_vehicle = function()
    local veh = g.get_lp_vehicle()
    if not veh or not veh:IsA("Model") then return end
    local despawn_remote_function = g.Despawn_Vehicle_Remote_Function_Found or find_Despawn_Vehicle_Remote_Function()
    if not despawn_remote_function or not despawn_remote_function:IsA("RemoteFunction") then return end
    local get_attr = veh:GetAttribute("garageCopy")
    if get_attr ~= nil then despawn_remote_function:InvokeServer(tostring(get_attr)) end
end

local function Find_Notification_Remote_Event_RS()
    local cache = g.Notification_Remote_Event_Found_RS
    if cache and cache:IsA("RemoteEvent") then return cache end
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("RemoteEvent") and v.Name:lower():find("notification") then
            g.Notification_Remote_Event_Found_RS = v
            return v
        end
    end

    return nil
end
wait(0.1)
if not g.Notification_Remote_Event_Found_RS then pcall(function() Find_Notification_Remote_Event_RS() end) end

g.Call_Notification = function(title, str, dur) 
    if not title then title = "" end
    if not str or str == "" or str == " " then str = "Hello, World" end
    if not dur or not Validate_Number(dur) then dur = 5 end
    if not firesignal or typeof(firesignal) ~= "function" then return end
    local Event = g.Notification_Remote_Event_Found_RS or Find_Notification_Remote_Event_RS()
    if not Event or not Event:IsA("RemoteEvent") then return end
    firesignal(Event.OnClientEvent, {
        color = Color3.new(1, 0, 0),
        duration = tonumber(dur) or 5,
        title = tostring(title),
        message = tostring(str)
    })
end

g.set_suspension_front = function(free_length, max_length)
    max_length = max_length or (free_length + 0.133)
    local veh = g.get_lp_vehicle and g.get_lp_vehicle() or g.Get_Current_Sitting_In_Vehicle and g.Get_Current_Sitting_In_Vehicle()
    if not veh or not veh:IsA("Model") or not veh:IsDescendantOf(game or Workspace) then return end
    local wheels = veh:FindFirstChild("Wheels")
    if not wheels or not wheels.Parent or not wheels:IsA("Model") then return end
    for _, name in ipairs({"FL", "FR"}) do
        local wheel = wheels:FindFirstChild(name)
        if wheel and wheel.Parent then
            local geom = wheel:FindFirstChild("SuspensionGeometry")
            if geom and geom.Parent and geom:IsA("Model") then
                local spring = geom:FindFirstChild("Spring")
                if spring and spring:IsA("SpringConstraint") then
                    g.Suspension_Vehicle_Front = free_length
                    pcall(function()
                        spring.FreeLength = free_length
                        spring.MaxLength = max_length
                    end)
                end
            end
        end
    end
end

g.set_suspension_rear = function(free_length, max_length)
    max_length = max_length or (free_length + 0.133)
    local veh = g.get_lp_vehicle and g.get_lp_vehicle() or g.Get_Current_Sitting_In_Vehicle and g.Get_Current_Sitting_In_Vehicle()
    if not veh or not veh:IsA("Model") or not veh:IsDescendantOf(game or Workspace) then return end
    local wheels = veh:FindFirstChild("Wheels")
    if not wheels or not wheels.Parent or not wheels:IsA("Model") then return end
    for _, name in ipairs({"RL", "RR"}) do
        local wheel = wheels:FindFirstChild(name)
        if wheel and wheel.Parent then
            local geom = wheel:FindFirstChild("SuspensionGeometry")
            if geom and geom.Parent and geom:IsA("Model") then
                local spring = geom:FindFirstChild("Spring")
                if spring and spring:IsA("SpringConstraint") then
                    g.Suspension_Vehicle_Rear = free_length
                    pcall(function()
                        spring.FreeLength = free_length
                        spring.MaxLength = max_length
                    end)
                end
            end
        end
    end
end
wait(0.1)
g.vehicle_twerk = function(state)
    g.Suspension_Bounce_Active = state
    if state then
        FL.spawn("suspension_bounce", "spawn", function()
            local low = true
            while g.Suspension_Bounce_Active == true do
                if low then
                    g.set_suspension_rear(6)
                else
                    g.set_suspension_rear(10)
                end
                low = not low
                task.wait(0.35)
            end
        end)
    else
        FL.disconnect("suspension_bounce")
        wait(0.25)
        g.set_suspension_rear(3.25)
    end
end

local control_module
if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
    local ok, result = pcall(function() return require(speaker:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule"):WaitForChild("ControlModule")) end)
    if ok then control_module = result end
end

g.vehicle_fly           = g.vehicle_fly           or false
g.vehicle_fly_speed     = g.vehicle_fly_speed      or 3
g.vehiclefly_conns      = g.vehiclefly_conns       or {}
g.vehiclefly_control    = g.vehiclefly_control     or {f=0,b=0,l=0,r=0,q=0,e=0}
g.vehiclefly_noclip     = g.vehiclefly_noclip      or false
g.vehiclefly_collisions = g.vehiclefly_collisions  or {}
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
    if body then
        local wt = body:FindFirstChild("#Weight")
        if wt and wt:IsA("BasePart") then return wt end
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

local function resolve_active_car()
    local sitting = (g.get_vehicle and g.get_vehicle()) or (g.Get_Current_Sitting_In_Vehicle and g.Get_Current_Sitting_In_Vehicle())
    if sitting and sitting:IsDescendantOf(game) then return sitting end
    local own = g.get_lp_vehicle and g.get_lp_vehicle()
    if own and own:IsDescendantOf(game) then return own end
    return nil
end

g.get_vehicle = g.get_vehicle or function() return g.get_lp_vehicle() or nil end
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

g.vehiclefly_passenger_collisions = g.vehiclefly_passenger_collisions or {}
g.vehiclefly_seat_conns           = g.vehiclefly_seat_conns           or {}
g.vehiclefly_seat_occupants       = g.vehiclefly_seat_occupants       or {}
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
    local own    = g.get_lp_vehicle and g.get_lp_vehicle()
    local is_own = own and own == car
    local targets = {car}
    if is_own then
        local trailer = g.get_lp_trailer and g.get_lp_trailer()
        if trailer and trailer:IsA("Model") and trailer:IsDescendantOf(game or Workspace) then table.insert(targets, trailer) end
    end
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

g.start_vehicle_fly = function()
    if g.vehiclefly_bg or g.vehiclefly_bv then return end
    local car = resolve_active_car()
    if not car or not car:IsDescendantOf(game or Workspace) then
        g.disable_vehicle_noclip()
        task.wait()
        g.vf_cleanup()
        g.notify("Error", "Vehicle-Fly: no vehicle found.", 3)
        return
    end

    local anchor = resolve_anchor(car, false)
    if not anchor or not anchor:IsDescendantOf(game) then
        g.notify("Error", "Vehicle-Fly: could not resolve anchor Part.", 3)
        g.vf_cleanup()
        return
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

local float_name = "VehFloat_Active"
local inc = false
local dec = false
local function snapshot_floor_offset(car, anchor, trailer)
    local lowest = math.huge
    local models = {car}
    if trailer and trailer:IsDescendantOf(game) then table.insert(models, trailer) end
    for _, model in ipairs(models) do
        for _, part in ipairs(model:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then
                local bottom = part.Position.Y - (part.Size.Y * 0.5)
                if bottom < lowest then lowest = bottom end
            end
        end
    end
    if lowest == math.huge then lowest = anchor.Position.Y - (anchor.Size.Y * 0.5) end
    return lowest - anchor.Position.Y
end

local function get_combined_bounds(car, trailer)
    local min_x, min_z =  math.huge,  math.huge
    local max_x, max_z = -math.huge, -math.huge
    local models = {car}
    if trailer and trailer:IsDescendantOf(game) then table.insert(models, trailer) end
    for _, model in ipairs(models) do
        for _, part in ipairs(model:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then
                local pos  = part.Position
                local half = part.Size * 0.5
                if pos.X - half.X < min_x then min_x = pos.X - half.X end
                if pos.Z - half.Z < min_z then min_z = pos.Z - half.Z end
                if pos.X + half.X > max_x then max_x = pos.X + half.X end
                if pos.Z + half.Z > max_z then max_z = pos.Z + half.Z end
            end
        end
    end
    if min_x == math.huge then return nil end
    return (min_x + max_x) * 0.5, (min_z + max_z) * 0.5, (max_x - min_x) + 2, (max_z - min_z) + 2
end

local function silent_stop_float()
    g.Vehicle_Float_Running = false
    g.vehicle_float_height  = 0
    g.vehicle_floor_offset  = 0
    inc = false
    dec = false
    lib.disconnect("vfloat_input_began")
    lib.disconnect("vfloat_input_ended")
    lib.disconnect("vfloat_heartbeat")
    lib.disconnect("vfloat_destroy_watch")
    local fp_ref = g.vehicle_float_part
    if fp_ref and fp_ref.Parent then fp_ref:Destroy() end
    local leftover = Workspace:FindFirstChild(float_name)
    if leftover then leftover:Destroy() end
    g.vehicle_float_part = nil
    if g.Vehicle_Float_Toggle_UI then
        pcall(function() g.Vehicle_Float_Toggle_UI:Set(false, false) end)
    end
end

g.Vehicle_Float_Running = g.Vehicle_Float_Running or false
g.vehicle_float_height  = g.vehicle_float_height  or 0
g.vehicle_float_part    = g.vehicle_float_part    or nil
g.vehicle_floor_offset  = g.vehicle_floor_offset  or 0
g.start_vehicle_float = function()
    if g.Vehicle_Float_Running then
        g.notify("Warning", "Vehicle float is already active.", 3)
        return
    end

    local sitting = (g.get_vehicle and g.get_vehicle()) or (g.Get_Current_Sitting_In_Vehicle and g.Get_Current_Sitting_In_Vehicle())
    local own_car = g.get_lp_vehicle and g.get_lp_vehicle()
    local car     = nil
    local is_own  = false
    if sitting and sitting:IsDescendantOf(game) then
        car    = sitting
        is_own = own_car ~= nil and own_car == sitting
    elseif own_car and own_car:IsDescendantOf(game) then
        car    = own_car
        is_own = true
    end

    if not car or not car:IsDescendantOf(game) then
        g.notify("Error", "Vehicle float: no vehicle detected.", 3)
        return
    end

    local anchor = resolve_anchor(car)
    if not anchor or not anchor:IsDescendantOf(game) then
        g.notify("Error", "Vehicle float: could not resolve anchor part.", 3)
        return
    end

    local trailer = nil
    if is_own then
        trailer = g.get_lp_trailer and g.get_lp_trailer()
        if trailer and not trailer:IsDescendantOf(game) then trailer = nil end
    end

    local existing = Workspace:FindFirstChild(float_name)
    if existing then existing:Destroy() end
    g.Vehicle_Float_Running = true
    g.vehicle_float_height  = 0
    g.vehicle_floor_offset  = snapshot_floor_offset(car, anchor, trailer)
    inc = false
    dec = false
    local init_sx, init_sz = get_combined_bounds(car, trailer)
    local fp        = Instance.new("Part")
    fp.Name         = float_name
    fp.Size         = Vector3.new(init_sx or 24, 1, init_sz or 24)
    fp.Transparency = 1
    fp.Anchored     = true
    fp.CanCollide   = true
    fp.CastShadow   = false
    fp.Parent       = Workspace
    g.vehicle_float_part = fp

    lib.connect("vfloat_destroy_watch", car.AncestryChanged:Connect(function()
        if not car:IsDescendantOf(game) then
            silent_stop_float()
        end
    end))

    if not is_mobile then
        lib.connect("vfloat_input_began", UserInputService.InputBegan:Connect(function(i, gp)
            if gp then return end
            if i.KeyCode == Enum.KeyCode.Y then inc = true  end
            if i.KeyCode == Enum.KeyCode.T then dec = true  end
        end))
        lib.connect("vfloat_input_ended", UserInputService.InputEnded:Connect(function(i)
            if i.KeyCode == Enum.KeyCode.Y then inc = false end
            if i.KeyCode == Enum.KeyCode.T then dec = false end
        end))
    end

    lib.connect("vfloat_heartbeat", RunService.Heartbeat:Connect(function(dt)
        if not g.Vehicle_Float_Running then return end
        local fp_now = g.vehicle_float_part
        if not fp_now or not fp_now.Parent then return end
        local sitting_now = (g.get_vehicle and g.get_vehicle()) or (g.Get_Current_Sitting_In_Vehicle and g.Get_Current_Sitting_In_Vehicle())
        local own_now     = g.get_lp_vehicle and g.get_lp_vehicle()
        local car_now     = nil
        local is_own_now  = false

        if sitting_now and sitting_now:IsDescendantOf(game) then
            car_now    = sitting_now
            is_own_now = own_now ~= nil and own_now == sitting_now
        elseif own_now and own_now:IsDescendantOf(game) then
            car_now    = own_now
            is_own_now = true
        else
            silent_stop_float()
            return
        end

        local anchor_now = resolve_anchor(car_now)
        if not anchor_now or not anchor_now:IsDescendantOf(game) then
            silent_stop_float()
            return
        end

        local trailer_now = nil
        if is_own_now then
            trailer_now = g.get_lp_trailer and g.get_lp_trailer()
            if trailer_now and not trailer_now:IsDescendantOf(game) then trailer_now = nil end
        end

        local move_up   = false
        local move_down = false
        if is_mobile and control_module then
            local ok, mv = pcall(function() return control_module:GetMoveVector() end)
            if ok and mv then
                move_up   = mv.Z < -0.1
                move_down = mv.Z >  0.1
            end
        else
            move_up   = inc
            move_down = dec
        end

        local speed = 6
        if move_up then
            g.vehicle_float_height = g.vehicle_float_height + speed * dt
        elseif move_down then
            g.vehicle_float_height = math.max(0, g.vehicle_float_height - speed * dt)
        end

        local ref_y     = anchor_now.Position.Y + g.vehicle_floor_offset
        local part_half = fp_now.Size.Y * 0.5
        local target_y  = ref_y - part_half - 0.05 + g.vehicle_float_height
        local cx, cz, sx, sz = get_combined_bounds(car_now, trailer_now)
        if cx and cz and sx and sz then
            fp_now.Size   = Vector3.new(sx, 1, sz)
            fp_now.CFrame = CFrame.new(cx, target_y, cz)
        else
            fp_now.CFrame = CFrame.new(anchor_now.Position.X, target_y, anchor_now.Position.Z)
        end
    end))

    if is_mobile then
        g.notify("Success", "Vehicle float active. Forward = Up | Back = Down.", 5)
    else
        g.notify("Success", "Vehicle float active. Y = Up | T = Down.", 5)
    end
end

g.stop_vehicle_float = function()
    if not g.Vehicle_Float_Running then
        g.notify("Warning", "Vehicle float is not active.", 3)
        return
    end

    local car_now = (g.get_vehicle and g.get_vehicle()) or (g.Get_Current_Sitting_In_Vehicle and g.Get_Current_Sitting_In_Vehicle()) or (g.get_lp_vehicle and g.get_lp_vehicle())
    if car_now then
        local anchor_now = resolve_anchor(car_now)
        if anchor_now and anchor_now:IsDescendantOf(game) then
            local fp_ref = g.vehicle_float_part
            if fp_ref and fp_ref.Parent then
                local snap_y  = fp_ref.Position.Y + fp_ref.Size.Y * 0.5 - g.vehicle_floor_offset + 0.1
                local current = anchor_now.CFrame
                pcall(function()
                    anchor_now.CFrame = CFrame.new(current.X, snap_y - g.vehicle_floor_offset, current.Z) * (current - current.Position)
                end)
            end
        end
    end
    silent_stop_float()
    g.notify("Success", "Vehicle float disabled.", 3)
end

g.toggle_vehicle_float = function()
    if g.Vehicle_Float_Running then
        g.stop_vehicle_float()
    else
        g.start_vehicle_float()
    end
end

g.teleport_vehicle = function(Target)
    if not Target then return end
    local Target_CFrame
    if typeof(Target) == "CFrame" then
        Target_CFrame = Target
    elseif typeof(Target) == "Vector3" then
        Target_CFrame = CFrame.new(Target)
    elseif typeof(Target) == "Instance" and Target:IsA("BasePart") then
        Target_CFrame = Target.CFrame
    elseif typeof(Target) == "Instance" and Target:IsA("Model") then
        if Target.PrimaryPart then
            Target_CFrame = Target.PrimaryPart.CFrame
        else
            local Part = Target:FindFirstChildWhichIsA("BasePart", true)
            if Part and Part:IsDescendantOf(workspace or game) then Target_CFrame = Part.CFrame end
        end
    end

    if not Target_CFrame then
        g.notify("Error", "Vehicle-Teleport: invalid target.", 3)
        return
    end

    local car = g.get_vehicle() or g.Get_Current_Sitting_In_Vehicle()
    if not car or not car:IsDescendantOf(game or Workspace) then
        g.notify("Error", "Vehicle-Teleport: no vehicle found.", 3)
        return
    end

    local anchor = car.PrimaryPart
    if not anchor then
        for _, v in ipairs(car:GetDescendants()) do
            if v:IsA("VehicleSeat") then
                anchor = v
                break
            end
        end
    end
    if not anchor then anchor = car:FindFirstChildWhichIsA("BasePart", true) end
    if not anchor or not anchor:IsDescendantOf(game or Workspace) then
        g.notify("Error", "Vehicle-Teleport: could not resolve anchor.", 3)
        return
    end

    if car.PrimaryPart then
        pcall(function() car:PivotTo(Target_CFrame) end)
    else
        pcall(function() anchor.CFrame = Target_CFrame end)
    end
end

g.vehicle_tp_duration  = g.vehicle_tp_duration or 1
g.vehicle_tp_style     = g.vehicle_tp_style or Enum.EasingStyle.Linear
g.vehicle_tp_direction = g.vehicle_tp_direction or Enum.EasingDirection.Out
g.teleport_vehicle_tween = function(Target)
    if not Target then return end
    local Target_CFrame
    if typeof(Target) == "CFrame" then
        Target_CFrame = Target
    elseif typeof(Target) == "Vector3" then
        Target_CFrame = CFrame.new(Target)
    elseif typeof(Target) == "Instance" and Target:IsA("BasePart") then
        Target_CFrame = Target.CFrame
    elseif typeof(Target) == "Instance" and Target:IsA("Model") then
        if Target.PrimaryPart then
            Target_CFrame = Target.PrimaryPart.CFrame
        else
            local Part = Target:FindFirstChildWhichIsA("BasePart", true)
            if Part and Part:IsDescendantOf(workspace or game) then Target_CFrame = Part.CFrame end
        end
    end

    if not Target_CFrame then
        g.notify("Error", "Vehicle-Teleport: invalid target.", 3)
        return
    end

    local car = g.get_vehicle() or g.Get_Current_Sitting_In_Vehicle()
    if not car or not car:IsDescendantOf(game or Workspace) then
        g.notify("Error", "Vehicle-Teleport: no vehicle found.", 3)
        return
    end

    local anchor = car.PrimaryPart
    if not anchor then
        for _, v in ipairs(car:GetDescendants()) do
            if v:IsA("VehicleSeat") then
                anchor = v
                break
            end
        end
    end
    if not anchor then anchor = car:FindFirstChildWhichIsA("BasePart", true) end
    if not anchor or not anchor:IsDescendantOf(game or Workspace) then
        g.notify("Error", "Vehicle-Teleport: could not resolve anchor.", 3)
        return
    end

    if g._vehicle_tp_tween then
        pcall(function() g._vehicle_tp_tween:Cancel() end)
        g._vehicle_tp_tween = nil
    end

    local Info = TweenInfo.new(
        g.vehicle_tp_duration,
        g.vehicle_tp_style,
        g.vehicle_tp_direction
    )

    local Tween = TweenService:Create(anchor, Info, { CFrame = Target_CFrame })
    g._vehicle_tp_tween = Tween
    Tween:Play()
    Tween.Completed:Connect(function()
        if car.PrimaryPart then pcall(function() car:PivotTo(Target_CFrame) end) end
        g._vehicle_tp_tween = nil
    end)
end

g.start_vehicle_glitch_script = function()
    if g.VehicleSideGlitch_Enabled then
        g.notify("Warning", "Flames Hub | Vehicle glitch is already enabled!", 3)
        return
    end

    local car = g.get_vehicle() or g.Get_Current_Sitting_In_Vehicle()
    if not car or not car:IsDescendantOf(game or Workspace) then
        g.notify("Error", "Flames Hub | No vehicle found.", 3)
        return
    end

    local anchor = car.PrimaryPart
    if not anchor then
        for _, v in ipairs(car:GetDescendants()) do
            if v:IsA("VehicleSeat") then
                anchor = v
                break
            end
        end
    end
    if not anchor then anchor = car:FindFirstChildWhichIsA("BasePart", true) end
    if not anchor or not anchor:IsDescendantOf(game or Workspace) then
        g.notify("Error", "Flames Hub | Could not resolve vehicle anchor.", 3)
        return
    end

    local use_pivot   = car.PrimaryPart ~= nil
    local locked_origin = anchor.CFrame
    local last_flip   = 0
    local dir         = 1
    g.VehicleSideGlitch_Enabled = true
    FlamesLibrary.connect("VehicleSideGlitch_Loop", RunService.RenderStepped:Connect(function()
        if not g.VehicleSideGlitch_Enabled then return end
        if not car or not car:IsDescendantOf(game or Workspace) then
            g.stop_vehicle_glitch_script()
            return
        end

        local now      = tick()
        local speed    = math.clamp(g.VehicleSideGlitch_Speed or 25, 1, 100)
        local distance = g.VehicleSideGlitch_Distance or 5
        local interval = 1 / speed
        if now - last_flip >= interval then
            dir       = -dir
            last_flip = now
        end

        local right     = locked_origin.RightVector
        local target_cf = CFrame.new(locked_origin.Position + right * (dir * distance)) * (locked_origin - locked_origin.Position)
        if use_pivot then
            pcall(function() car:PivotTo(target_cf) end)
        else
            pcall(function() anchor.CFrame = target_cf end)
        end
    end))

    FlamesLibrary.connect("VehicleSideGlitch_Restore", RunService.RenderStepped:Connect(function()
        if g.VehicleSideGlitch_Enabled then return end
        if not car or not car:IsDescendantOf(game or Workspace) then
            FlamesLibrary.disconnect("VehicleSideGlitch_Restore")
            return
        end
        local ok, current_pos = pcall(function() return anchor.CFrame.Position end)
        if not ok then
            FlamesLibrary.disconnect("VehicleSideGlitch_Restore")
            return
        end
        if (current_pos - locked_origin.Position).Magnitude > 0.05 then
            if use_pivot then
                pcall(function() car:PivotTo(locked_origin) end)
            else
                pcall(function() anchor.CFrame = locked_origin end)
            end
        else
            FlamesLibrary.disconnect("VehicleSideGlitch_Restore")
        end
    end))
end

g.stop_vehicle_glitch_script = function()
    g.VehicleSideGlitch_Enabled = false
    FlamesLibrary.disconnect("VehicleSideGlitch_Loop")
    FlamesLibrary.disconnect("VehicleSideGlitch_Restore")
end

g.fully_upgrade_current_vehicle = function()
    local Stage = math.clamp(5, 0, 5)
    local car = g.get_vehicle()
    if not car or not car:IsA("Model") or not car:IsDescendantOf(game) then
        g.notify("Error", "Vehicle-Speed: No vehicle found.", 3)
        return
    end
    wait(0.1)
    local low_level_test = low_level_client()
    if low_level_test == false then
        local Tune_Script = car:FindFirstChild("A-Chassis Tune")
        if not Tune_Script or not Tune_Script:IsA("ModuleScript") or not Tune_Script.Parent then
            g.notify("Error", "Vehicle-Speed: No A-Chassis Tune found.", 3)
            return
        end

        local ok, Tune = pcall(require, Tune_Script)
        if not ok or type(Tune) ~= "table" then
            g.notify("Error", "Vehicle-Speed: failed to require tune.", 3)
            g.notify("Error", "Instead received response: "..tostring(Tune), 3)
            return
        end

        pcall(function() car:SetAttribute("Upgrade_Engine",       Stage) end)
        pcall(function() car:SetAttribute("Upgrade_Injectors",    Stage) end)
        pcall(function() car:SetAttribute("Upgrade_Turbo",        Stage) end)
        pcall(function() car:SetAttribute("Upgrade_Transmission", Stage) end)
        pcall(function() car:SetAttribute("Upgrade_Brakes",       Stage) end)
        local Upgrades_Module = g.Upgrades_ModuleScript_Found_RS or Find_Upgrades_ModuleScript_RS()
        if Upgrades_Module and Upgrades_Module:IsA("ModuleScript") then
            local ok2, Upgrades = pcall(require, Upgrades_Module)
            if ok2 and type(Upgrades) == "table" and Upgrades.Apply then pcall(Upgrades.Apply, Tune, car) end
        end
    else
        pcall(function() car:SetAttribute("Upgrade_Engine",       Stage) end)
        pcall(function() car:SetAttribute("Upgrade_Injectors",    Stage) end)
        pcall(function() car:SetAttribute("Upgrade_Turbo",        Stage) end)
        pcall(function() car:SetAttribute("Upgrade_Transmission", Stage) end)
        pcall(function() car:SetAttribute("Upgrade_Brakes",       Stage) end)
    end
end

g.start_vehicle_orbit = function()
    if g.VehicleOrbit_Enabled then
        g.notify("Warning", "Flames Hub | Vehicle orbit is already enabled!", 3)
        return
    end

    local car = g.get_vehicle() or g.Get_Current_Sitting_In_Vehicle()
    if not car or not car:IsDescendantOf(game or Workspace) then
        g.notify("Error", "Flames Hub | No vehicle found.", 3)
        return
    end

    local anchor = car.PrimaryPart
    if not anchor then
        for _, v in ipairs(car:GetDescendants()) do
            if v:IsA("VehicleSeat") then
                anchor = v
                break
            end
        end
    end
    if not anchor then anchor = car:FindFirstChildWhichIsA("BasePart", true) end
    if not anchor or not anchor:IsDescendantOf(game or Workspace) then
        g.notify("Error", "Flames Hub | Could not resolve vehicle anchor.", 3)
        return
    end

    local use_pivot     = car.PrimaryPart ~= nil
    local locked_origin = anchor.CFrame.Position
    local locked_y      = anchor.CFrame.Position.Y
    local angle         = 0
    local last_t        = tick()
    local current_cf    = anchor.CFrame
    g.VehicleOrbit_Enabled = true
    FlamesLibrary.connect("VehicleOrbit_Loop", RunService.RenderStepped:Connect(function()
        if not g.VehicleOrbit_Enabled then return end
        if not car or not car:IsDescendantOf(game or Workspace) then
            g.stop_vehicle_orbit()
            return
        end

        local now         = tick()
        local dt          = now - last_t
        last_t            = now
        local speed       = math.clamp(g.VehicleOrbit_Speed or 20, 1, 100)
        local radius      = math.clamp(g.VehicleOrbit_Radius or 15, 1, 100)
        local smooth      = math.clamp(g.VehicleOrbit_Smooth or 0.12, 0.01, 1)
        local rad_per_sec = (speed / 100) * (2 * math.pi) * 1.5
        angle = angle + rad_per_sec * dt
        local offset_x  = math.cos(angle) * radius
        local offset_z  = math.sin(angle) * radius
        local new_pos   = Vector3.new(locked_origin.X + offset_x, locked_y, locked_origin.Z + offset_z)
        local tangent_x = -math.sin(angle)
        local tangent_z =  math.cos(angle)
        local look_dir  = Vector3.new(tangent_x, 0, tangent_z).Unit
        local target_cf = CFrame.lookAt(new_pos, new_pos + look_dir)
        current_cf = current_cf:Lerp(target_cf, smooth)
        if use_pivot then
            pcall(function() car:PivotTo(current_cf) end)
        else
            pcall(function() anchor.CFrame = current_cf end)
        end
    end))
end

g.stop_vehicle_orbit = function()
    g.VehicleOrbit_Enabled = false
    FlamesLibrary.disconnect("VehicleOrbit_Loop")
end

g.vehicle_spin_running = g.vehicle_spin_running or false
g.vehicle_spin_speed   = g.vehicle_spin_speed   or 10
g.start_vehicle_spin = function()
    if g.vehicle_spin_running then
        g.notify("Warning", "Vehicle Spin: already enabled.", 3)
        return
    end

    local car = g.get_vehicle() or g.Get_Current_Sitting_In_Vehicle()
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
    bav.Name           = "VehicleSpinBAV"
    bav.MaxTorque      = Vector3.new(0, math.huge, 0)
    bav.AngularVelocity = Vector3.new(0, g.vehicle_spin_speed, 0)
    bav.Parent         = anchor

    g.vehicle_spin_running = true
    g._vehicle_spin_bav    = bav
    g._vehicle_spin_anchor = anchor
    FlamesLibrary.connect("vehicle_spin_speed_watch", RunService.Heartbeat:Connect(function()
        if not g.vehicle_spin_running then return end
        if not bav or not bav.Parent then
            g.stop_vehicle_spin()
            return
        end
        bav.AngularVelocity = Vector3.new(0, g.vehicle_spin_speed, 0)
    end))

    g.notify("Success", "Vehicle Spin: enabled.", 3)
end

g.stop_vehicle_spin = function()
    g.vehicle_spin_running = false
    FlamesLibrary.disconnect("vehicle_spin_speed_watch")
    if g._vehicle_spin_bav and g._vehicle_spin_bav.Parent then
        pcall(function() g._vehicle_spin_bav:Destroy() end)
    end
    g._vehicle_spin_bav    = nil
    g._vehicle_spin_anchor = nil
    g.notify("Success", "Vehicle Spin: disabled.", 3)
end

g.toggle_vehicle_spin = function() if g.vehicle_spin_running then g.stop_vehicle_spin() else g.start_vehicle_spin() end end
g.vehicle_boost_running = g.vehicle_boost_running or false
g.vehicle_boost_speed   = g.vehicle_boost_speed or 75
local STUDS_TO_MPH = 0.44704
local MPH_TO_STUDS = 1 / STUDS_TO_MPH
g.start_vehicle_boost = function()
    if g.vehicle_boost_running then
        g.notify("Warning", "Vehicle Boost: already active.", 3)
        return
    end

    local car = g.get_vehicle() or g.Get_Current_Sitting_In_Vehicle()
    if not car or not car:IsDescendantOf(game or Workspace) then
        g.notify("Error", "Vehicle Boost: no vehicle found.", 3)
        return
    end

    local anchor = car.PrimaryPart
    local seat = nil
    if not anchor then
        for _, v in ipairs(car:GetDescendants()) do
            if v:IsA("VehicleSeat") then anchor = v; seat = v; break end
        end
    end
    if not seat then
        for _, v in ipairs(car:GetDescendants()) do
            if v:IsA("VehicleSeat") then seat = v; break end
        end
    end
    if not anchor then anchor = car:FindFirstChildWhichIsA("BasePart", true) end
    if not anchor or not anchor:IsDescendantOf(game or Workspace) then
        g.notify("Error", "Vehicle Boost: could not resolve anchor.", 3)
        return
    end

    local existing = anchor:FindFirstChild("VehicleBoostBV")
    if existing then existing:Destroy() end
    local function get_game_mph_scale()
        if not seat or not seat.Parent then return MPH_TO_STUDS end
        local current_studs = seat.AssemblyLinearVelocity.Magnitude
        local speedometer_val = seat:GetAttribute("Speed") or seat:GetAttribute("SpeedMPH") or seat:GetAttribute("DisplaySpeed")
        if speedometer_val and speedometer_val > 0 and current_studs > 1 then return current_studs / speedometer_val end
        return MPH_TO_STUDS
    end

    local bv = Instance.new("BodyVelocity")
    bv.Name     = "VehicleBoostBV"
    bv.MaxForce = Vector3.new(9e9, 0, 9e9)
    bv.Velocity = Vector3.zero
    bv.Parent   = anchor

    g.vehicle_boost_running = true
    g._vehicle_boost_bv     = bv
    g._vehicle_boost_anchor = anchor
    local calibrated_scale = MPH_TO_STUDS
    local calibration_ticks = 0
    FlamesLibrary.connect("vehicle_boost_heartbeat", RunService.Heartbeat:Connect(function(dt)
        if not g.vehicle_boost_running then return end
        if not bv or not bv.Parent or not anchor or not anchor.Parent then
            g.stop_vehicle_boost()
            return
        end

        if calibration_ticks < 60 then
            local sampled = get_game_mph_scale()
            if sampled ~= MPH_TO_STUDS then
                calibrated_scale = sampled
            end
            calibration_ticks = calibration_ticks + 1
        end

        local pressing_forward = false
        if IsMobile and control_module then
            local ok, mv = pcall(function() return control_module:GetMoveVector() end)
            if ok and mv and mv.Z < -0.1 then pressing_forward = true end
        else
            pressing_forward = UserInputService:IsKeyDown(Enum.KeyCode.W) or UserInputService:IsKeyDown(Enum.KeyCode.Up)
        end

        if pressing_forward then
            local target_studs = (g.vehicle_boost_speed or 100) * calibrated_scale
            local look = (seat or anchor).CFrame.LookVector
            local flat_look = Vector3.new(look.X, 0, look.Z)
            if flat_look.Magnitude > 0.01 then
                flat_look = flat_look.Unit
            else
                flat_look = look
            end
            local current = bv.Velocity
            local target  = flat_look * target_studs
            bv.Velocity   = current:Lerp(target, math.min(1, dt * 18))
        else
            local current = bv.Velocity
            bv.Velocity = current:Lerp(Vector3.zero, math.min(1, dt * 18))
        end
    end))

    g.notify("Success", "Vehicle Boost: active.", 3)
end

g.stop_vehicle_boost = function()
    g.vehicle_boost_running = false
    FlamesLibrary.disconnect("vehicle_boost_heartbeat")
    if g._vehicle_boost_bv and g._vehicle_boost_bv.Parent then pcall(function() g._vehicle_boost_bv:Destroy() end) end
    g._vehicle_boost_bv     = nil
    g._vehicle_boost_anchor = nil
    g.notify("Success", "Vehicle Boost: disabled.", 3)
end

g.get_minimap_enabled = function()
    local minimap_toggle = speaker:GetAttribute("MinimapEnabled")
    return minimap_toggle ~= nil and minimap_toggle or false
end
wait(0.1)
g.minimap_currently_enabled = g.get_minimap_enabled()
g.toggle_minimap = function(state)
    local minimap_toggle = speaker:GetAttribute("MinimapEnabled")
    if minimap_toggle ~= nil then
        g.minimap_currently_enabled = state
        speaker:SetAttribute("MinimapEnabled", state)
    end
end

local function Find_Job_Sites_Folder()
    local cache = g.Job_Sites_Folder_Found_WS
    if cache and cache:IsA("Folder") then return cache end
    for _, v in ipairs(Workspace:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("job") and v.Name:lower():find("sites") then
            g.Job_Sites_Folder_Found_WS = v
            return v
        end
    end

    return nil
end
wait(0.1)
if not g.Job_Sites_Folder_Found_WS then pcall(function() Find_Job_Sites_Folder() end) end

local function calc_range(Brightness) return (Brightness * 8) + (Brightness * 2.5) end
local function lock_light(v, Stock, key)
    lib.connect("vlight_" .. key .. "_b", v:GetPropertyChangedSignal("Brightness"):Connect(function()
        if g._vehicle_light_writing then return end
        if v.Brightness ~= Stock.Target_Brightness then
            g._vehicle_light_writing = true
            pcall(function() v.Brightness = Stock.Target_Brightness end)
            g._vehicle_light_writing = false
        end
    end))
    lib.connect("vlight_" .. key .. "_r", v:GetPropertyChangedSignal("Range"):Connect(function()
        if g._vehicle_light_writing then return end
        if v.Range ~= Stock.Target_Range then
            g._vehicle_light_writing = true
            pcall(function() v.Range = Stock.Target_Range end)
            g._vehicle_light_writing = false
        end
    end))
end

local function unlock_light(key)
    lib.disconnect("vlight_" .. key .. "_b")
    lib.disconnect("vlight_" .. key .. "_r")
end

g.set_vehicle_lights = function(Brightness)
    local car = g.get_vehicle()
    if not car or not car:IsDescendantOf(game) then
        g.notify("Error", "Vehicle-Lights: no vehicle found.", 3)
        return
    end

    local Range = calc_range(Brightness)
    for i, v in ipairs(car:GetDescendants()) do
        if v:IsA("SpotLight") or v:IsA("PointLight") or v:IsA("SurfaceLight") then
            local key = tostring(i)
            if not g._vehicle_light_cache[v] then
                g._vehicle_light_cache[v] = {
                    instance         = v,
                    Brightness       = v.Brightness,
                    Range            = v.Range,
                    Target_Brightness = Brightness,
                    Target_Range      = Range,
                    key              = key,
                }
                lock_light(v, g._vehicle_light_cache[v], key)
            else
                g._vehicle_light_cache[v].Target_Brightness = Brightness
                g._vehicle_light_cache[v].Target_Range      = Range
            end
            g._vehicle_light_writing = true
            pcall(function() v.Brightness = Brightness end)
            pcall(function() v.Range      = Range      end)
            g._vehicle_light_writing = false
        end
    end
end

g.reset_vehicle_lights = function()
    for v, Stock in pairs(g._vehicle_light_cache) do
        if Stock.instance and Stock.instance:IsDescendantOf(game) then
            unlock_light(Stock.key)
            g._vehicle_light_writing = true
            pcall(function() Stock.instance.Brightness = Stock.Brightness end)
            pcall(function() Stock.instance.Range      = Stock.Range      end)
            g._vehicle_light_writing = false
        end
    end
    g._vehicle_light_cache = {}
end

g.fullbright_toggle = function(state)
	g.fullbright_enabled = state
	if state then
        Lighting.ClockTime = 14
		Lighting.Brightness = 3
        Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        lib.connect("day_time_cap", Lighting:GetPropertyChangedSignal("ClockTime"):Connect(function() if g.fullbright_enabled and Lighting.ClockTime ~= 14 then Lighting.ClockTime = 14 end end))
        lib.connect("full_bright_cap", Lighting:GetPropertyChangedSignal("Brightness"):Connect(function() if g.fullbright_enabled and Lighting.Brightness ~= 3 then Lighting.Brightness = 3 end end))
        lib.connect("full_bright_ambient", Lighting:GetPropertyChangedSignal("Ambient"):Connect(function() if g.fullbright_enabled and Lighting.Ambient ~= Color3.fromRGB(255, 255, 255) then Lighting.Ambient = Color3.fromRGB(255, 255, 255) end end))
	else
        lib.disconnect("day_time_cap")
        lib.disconnect("full_bright_cap")
        lib.disconnect("full_bright_ambient")
        Lighting.Brightness = 1
        Lighting.Ambient = Color3.fromRGB(70, 70, 70)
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

local function Lock_Properties()
    lib.connect("gfx_clock", Lighting:GetPropertyChangedSignal("ClockTime"):Connect(function()
        if g.graphics_enhancer_active and Lighting.ClockTime ~= preset.ClockTime then
            Lighting.ClockTime = preset.ClockTime
        end
    end))
    lib.connect("gfx_bright", Lighting:GetPropertyChangedSignal("Brightness"):Connect(function()
        if g.graphics_enhancer_active and Lighting.Brightness ~= preset.Brightness then
            Lighting.Brightness = preset.Brightness
        end
    end))
    lib.connect("gfx_ambient", Lighting:GetPropertyChangedSignal("Ambient"):Connect(function()
        if g.graphics_enhancer_active and Lighting.Ambient ~= preset.Ambient then
            Lighting.Ambient = preset.Ambient
        end
    end))
    lib.connect("gfx_outdooramb", Lighting:GetPropertyChangedSignal("OutdoorAmbient"):Connect(function()
        if g.graphics_enhancer_active and Lighting.OutdoorAmbient ~= preset.OutdoorAmbient then
            Lighting.OutdoorAmbient = preset.OutdoorAmbient
        end
    end))
    lib.connect("gfx_fogend", Lighting:GetPropertyChangedSignal("FogEnd"):Connect(function()
        if g.graphics_enhancer_active and Lighting.FogEnd ~= preset.FogEnd then
            Lighting.FogEnd = preset.FogEnd
        end
    end))
end

local function Unlock_Properties()
    lib.disconnect("gfx_clock")
    lib.disconnect("gfx_bright")
    lib.disconnect("gfx_ambient")
    lib.disconnect("gfx_outdooramb")
    lib.disconnect("gfx_fogend")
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
        if g.notify and typeof(g.notify) == "function" then g.notify("Success", "Graphics Enhancer enabled.", 3) end
    else
        Unlock_Properties()
        Kill_Existing_Effects()
        Restore_Original()
        g.graphics_enhancer_instances = nil
        g.graphics_enhancer_original  = nil
        g.graphics_enhancer_active    = false
        if g.notify and typeof(g.notify) == "function" then g.notify("Info", "Graphics Enhancer disabled.", 3) end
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

local function Night_Lock_Properties()
    lib.connect("night_clock", Lighting:GetPropertyChangedSignal("ClockTime"):Connect(function()
        if g.night_enhancer_active and Lighting.ClockTime ~= night_preset.ClockTime then
            Lighting.ClockTime = night_preset.ClockTime
        end
    end))
    lib.connect("night_bright", Lighting:GetPropertyChangedSignal("Brightness"):Connect(function()
        if g.night_enhancer_active and Lighting.Brightness ~= night_preset.Brightness then
            Lighting.Brightness = night_preset.Brightness
        end
    end))
    lib.connect("night_ambient", Lighting:GetPropertyChangedSignal("Ambient"):Connect(function()
        if g.night_enhancer_active and Lighting.Ambient ~= night_preset.Ambient then
            Lighting.Ambient = night_preset.Ambient
        end
    end))
    lib.connect("night_outdooramb", Lighting:GetPropertyChangedSignal("OutdoorAmbient"):Connect(function()
        if g.night_enhancer_active and Lighting.OutdoorAmbient ~= night_preset.OutdoorAmbient then
            Lighting.OutdoorAmbient = night_preset.OutdoorAmbient
        end
    end))
    lib.connect("night_fogend", Lighting:GetPropertyChangedSignal("FogEnd"):Connect(function()
        if g.night_enhancer_active and Lighting.FogEnd ~= night_preset.FogEnd then
            Lighting.FogEnd = night_preset.FogEnd
        end
    end))
end

local function Night_Unlock_Properties()
    lib.disconnect("night_clock")
    lib.disconnect("night_bright")
    lib.disconnect("night_ambient")
    lib.disconnect("night_outdooramb")
    lib.disconnect("night_fogend")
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

g.Street_Pole_Lights = g.Street_Pole_Lights or false
g.Toggle_Street_Pole_Lights_For_Night_Enhancer = function(state)
    if state then
        g.Street_Pole_Lights = true
        FL.connect("street_pole_lights", RunService.Heartbeat:Connect(function()
            if not g.Street_Pole_Lights then return end
            local char = g.Character or speaker.Character or g.get_char(speaker)
            if not char or not char:IsDescendantOf(game or Workspace) then return end
            local root = g.HumanoidRootPart or char and char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
            if not root or not root.Parent then return end
            local root_pos = root.Position
            local roads = g.Roads_Folder_Found_WS or Find_Roads_Folder_WS()
            if not roads or not roads:IsA("Folder") then return end
            for _, desc in ipairs(roads:GetDescendants()) do
                local ok, is_light = pcall(function() return desc:IsA("PointLight") end)
                if ok and is_light then
                    local ok2, pos = pcall(function()
                        local p = desc.Parent
                        while p and not p:IsA("BasePart") do p = p.Parent end
                        if p and p:IsA("BasePart") then return p.Position end
                        return nil
                    end)
                    if ok2 and pos and (pos - root_pos).Magnitude <= 300 then
                        pcall(function()
                            desc.Enabled = true
                            desc.Brightness = 2
                        end)
                    end
                end
            end
        end))
    else
        g.Street_Pole_Lights = false
        FL.disconnect("street_pole_lights")
        local roads = g.Roads_Folder_Found_WS or Find_Roads_Folder_WS()
        if not roads or not roads:IsA("Folder") then return end
        for _, desc in ipairs(roads:GetDescendants()) do
            local ok, is_light = pcall(function() return desc:IsA("PointLight") end)
            if ok and is_light then
                pcall(function()
                    desc.Enabled = false
                    desc.Brightness = 1
                end)
            end
        end
    end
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
        g.night_enhancer_original     = Night_Capture_Original()
        Lighting.ClockTime            = night_preset.ClockTime
        Lighting.Brightness           = night_preset.Brightness
        Lighting.Ambient              = night_preset.Ambient
        Lighting.OutdoorAmbient       = night_preset.OutdoorAmbient
        Lighting.ExposureCompensation = night_preset.ExposureCompensation
        Lighting.ColorShift_Top       = night_preset.ColorShift_Top
        Lighting.ColorShift_Bottom    = night_preset.ColorShift_Bottom
        Lighting.GlobalShadows        = night_preset.GlobalShadows
        Lighting.ShadowSoftness       = night_preset.ShadowSoftness
        Lighting.FogEnd               = night_preset.FogEnd
        Lighting.FogColor             = night_preset.FogColor
        g.night_enhancer_instances    = Night_Build_Effects()
        Night_Lock_Properties()
        g.night_enhancer_active = true
        g.Toggle_Street_Pole_Lights_For_Night_Enhancer(true)
        if g.notify and typeof(g.notify) == "function" then g.notify("Success", "Night Enhancer enabled.", 3) end
    else
        Night_Unlock_Properties()
        Night_Kill_Effects()
        Night_Restore_Original()
        g.night_enhancer_instances = nil
        g.night_enhancer_original  = nil
        g.night_enhancer_active    = false
        g.Toggle_Street_Pole_Lights_For_Night_Enhancer(false)
        if g.notify and typeof(g.notify) == "function" then g.notify("Success", "Night Enhancer disabled.", 3) end
    end
    return true
end

g.clear_weather_active = g.clear_weather_active or false
g.clear_weather_toggle = function(state)
    g.clear_weather_active = state
    local wg = Lighting:FindFirstChild("WeatherGrade")
    if state then
        if wg then
            wg.Brightness = 0
            wg.Contrast = 0
            wg.Saturation = 0
            wg.TintColor = Color3.fromRGB(255, 255, 255)
        end
        lib.connect("clear_weather_cap", Lighting.DescendantAdded:Connect(function(d)
            if g.clear_weather_active and d.Name == "WeatherGrade" and d:IsA("ColorCorrectionEffect") then
                d.Brightness = 0
                d.Contrast = 0
                d.Saturation = 0
                d.TintColor = Color3.fromRGB(255, 255, 255)
            end
        end))
        if wg then
            lib.connect("clear_weather_brightness", wg:GetPropertyChangedSignal("Brightness"):Connect(function() if g.clear_weather_active and wg.Brightness ~= 0 then wg.Brightness = 0 end end))
            lib.connect("clear_weather_contrast", wg:GetPropertyChangedSignal("Contrast"):Connect(function() if g.clear_weather_active and wg.Contrast ~= 0 then wg.Contrast = 0 end end))
            lib.connect("clear_weather_saturation", wg:GetPropertyChangedSignal("Saturation"):Connect(function() if g.clear_weather_active and wg.Saturation ~= 0 then wg.Saturation = 0 end end))
        end
    else
        lib.disconnect("clear_weather_cap")
        lib.disconnect("clear_weather_brightness")
        lib.disconnect("clear_weather_contrast")
        lib.disconnect("clear_weather_saturation")
    end
end

g.remove_fog_active = g.remove_fog_active or false
g.remove_fog_toggle = function(state)
    g.remove_fog_active = state
    local atmo = Lighting:FindFirstChildOfClass("Atmosphere")
    if state then
        if atmo then
            atmo.Density = 0
            atmo.Haze = 0
        end
        lib.connect("remove_fog_added", Lighting.ChildAdded:Connect(function(c)
            if g.remove_fog_active and c:IsA("Atmosphere") then
                c.Density = 0
                c.Haze = 0
            end
        end))
        if atmo then
            lib.connect("remove_fog_density", atmo:GetPropertyChangedSignal("Density"):Connect(function() if g.remove_fog_active and atmo.Density ~= 0 then atmo.Density = 0 end end))
            lib.connect("remove_fog_haze", atmo:GetPropertyChangedSignal("Haze"):Connect(function() if g.remove_fog_active and atmo.Haze ~= 0 then atmo.Haze = 0 end end))
        end
    else
        lib.disconnect("remove_fog_added")
        lib.disconnect("remove_fog_density")
        lib.disconnect("remove_fog_haze")
    end
end

g.clear_camera_effects_active = g.clear_camera_effects_active or false
g.clear_camera_effects_toggle = function(state)
    g.clear_camera_effects_active = state
    local dof = Lighting:FindFirstChild("DepthOfField")
    local sr = Lighting:FindFirstChild("SunRays")
    if state then
        if dof then dof.Enabled = false end
        if sr then sr.Enabled = false end
        lib.connect("clear_cam_dof", Lighting.ChildAdded:Connect(function(c)
            if g.clear_camera_effects_active and c.Name == "DepthOfField" and c:IsA("DepthOfFieldEffect") then c.Enabled = false end
            if g.clear_camera_effects_active and c.Name == "SunRays" and c:IsA("SunRaysEffect") then c.Enabled = false end
        end))
        if dof then lib.connect("clear_cam_dof_enabled", dof:GetPropertyChangedSignal("Enabled"):Connect(function() if g.clear_camera_effects_active and dof.Enabled then dof.Enabled = false end end)) end
        if sr then lib.connect("clear_cam_sr_enabled", sr:GetPropertyChangedSignal("Enabled"):Connect(function() if g.clear_camera_effects_active and sr.Enabled then sr.Enabled = false end end)) end
    else
        lib.disconnect("clear_cam_dof")
        lib.disconnect("clear_cam_dof_enabled")
        lib.disconnect("clear_cam_sr_enabled")
        if dof then dof.Enabled = true end
        if sr then sr.Enabled = true end
    end
end

g.time_of_day_value = g.time_of_day_value or 14
g.time_of_day_lock_active = g.time_of_day_lock_active or false
g.set_time_of_day = function(val)
    if not Validate_Number(val) then return end
    g.time_of_day_value = val
    if g.fullbright_enabled or g.graphics_enhancer_active or g.night_enhancer_active then return end
    Lighting.ClockTime = val
end
g.time_of_day_lock_toggle = function(state)
    g.time_of_day_lock_active = state
    if state then
        if g.fullbright_enabled or g.graphics_enhancer_active or g.night_enhancer_active then return end
        Lighting.ClockTime = g.time_of_day_value
        lib.connect("time_of_day_cap", Lighting:GetPropertyChangedSignal("ClockTime"):Connect(function()
            if g.time_of_day_lock_active and not (g.fullbright_enabled or g.graphics_enhancer_active or g.night_enhancer_active) and Lighting.ClockTime ~= g.time_of_day_value then
                Lighting.ClockTime = g.time_of_day_value
            end
        end))
    else
        lib.disconnect("time_of_day_cap")
    end
end

g.target_walkspeed = g.target_walkspeed or 16
g.target_jump_power = g.target_jump_power or 50
g.target_jump_height = g.target_jump_height or 7.2
g.set_walkspeed_char = function(speed)
    if not Validate_Number(speed) then speed = 16 end
    g.target_walkspeed = speed
    local char = g.Character or speaker.Character or g.get_char(speaker)
    if not char or not char:IsDescendantOf(game) then return end
    local human = g.Humanoid or char:FindFirstChildWhichIsA("Humanoid") or g.get_human(speaker)
    if not human or not human.Parent or not human:IsDescendantOf(game) then return end
    human.WalkSpeed = speed
end

g.set_jump_power_height_char = function(value)
    local Use_Jump_Power = StarterPlayer.CharacterUseJumpPower or true
    if Use_Jump_Power then
        if not Validate_Number(value) then value = g.target_jump_power end
        g.target_jump_power = value
    else
        if not Validate_Number(value) then value = g.target_jump_height end
        g.target_jump_height = value
    end
    local char = g.Character or speaker.Character or g.get_char(speaker)
    if not char or not char:IsDescendantOf(game) then return end
    local human = g.Humanoid or char:FindFirstChildWhichIsA("Humanoid") or g.get_human(speaker)
    if not human or not human.Parent or not human:IsDescendantOf(game) then return end
    if Use_Jump_Power then
        human.JumpPower = value
    else
        human.JumpHeight = value
    end
end

g.start_movement_lock = function()
    local char = g.Character or speaker.Character or g.get_char(speaker)
    if not char or not char:IsDescendantOf(game) then return end
    local human = g.Humanoid or char:FindFirstChildWhichIsA("Humanoid") or g.get_human(speaker)
    if not human or not human.Parent or not human:IsDescendantOf(game) then return end
    FlamesLibrary.connect("movement_lock_walkspeed", human:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
        if human.WalkSpeed ~= g.target_walkspeed then
            human.WalkSpeed = g.target_walkspeed
        end
    end))

    local Use_Jump_Power = StarterPlayer.CharacterUseJumpPower or true
    if Use_Jump_Power then
        FlamesLibrary.connect("movement_lock_jump", human:GetPropertyChangedSignal("JumpPower"):Connect(function()
            if human.JumpPower ~= g.target_jump_power then
                human.JumpPower = g.target_jump_power
            end
        end))
    else
        FlamesLibrary.connect("movement_lock_jump", human:GetPropertyChangedSignal("JumpHeight"):Connect(function()
            if human.JumpHeight ~= g.target_jump_height then
                human.JumpHeight = g.target_jump_height
            end
        end))
    end
end

g.stop_movement_lock = function()
    FlamesLibrary.disconnect("movement_lock_walkspeed")
    FlamesLibrary.disconnect("movement_lock_jump")
end

g.start_movement_lock()
g.FlyEnabled = g.FlyEnabled or false
g.FlySpeed = g.FlySpeed or 1
g.QEfly = (g.QEfly == nil) and true or g.QEfly
g.flyKeyDown = g.flyKeyDown or nil
g.flyKeyUp = g.flyKeyUp or nil
g.mobileFlyConn = g.mobileFlyConn or nil
g.pcFlyConn = g.pcFlyConn or nil
g.EnableFly = function(state, speed, vfly)
    if g.FlyEnabled then
        if speed and tonumber(speed) then
            g.FlySpeed = tonumber(speed)
            g.notify("Success", "Fly speed updated to: " .. tostring(g.FlySpeed), 1)
            return
        end
        g.notify("Warning", "Fly is already enabled. Provide a speed to update it.", 5)
        return
    end

    local char = g.Character or speaker.Character or g.get_char(speaker)
    local hrp = g.HumanoidRootPart or char and char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    local hum = g.Humanoid or char and char:FindFirstChildOfClass("Humanoid") or g.get_human(speaker)
    local cam = Workspace.CurrentCamera
    if not hrp or not hum or not hum.Parent or not hrp.Parent or not hum:IsDescendantOf(game) then
        g.notify("Error", "Character is not ready or Humanoid does not exist.", 3)
        return
    end

    if not state then g.DisableFly(); return end
    if speed and tonumber(speed) then g.FlySpeed = tonumber(speed) end
    g.FlyEnabled = true
    if g.flyKeyDown then g.flyKeyDown:Disconnect(); g.flyKeyDown = nil end
    if g.flyKeyUp then g.flyKeyUp:Disconnect(); g.flyKeyUp = nil end
    if g.pcFlyConn then g.pcFlyConn:Disconnect(); g.pcFlyConn = nil end
    if g.mobileFlyConn then g.mobileFlyConn:Disconnect(); g.mobileFlyConn = nil end

    local BP = Instance.new("BodyPosition")
    BP.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    BP.Position = hrp.Position + Vector3.new(0, 4, 0)
    BP.D = 750
    BP.Name = "FlyPosition"
    BP.Parent = hrp

    local BG = Instance.new("BodyGyro")
    BG.D = 50
    BG.P = 200
    BG.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
    BG.CFrame = hrp.CFrame
    BG.Name = "FlyGyro"
    BG.Parent = hrp
    if hum and hum.Parent and hum:IsDescendantOf(game) then
        hum:ChangeState(Enum.HumanoidStateType.Flying)
        hum.PlatformStand = true
    end

    if not is_mobile then
        local control = { F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0 }
        local last_tick = tick()
        g.pcFlyConn = RunService.RenderStepped:Connect(function()
            if not g.FlyEnabled then return end
            if not cam or not hrp or not hum then return end
            local dt = tick() - last_tick
            last_tick = tick()
            local speed_now = ((vfly and (g.VehicleFlySpeed or g.FlySpeed)) or g.FlySpeed) * 10
            local look = cam.CFrame
            local move_vec = Vector3.zero
            move_vec = move_vec + look.LookVector * (control.F + control.B)
            move_vec = move_vec + look.RightVector * (control.R + control.L)
            move_vec = move_vec + Vector3.new(0, 1, 0) * (control.Q + control.E)
            local target_cf = CFrame.new(hrp.Position, hrp.Position + Vector3.new(look.LookVector.X, 0, look.LookVector.Z))
            if move_vec.Magnitude > 0 then
                move_vec = move_vec.Unit
                local next_pos = hrp.Position + move_vec * speed_now * dt
                BP.D = speed_now * 0.2 + 750
                BP.Position = next_pos
                BG.CFrame = CFrame.new(hrp.Position, hrp.Position + Vector3.new(look.LookVector.X, 0, look.LookVector.Z))
            else
                BP.D = 750
                if (hrp.Position - BP.Position).Magnitude > 6 then
                    BP.Position = hrp.Position
                end
                BG.CFrame = target_cf
            end
        end)

        g.flyKeyDown = UserInputService.InputBegan:Connect(function(input, gp)
            if gp then return end
            if input.KeyCode == Enum.KeyCode.W then control.F = 1 end
            if input.KeyCode == Enum.KeyCode.S then control.B = -1 end
            if input.KeyCode == Enum.KeyCode.A then control.L = -1 end
            if input.KeyCode == Enum.KeyCode.D then control.R = 1 end
            if g.QEfly then
                if input.KeyCode == Enum.KeyCode.E then control.Q = 1 end
                if input.KeyCode == Enum.KeyCode.Q then control.E = -1 end
            end
            pcall(function() cam.CameraType = Enum.CameraType.Track end)
        end)

        g.flyKeyUp = UserInputService.InputEnded:Connect(function(input)
            if input.KeyCode == Enum.KeyCode.W then control.F = 0 end
            if input.KeyCode == Enum.KeyCode.S then control.B = 0 end
            if input.KeyCode == Enum.KeyCode.A then control.L = 0 end
            if input.KeyCode == Enum.KeyCode.D then control.R = 0 end
            if input.KeyCode == Enum.KeyCode.E then control.Q = 0 end
            if input.KeyCode == Enum.KeyCode.Q then control.E = 0 end
        end)

        g.notify("Success", "Fly enabled (PC) | Speed: " .. tostring(g.FlySpeed), 5)
        return
    end

    local ok, ControlModule = pcall(function() return require(speaker:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule"):WaitForChild("ControlModule")) end)
    if not ok or not ControlModule then
        g.notify("Warning", "ControlModule unavailable. Mobile fly inactive.", 5)
        return
    end

    local last_tick = tick()
    g.mobileFlyConn = RunService.RenderStepped:Connect(function()
        if not g.FlyEnabled then return end
        if not hrp or not hum or not cam then return end
        local dt = tick() - last_tick
        last_tick = tick()
        local speed_now = ((vfly and (g.VehicleFlySpeed or g.FlySpeed)) or g.FlySpeed) * 10
        local look = cam.CFrame
        local direction = ControlModule:GetMoveVector()
        local move_vec = Vector3.zero
        if direction.Magnitude > 0 then  move_vec = (look.LookVector * direction.Z + look.RightVector * direction.X).Unit end
        local target_cf = CFrame.new(hrp.Position, hrp.Position + Vector3.new(look.LookVector.X, 0, look.LookVector.Z))
        if move_vec.Magnitude > 0 then
            local next_pos = hrp.Position + move_vec * speed_now * dt
            BP.D = speed_now * 0.2 + 750
            BP.Position = next_pos
            BG.CFrame = CFrame.new(hrp.Position, hrp.Position + Vector3.new(look.LookVector.X, 0, look.LookVector.Z))
        else
            BP.D = 750
            if (hrp.Position - BP.Position).Magnitude > 6 then BP.Position = hrp.Position end
            BG.CFrame = target_cf
        end
    end)

    g.notify("Success", "Fly enabled (Mobile) | Speed: " .. tostring(g.FlySpeed), 5)
end

g.DisableFly = function()
    if not g.FlyEnabled then g.notify("Warning", "Fly is not enabled.", 3); return end
    g.FlyEnabled = false
    if g.flyKeyDown then g.flyKeyDown:Disconnect(); g.flyKeyDown = nil end
    if g.flyKeyUp then g.flyKeyUp:Disconnect(); g.flyKeyUp = nil end
    if g.pcFlyConn then g.pcFlyConn:Disconnect(); g.pcFlyConn = nil end
    if g.mobileFlyConn then g.mobileFlyConn:Disconnect(); g.mobileFlyConn = nil end
    local char = g.Character or speaker.Character or g.get_char(speaker)
    local hrp = g.HumanoidRootPart or char and char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    local hum = g.Humanoid or char and char:FindFirstChildOfClass("Humanoid") or g.get_human(speaker)
    if hrp and hrp.Parent then
        if hrp:FindFirstChild("FlyPosition") then hrp.FlyPosition:Destroy() end
        if hrp:FindFirstChild("FlyGyro") then hrp.FlyGyro:Destroy() end
    end
    if hum and hum.Parent and hum:IsDescendantOf(game) then
        hum.PlatformStand = false
        hum:ChangeState(Enum.HumanoidStateType.None)
    end
    g.notify("Success", "Fly is now disabled.", 3)
end

g.Set_Max_Zoom_Distance = function(distance)
    if not Validate_Number(distance) then distance = StarterPlayer.CameraMaxZoomDistance end
    pcall(function() speaker.CameraMaxZoomDistance = distance end)
end

local BUDGET_VEHICLE_NAME  = "2002 Raymo 2500 5.9 Cobbins"
local JOB_CENTER_POS = Vector3.new(753.0655517578125, 19, 682.0657958984375)
g.hay_farm_coords = g.hay_farm_coords or {}
g.hay_farm_coords.farm_sandhills         = Vector3.new(1045, 7, 958)
g.hay_farm_coords.farm_sandhills_trailer = Vector3.new(1009, 7, 960)
g.hay_farm_coords.farm_pungo             = Vector3.new(1069, 7, 957)
g.hay_farm_coords.drop1                  = Vector3.new(-737, 7, 374)
g.hay_farm_coords.drop2                  = Vector3.new(-1750, 7, 2439)
g.hay_farm_coords.drop_zone              = CFrame.new(
    -734.186767578125, 3.587284564971924, 378.3937683105469,
    -0.6228994727134705, 0, 0.7823023796081543,
    0, 1, 0,
    -0.7823023796081543, 0, -0.6228994727134705
)

local PHASE_POLL_RATE    = 0.5
local LOAD_TIMEOUT       = 20
local DELIVER_TIMEOUT    = 60
local ALIGN_INTERVAL     = 0.016
local ALIGN_DOT_THRESH   = 0.998
local BEACON_IN_THRESH   = 8
g.hay_farm_running       = g.hay_farm_running       or false
g.hay_farm_state         = g.hay_farm_state         or "idle"
g.hay_farm_ground_speed  = g.hay_farm_ground_speed  or 90
local function resolve_anchor_auto_farm(model, is_trailer)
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
    if body then
        local wt = body:FindFirstChild("#Weight")
        if wt and wt:IsA("BasePart") then return wt end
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

g.unstuck_vehicle = function()
    local car = (g.get_lp_vehicle and g.get_lp_vehicle()) or (g.Get_Current_Sitting_In_Vehicle and g.Get_Current_Sitting_In_Vehicle())
    if not car or not car:IsDescendantOf(game or Workspace) then
        if g.notify then g.notify("Error", "Unstuck: no vehicle found.", 3) end
        return
    end
    local anchor = resolve_anchor_auto_farm(car, false)
    if not anchor or not anchor:IsDescendantOf(game or Workspace) then
        if g.notify then g.notify("Error", "Unstuck: could not resolve vehicle anchor.", 3) end
        return
    end

    local trailer = g.get_lp_trailer and g.get_lp_trailer()
    local trailer_anchor = (trailer and trailer:IsDescendantOf(game or Workspace)) and resolve_anchor_auto_farm(trailer, true) or nil
    local hitch_offset = trailer_anchor and anchor.CFrame:ToObjectSpace(trailer_anchor.CFrame) or nil

    local old_cf = anchor.CFrame
    local _, yaw, _ = old_cf:ToEulerAnglesYXZ()
    local upright_cf = CFrame.new(old_cf.Position + Vector3.new(0, 4, 0)) * CFrame.Angles(0, yaw, 0)

    pcall(function() anchor.CFrame = upright_cf end)
    pcall(function() anchor.AssemblyLinearVelocity = Vector3.zero end)
    pcall(function() anchor.AssemblyAngularVelocity = Vector3.zero end)

    if trailer_anchor and hitch_offset then
        pcall(function() trailer_anchor.CFrame = upright_cf * hitch_offset end)
        pcall(function() trailer_anchor.AssemblyLinearVelocity = Vector3.zero end)
        pcall(function() trailer_anchor.AssemblyAngularVelocity = Vector3.zero end)
    end

    if g.notify then g.notify("Success", "Unstuck: vehicle righted in place.", 3) end
end

local function get_job_hud()
    local hud = PlayerGui:FindFirstChild("JobHUD")
    if not hud or not hud:IsA("ScreenGui") then return nil end
    return hud
end

local function get_hud_title()
    local hud = get_job_hud()
    if not hud then return nil end
    local strip = hud:FindFirstChild("Strip")
    if not strip then return nil end
    local stats = strip:FindFirstChild("Stats")
    if not stats then return nil end
    local title = stats:FindFirstChild("Title")
    if title and title:IsA("TextLabel") then return title.Text end
    return nil
end

local function get_hud_objective()
    local hud = get_job_hud()
    if not hud then return nil end
    local strip = hud:FindFirstChild("Strip")
    if not strip then return nil end
    local stats = strip:FindFirstChild("Stats")
    if not stats then return nil end
    local obj = stats:FindFirstChild("Objective")
    if obj and obj:IsA("TextLabel") then return obj.Text end
    return nil
end

local function parse_hud_timer_seconds()
    local hud = PlayerGui:FindFirstChild("JobHUD")
    if not hud then return nil end
    local strip = hud:FindFirstChild("Strip")
    if not strip then return nil end
    local stats = strip:FindFirstChild("Stats")
    if not stats then return nil end
    local obj = stats:FindFirstChild("Objective")
    if not obj or not obj:IsA("TextLabel") then return nil end
    local text = obj.Text
    local h, m, s = text:match("(%d+):(%d+):(%d+)")
    if h and m and s then
        local hn = tonumber(h)
        local mn = tonumber(m)
        local sn = tonumber(s)
        if hn and mn and sn then return hn * 3600 + mn * 60 + sn end
    end
    local m2, s2 = text:match("(%d+):(%d+)")
    if m2 and s2 then
        local mn2 = tonumber(m2)
        local sn2 = tonumber(s2)
        if mn2 and sn2 then return mn2 * 60 + sn2 end
    end
    local sec = text:match("(%d+)%s*s")
    if sec then
        local sn = tonumber(sec)
        if sn then return sn end
    end
    return nil
end

local PACE_FRACTION = 0.70
local function ghost_model_parts(model, store)
    for _, v in ipairs(model:GetDescendants()) do
        if v:IsA("BasePart") then
            store[v] = { cg = v.CollisionGroup, cc = v.CanCollide, ct = v.CanTouch }
            pcall(function() v.CollisionGroup = "TrailersGhost" end)
            pcall(function() v.CanCollide = false end)
            pcall(function() v.CanTouch = false end)
        end
    end
end

local function restore_parts(store)
    for v, s in pairs(store) do
        if v and v.Parent then
            pcall(function() v.CollisionGroup = s.cg end)
            pcall(function() v.CanCollide = s.cc end)
            pcall(function() v.CanTouch = s.ct end)
        end
    end
end

local function is_hay_job_active()
    local title = get_hud_title()
    if not title then return false end
    local t = title:lower()
    return t:find("hay") ~= nil or t:find("bale") ~= nil
end

local function get_hud_phase()
    if not is_hay_job_active() then return "wrong_job" end
    local text = get_hud_objective()
    if not text then return "unknown" end
    local lower = text:lower()
    if lower:find("next load in")                     then return "cooldown"      end
    if lower:find("deliver")                          then return "deliver"       end
    if lower:find("loading")                          then return "loading"       end
    if lower:find("stop inside")                      then return "loading"       end
    if lower:find("zone to load")                     then return "loading"       end
    if lower:find("trailer into")                     then return "deliver"       end
    if lower:find("marked zone")                      then return "deliver"       end
    if lower:find("drive to") and lower:find("load") then return "drive_to_farm" end
    if lower:find("drive to")                         then return "drive_to_farm" end
    warn("[HAY FARM DEBUG]: unknown phase text: " .. text)
    return "unknown"
end

local function get_has_trailer()
    local trailer = g.get_lp_trailer and g.get_lp_trailer()
    return trailer ~= nil and trailer:IsDescendantOf(game or Workspace)
end

local function find_job_beacon()
    for _, v in ipairs(Workspace:GetDescendants()) do
        if v:IsA("BasePart") and v.Name:lower():find("beacon") then
            return v
        end
    end
    return nil
end

local function get_farm_cf()
    local has_trailer = get_has_trailer()
    local beacon = find_job_beacon()
    if beacon then
        local bp = beacon.Position
        if has_trailer then
            local d_sandhills = (bp - g.hay_farm_coords.farm_sandhills).Magnitude
            local d_pungo     = (bp - g.hay_farm_coords.farm_pungo).Magnitude
            if d_pungo < d_sandhills then
                return CFrame.new(g.hay_farm_coords.farm_pungo)
            end
            return CFrame.new(g.hay_farm_coords.farm_sandhills_trailer)
        end
        return CFrame.new(bp)
    end
    if has_trailer then
        return CFrame.new(g.hay_farm_coords.farm_sandhills_trailer)
    end
    return CFrame.new(g.hay_farm_coords.farm_sandhills)
end

g.get_active_drop_cf = function()
    local text        = get_hud_objective()
    local has_trailer = get_has_trailer()

    if has_trailer then
        local beacon = find_job_beacon()
        if beacon then
            local car    = g.get_lp_vehicle and g.get_lp_vehicle()
            local trailer = g.get_lp_trailer and g.get_lp_trailer()
            if car and trailer then
                local car_anchor     = resolve_anchor_auto_farm(car, false)
                local trailer_anchor = resolve_anchor_auto_farm(trailer, true)
                if car_anchor and trailer_anchor then
                    local hitch_offset = car_anchor.CFrame:ToObjectSpace(trailer_anchor.CFrame)
                    local truck_target = CFrame.new(beacon.CFrame.Position) * CFrame.new(
                        -hitch_offset.Position.X,
                        0,
                        -hitch_offset.Position.Z
                    )
                    return truck_target
                end
            end
            return CFrame.new(beacon.Position)
        end
    end

    if not text then
        return g.hay_farm_coords.drop_zone
    end
    local lower = text:lower()
    if lower:find("hay fields") or lower:find("hay field") then
        return CFrame.new(g.hay_farm_coords.drop2)
    elseif lower:find("milling") then
        return CFrame.new(g.hay_farm_coords.drop1)
    end
    return g.hay_farm_coords.drop_zone
end

local function find_Purchase_Vehicle_RF()
    local cache = g.Purchase_Vehicle_RF_Found
    if cache and cache:IsA("RemoteFunction") then return cache end
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("RemoteFunction") and v.Name:lower():find("purchase") and v.Name:lower():find("vehicle") then
            g.Purchase_Vehicle_RF_Found = v
            return v
        end
    end
    return nil
end

wait(0.1)
if not g.Purchase_Vehicle_RF_Found then pcall(find_Purchase_Vehicle_RF) end

local function spawn_and_wait(spawn_rf, copy_id, getter, timeout)
    pcall(function() spawn_rf:InvokeServer(copy_id) end)
    local deadline = os.clock() + timeout
    while os.clock() < deadline do
        task.wait(0.5)
        local spawned = getter and getter()
        if spawned and spawned:IsDescendantOf(game or Workspace) then return spawned end
    end
    return nil
end

local function build_catalog_trailer_names()
    if g.catalog_trailer_names then return g.catalog_trailer_names end
    local catalog_rf = cloneref and cloneref(game:GetService("ReplicatedStorage")) or game:GetService("ReplicatedStorage")
    local rf = catalog_rf.Remotes.GetVehicleCatalog
    if not rf or not rf:IsA("RemoteFunction") then return {} end
    local ok, payload = pcall(function() return rf:InvokeServer() end)
    if not ok or not payload or type(payload.catalog) ~= "table" then return {} end
    local names = {}
    for _, entry in ipairs(payload.catalog) do
        if entry.isTrailer == true then
            names[tostring(entry.name):lower()] = true
        end
    end
    g.catalog_trailer_names = names
    return names
end
wait(0.1)
pcall(function() build_catalog_trailer_names() end)

local function is_trailer_by_catalog(name)
    local names = g.catalog_trailer_names or build_catalog_trailer_names()
    return names[tostring(name):lower()] == true
end

local function ensure_vehicle_available()
    local existing_vehicle = g.get_lp_vehicle and g.get_lp_vehicle() or g.Get_Current_Sitting_In_Vehicle and g.Get_Current_Sitting_In_Vehicle()
    local existing_trailer = g.get_lp_trailer and g.get_lp_trailer()
    local vehicle_ok = existing_vehicle ~= nil and existing_vehicle:IsDescendantOf(game or Workspace)
    local trailer_ok = existing_trailer ~= nil and existing_trailer:IsDescendantOf(game or Workspace)
    if vehicle_ok and trailer_ok then return true end

    local owned_rf = g.Get_Owned_Vehicles_RF_Found or (g.Get_Owned_Vehicles_RF and g.Get_Owned_Vehicles_RF())
    if not owned_rf or not owned_rf:IsA("RemoteFunction") then
        if g.notify then g.notify("Error", "Hay Farm: could not reach owned vehicles remote.", 3) end
        return false
    end
    local payload = owned_rf:InvokeServer()
    if not payload or type(payload.copies) ~= "table" then
        if g.notify then g.notify("Error", "Hay Farm: owned vehicles payload invalid.", 3) end
        return false
    end

    local truck_copy, trailer_copy = nil, nil
    for _, copy in ipairs(payload.copies) do
        local n = tostring(copy.name)
        if is_trailer_by_catalog(n) then
            if not trailer_copy then trailer_copy = copy end
        elseif not truck_copy then
            truck_copy = copy
        end
    end

    if not truck_copy then
        if g.notify then g.notify("Warning", "Hay Farm: no vehicles owned, purchasing budget vehicle...", 4) end
        local purchase_rf = g.Purchase_Vehicle_RF_Found or find_Purchase_Vehicle_RF()
        if not purchase_rf or not purchase_rf:IsA("RemoteFunction") then
            if g.notify then g.notify("Error", "Hay Farm: purchase remote not found.", 3) end
            return false
        end
        local ok = pcall(function() purchase_rf:InvokeServer(BUDGET_VEHICLE_NAME, nil, nil) end)
        if not ok then
            if g.notify then g.notify("Error", "Hay Farm: vehicle purchase failed.", 3) end
            return false
        end
        task.wait(1)
        payload = owned_rf:InvokeServer()
        if not payload or type(payload.copies) ~= "table" then return false end
        for _, copy in ipairs(payload.copies) do
            if not is_trailer_by_catalog(tostring(copy.name)) then truck_copy = copy; break end
        end
        if not truck_copy then return false end
        if g.notify then g.notify("Success", "Hay Farm: budget vehicle purchased.", 3) end
    end

    local spawn_rf = g.Spawn_Vehicle_Remote_Function_Found or (g.find_Spawn_Vehicle_Remote_Function and g.find_Spawn_Vehicle_Remote_Function())
    if not spawn_rf or not spawn_rf:IsA("RemoteFunction") then
        if g.notify then g.notify("Error", "Hay Farm: spawn remote not found.", 3) end
        return false
    end

    if not vehicle_ok then
        if truck_copy.spawned then
            task.wait(1)
            local refreshed = g.get_lp_vehicle and g.get_lp_vehicle()
            vehicle_ok = refreshed ~= nil and refreshed:IsDescendantOf(game or Workspace)
        end
        if not vehicle_ok then
            if g.notify then g.notify("Info", "Hay Farm: spawning " .. tostring(truck_copy.name) .. "...", 3) end
            local spawned = spawn_and_wait(spawn_rf, truck_copy.id, g.get_lp_vehicle, 8)
            if not spawned then
                if g.notify then g.notify("Error", "Hay Farm: vehicle did not spawn in time.", 4) end
                return false
            end
            vehicle_ok = true
            if g.notify then g.notify("Success", "Hay Farm: vehicle spawned.", 3) end
            task.wait(1)
        end
    end

    if trailer_copy and not trailer_ok then
        if trailer_copy.spawned then
            task.wait(1)
            local refreshed = g.get_lp_trailer and g.get_lp_trailer()
            trailer_ok = refreshed ~= nil and refreshed:IsDescendantOf(game or Workspace)
        end
        if not trailer_ok then
            if g.notify then g.notify("Info", "Hay Farm: spawning trailer " .. tostring(trailer_copy.name) .. "...", 3) end
            local spawned = spawn_and_wait(spawn_rf, trailer_copy.id, g.get_lp_trailer, 12)
            if spawned then
                trailer_ok = true
                if g.notify then g.notify("Success", "Hay Farm: trailer spawned.", 3) end
            else
                if g.notify then g.notify("Warning", "Hay Farm: trailer did not spawn in time, continuing without one.", 4) end
            end
        end
    end

    return vehicle_ok
end

local function try_clock_in()
    if is_hay_job_active() then return true end
    local human = g.Humanoid or (g.get_human and g.get_human(speaker))
    if not human or not human.Parent or not human:IsDescendantOf(game) then
        if g.notify then g.notify("Error", "Hay Farm: humanoid not found.", 3) end
        return false
    end
    if human.Sit then
        pcall(function() human:ChangeState(3) end)
        human.Sit = false
        task.wait(0.2)
    end
    if g.notify then g.notify("Info", "Hay Farm: clocking in to Hay Hauling...", 3) end
    local Event = ReplicatedStorage:FindFirstChild("JobMarketAction", true)
    if not Event or not Event.Parent or not Event:IsA("RemoteFunction") then
        if g.notify then g.notify("Error", "Hay Farm: JobMarketAction remote not found.", 3) end
        return false
    end
    local existing = g.get_lp_vehicle and g.get_lp_vehicle()
    if existing and existing:IsDescendantOf(game or Workspace) then
        if g.notify then g.notify("Info", "Hay Farm: different job's truck is out, returning it first...", 3) end
        g.despawn_current_vehicle()
        local gone_deadline = os.clock() + 8
        while os.clock() < gone_deadline do
            task.wait(0.3)
            local v = g.get_lp_vehicle and g.get_lp_vehicle()
            if not v or not v:IsDescendantOf(game or Workspace) then break end
        end
        if not ensure_vehicle_available() then
            if g.notify then g.notify("Error", "Hay Farm: could not spawn a Hay truck after returning the old one.", 4) end
            return false
        end
    end
    for attempt = 1, 3 do
        for i = 1, 10 do
            local root = g.HumanoidRootPart or g.get_root(speaker)
            if root then
                pcall(function() root.CFrame = CFrame.new(JOB_CENTER_POS) end)
                pcall(function() root.AssemblyLinearVelocity = Vector3.zero end)
                pcall(function() root.AssemblyAngularVelocity = Vector3.zero end)
            end
            task.wait(0.15)
        end
        local ok, res = pcall(function() return Event:InvokeServer("line", "HayHauling") end)
        if ok and res and res.success then return true end
        local deadline = os.clock() + 3
        while os.clock() < deadline do
            task.wait(0.3)
            if is_hay_job_active() then return true end
        end
        if is_hay_job_active() then return true end
        local reason = (ok and res and res.error) and tostring(res.error) or "no response"
        if g.notify then g.notify("Warning", "Hay Farm: clock-in attempt " .. attempt .. " failed (" .. reason .. "), retrying.", 4) end
    end
    return is_hay_job_active()
end

g.all_semi_trucks = {
    "1981 Kenrow K90A",
    "1985 Pembilt 395",
    "1988 Fraylin CT",
    "1999 Fraylin HL 132",
    "2005 Kenrow K90",
    "2014 Kenrow K66",
    "2015 Westro 4950",
}


g.get_has_semi = function()
    local owned_vehicles = g.get_lp_owned_vehicles and g.get_lp_owned_vehicles()
    if not owned_vehicles then return false end
    for _, vehicle_name in ipairs(owned_vehicles) do
        for _, semi_name in ipairs(g.all_semi_trucks) do
            if tostring(vehicle_name):lower():find(semi_name:lower(), 1, true) then
                return true
            end
        end
    end
    return false
end

local function Find_Level_Text_Label_Job_Board_GUI()
    local cache = g.TextLabel_Job_Board_Level
    if cache and cache.Parent and cache:IsA("TextLabel") then return cache end
    for _, v in ipairs(PlayerGui:GetDescendants()) do
        if v:IsA("TextLabel") and v.Name:lower():find("level") and v.Parent:IsA("Frame") and v.Parent.Name:lower():find("item2") then
            g.TextLabel_Job_Board_Level = v
            return v
        end
    end
    return nil
end
wait(0.1)
if not g.TextLabel_Job_Board_Level then pcall(function() Find_Level_Text_Label_Job_Board_GUI() end) end

local function get_level_label_text()
    local label = g.TextLabel_Job_Board_Level or Find_Level_Text_Label_Job_Board_GUI()
    if not label or not label:IsA("TextLabel") then return nil end
    local ok, result = pcall(function() return label.Text end)
    if ok and typeof(result) == "string" then return result end
    return nil
end

local function Find_Job_Board_Part_JobSites_Folder()
    local cache = g.Job_Board_Part_JobSites_Folder
    if cache and cache.Parent and cache:IsA("BasePart") then return cache end
    for _, v in ipairs(Workspace.JobSites:GetDescendants()) do
        if v:IsA("BasePart") and v.Name:lower():find("jobboard") then
            g.Job_Board_Part_JobSites_Folder = v
            return v
        end
    end
    return nil
end
wait(0.1)
if not g.Job_Board_Part_JobSites_Folder then pcall(function() Find_Job_Board_Part_JobSites_Folder() end) end

local function is_semi_tier_locked()
    local text = get_level_label_text()
    if not text then return true end
    local tier = text:lower():match("tier%s*(%d+)")
    if not tier then return true end
    return tonumber(tier) < 2
end

local function ensure_seated()
    local human = g.Humanoid or g.get_human(speaker)
    if not human or not human.Parent or not human:IsDescendantOf(game) then return false end
    if human.Sit and human.SeatPart then return true end
    local car = g.get_lp_vehicle and g.get_lp_vehicle()
    if not car or not car:IsDescendantOf(game or Workspace) then return false end
    local drive_seat = car:FindFirstChildOfClass("VehicleSeat") or car:FindFirstChildWhichIsA("VehicleSeat", true)
    if not drive_seat or not drive_seat:IsDescendantOf(game) then return false end
    drive_seat:Sit(human)
    local deadline = os.clock() + 3
    while os.clock() < deadline do
        if human.Sit and human.SeatPart then return true end
        task.wait(0.1)
    end
    return human.Sit and human.SeatPart ~= nil
end

local function wait_until_seated(timeout)
    local human = g.Humanoid or (g.get_human and g.get_human(speaker))
    if not human or not human.Parent or not human:IsDescendantOf(game) then return false end
    local car = g.get_lp_vehicle and g.get_lp_vehicle()
    local drive_seat = car and (car:FindFirstChildOfClass("VehicleSeat") or car:FindFirstChildWhichIsA("VehicleSeat", true))
    local deadline = os.clock() + (timeout or 5)
    while os.clock() < deadline do
        if human.Sit and human.SeatPart and drive_seat and human.SeatPart == drive_seat then return true end
        ensure_seated()
        task.wait(0.2)
    end
    return human.Sit and drive_seat ~= nil and human.SeatPart == drive_seat
end

local function disable_front_suspension_left(car)
    local left = car
        and car:FindFirstChild("Misc")
        and car.Misc:FindFirstChild("FrontSuspension")
        and car.Misc.FrontSuspension:FindFirstChild("Left")
    if left then
        pcall(function() left:Destroy() end)
    end
end

local function collect_cross_constraints(model, anchor_root)
    local constraints = {}
    for _, v in ipairs(model:GetDescendants()) do
        if v:IsA("SpringConstraint") or v:IsA("HingeConstraint") or v:IsA("BallSocketConstraint") or v:IsA("PrismaticConstraint") or v:IsA("AlignPosition") or v:IsA("AlignOrientation") then
            local ok0, a0 = pcall(function() return v.Attachment0 end)
            local ok1, a1 = pcall(function() return v.Attachment1 end)
            local p0 = ok0 and a0 and a0.Parent
            local p1 = ok1 and a1 and a1.Parent
            local ok_r0, r0 = pcall(function() return p0 and p0.AssemblyRootPart end)
            local ok_r1, r1 = pcall(function() return p1 and p1.AssemblyRootPart end)
            local r0_is_anchor = ok_r0 and r0 and r0 == anchor_root
            local r1_is_anchor = ok_r1 and r1 and r1 == anchor_root
            local crosses = (r0_is_anchor and not r1_is_anchor) or (not r0_is_anchor and r1_is_anchor)
            if crosses then
                local ok_en, enabled = pcall(function() return v.Enabled end)
                if ok_en then
                    table.insert(constraints, {constraint = v, was_enabled = enabled})
                end
            end
        end
    end
    return constraints
end

local function set_cross_constraints(entries, enabled)
    for _, entry in ipairs(entries) do
        local c = entry.constraint
        if c and c.Parent then
            pcall(function() c.Enabled = enabled end)
        end
    end
end

local function collect_sub_assemblies_with_offsets(model, anchor)
    local seen    = {}
    local entries = {}
    for _, v in ipairs(model:GetDescendants()) do
        if v:IsA("BasePart") then
            local ok, root = pcall(function() return v.AssemblyRootPart end)
            if ok and root and root ~= anchor and root:IsDescendantOf(model) then
                if not seen[root] then
                    seen[root] = true
                    local ok_cf, offset = pcall(function() return anchor.CFrame:ToObjectSpace(root.CFrame) end)
                    if ok_cf then table.insert(entries, {root = root, offset = offset}) end
                end
            end
        end
    end
    return entries
end

local function move_sub_assemblies(entries, anchor_cf)
    for _, entry in ipairs(entries) do
        local root = entry.root
        if root and root.Parent then
            pcall(function() root.CFrame = anchor_cf * entry.offset end)
            pcall(function() root.AssemblyLinearVelocity  = Vector3.zero end)
            pcall(function() root.AssemblyAngularVelocity = Vector3.zero end)
        end
    end
end

local function align_trailer_to_beacon(anchor, trailer_anchor, trailer_subs, beacon)
    if not beacon or not trailer_anchor or not trailer_anchor.Parent then return end
    local beacon_pos    = beacon.Position
    local deadline      = os.clock() + 3
    while os.clock() < deadline do
        if not g.hay_farm_running then break end
        local t_pos  = trailer_anchor.Position
        local dist   = (Vector3.new(t_pos.X, beacon_pos.Y, t_pos.Z) - Vector3.new(beacon_pos.X, beacon_pos.Y, beacon_pos.Z)).Magnitude
        local to_beacon = (Vector3.new(beacon_pos.X, t_pos.Y, beacon_pos.Z) - t_pos).Unit
        local t_look    = trailer_anchor.CFrame.LookVector
        local dot       = math.abs(t_look:Dot(to_beacon))
        if dist <= BEACON_IN_THRESH and dot >= ALIGN_DOT_THRESH then break end
        local ideal_cf = CFrame.new(
            Vector3.new(beacon_pos.X, t_pos.Y, beacon_pos.Z),
            Vector3.new(beacon_pos.X, t_pos.Y, beacon_pos.Z) + anchor.CFrame.LookVector
        )
        local next_cf = trailer_anchor.CFrame:Lerp(ideal_cf, 0.25)
        pcall(function() trailer_anchor.CFrame = next_cf end)
        pcall(function() trailer_anchor.AssemblyLinearVelocity  = Vector3.zero end)
        pcall(function() trailer_anchor.AssemblyAngularVelocity = Vector3.zero end)
        if trailer_subs then move_sub_assemblies(trailer_subs, next_cf) end
        task.wait(ALIGN_INTERVAL)
    end
end

g.tween_vehicle_to = function(target_cf)
    local car = (g.get_vehicle and g.get_vehicle()) or (g.Get_Current_Sitting_In_Vehicle and g.Get_Current_Sitting_In_Vehicle())
    if not car or not car:IsDescendantOf(game or Workspace) then
        if g.notify then g.notify("Error", "Hay Farm: no vehicle found.", 3) end
        return false
    end

    local anchor = resolve_anchor_auto_farm(car, false)
    if not anchor or not anchor:IsDescendantOf(game or Workspace) then
        if g.notify then g.notify("Error", "Hay Farm: could not resolve vehicle anchor.", 3) end
        return false
    end

    disable_front_suspension_left(car)
    if g._vehicle_tp_tween then
        pcall(function() g._vehicle_tp_tween:Cancel() end)
        g._vehicle_tp_tween = nil
    end

    local trailer           = g.get_lp_trailer and g.get_lp_trailer()
    local trailer_anchor    = nil
    local trailer_offset_cf = nil
    local trailer_subs      = nil
    local trailer_crosses   = nil
    if trailer and trailer:IsDescendantOf(game or Workspace) then
        trailer_anchor = resolve_anchor_auto_farm(trailer, true)
        if trailer_anchor then
            trailer_offset_cf = anchor.CFrame:ToObjectSpace(trailer_anchor.CFrame)
            trailer_subs      = collect_sub_assemblies_with_offsets(trailer, trailer_anchor)
            local ok_tr, trailer_root = pcall(function() return trailer_anchor.AssemblyRootPart end)
            local t_root = (ok_tr and trailer_root) or trailer_anchor
            trailer_crosses = collect_cross_constraints(trailer, t_root)
        end
    end

    local car_subs    = collect_sub_assemblies_with_offsets(car, anchor)
    local car_crosses = collect_cross_constraints(car, anchor)
    set_cross_constraints(car_crosses, false)
    if trailer_crosses then set_cross_constraints(trailer_crosses, false) end

    local collision_store = {}
    for _, v in ipairs(car:GetDescendants()) do
        if v:IsA("BasePart") then
            collision_store[v] = { cg = v.CollisionGroup, cc = v.CanCollide }
            pcall(function() v.CollisionGroup = "TrailersGhost"; v.CanCollide = false end)
        end
    end
    if trailer and trailer:IsDescendantOf(game or Workspace) then
        for _, v in ipairs(trailer:GetDescendants()) do
            if v:IsA("BasePart") then
                collision_store[v] = { cg = v.CollisionGroup, cc = v.CanCollide }
                pcall(function() v.CollisionGroup = "TrailersGhost"; v.CanCollide = false end)
            end
        end
    end

    local floor_drop = 0
    for v, s in pairs(collision_store) do
        if s.cc then
            local dist = anchor.Position.Y - (v.Position.Y - v.Size.Y * 0.5)
            if dist > floor_drop then floor_drop = dist end
        end
    end
    target_cf = CFrame.new(target_cf.Position + Vector3.new(0, floor_drop, 0)) * (target_cf - target_cf.Position)

    local function restore()
        move_sub_assemblies(car_subs, anchor.CFrame)
        if trailer_anchor and trailer_subs then move_sub_assemblies(trailer_subs, trailer_anchor.CFrame) end
        task.wait(0.05)
        set_cross_constraints(car_crosses, true)
        if trailer_crosses then set_cross_constraints(trailer_crosses, true) end
        task.wait(0.1)
        for v, s in pairs(collision_store) do
            pcall(function() v.CollisionGroup = s.cg; v.CanCollide = s.cc end)
        end
    end

    local start_pos     = anchor.Position
    local end_pos       = target_cf.Position
    local distance      = (end_pos - start_pos).Magnitude
    local GROUND_SPEED  = g.hay_farm_ground_speed or 90
    local duration      = math.max(g.vehicle_tp_duration or 2, distance / GROUND_SPEED)
    local steps         = math.max(20, math.floor(duration * 60))
    local interval      = duration / steps
    for i = 1, steps do
        if not g.hay_farm_running then restore(); return false end
        local alpha = i / steps
        local te    = alpha * alpha * (3 - 2 * alpha)
        local pos   = start_pos:Lerp(end_pos, te)

        local next_cf = CFrame.new(pos)
        pcall(function() anchor.CFrame = next_cf end)
        pcall(function() anchor.AssemblyLinearVelocity  = Vector3.zero end)
        pcall(function() anchor.AssemblyAngularVelocity = Vector3.zero end)
        move_sub_assemblies(car_subs, next_cf)
        if trailer_anchor and trailer_offset_cf and trailer_anchor.Parent then
            local trailer_next_cf = next_cf * trailer_offset_cf
            pcall(function() trailer_anchor.CFrame = trailer_next_cf end)
            pcall(function() trailer_anchor.AssemblyLinearVelocity  = Vector3.zero end)
            pcall(function() trailer_anchor.AssemblyAngularVelocity = Vector3.zero end)
            if trailer_subs then move_sub_assemblies(trailer_subs, trailer_next_cf) end
        end
        task.wait(interval)
    end

    pcall(function() anchor.CFrame = target_cf end)
    pcall(function() anchor.AssemblyLinearVelocity  = Vector3.zero end)
    pcall(function() anchor.AssemblyAngularVelocity = Vector3.zero end)
    move_sub_assemblies(car_subs, target_cf)
    if trailer_anchor and trailer_offset_cf and trailer_anchor:IsDescendantOf(game or Workspace) then
        local trailer_final_cf = target_cf * trailer_offset_cf
        pcall(function() trailer_anchor.CFrame = trailer_final_cf end)
        if trailer_subs then move_sub_assemblies(trailer_subs, trailer_final_cf) end
    end

    restore()

    if trailer_anchor and trailer_anchor:IsDescendantOf(game or Workspace) and trailer_subs then
        local beacon = find_job_beacon()
        if beacon then
            align_trailer_to_beacon(anchor, trailer_anchor, trailer_subs, beacon)
        end
    end

    return true
end

local function wait_for_phase_any(phases, timeout)
    local start = os.clock()
    while (os.clock() - start) < timeout do
        if not g.hay_farm_running then return nil end
        local phase = get_hud_phase()
        for _, p in ipairs(phases) do
            if phase == p then return phase end
        end
        task.wait(PHASE_POLL_RATE)
    end
    return nil
end

local function bind_vehicle_destroy_watch(car)
    lib.disconnect("hay_farm_vehicle_destroy_watch")
    if not car or not car:IsDescendantOf(game) then return end
    lib.connect("hay_farm_vehicle_destroy_watch", car.AncestryChanged:Connect(function()
        if not car:IsDescendantOf(game) then
            if g.notify then g.notify("Error", "Hay Farm: vehicle was destroyed, stopping farm.", 3) end
            g.stop_hay_farm()
        end
    end))
end

local function hay_farm_loop()
    if g.notify then g.notify("Success", "Hay Farm: loop started.", 3) end
    local loop_count = 0
    local seat_fail_count = 0
    while g.hay_farm_running == true do
        loop_count = loop_count + 1
        if g.notify then g.notify("Info", "Hay Farm: cycle " .. loop_count .. " starting.", 2) end
        if not is_hay_job_active() then
            local clocked = try_clock_in()
            if not clocked then
                if g.notify then g.notify("Error", "Hay Farm: clock-in failed, stopping.", 5) end
                g.stop_hay_farm()
                break
            end
            task.wait(1)
            continue
        end

        local phase = get_hud_phase()
        if phase == "wrong_job" then
            if g.notify then g.notify("Warning", "Hay Farm: wrong job active on HUD, waiting for hay job...", 3) end
            task.wait(2)
            continue
        end

        local car = g.get_lp_vehicle and g.get_lp_vehicle()
        if not car or not car:IsDescendantOf(game or Workspace) then
            if g.notify then g.notify("Error", "Hay Farm: vehicle not found, stopping.", 4) end
            g.stop_hay_farm()
            break
        end

        bind_vehicle_destroy_watch(car)
        local human = g.Humanoid or (g.get_human and g.get_human(speaker))
        if not human or not human.Parent or not human:IsDescendantOf(game) then
            if g.notify then g.notify("Error", "Hay Farm: humanoid not found, waiting...", 3) end
            task.wait(2)
            continue
        end

        if phase == "cooldown" then
            if g.notify then g.notify("Info", "Hay Farm: cooldown, waiting for next load...", 2) end
            local cooldown_done = wait_for_phase_any({"drive_to_farm", "loading"}, 60)
            if not cooldown_done then
                if g.notify then g.notify("Warning", "Hay Farm: cooldown wait exceeded, re-checking.", 3) end
            end
            continue
        end

        if not human.Sit or not human.SeatPart then
            local seated = ensure_seated()
            if not seated then
                seat_fail_count = seat_fail_count + 1
                if seat_fail_count >= 3 then
                    if g.notify then g.notify("Warning", "Hay Farm: can't reach vehicle, bringing it to you.", 3) end
                    local root = g.HumanoidRootPart or g.get_root(speaker)
                    if root then
                        local anchor = resolve_anchor_auto_farm(car, false)
                        local trailer = g.get_lp_trailer and g.get_lp_trailer()
                        local trailer_anchor = (trailer and trailer:IsDescendantOf(game or Workspace)) and resolve_anchor_auto_farm(trailer, true) or nil
                        local hitch_offset = (anchor and trailer_anchor) and anchor.CFrame:ToObjectSpace(trailer_anchor.CFrame) or nil
                        local drop_cf = CFrame.new(root.Position + (root.CFrame.LookVector * 15) + Vector3.new(0, 2, 0))
                        if anchor then
                            pcall(function() anchor.CFrame = drop_cf end)
                            pcall(function() anchor.AssemblyLinearVelocity = Vector3.zero end)
                            pcall(function() anchor.AssemblyAngularVelocity = Vector3.zero end)
                            if trailer_anchor and hitch_offset then
                                pcall(function() trailer_anchor.CFrame = drop_cf * hitch_offset end)
                                pcall(function() trailer_anchor.AssemblyLinearVelocity = Vector3.zero end)
                                pcall(function() trailer_anchor.AssemblyAngularVelocity = Vector3.zero end)
                            end
                        end
                        task.wait(0.5)
                    end
                    seat_fail_count = 0
                end
                if g.notify then g.notify("Warning", "Hay Farm: could not seat in vehicle, retrying...", 3) end
                task.wait(2)
                continue
            end
            seat_fail_count = 0
            task.wait(0.3)
        end

        if phase == "drive_to_farm" or phase == "unknown" then
            g.hay_farm_state = "going_to_farm"
            if g.notify then g.notify("Info", "Hay Farm: heading to farm.", 2) end
            if not wait_until_seated(5) then task.wait(1); continue end
            local ok = g.tween_vehicle_to(get_farm_cf())
            if not ok then
                if g.notify then g.notify("Error", "Hay Farm: tween failed, retrying.", 3) end
                task.wait(2)
                continue
            end
            local arrived_phase = wait_for_phase_any({"loading", "deliver", "cooldown"}, LOAD_TIMEOUT)
            if not arrived_phase then
                if g.notify then g.notify("Warning", "Hay Farm: phase timeout at farm, re-centering.", 3) end
                task.wait(1)
                continue
            end
            phase = arrived_phase
        end

        if phase == "cooldown" then
            if g.notify then g.notify("Info", "Hay Farm: cooldown after arrival, waiting...", 2) end
            local cooldown_done = wait_for_phase_any({"drive_to_farm", "loading"}, 60)
            if not cooldown_done then
                if g.notify then g.notify("Warning", "Hay Farm: cooldown wait exceeded, re-checking.", 3) end
            end
            continue
        end

        if phase == "loading" then
            g.hay_farm_state = "loading"
            if g.notify then g.notify("Info", "Hay Farm: loading bale...", 2) end
            local loaded     = false
            local load_start = os.clock()
            while not loaded and g.hay_farm_running do
                local current_phase = get_hud_phase()
                if current_phase == "deliver"  then loaded = true; break end
                if current_phase == "cooldown" then break end
                if (os.clock() - load_start) >= LOAD_TIMEOUT then
                    if g.notify then g.notify("Warning", "Hay Farm: load timeout, repositioning.", 3) end
                    if not wait_until_seated(5) then task.wait(1); break end
                    g.tween_vehicle_to(get_farm_cf())
                    load_start = os.clock()
                end
                task.wait(PHASE_POLL_RATE)
            end
            if not loaded then task.wait(2); continue end
            phase = "deliver"
        end

        if phase == "deliver" then
            g.hay_farm_state = "delivering"
            if g.notify then g.notify("Info", "Hay Farm: delivering bale.", 2) end
            if not wait_until_seated(5) then wait(1); continue end
            local drop_cf = g.get_active_drop_cf()
            local ok = g.tween_vehicle_to(drop_cf)
            if not ok then
                if g.notify then g.notify("Error", "Hay Farm: delivery tween failed.", 3) end
                task.wait(2)
                continue
            end
            g.hay_farm_state = "unloading"
            if g.notify then g.notify("Info", "Hay Farm: waiting for unload...", 2) end
            local next_phase = wait_for_phase_any({"drive_to_farm", "loading", "cooldown"}, DELIVER_TIMEOUT)
            if not next_phase then
                if g.notify then g.notify("Warning", "Hay Farm: delivery timeout, nudging.", 3) end
                if not wait_until_seated(5) then task.wait(1); continue end
                g.tween_vehicle_to(g.get_active_drop_cf())
                task.wait(2)
                continue
            end
            local secs = parse_hud_timer_seconds()
            if secs and secs > 0 then
                if g.notify then g.notify("Info", "Hay Farm: pacing " .. math.floor(secs / 2) .. "s.", 2) end
                task.wait(secs / 2)
            end
            task.wait(0.5)
        end
        task.wait(0.5)
    end

    lib.disconnect("hay_farm_vehicle_destroy_watch")
    g.hay_farm_state = "idle"
    if g.notify then g.notify("Success", "Hay Farm: loop stopped.", 3) end
end

g.start_hay_farm = function()
    if g.hay_farm_running then
        if g.notify then g.notify("Warning", "Hay Farm: already running.", 3) end
        return
    end
    if not ensure_vehicle_available() then
        if g.notify then g.notify("Error", "Hay Farm: could not ensure a vehicle, aborting.", 5) end
        return
    end
    if not is_hay_job_active() then
        if g.notify then g.notify("Info", "Hay Farm: vehicle ready, clocking in...", 2) end
        local clocked = try_clock_in()
        if not clocked then
            if g.notify then g.notify("Error", "Hay Farm: could not clock in, timed out, aborting.", 5) end
            return
        end
    end
    if not is_hay_job_active() then
        if g.notify then g.notify("Error", "Hay Farm: Hay Hauling is not the active job. Make sure Hay Hauling is active.", 5) end
        return
    end
    g.hay_farm_running = true
    g.hay_farm_grace = true
    task.delay(3, function() g.hay_farm_grace = false end)
    local hay_title_mismatch_since = nil
    lib.connect("hay_farm_hud_title_watch", RunService.Heartbeat:Connect(function()
        if not g.hay_farm_running then return end
        if g.hay_farm_grace then return end
        if not is_hay_job_active() then
            if not hay_title_mismatch_since then
                hay_title_mismatch_since = os.clock()
                return
            end
            if os.clock() - hay_title_mismatch_since < 1.5 then return end
            if g.notify then g.notify("Warning", "Hay Farm: job changed or clocked out, stopping farm.", 4) end
            g.stop_hay_farm()
            if g.Auto_Farm_Hay_Hauling_Toggle_UI then g.Auto_Farm_Hay_Hauling_Toggle_UI:Set(false, false) end
        else
            hay_title_mismatch_since = nil
        end
    end))
    lib.spawn("hay_farm_loop_spawned", "spawn", function() hay_farm_loop() end)
end

g.stop_hay_farm = function()
    if not g.hay_farm_running then
        if g.notify then g.notify("Warning", "Hay Farm: not running.", 3) end
        return
    end
    g.hay_farm_running = false
    lib.disconnect("hay_farm_loop_spawned")
    lib.disconnect("hay_farm_vehicle_destroy_watch")
    lib.disconnect("hay_farm_hud_title_watch")
    lib.disconnect("hay_farm_clockout_watch")
    if g._vehicle_tp_tween then
        pcall(function() g._vehicle_tp_tween:Cancel() end)
        g._vehicle_tp_tween = nil
    end
    local Event = ReplicatedStorage:FindFirstChild("JobMarketAction", true)
    if Event and Event.Parent and Event:IsA("RemoteFunction") then pcall(function() Event:InvokeServer("stop", "HayHaul") end) end
    g.hay_farm_state = "idle"
    g.despawn_current_vehicle()
    g.Clock_Off()
    if g.notify then g.notify("Success", "Hay Farm: stopped.", 3) end
end

g.toggle_hay_farm = function()
    if g.hay_farm_running then g.stop_hay_farm() else g.start_hay_farm() end
end

g.log_farm_trailer_touch_cache = g.log_farm_trailer_touch_cache or {}
local function start_trailer_collision_watcher()
    local trailer = g.get_lp_trailer and g.get_lp_trailer()
    local car     = g.get_lp_vehicle and g.get_lp_vehicle()
    lib.disconnect("log_farm_trailer_touch_watcher")
    g.log_farm_trailer_touch_cache = {}
    local function watch_part(part)
        if not part:IsA("BasePart") then return end
        lib.connect("log_farm_trailer_touch_" .. part:GetDebugId(), part.Touched:Connect(function(hit)
            if not g.log_farm_running then return end
            if not hit or not hit.Parent then return end
            if trailer and hit:IsDescendantOf(trailer) then return end
            if car and hit:IsDescendantOf(car) then return end
            if g.log_farm_trailer_touch_cache[hit] then return end
            g.log_farm_trailer_touch_cache[hit] = {
                can_collide = hit.CanCollide,
                can_touch   = hit.CanTouch,
            }
            pcall(function() hit.CanCollide = false end)
            pcall(function() hit.CanTouch   = false end)
        end))
    end

    if trailer and trailer:IsDescendantOf(game or Workspace) then
        for _, part in ipairs(trailer:GetDescendants()) do
            watch_part(part)
        end
    end

    if car and car:IsDescendantOf(game or Workspace) then
        for _, part in ipairs(car:GetDescendants()) do
            watch_part(part)
        end
    end
end

local function stop_trailer_collision_watcher()
    local trailer = g.get_lp_trailer and g.get_lp_trailer()
    local car     = g.get_lp_vehicle and g.get_lp_vehicle()
    if trailer then
        for _, part in ipairs(trailer:GetDescendants()) do
            if part:IsA("BasePart") then
                lib.disconnect("log_farm_trailer_touch_" .. part:GetDebugId())
            end
        end
    end
    if car then
        for _, part in ipairs(car:GetDescendants()) do
            if part:IsA("BasePart") then
                lib.disconnect("log_farm_trailer_touch_" .. part:GetDebugId())
            end
        end
    end
    lib.disconnect("log_farm_trailer_touch_watcher")
    for hit, state in pairs(g.log_farm_trailer_touch_cache) do
        if hit and hit.Parent then
            pcall(function() hit.CanCollide = state.can_collide end)
            pcall(function() hit.CanTouch   = state.can_touch   end)
        end
    end
    g.log_farm_trailer_touch_cache = {}
end

g.ensure_vehicle_available_log_clock_in = function()
    local existing = g.get_lp_vehicle and g.get_lp_vehicle()
    if existing and existing:IsDescendantOf(game or Workspace) then return true end
    local owned_rf = g.Get_Owned_Vehicles_RF_Found or (g.Get_Owned_Vehicles_RF and g.Get_Owned_Vehicles_RF())
    if not owned_rf or not owned_rf:IsA("RemoteFunction") then
        if g.notify then g.notify("Error", "Log Farm: could not reach owned vehicles remote.", 3) end
        return false
    end
    local payload = owned_rf:InvokeServer()
    if not payload or type(payload.copies) ~= "table" then
        if g.notify then g.notify("Error", "Log Farm: owned vehicles payload invalid.", 3) end
        return false
    end
    local function is_trailer(name) return is_trailer_by_catalog(name) end
    local function is_semi(name)
        for _, semi_name in ipairs(g.all_semi_trucks) do
            if name:lower():find(semi_name:lower(), 1, true) then return true end
        end
        return false
    end
    local tier_locked = is_semi_tier_locked()
    local semi_copy   = nil
    local fallback    = nil
    for _, c in ipairs(payload.copies) do
        local n = tostring(c.name)
        if not is_trailer(n) then
            if is_semi(n) then
                if not semi_copy then semi_copy = c end
            else
                if not fallback then fallback = c end
            end
        end
    end
    local copy = (not tier_locked and semi_copy) or fallback
    if not copy then
        if g.notify then g.notify("Error", "Log Farm: no suitable vehicle found in payload.", 3) end
        return false
    end
    local spawn_rf = g.Spawn_Vehicle_Remote_Function_Found or (g.find_Spawn_Vehicle_Remote_Function and g.find_Spawn_Vehicle_Remote_Function())
    if not spawn_rf or not spawn_rf:IsA("RemoteFunction") then
        if g.notify then g.notify("Error", "Log Farm: spawn remote not found.", 3) end
        return false
    end
    if g.notify then g.notify("Info", "Log Farm: spawning " .. copy.name .. "...", 3) end
    pcall(function() spawn_rf:InvokeServer(copy.id) end)
    local car_deadline = os.clock() + 10
    repeat task.wait(0.3) until (g.get_lp_vehicle and g.get_lp_vehicle() and g.get_lp_vehicle():IsDescendantOf(game or Workspace)) or os.clock() > car_deadline
    local spawned = g.get_lp_vehicle and g.get_lp_vehicle()
    if spawned and spawned:IsDescendantOf(game or Workspace) then
        if g.notify then g.notify("Success", "Log Farm: " .. copy.name .. " spawned.", 3) end
        return true
    end
    if g.notify then g.notify("Error", "Log Farm: vehicle did not spawn in time.", 4) end
    return false
end

local SEMI_TRAILER_FALLBACK = { ["log trailer"] = true, ["log trailer tri-axle"] = true }
local function build_semi_trailer_names()
    if g.semi_trailer_names then return g.semi_trailer_names end
    local rf = ReplicatedStorage:FindFirstChild("GetVehicleCatalog", true)
    if not rf or not rf:IsA("RemoteFunction") then
        g.semi_trailer_names = SEMI_TRAILER_FALLBACK
        return SEMI_TRAILER_FALLBACK
    end
    local ok, payload = pcall(function() return rf:InvokeServer() end)
    if not ok or not payload then
        g.semi_trailer_names = SEMI_TRAILER_FALLBACK
        return SEMI_TRAILER_FALLBACK
    end
    local names = {}
    local function sweep(tbl)
        for _, entry in pairs(tbl) do
            if type(entry) == "table" then
                local is_trailer = entry.isTrailer == true
                local label = tostring(entry.label or entry.name or ""):lower()
                if is_trailer and label:find("log trailer") then
                    names[label] = true
                end
                for _, v in pairs(entry) do if type(v) == "table" then sweep({ v }) end end
            end
        end
    end
    sweep(payload)
    if next(names) == nil then
        g.semi_trailer_names = SEMI_TRAILER_FALLBACK
        return SEMI_TRAILER_FALLBACK
    end
    g.semi_trailer_names = names
    return names
end

local function is_semi_compatible_trailer(name)
    local names = g.semi_trailer_names or build_semi_trailer_names()
    return names[tostring(name):lower()] == true
end

g.log_farm_use_semi = g.log_farm_use_semi or false
local function ensure_vehicle_available_log_farm()
    local owned_rf = g.Get_Owned_Vehicles_RF_Found or (g.Get_Owned_Vehicles_RF and g.Get_Owned_Vehicles_RF())
    if not owned_rf or not owned_rf:IsA("RemoteFunction") then
        if g.notify then g.notify("Error", "Log Farm: could not reach owned vehicles remote.", 3) end
        return false
    end

    local payload = owned_rf:InvokeServer()
    if not payload or type(payload.copies) ~= "table" then
        if g.notify then g.notify("Error", "Log Farm: owned vehicles payload invalid.", 3) end
        return false
    end

    local function is_valid_log_trailer(name)
        local n = name:lower()
        return n:find("lotra") ~= nil or n:find("gooseneck") ~= nil
    end

    local function is_semi(name)
        for _, semi_name in ipairs(g.all_semi_trucks) do if tostring(name):lower():find(semi_name:lower(), 1, true) then return true end end
        return false
    end

    local truck_copy   = nil
    local trailer_copy = nil
    for _, copy in ipairs(payload.copies) do
        local n = tostring(copy.name)
        if is_trailer_by_catalog(n) then
            if g.log_farm_use_semi then
                if is_semi_compatible_trailer(n) and not trailer_copy then trailer_copy = copy end
            else
                if is_valid_log_trailer(n) and not trailer_copy then trailer_copy = copy end
            end
        elseif g.log_farm_use_semi then
            if is_semi(n) and not truck_copy then truck_copy = copy end
        else
            if not is_semi(n) and not truck_copy then truck_copy = copy end
        end
    end

    if not truck_copy then
        if g.log_farm_use_semi then
            if g.notify then g.notify("Error", "Log Farm: no semi truck found in owned vehicles.", 4) end
        else
            if g.notify then g.notify("Error", "Log Farm: no regular truck found in owned vehicles.", 4) end
        end
        return false
    end

    if not trailer_copy then
        if g.log_farm_use_semi then
            if g.notify then g.notify("Error", "Log Farm: no Log Trailer found in owned vehicles.", 4) end
        else
            if g.notify then g.notify("Error", "Log Farm: no Lotra or Gooseneck found in owned vehicles.", 4) end
        end
        return false
    end

    local spawn_rf = g.Spawn_Vehicle_Remote_Function_Found or (g.find_Spawn_Vehicle_Remote_Function and g.find_Spawn_Vehicle_Remote_Function())
    if not spawn_rf or not spawn_rf:IsA("RemoteFunction") then
        if g.notify then g.notify("Error", "Log Farm: spawn remote not found.", 3) end
        return false
    end

    local existing_vehicle = g.get_lp_vehicle and g.get_lp_vehicle()
    local existing_trailer = g.get_lp_trailer and g.get_lp_trailer()
    local vehicle_ok = existing_vehicle ~= nil and existing_vehicle:IsDescendantOf(game or Workspace)
    local trailer_ok = existing_trailer ~= nil and existing_trailer:IsDescendantOf(game or Workspace)
    if not vehicle_ok or not trailer_ok then
        pcall(function() g.HumanoidRootPart.CFrame = CFrame.new(733, 5, 648) end)
        task.wait(0.5)
    end

    if not vehicle_ok then
        if g.notify then g.notify("Info", "Log Farm: spawning " .. truck_copy.name .. "...", 3) end
        pcall(function() spawn_rf:InvokeServer(truck_copy.id) end)
        local car_deadline = os.clock() + 12
        while os.clock() < car_deadline do
            task.wait(0.3)
            local v = g.get_lp_vehicle and g.get_lp_vehicle()
            if v and v:IsDescendantOf(game or Workspace) then
                vehicle_ok = true
                break
            end
        end
        if not vehicle_ok then
            if g.notify then g.notify("Error", "Log Farm: vehicle did not spawn in time.", 4) end
            return false
        end
        if g.notify then g.notify("Success", "Log Farm: " .. truck_copy.name .. " spawned.", 3) end
        task.wait(1.5)
    end

    if not trailer_ok then
        for attempt = 1, 3 do
            if attempt > 1 then
                local blocker = g.get_lp_vehicle and g.get_lp_vehicle()
                local blocker_anchor = blocker and resolve_anchor_auto_farm(blocker, false)
                if blocker_anchor then
                    pcall(function() blocker_anchor.CFrame = blocker_anchor.CFrame + Vector3.new(30 * attempt, 0, 30 * attempt) end)
                    pcall(function() blocker_anchor.AssemblyLinearVelocity = Vector3.zero end)
                end
                task.wait(0.5)
            end
            if g.notify then g.notify("Info", "Log Farm: spawning trailer " .. trailer_copy.name .. "...", 3) end
            local ok, res = pcall(function() return spawn_rf:InvokeServer(trailer_copy.id) end)
            if ok and type(res) == "table" and res.success == false and res.error then
                if g.notify then g.notify("Warning", "Log Farm: " .. tostring(res.error) .. ", clearing spawn area and retrying.", 3) end
            end
            local trailer_deadline = os.clock() + 8
            while os.clock() < trailer_deadline do
                task.wait(0.3)
                local t = g.get_lp_trailer and g.get_lp_trailer()
                if t and t:IsDescendantOf(game or Workspace) then
                    trailer_ok = true
                    break
                end
            end
            if trailer_ok then break end
        end
        if not trailer_ok then
            if g.notify then g.notify("Error", "Log Farm: trailer did not spawn after 3 attempts.", 4) end
            return false
        end
        if g.notify then g.notify("Success", "Log Farm: trailer spawned.", 3) end
        task.wait(1)
    end

    return true
end

local function is_log_job_active()
    local hud = get_job_hud()
    if not hud then return false end
    local title_label = hud:FindFirstChild("Title", true)
    if not title_label then return false end
    local text = tostring(title_label.Text):lower()
    return text:find("lumber") ~= nil or text:find("log") ~= nil or text:find("timber") ~= nil
end

local function try_clock_in_logs()
    if is_log_job_active() then return true end
    local human = g.Humanoid or (g.get_human and g.get_human(speaker))
    if not human or not human.Parent or not human:IsDescendantOf(game) then
        if g.notify then g.notify("Error", "Log Farm: humanoid not found.", 3) end
        return false
    end
    if human.Sit then
        pcall(function() human:ChangeState(3) end)
        human.Sit = false
        task.wait(0.2)
    end
    if g.notify then g.notify("Info", "Log Farm: clocking in to Log Hauling...", 3) end
    local Event = ReplicatedStorage:FindFirstChild("JobMarketAction", true)
    if not Event or not Event.Parent or not Event:IsA("RemoteFunction") then
        if g.notify then g.notify("Error", "Log Farm: JobMarketAction remote not found.", 3) end
        return false
    end
    local existing = g.get_lp_vehicle and g.get_lp_vehicle()
    if existing and existing:IsDescendantOf(game or Workspace) then
        if g.notify then g.notify("Info", "Log Farm: different job's truck is out, returning it first...", 3) end
        g.despawn_current_vehicle()
        local gone_deadline = os.clock() + 8
        while os.clock() < gone_deadline do
            task.wait(0.3)
            local v = g.get_lp_vehicle and g.get_lp_vehicle()
            if not v or not v:IsDescendantOf(game or Workspace) then break end
        end
        if not ensure_vehicle_available_log_farm() then
            if g.notify then g.notify("Error", "Log Farm: could not spawn a truck after returning the old one.", 4) end
            return false
        end
    end
    for attempt = 1, 3 do
        for i = 1, 10 do
            local root = g.HumanoidRootPart or g.get_root(speaker)
            if root then
                pcall(function() root.CFrame = CFrame.new(JOB_CENTER_POS) end)
                pcall(function() root.AssemblyLinearVelocity = Vector3.zero end)
                pcall(function() root.AssemblyAngularVelocity = Vector3.zero end)
            end
            task.wait(0.15)
        end
        local ok, res = pcall(function() return Event:InvokeServer("line", "LumberHauling") end)
        if ok and res and res.success then return true end
        local deadline = os.clock() + 3
        while os.clock() < deadline do
            task.wait(0.3)
            if is_log_job_active() then return true end
        end
        if is_log_job_active() then return true end
        local reason = (ok and res and res.error) and tostring(res.error) or "no response"
        if g.notify then g.notify("Warning", "Log Farm: clock-in attempt " .. attempt .. " failed (" .. reason .. "), retrying.", 4) end
    end
    return is_log_job_active()
end

local NEARBY_GHOST_RADIUS = 100
local function ghost_nearby_models(anchor_pos, own_car, own_trailer)
    local store = {}
    for _, model in ipairs(Workspace:GetChildren()) do
        if model:IsA("Model") and model ~= own_car and model ~= own_trailer then
            local root = model.PrimaryPart
            if not root then
                for _, p in ipairs(model:GetDescendants()) do if p:IsA("BasePart") then root = p; break end end
            end
            if root and (root.Position - anchor_pos).Magnitude <= NEARBY_GHOST_RADIUS then
                local parts = {}
                for _, p in ipairs(model:GetDescendants()) do
                    if p:IsA("BasePart") and (p.CanCollide or p.CanTouch) then
                        parts[p] = { can_collide = p.CanCollide, can_touch = p.CanTouch }
                        pcall(function() p.CanCollide = false end)
                        pcall(function() p.CanTouch = false end)
                    end
                end
                if next(parts) then store[model] = parts end
            end
        end
    end
    return store
end

local function ghost_nearby(anchor_pos, own_car, own_trailer, radius)
    local store = {}
    for _, model in ipairs(Workspace:GetChildren()) do
        if model:IsA("Model") and model ~= own_car and model ~= own_trailer then
            local root = model.PrimaryPart
            if not root then
                for _, p in ipairs(model:GetDescendants()) do
                    if p:IsA("BasePart") then root = p; break end
                end
            end
            if root and (root.Position - anchor_pos).Magnitude <= (radius or 120) then
                for _, p in ipairs(model:GetDescendants()) do
                    if p:IsA("BasePart") and (p.CanCollide or p.CanTouch) then
                        store[p] = { cg = p.CollisionGroup, cc = p.CanCollide, ct = p.CanTouch }
                        pcall(function() p.CollisionGroup = "TrailersGhost" end)
                        pcall(function() p.CanCollide = false end)
                        pcall(function() p.CanTouch = false end)
                    end
                end
            end
        end
    end
    return store
end

local function restore_nearby_models(store)
    for _, parts in pairs(store) do
        for p, state in pairs(parts) do
            pcall(function() p.CanCollide = state.can_collide end)
            pcall(function() p.CanTouch   = state.can_touch   end)
        end
    end
end

g.flat_tween = function(running_flag_name, car, target_cf, notify_prefix)
    local anchor = resolve_anchor_auto_farm(car, false)
    if not anchor or not anchor:IsDescendantOf(game or Workspace) then
        if g.notify then g.notify("Error", notify_prefix .. ": could not resolve anchor.", 3) end
        return false
    end

    disable_front_suspension_left(car)
    if g._vehicle_tp_tween then
        pcall(function() g._vehicle_tp_tween:Cancel() end)
        g._vehicle_tp_tween = nil
    end

    local trailer           = g.get_lp_trailer and g.get_lp_trailer()
    local trailer_anchor    = nil
    local trailer_offset_cf = nil
    local trailer_subs      = nil
    local trailer_crosses   = nil
    if trailer and trailer:IsDescendantOf(game or Workspace) then
        trailer_anchor = resolve_anchor_auto_farm(trailer, true)
        if trailer_anchor then
            trailer_offset_cf = anchor.CFrame:ToObjectSpace(trailer_anchor.CFrame)
            trailer_subs      = collect_sub_assemblies_with_offsets(trailer, trailer_anchor)
            local ok_tr, tr_root = pcall(function() return trailer_anchor.AssemblyRootPart end)
            local t_root = (ok_tr and tr_root) or trailer_anchor
            trailer_crosses = collect_cross_constraints(trailer, t_root)
        end
    end

    local car_subs    = collect_sub_assemblies_with_offsets(car, anchor)
    local car_crosses = collect_cross_constraints(car, anchor)
    set_cross_constraints(car_crosses, false)
    if trailer_crosses then set_cross_constraints(trailer_crosses, false) end
    local part_store = {}
    ghost_model_parts(car, part_store)
    if trailer and trailer:IsDescendantOf(game or Workspace) then ghost_model_parts(trailer, part_store) end
    local nearby_store = ghost_nearby(anchor.Position, car, trailer, 150)
    local floor_drop = 0
    for _, part in ipairs(car:GetDescendants()) do
        if part:IsA("BasePart") and part.CanCollide then
            local dist = anchor.Position.Y - (part.Position.Y - part.Size.Y * 0.5)
            if dist > floor_drop then floor_drop = dist end
        end
    end
    local adjusted_target = CFrame.new(target_cf.Position + Vector3.new(0, floor_drop, 0)) * (target_cf - target_cf.Position)
    local function restore_all()
        move_sub_assemblies(car_subs, anchor.CFrame)
        if trailer_anchor and trailer_subs then move_sub_assemblies(trailer_subs, trailer_anchor.CFrame) end
        task.wait(0.05)
        set_cross_constraints(car_crosses, true)
        if trailer_crosses then set_cross_constraints(trailer_crosses, true) end
        task.wait(0.1)
        restore_parts(part_store)
        restore_nearby_models(nearby_store)
    end

    local timer_secs  = parse_hud_timer_seconds()
    local distance    = (adjusted_target.Position - anchor.Position).Magnitude
    local min_dur     = math.max(1, distance / 100)
    local duration
    if timer_secs and timer_secs > 2 then
        duration = math.max(min_dur, timer_secs * PACE_FRACTION)
    else
        duration = min_dur
    end

    local steps    = math.max(10, math.floor(duration * 20))
    local interval = duration / steps
    local start_pos = anchor.Position
    local end_pos   = adjusted_target.Position

    for i = 1, steps do
        if not g[running_flag_name] then restore_all(); return false end
        local t  = i / steps
        local te = t * t * (3 - 2 * t)
        local pos = start_pos:Lerp(end_pos, te)
        local next_cf = CFrame.new(pos) * (adjusted_target - adjusted_target.Position)
        pcall(function() anchor.CFrame = next_cf end)
        pcall(function() anchor.AssemblyLinearVelocity  = Vector3.zero end)
        pcall(function() anchor.AssemblyAngularVelocity = Vector3.zero end)
        move_sub_assemblies(car_subs, next_cf)
        if trailer_anchor and trailer_offset_cf and trailer_anchor.Parent then
            local t_next = next_cf * trailer_offset_cf
            pcall(function() trailer_anchor.CFrame = t_next end)
            pcall(function() trailer_anchor.AssemblyLinearVelocity  = Vector3.zero end)
            pcall(function() trailer_anchor.AssemblyAngularVelocity = Vector3.zero end)
            if trailer_subs then move_sub_assemblies(trailer_subs, t_next) end
        end
        task.wait(interval)
    end

    pcall(function() anchor.CFrame = adjusted_target end)
    pcall(function() anchor.AssemblyLinearVelocity  = Vector3.zero end)
    pcall(function() anchor.AssemblyAngularVelocity = Vector3.zero end)
    move_sub_assemblies(car_subs, adjusted_target)
    if trailer_anchor and trailer_offset_cf and trailer_anchor:IsDescendantOf(game or Workspace) then
        local t_final = adjusted_target * trailer_offset_cf
        pcall(function() trailer_anchor.CFrame = t_final end)
        if trailer_subs then move_sub_assemblies(trailer_subs, t_final) end
    end

    restore_all()
    if trailer_anchor and trailer_anchor:IsDescendantOf(game or Workspace) and trailer_subs then
        local beacon = find_job_beacon()
        if beacon then
            align_trailer_to_beacon(anchor, trailer_anchor, trailer_subs, beacon)
        end
    end

    return true
end

g.log_farm_coords = g.log_farm_coords or {}
g.log_farm_coords.farm_sandhills         = Vector3.new(1045, 7, 958)
g.log_farm_coords.farm_sandhills_trailer = Vector3.new(1009, 7, 960)
g.log_farm_coords.farm_pungo             = Vector3.new(1069, 7, 957)
g.log_farm_coords.drop1                  = Vector3.new(-737, 7, 374)
g.log_farm_coords.drop2                  = Vector3.new(-1750, 7, 2439)
g.log_farm_coords.drop_zone              = CFrame.new(
    -734.186767578125, 3.587284564971924, 378.3937683105469,
    -0.6228994727134705, 0, 0.7823023796081543,
    0, 1, 0,
    -0.7823023796081543, 0, -0.6228994727134705
)

g.log_farm_running       = g.log_farm_running       or false
g.log_farm_state         = g.log_farm_state         or "idle"
local function get_hud_objective_logs()
    local hud = get_job_hud()
    if not hud then return nil end
    local strip = hud:FindFirstChild("Strip")
    if not strip then return nil end
    local stats = strip:FindFirstChild("Stats")
    if not stats then return nil end
    local obj = stats:FindFirstChild("Objective")
    if obj and obj:IsA("TextLabel") then return obj.Text end
    return nil
end

local function align_trailer_to_beacon_log(anchor, trailer_anchor, trailer_subs, beacon)
    if not beacon or not trailer_anchor or not trailer_anchor.Parent then return end
    local beacon_pos = beacon.Position
    local deadline   = os.clock() + 3
    while os.clock() < deadline do
        if not g.log_farm_running then break end
        local t_pos     = trailer_anchor.Position
        local dist      = (Vector3.new(t_pos.X, beacon_pos.Y, t_pos.Z) - Vector3.new(beacon_pos.X, beacon_pos.Y, beacon_pos.Z)).Magnitude
        local to_beacon = (Vector3.new(beacon_pos.X, t_pos.Y, beacon_pos.Z) - t_pos).Unit
        local t_look    = trailer_anchor.CFrame.LookVector
        local dot       = math.abs(t_look:Dot(to_beacon))
        if dist <= BEACON_IN_THRESH and dot >= ALIGN_DOT_THRESH then break end
        local ideal_cf = CFrame.new(
            Vector3.new(beacon_pos.X, t_pos.Y, beacon_pos.Z),
            Vector3.new(beacon_pos.X, t_pos.Y, beacon_pos.Z) + anchor.CFrame.LookVector
        )
        local next_cf = trailer_anchor.CFrame:Lerp(ideal_cf, 0.25)
        pcall(function() trailer_anchor.CFrame = next_cf end)
        pcall(function() trailer_anchor.AssemblyLinearVelocity  = Vector3.zero end)
        pcall(function() trailer_anchor.AssemblyAngularVelocity = Vector3.zero end)
        if trailer_subs then move_sub_assemblies(trailer_subs, next_cf) end
        task.wait(ALIGN_INTERVAL)
    end
end


local function get_hud_phase_logs()
    if not is_log_job_active() then return "wrong_job" end
    local text = get_hud_objective_logs()
    if not text then return "unknown" end
    local lower = text:lower()
    if lower:find("next load in")                          then return "cooldown"      end
    if lower:find("unloading")                             then return "deliver"       end
    if lower:find("stop inside the zone to unload")        then return "deliver"       end
    if lower:find("deliver")                               then return "deliver"       end
    if lower:find("stop inside the zone to load")          then return "loading"       end
    if lower:find("loading")                               then return "loading"       end
    if lower:find("picking up")                            then return "loading"       end
    if lower:find("drive to") and lower:find("load")       then return "drive_to_farm" end
    if lower:find("drive to") and lower:find("pickup")     then return "drive_to_farm" end
    if lower:find("drive to")                              then return "drive_to_farm" end
    return "unknown"
end

local function get_log_farm_cf()
    local beacon = find_job_beacon()
    if beacon then return CFrame.new(beacon.Position) end
    return CFrame.new(g.log_farm_coords.farm_sandhills)
end

local function wait_for_phase_any_logs(phases, timeout)
    local start = os.clock()
    while (os.clock() - start) < timeout do
        if not g.log_farm_running then return nil end
        local phase = get_hud_phase_logs()
        for _, p in ipairs(phases) do
            if phase == p then return phase end
        end
        task.wait(PHASE_POLL_RATE)
    end
    return nil
end

g.get_active_log_drop_cf = function()
    local beacon = find_job_beacon()
    if beacon then
        local trailer = g.get_lp_trailer and g.get_lp_trailer()
        local car     = g.get_lp_vehicle and g.get_lp_vehicle()
        if trailer and car then
            local car_anchor     = resolve_anchor_auto_farm(car, false)
            local trailer_anchor = resolve_anchor_auto_farm(trailer, true)
            if car_anchor and trailer_anchor then
                local hitch_offset = car_anchor.CFrame:ToObjectSpace(trailer_anchor.CFrame)
                return CFrame.new(beacon.CFrame.Position) * CFrame.new(
                    -hitch_offset.Position.X,
                    0,
                    -hitch_offset.Position.Z
                )
            end
        end
        return CFrame.new(beacon.Position)
    end
    return CFrame.new(g.log_farm_coords.drop_zone.Position)
end

g.tween_vehicle_log_farm = function(target_cf)
    local car = (g.get_vehicle and g.get_vehicle()) or (g.Get_Current_Sitting_In_Vehicle and g.Get_Current_Sitting_In_Vehicle())
    if not car or not car:IsDescendantOf(game or Workspace) then
        if g.notify then g.notify("Error", "Log Farm: no vehicle found.", 3) end
        return false
    end

    local anchor = resolve_anchor_auto_farm(car, false)
    if not anchor or not anchor:IsDescendantOf(game or Workspace) then
        if g.notify then g.notify("Error", "Log Farm: could not resolve vehicle anchor.", 3) end
        return false
    end

    disable_front_suspension_left(car)
    if g._vehicle_tp_tween then
        pcall(function() g._vehicle_tp_tween:Cancel() end)
        g._vehicle_tp_tween = nil
    end

    local trailer           = g.get_lp_trailer and g.get_lp_trailer()
    local trailer_anchor    = nil
    local trailer_offset_cf = nil
    local trailer_subs      = nil
    local trailer_crosses   = nil
    if trailer and trailer:IsDescendantOf(game or Workspace) then
        trailer_anchor = resolve_anchor_auto_farm(trailer, true)
        if trailer_anchor then
            trailer_offset_cf = anchor.CFrame:ToObjectSpace(trailer_anchor.CFrame)
            trailer_subs      = collect_sub_assemblies_with_offsets(trailer, trailer_anchor)
            local ok_tr, trailer_root = pcall(function() return trailer_anchor.AssemblyRootPart end)
            local t_root = (ok_tr and trailer_root) or trailer_anchor
            trailer_crosses = collect_cross_constraints(trailer, t_root)
        end
    end

    local car_subs    = collect_sub_assemblies_with_offsets(car, anchor)
    local car_crosses = collect_cross_constraints(car, anchor)
    set_cross_constraints(car_crosses, false)
    if trailer_crosses then set_cross_constraints(trailer_crosses, false) end
    local collision_store = {}
    for _, v in ipairs(car:GetDescendants()) do
        if v:IsA("BasePart") then
            collision_store[v] = { cg = v.CollisionGroup, cc = v.CanCollide }
            pcall(function() v.CollisionGroup = "TrailersGhost"; v.CanCollide = false end)
        end
    end
    if trailer and trailer:IsDescendantOf(game or Workspace) then
        for _, v in ipairs(trailer:GetDescendants()) do
            if v:IsA("BasePart") then
                collision_store[v] = { cg = v.CollisionGroup, cc = v.CanCollide }
                pcall(function() v.CollisionGroup = "TrailersGhost"; v.CanCollide = false end)
            end
        end
    end

    local ghost_store = ghost_nearby_models(anchor.Position, car, trailer)
    local floor_drop = 0
    for v, s in pairs(collision_store) do
        if s.cc then
            local dist = anchor.Position.Y - (v.Position.Y - v.Size.Y * 0.5)
            if dist > floor_drop then floor_drop = dist end
        end
    end
    target_cf = CFrame.new(target_cf.Position + Vector3.new(0, floor_drop, 0)) * (target_cf - target_cf.Position)

    local function restore()
        restore_nearby_models(ghost_store)
        move_sub_assemblies(car_subs, anchor.CFrame)
        if trailer_anchor and trailer_subs then move_sub_assemblies(trailer_subs, trailer_anchor.CFrame) end
        task.wait(0.05)
        set_cross_constraints(car_crosses, true)
        if trailer_crosses then set_cross_constraints(trailer_crosses, true) end
        task.wait(0.1)
        for v, s in pairs(collision_store) do pcall(function() v.CollisionGroup = s.cg; v.CanCollide = s.cc end) end
    end

    local start_pos     = anchor.Position
    local end_pos       = target_cf.Position
    local distance      = (end_pos - start_pos).Magnitude
    local GROUND_SPEED  = g.hay_farm_ground_speed or 90
    local duration      = math.max(g.vehicle_tp_duration or 2, distance / GROUND_SPEED)
    local steps         = math.max(20, math.floor(duration * 60))
    local interval      = duration / steps
    for i = 1, steps do
        if not g.log_farm_running then restore(); return false end
        local alpha = i / steps
        local te    = alpha * alpha * (3 - 2 * alpha)
        local pos   = start_pos:Lerp(end_pos, te)

        local next_cf = CFrame.new(pos)
        pcall(function() anchor.CFrame = next_cf end)
        pcall(function() anchor.AssemblyLinearVelocity  = Vector3.zero end)
        pcall(function() anchor.AssemblyAngularVelocity = Vector3.zero end)
        move_sub_assemblies(car_subs, next_cf)
        if trailer_anchor and trailer_offset_cf and trailer_anchor.Parent then
            local trailer_next_cf = next_cf * trailer_offset_cf
            pcall(function() trailer_anchor.CFrame = trailer_next_cf end)
            pcall(function() trailer_anchor.AssemblyLinearVelocity  = Vector3.zero end)
            pcall(function() trailer_anchor.AssemblyAngularVelocity = Vector3.zero end)
            if trailer_subs then move_sub_assemblies(trailer_subs, trailer_next_cf) end
        end
        task.wait(interval)
    end

    pcall(function() anchor.CFrame = target_cf end)
    pcall(function() anchor.AssemblyLinearVelocity  = Vector3.zero end)
    pcall(function() anchor.AssemblyAngularVelocity = Vector3.zero end)
    move_sub_assemblies(car_subs, target_cf)
    if trailer_anchor and trailer_offset_cf and trailer_anchor:IsDescendantOf(game or Workspace) then
        local trailer_final_cf = target_cf * trailer_offset_cf
        pcall(function() trailer_anchor.CFrame = trailer_final_cf end)
        if trailer_subs then move_sub_assemblies(trailer_subs, trailer_final_cf) end
    end

    restore()
    if trailer_anchor and trailer_anchor:IsDescendantOf(game or Workspace) and trailer_subs then
        local beacon = find_job_beacon()
        if beacon then align_trailer_to_beacon_log(anchor, trailer_anchor, trailer_subs, beacon) end
    end
    return true
end

local function log_farm_loop()
    g.notify("Success", "Log Farm: loop started.", 3)
    local loop_count = 0
    local seat_fail_count = 0
    while g.log_farm_running == true do
        loop_count = loop_count + 1
        g.notify("Info", "Log Farm: cycle " .. loop_count .. " starting.", 2)

        if not is_log_job_active() then
            local clocked = try_clock_in_logs()
            if not clocked then
                g.notify("Error", "Log Farm: clock-in failed, timed out, stopping.", 5)
                g.stop_log_farm()
                break
            end
            task.wait(1)
            continue
        end

        local vehicle_wait_start = os.clock()
        while g.log_farm_running do
            local v = g.get_lp_vehicle and g.get_lp_vehicle()
            local t = g.get_lp_trailer and g.get_lp_trailer()
            if v and v:IsDescendantOf(game or Workspace) and t and t:IsDescendantOf(game or Workspace) then
                start_trailer_collision_watcher()
                break
            end
            if (os.clock() - vehicle_wait_start) >= 60 then
                g.notify("Error", "Log Farm: vehicle or trailer did not appear within 60s, stopping.", 5)
                g.stop_log_farm()
                break
            end
            task.wait(0.3)
        end
        if not g.log_farm_running then break end

        local phase = get_hud_phase_logs()
        if phase == "wrong_job" then
            g.notify("Warning", "Log Farm: wrong job active on HUD, waiting for log job...", 3)
            task.wait(2)
            continue
        end

        local car = g.get_lp_vehicle and g.get_lp_vehicle()
        if not car or not car:IsDescendantOf(game or Workspace) then
            g.notify("Error", "Log Farm: vehicle not found, stopping.", 4)
            g.stop_log_farm()
            break
        end

        bind_vehicle_destroy_watch(car)
        local human = g.Humanoid or (g.get_human and g.get_human(speaker))
        if not human or not human.Parent or not human:IsDescendantOf(game) then
            g.notify("Error", "Log Farm: humanoid not found, waiting...", 3)
            task.wait(2)
            continue
        end

        if phase == "cooldown" then
            g.notify("Info", "Log Farm: cooldown, waiting for next load...", 2)
            wait_for_phase_any_logs({"drive_to_farm", "loading"}, 60)
            continue
        end

        if not human.Sit or not human.SeatPart then
            local seated = ensure_seated()
            if not seated then
                seat_fail_count = seat_fail_count + 1
                if seat_fail_count >= 3 then
                    g.notify("Warning", "Log Farm: can't reach vehicle, bringing it to you.", 3)
                    local root = g.HumanoidRootPart or g.get_root(speaker)
                    if root then
                        local anchor = resolve_anchor_auto_farm(car, false)
                        local trailer = g.get_lp_trailer and g.get_lp_trailer()
                        local trailer_anchor = (trailer and trailer:IsDescendantOf(game or Workspace)) and resolve_anchor_auto_farm(trailer, true) or nil
                        local hitch_offset = (anchor and trailer_anchor) and anchor.CFrame:ToObjectSpace(trailer_anchor.CFrame) or nil
                        local drop_cf = CFrame.new(root.Position + (root.CFrame.LookVector * 15) + Vector3.new(0, 2, 0))
                        if anchor then
                            pcall(function() anchor.CFrame = drop_cf end)
                            pcall(function() anchor.AssemblyLinearVelocity = Vector3.zero end)
                            pcall(function() anchor.AssemblyAngularVelocity = Vector3.zero end)
                            if trailer_anchor and hitch_offset then
                                pcall(function() trailer_anchor.CFrame = drop_cf * hitch_offset end)
                                pcall(function() trailer_anchor.AssemblyLinearVelocity = Vector3.zero end)
                                pcall(function() trailer_anchor.AssemblyAngularVelocity = Vector3.zero end)
                            end
                        end
                        task.wait(0.5)
                    end
                    seat_fail_count = 0
                end
                g.notify("Warning", "Log Farm: could not seat in vehicle, retrying...", 3)
                task.wait(2)
                continue
            end
            seat_fail_count = 0
            task.wait(0.3)
        end

        if phase == "drive_to_farm" or phase == "unknown" then
            g.log_farm_state = "going_to_farm"
            g.notify("Info", "Log Farm: heading to log farm location.", 2)
            if not wait_until_seated(5) then task.wait(1); continue end
            local ok = g.tween_vehicle_log_farm(get_log_farm_cf())
            if not ok then
                g.notify("Error", "Log Farm: tween failed at log farm, retrying.", 3)
                task.wait(2)
                continue
            end
            local arrived_phase = wait_for_phase_any_logs({"loading", "deliver", "cooldown"}, LOAD_TIMEOUT)
            if not arrived_phase then
                g.notify("Warning", "Log Farm: phase timeout at log farm, re-centering.", 3)
                task.wait(1)
                continue
            end
            phase = arrived_phase
        end

        if phase == "cooldown" then
            g.notify("Info", "Log Farm: cooldown after arrival, waiting...", 2)
            local cooldown_done = wait_for_phase_any_logs({"drive_to_farm", "loading"}, 60)
            if not cooldown_done then
                g.notify("Warning", "Log Farm: cooldown wait exceeded, re-checking.", 3)
            end
            continue
        end

        if phase == "loading" then
            g.log_farm_state = "loading"
            g.notify("Info", "Log Farm: loading bale...", 2)
            local loaded     = false
            local load_start = os.clock()
            while not loaded and g.log_farm_running do
                local current_phase = get_hud_phase_logs()
                if current_phase == "deliver"  then loaded = true; break end
                if current_phase == "cooldown" then break end
                if (os.clock() - load_start) >= LOAD_TIMEOUT then
                    g.notify("Warning", "Log Farm: load timeout, repositioning.", 3)
                    if not wait_until_seated(5) then task.wait(1); break end
                    g.tween_vehicle_log_farm(get_log_farm_cf())
                    load_start = os.clock()
                end
                task.wait(PHASE_POLL_RATE)
            end
            if not loaded then task.wait(2); continue end
            phase = "deliver"
        end

        if phase == "deliver" then
            g.log_farm_state = "delivering"
            g.notify("Info", "Log Farm: delivering bale.", 1)
            if not wait_until_seated(5) then task.wait(1); continue end
            local drop_cf = g.get_active_log_drop_cf()
            local ok = g.tween_vehicle_log_farm(drop_cf)
            if not ok then
                g.notify("Error", "Log Farm: delivery tween failed.", 3)
                task.wait(3)
                continue
            end
            g.log_farm_state = "unloading"
            g.notify("Info", "Log Farm: waiting for unload...", 1)
            local next_phase = wait_for_phase_any_logs({"drive_to_farm", "loading", "cooldown"}, DELIVER_TIMEOUT)
            if not next_phase then
                g.notify("Warning", "Log Farm: delivery timeout, nudging.", 3)
                if not wait_until_seated(5) then task.wait(1); continue end
                g.tween_vehicle_log_farm(g.get_active_log_drop_cf())
                task.wait(3)
                continue
            end
            task.wait(0.5)
        end
        task.wait(0.5)
    end

    lib.disconnect("log_farm_vehicle_destroy_watch")
    g.log_farm_state = "idle"
    g.notify("Success", "Log Farm: loop stopped.", 3)
end

g.start_log_farm = function()
    if g.log_farm_running then
        g.notify("Warning", "Log Farm: already running.", 3)
        return
    end
    g.log_farm_running = true
    g.log_farm_grace = true
    task.delay(3, function() g.log_farm_grace = false end)
    start_trailer_collision_watcher()
    local log_title_mismatch_since = nil
    FlamesLibrary.connect("log_farm_hud_title_watch", RunService.Heartbeat:Connect(function()
        if not g.log_farm_running then return end
        if g.log_farm_grace then return end
        if not is_log_job_active() then
            if not log_title_mismatch_since then
                log_title_mismatch_since = os.clock()
                return
            end
            if os.clock() - log_title_mismatch_since < 1.5 then return end
            g.notify("Warning", "Log Farm: job changed or clocked out, stopping farm.", 3)
            g.stop_log_farm()
            if g.Auto_Farm_Log_Farm_Toggle_UI then g.Auto_Farm_Log_Farm_Toggle_UI:Set(false, false) end
        else
            log_title_mismatch_since = nil
        end
    end))
    FlamesLibrary.spawn("log_farm_loop_spawned", "spawn", function() log_farm_loop() end)
end

g.stop_log_farm = function()
    if not g.log_farm_running then
        if g.notify then g.notify("Warning", "Log Farm: not running.", 3) end
        return
    end
    g.log_farm_running = false
    lib.disconnect("log_farm_loop_spawned")
    lib.disconnect("log_farm_vehicle_destroy_watch")
    lib.disconnect("log_farm_hud_title_watch")
    lib.disconnect("log_farm_clockout_watch")
    if g._vehicle_tp_tween then
        pcall(function() g._vehicle_tp_tween:Cancel() end)
        g._vehicle_tp_tween = nil
    end
    local Event = ReplicatedStorage:FindFirstChild("JobMarketAction", true)
    if Event and Event.Parent and Event:IsA("RemoteFunction") then pcall(function() Event:InvokeServer("stop", "LogHaul") end) end
    g.log_farm_state = "idle"
    stop_trailer_collision_watcher()
    g.despawn_current_vehicle()
    g.Clock_Off()
    if g.Auto_Farm_Log_Farm_Toggle_UI then g.Auto_Farm_Log_Farm_Toggle_UI:Set(false, false) end
    if g.Log_Farm_Semi_Toggle_UI then g.Log_Farm_Semi_Toggle_UI:Set(false, false) end
    if g.notify then g.notify("Success", "Log Farm: stopped.", 3) end
end

g.toggle_log_farm = function()
    if g.log_farm_running then g.stop_log_farm() else g.start_log_farm() end
end

g.MidnightSources = {
    "https://raw.githubusercontent.com/EnterpriseExperience/Flames_Hub_Games/refs/heads/main/UIs/Midnight.lua",
    "https://gitlab.com/flames2431233/Starter/-/raw/main/UIs/Midnight.lua",
    "https://codeberg.org/talkinboutlol/FlamesHub/raw/branch/main/UIs/Midnight.lua",
}

g.FetchMidnight = function(url)
    local ok, body = pcall(g.http_get, url, true)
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

local Midnight = loadstring(game:HttpGet(LIB_URL))()
local Window = Midnight:Window({Name = "Flames Hub | Carolina Leaners | "..tostring(g.Script_Version)})
wait(0.25)

g.create_ui_element = function(element_type, parent, config, global_name)
    local creators = {
        Toggle = function()
            local toggle = parent:Toggle(config)
            local real_set = toggle.Set
            toggle.Set = function(self, value, fire_callback)
                if fire_callback == false then
                    local saved_cb = config.Callback
                    config.Callback = nil
                    local ok, err = pcall(real_set, self, value)
                    config.Callback = saved_cb
                    if not ok then warn(err) end
                else
                    real_set(self, value)
                end
            end
            return toggle
        end,
        Slider = function() return parent:Slider(config) end,
        Button = function()
            local group = parent:Button()
            group:Add(config.Name, config.Callback)
            return group
        end,
        Input = function()
            return parent:Textbox({
                Name = config.Name,
                Flag = config.Flag,
                Default = config.Default,
                Placeholder = config.PlaceholderText or config.Placeholder,
                Callback = config.Callback,
            })
        end,
        Dropdown = function()
            return parent:Dropdown({
                Name = config.Name,
                Flag = config.Flag,
                Items = config.Options or config.Items,
                Default = config.DefaultItemSelected or config.Default,
                Callback = config.Callback,
            })
        end,
    }

    local creator = creators[element_type]
    if not creator then return g.notify("Error", "Unknown element type: " .. tostring(element_type), 1) end
    local element = creator()
    if global_name then g[global_name] = element end
    return element
end
wait(0.25)
local Main_Page = Window:Page({Name = "Main", Icon = "rbxassetid://7368471234", Columns = 2})
local Home_Section = Main_Page:Section({Name = "Main", Side = 1})
local LocalPlayer_Section = Main_Page:Section({Name = "LocalPlayer", Side = 1})
local UI_Section = Main_Page:Section({Name = "UI", Side = 2})

local Lighting_Page = Window:Page({Name = "Lighting", Icon = "rbxassetid://7368471234", Columns = 1})
local Lighting_Section = Lighting_Page:Section({Name = "Lighting", Side = 1})

local Vehicles_Page = Window:Page({Name = "Vehicles", Icon = "rbxassetid://7368471234", Columns = 1})
local Vehicles_Section = Vehicles_Page:Section({Name = "Vehicles", Side = 1})

local Job_Page = Window:Page({Name = "Job", Icon = "rbxassetid://7368471234", Columns = 1})
local Job_Section = Job_Page:Section({Name = "Job", Side = 1})

g.create_ui_element("Toggle", Home_Section, {
Name = "Minimap Toggle",
Default = g.get_minimap_enabled() or false,
Flag = "Minimap_Toggle_UI",
Callback = function(state)
    g.toggle_minimap(state)
end}, "Minimap_Toggle_UI")

g.FullBright_Main_Toggle_UI = g.create_ui_element("Toggle", Lighting_Section, {
Name = "Fullbright",
Default = g.fullbright_enabled or false,
Flag = "Fullbright_Toggle_UI",
Callback = function(state)
    g.fullbright_toggle(state)
end}, "Fullbright_Toggle_UI")

g.Graphics_Enhancer_Main_Toggle_UI = g.create_ui_element("Toggle", Lighting_Section, {
Name = "Graphics Enhancer (Day)",
Default = g.graphics_enhancer_active or false,
Flag = "Graphics_Enhancer_Toggle_UI",
Callback = function(state)
    g.Toggle_Graphics_Enhancer(state)
end}, "Graphics_Enhancer_Toggle_UI")

g.Night_Enhancer_Main_Toggle_UI = g.create_ui_element("Toggle", Lighting_Section, {
Name = "Graphics Enhancer (Night)",
Default = g.night_enhancer_active or false,
Flag = "Night_Enhancer_Toggle_UI",
Callback = function(state)
    g.Toggle_Night_Enhancer(state)
end}, "Night_Enhancer_Toggle_UI")

g.Clear_Weather_Toggle_UI = g.create_ui_element("Toggle", Lighting_Section, {
Name = "Clear Weather (removes rain/storm grading)",
Default = g.clear_weather_active or false,
Flag = "Clear_Weather_Toggle_UI",
Callback = function(state)
    g.clear_weather_toggle(state)
end}, "Clear_Weather_Toggle_UI")

g.Remove_Fog_Toggle_UI = g.create_ui_element("Toggle", Lighting_Section, {
Name = "Remove Fog/Haze",
Default = g.remove_fog_active or false,
Flag = "Remove_Fog_Toggle_UI",
Callback = function(state)
    g.remove_fog_toggle(state)
end}, "Remove_Fog_Toggle_UI")

g.Clear_Camera_Effects_Toggle_UI = g.create_ui_element("Toggle", Lighting_Section, {
Name = "Disable Depth of Field + Sun Rays",
Default = g.clear_camera_effects_active or false,
Flag = "Clear_Camera_Effects_Toggle_UI",
Callback = function(state)
    g.clear_camera_effects_toggle(state)
end}, "Clear_Camera_Effects_Toggle_UI")

g.Time_Of_Day_Lock_Toggle_UI = g.create_ui_element("Toggle", Lighting_Section, {
Name = "Lock Time of Day (ignored while an Enhancer/Fullbright is on)",
Default = g.time_of_day_lock_active or false,
Flag = "Time_Of_Day_Lock_Toggle_UI",
Callback = function(state)
    g.time_of_day_lock_toggle(state)
end}, "Time_Of_Day_Lock_Toggle_UI")

g.Time_Of_Day_Slider_UI = g.create_ui_element("Slider", Lighting_Section, {
Name = "Time of Day (0-24)",
Min = 0,
Max = 24,
Default = g.time_of_day_value or 14,
Flag = "Time_Of_Day_Slider_UI",
Callback = function(val)
    g.set_time_of_day(val)
end}, "Time_Of_Day_Slider_UI")

g.create_ui_element("Toggle", Vehicles_Section, {
Name = "Walk With Vehicles Menu Opened",
Default = g.walking_with_vehicles_menu_opened or false,
Flag = "Walk_Vehicles_Menu_Toggle_UI",
Callback = function(state)
    g.allow_walking_with_vehicles_menu_opened(state)
end}, "Walk_Vehicles_Menu_Toggle_UI")

g.create_ui_element("Button", Vehicles_Section, {
Name = "Hit All LampPosts Near You (FE)",
Callback = function()
    g.Hit_All_Lamp_Posts()
end,})

g.create_ui_element("Toggle", Vehicles_Section, {
Name = "Hit Down All Poles Near You (FE) (BUGGY!)",
Default = g.Knocking_Down_All_Poles or false,
Flag = "Hit_Down_All_Poles_Near_LP_Toggle_UI",
Callback = function(state)
    g.Hit_Down_All_Poles_Near_LP(state)
end}, "Hit_Down_All_Poles_Near_LP_Toggle_UI")

g.create_ui_element("Slider", LocalPlayer_Section, {
Name = "WalkSpeed (FE)",
Min = 16 or StarterPlayer.CharacterWalkSpeed,
Max = 300,
Default = StarterPlayer.CharacterWalkSpeed or 16,
Flag = "WalkSpeed_Slider_UI",
Callback = function(val)
    g.set_walkspeed_char(val)
end}, "WalkSpeed_Slider_UI")

g.create_ui_element("Slider", LocalPlayer_Section, {
Name = "Jump Power / Height (FE)",
Min = StarterPlayer.CharacterUseJumpPower and StarterPlayer.CharacterJumpPower or StarterPlayer.CharacterJumpHeight or 50,
Max = 300,
Default = StarterPlayer.CharacterJumpPower or 50,
Flag = "Jump_Power_Height_Slider_UI",
Callback = function(val)
    g.set_jump_power_height_char(val)
end}, "Jump_Power_Height_Slider_UI")

g.create_ui_element("Slider", LocalPlayer_Section, {
Name = "Max Camera Zoom Distance",
Min = StarterPlayer.CameraMaxZoomDistance or 128,
Max = 9999,
Default = StarterPlayer.CameraMaxZoomDistance or 128,
Flag = "Max_Zoom_Distance_Slider_UI",
Callback = function(val)
    g.Set_Max_Zoom_Distance(val)
end}, "Max_Zoom_Distance_Slider_UI")

g.create_ui_element("Button", Home_Section, {
Name = "Infinite Premium",
Callback = function()
    g.infinite_premium()
end,})

g.Auto_Farm_Hay_Hauling_Toggle_UI = g.create_ui_element("Toggle", Vehicles_Section, {
Name = "Hay Hauling Auto Farm (FE)",
Default = g.hay_farm_running or false,
Flag = "Hay_Farm_Toggle_UI",
Callback = function(state)
    if state then
        g.start_hay_farm()
    else
        g.stop_hay_farm()
    end
end}, "Hay_Farm_Toggle_UI")

g.Auto_Farm_Log_Farm_Toggle_UI = g.create_ui_element("Toggle", Vehicles_Section, {
Name = "Log Hauling Auto Farm (Regular Trucks)",
Default = (g.log_farm_running and not g.log_farm_use_semi) or false,
Flag = "Log_Farm_Toggle_UI",
Callback = function(state)
    if state then
        if g.log_farm_running and not g.log_farm_use_semi then
            g.notify("Warning", "Log Farm: already running, stop it first.", 3)
            if g.Auto_Farm_Log_Farm_Toggle_UI then g.Auto_Farm_Log_Farm_Toggle_UI:Set(false, false) end
            return
        end
        if g.log_farm_running and g.log_farm_use_semi then
            g.notify("Warning", "Log Farm: semi-truck mode is active, stop it first.", 3)
            if g.Auto_Farm_Log_Farm_Toggle_UI then g.Auto_Farm_Log_Farm_Toggle_UI:Set(false, false) end
            return
        end
        g.log_farm_use_semi = false
        g.log_farm_running = false
        if not ensure_vehicle_available_log_farm() then
            g.notify("Error", "Log Farm: could not ensure vehicle and trailer, aborting.", 5)
            if g.Auto_Farm_Log_Farm_Toggle_UI then g.Auto_Farm_Log_Farm_Toggle_UI:Set(false, false) end
            return
        end
        if not is_log_job_active() then
            g.notify("Warning", "Log Farm: vehicle ready, clocking in...", 3)
            local clocked = try_clock_in_logs()
            if not clocked then
                g.notify("Error", "Log Farm: could not clock in, timed out, aborting.", 5)
                if g.Auto_Farm_Log_Farm_Toggle_UI then g.Auto_Farm_Log_Farm_Toggle_UI:Set(false, false) end
                return
            end
        end
        if not is_log_job_active() then
            g.notify("Error", "Log Farm: Lumber Hauling is not the active job, aborting.", 5)
            if g.Auto_Farm_Log_Farm_Toggle_UI then g.Auto_Farm_Log_Farm_Toggle_UI:Set(false, false) end
            return
        end
        task.wait(0.5)
        g.start_log_farm()
    else
        g.stop_log_farm()
    end
end}, "Log_Farm_Toggle_UI")

g.Log_Farm_Semi_Toggle_UI = g.create_ui_element("Toggle", Vehicles_Section, {
Name = "Log Hauling Auto Farm (Semi Trucks)",
Default = (g.log_farm_running and g.log_farm_use_semi) or false,
Flag = "Log_Farm_Semi_Toggle_UI",
Callback = function(state)
    if state then
        if g.log_farm_running and g.log_farm_use_semi then
            g.notify("Warning", "Log Farm: already running, stop it first.", 3)
            if g.Log_Farm_Semi_Toggle_UI then g.Log_Farm_Semi_Toggle_UI:Set(false, false) end
            return
        end
        if g.log_farm_running and not g.log_farm_use_semi then
            g.notify("Warning", "Log Farm: regular-trucks mode is active, stop it first.", 3)
            if g.Log_Farm_Semi_Toggle_UI then g.Log_Farm_Semi_Toggle_UI:Set(false, false) end
            return
        end
        g.log_farm_use_semi = true
        g.log_farm_running = false
        local owned_rf = g.Get_Owned_Vehicles_RF_Found
        if owned_rf and owned_rf:IsA("RemoteFunction") then
            local ok, payload = pcall(function() return owned_rf:InvokeServer() end)
            if ok and payload and type(payload.copies) == "table" then
                local found_semi_trailer = false
                for _, copy in ipairs(payload.copies) do
                    if is_semi_compatible_trailer(tostring(copy.name)) then
                        found_semi_trailer = true
                        break
                    end
                end
                if not found_semi_trailer then
                    g.notify("Error", "Log Farm: no semi-compatible trailer found in owned vehicles. Own a Gooseneck or Lowboy.", 6)
                    if g.Log_Farm_Semi_Toggle_UI then g.Log_Farm_Semi_Toggle_UI:Set(false, false) end
                    return
                end
            end
        end
        if not ensure_vehicle_available_log_farm() then
            g.notify("Error", "Log Farm: could not ensure semi and trailer, aborting.", 5)
            if g.Log_Farm_Semi_Toggle_UI then g.Log_Farm_Semi_Toggle_UI:Set(false, false) end
            return
        end
        if not is_log_job_active() then
            g.notify("Warning", "Log Farm: vehicle ready, clocking in...", 3)
            local clocked = try_clock_in_logs()
            if not clocked then
                g.notify("Error", "Log Farm: could not clock in, timed out, aborting.", 5)
                if g.Log_Farm_Semi_Toggle_UI then g.Log_Farm_Semi_Toggle_UI:Set(false, false) end
                return
            end
        end
        if not is_log_job_active() then
            g.notify("Error", "Log Farm: Lumber Hauling is not the active job, aborting.", 5)
            if g.Log_Farm_Semi_Toggle_UI then g.Log_Farm_Semi_Toggle_UI:Set(false, false) end
            return
        end
        task.wait(0.5)
        g.start_log_farm()
    else
        g.stop_log_farm()
    end
end}, "Log_Farm_Semi_Toggle_UI")

g.create_ui_element("Slider", Vehicles_Section, {
Name = "Auto Farm Ground Speed (studs/s, Recommended: 90)",
Min = 30,
Max = 160,
Default = g.hay_farm_ground_speed or 90,
Flag = "Hay_Farm_Ground_Speed_Slider_UI",
Callback = function(val)
    g.hay_farm_ground_speed = val
end}, "Hay_Farm_Ground_Speed_Slider_UI")

g.create_ui_element("Button", Job_Section, {
Name = "Clock Off (FE)",
Callback = function()
    g.Clock_Off()
end,})

g.create_ui_element("Slider", Vehicles_Section, {
Name = "Vehicle Orbit Speed",
Min = 1,
Max = 100,
Default = g.VehicleOrbit_Speed or 20,
Flag = "Vehicle_Orbit_Speed_Slider_UI",
Callback = function(val)
    g.VehicleOrbit_Speed = val
end}, "Vehicle_Orbit_Speed_Slider_UI")

g.create_ui_element("Slider", Vehicles_Section, {
Name = "Vehicle Orbit Radius",
Min = 1,
Max = 100,
Default = g.VehicleOrbit_Radius or 15,
Flag = "Vehicle_Orbit_Radius_Slider_UI",
Callback = function(val)
    g.VehicleOrbit_Radius = val
end}, "Vehicle_Orbit_Radius_Slider_UI")

g.create_ui_element("Toggle", Vehicles_Section, {
Name = "Vehicle Orbit (FE)",
Default = g.VehicleOrbit_Enabled or false,
Flag = "Vehicle_Orbit_Toggle_UI",
Callback = function(state)
    if state then
        g.start_vehicle_orbit()
    else
        g.stop_vehicle_orbit()
    end
end}, "Vehicle_Orbit_Toggle_UI")

g.create_ui_element("Slider", LocalPlayer_Section, {
Name = "Fly Speed",
Min = 30,
Max = 300,
Default = g.Fly_Speed_Value or 3,
Flag = "Fly_Speed_Slider_UI",
Callback = function(val)
    g.Fly_Speed_Value = val
    g.FlySpeed = val
end}, "Fly_Speed_Slider_UI")

g.Fly_Toggle_UI = g.create_ui_element("Toggle", LocalPlayer_Section, {
Name = "Fly (FE)",
Default = g.FlyEnabled or false,
Flag = "Fly_Toggle_UI",
Callback = function(state)
    if state then
        if g.FlyEnabled then g.notify("Error", "Fly is already enabled!", 5); return end
        if g.Enabled_Flying then g.notify("Error", "Another fly is already enabled!", 5); return end
        local char = g.Character or speaker.Character or g.get_char(speaker)
        if not char or not char:IsDescendantOf(game) then g.notify("Error", "Character is not ready.", 3); return end
        local human = g.Humanoid or char and char:FindFirstChildWhichIsA("Humanoid") or g.get_human(speaker)
        if not human or not human.Parent or not human:IsDescendantOf(game) then g.notify("Error", "Character is not ready or Humanoid doesn't exist.", 3); return end
        local veh = g.get_lp_vehicle and g.get_lp_vehicle()
        local in_vehicle = veh and veh.Parent and veh:IsDescendantOf(game) and human.Sit and human.SeatPart and human.SeatPart:IsDescendantOf(veh)
        if in_vehicle then
            g.notify("Error", "Cannot enable fly while in a vehicle.", 3)
            g.FlyEnabled = false
            g.Enabled_Flying = false
            if g.Fly_Toggle_UI then g.Fly_Toggle_UI:Set(false, false) end
            return
        end
        if human.Sit then
            local seat_part = human.SeatPart
            if seat_part and seat_part.Parent and seat_part:IsDescendantOf(game) then
                g.notify("Error", "Cannot enable fly while seated.", 3)
                g.FlyEnabled = false
                g.Enabled_Flying = false
                if g.Fly_Toggle_UI then g.Fly_Toggle_UI:Set(false, false) end
                return
            end
        end
        local speed = g.Fly_Speed_Value or nil
        g.EnableFly(true, speed)
        if UserInputService.TouchEnabled then
            g.notify("Success", "Fly is now currently active..", 3)
        else
            g.notify("Success", "E = up, Q = down, WASD to move.", 3)
        end
    else
        g.DisableFly()
    end
end}, "Fly_Toggle_UI")

g.Suspension_Vehicle_Front = g.Suspension_Vehicle_Front or 3
g.Suspension_Vehicle_Rear = g.Suspension_Vehicle_Rear or 3
g.Suspension_Front_Vehicle_Slider_UI = g.create_ui_element("Slider", Vehicles_Section, {
Name = "Vehicle Front Suspension (FE)",
Min = 1,
Max = 15,
Default = g.Suspension_Vehicle_Front or 3,
Flag = "Suspension_Front_Slider_Vehicle",
Callback = function(val)
    g.set_suspension_front(val)
end}, "Suspension_Front_Slider_Vehicle")

g.Suspension_Rear_Vehicle_Slider_UI = g.create_ui_element("Slider", Vehicles_Section, {
Name = "Vehicle Rear Suspension (FE)",
Min = 1,
Max = 15,
Default = g.Suspension_Vehicle_Rear or 3,
Flag = "Suspension_Rear_Slider_Vehicle",
Callback = function(val)
    g.set_suspension_rear(val)
end}, "Suspension_Rear_Slider_Vehicle")
wait(0.1)
if g.Suspension_Front_Vehicle_Slider_UI then g.Suspension_Front_Vehicle_Slider_UI:Set(g.Suspension_Vehicle_Front or 3) end
if g.Suspension_Rear_Vehicle_Slider_UI then g.Suspension_Rear_Vehicle_Slider_UI:Set(g.Suspension_Vehicle_Rear or 3) end

g.create_ui_element("Toggle", Vehicles_Section, {
Name = "Vehicle Twerk (FE)",
Default = g.Vehicle_Twerk_Running or false,
Flag = "Vehicle_Twerk_Toggle_UI",
Callback = function(state)
    if state then
        g.vehicle_twerk(true)
    else
        g.vehicle_twerk(false)
    end
end}, "Vehicle_Twerk_Toggle_UI")

g.create_ui_element("Slider", Vehicles_Section, {
Name = "Vehicle Side Glitch Speed",
Min = 1,
Max = 100,
Default = g.VehicleSideGlitch_Speed or 25,
Flag = "Vehicle_Side_Glitch_Speed_Slider_UI",
Callback = function(val)
    g.VehicleSideGlitch_Speed = val
end}, "Vehicle_Side_Glitch_Speed_Slider_UI")

g.create_ui_element("Slider", Vehicles_Section, {
Name = "Vehicle Side Glitch Distance",
Min = 1,
Max = 25,
Default = g.VehicleSideGlitch_Distance or 5,
Flag = "Vehicle_Side_Glitch_Distance_Slider_UI",
Callback = function(val)
    g.VehicleSideGlitch_Distance = val
end}, "Vehicle_Side_Glitch_Distance_Slider_UI")

g.create_ui_element("Toggle", Vehicles_Section, {
Name = "Vehicle Side Glitch (FE)",
Default = g.VehicleSideGlitch_Enabled or false,
Flag = "Vehicle_Side_Glitch_Toggle_UI",
Callback = function(state)
    if state then
        g.start_vehicle_glitch_script()
    else
        g.stop_vehicle_glitch_script()
    end
end}, "Vehicle_Side_Glitch_Toggle_UI")

g.Vehicle_Float_Toggle_UI = g.create_ui_element("Toggle", Vehicles_Section, {
Name = "Vehicle Float (FE)",
Default = g.Vehicle_Float_Running or false,
Flag = "Vehicle_Float_Toggle_UI",
Callback = function(state)
    if state then
        if g.Vehicle_Float_Running then
            g.notify("Error", "Vehicle float is already enabled.", 3)
            return
        end
        local human = g.Humanoid or (g.Character or speaker.Character) and (g.Character or speaker.Character):FindFirstChildWhichIsA("Humanoid") or g.get_human(speaker)
        if not human or not human.Sit then
            g.notify("Error", "You must be in a vehicle to use Vehicle Float.", 3)
            g.Vehicle_Float_Running = false
            if g.Vehicle_Float_Toggle_UI then g.Vehicle_Float_Toggle_UI:Set(false, false) end
            return
        end
        local veh = g.get_vehicle() or g.Get_Current_Sitting_In_Vehicle()
        if not veh or not veh:IsA("Model") or not veh:IsDescendantOf(game) then
            g.notify("Error", "No vehicle detected.", 3)
            g.Vehicle_Float_Running = false
            if g.Vehicle_Float_Toggle_UI then g.Vehicle_Float_Toggle_UI:Set(false, false) end
            return
        end
        g.start_vehicle_float()
    else
        g.stop_vehicle_float()
    end
end}, "Vehicle_Float_Toggle_UI")

g.create_ui_element("Slider", Vehicles_Section, {
Name = "Vehicle Spin Speed",
Min = 1,
Max = 100,
Default = g.vehicle_spin_speed or 15,
Flag = "Vehicle_Spin_Speed_Slider_UI",
Callback = function(val)
    g.vehicle_spin_speed = val
end}, "Vehicle_Spin_Speed_Slider_UI")

g.Vehicle_Spin_Toggle_UI = g.create_ui_element("Toggle", Vehicles_Section, {
Name = "Vehicle Spin (FE)",
Default = g.Vehicle_Spin_Running or false,
Flag = "Vehicle_Spin_Toggle_UI",
Callback = function(state)
    if state then
        if g.Vehicle_Spin_Running then
            g.notify("Error", "Vehicle spin is already enabled.", 3)
            return
        end
        local human = g.Humanoid or (g.Character or speaker.Character) and (g.Character or speaker.Character):FindFirstChildWhichIsA("Humanoid") or g.get_human(speaker)
        if not human or not human.Sit then
            g.notify("Error", "You must be in a vehicle to use Vehicle Spin.", 3)
            g.Vehicle_Spin_Running = false
            if g.Vehicle_Spin_Toggle_UI then g.Vehicle_Spin_Toggle_UI:Set(false, false) end
            return
        end
        local veh = g.get_vehicle() or g.Get_Current_Sitting_In_Vehicle()
        if not veh or not veh:IsA("Model") or not veh:IsDescendantOf(game) then
            g.notify("Error", "No vehicle detected.", 3)
            g.Vehicle_Spin_Running = false
            if g.Vehicle_Spin_Toggle_UI then g.Vehicle_Spin_Toggle_UI:Set(false, false) end
            return
        end
        g.start_vehicle_spin()
    else
        g.stop_vehicle_spin()
    end
end}, "Vehicle_Spin_Toggle_UI")

g.Disable_Pole_Collision_Toggle_UI = g.create_ui_element("Toggle", Vehicles_Section, {
Name = "Disable Pole Collision (FE)",
Default = g.Disable_Pole_Collision_State or false,
Flag = "Disable_Pole_Collision_Toggle_UI_1",
Callback = function(state)
    g.Disable_Pole_Collision(state)
end}, "Disable_Pole_Collision_Toggle_UI_1")

g.create_ui_element("Button", Vehicles_Section, {
Name = "Toggle All Players Car Doors (FE)",
Callback = function()
    g.Fire_All_Doors()
end,})

g.create_ui_element("Toggle", Vehicles_Section, {
Name = "Vehicle Engine State (On/Off)",
Default = false,
Flag = "Vehicle_State_Toggle_UI",
Callback = function(state)
    g.toggle_vehicle_state(state)
end}, "Vehicle_State_Toggle_UI")

g.create_ui_element("Toggle", Vehicles_Section, {
Name = "Car Alarm (FE)",
Default = false,
Flag = "Car_Alarm_Toggle_UI",
Callback = function(state)
    g.toggle_car_alarm(state)
end}, "Car_Alarm_Toggle_UI")

g.Vehicle_Fly_Toggle_UI = g.create_ui_element("Toggle", Vehicles_Section, {
Name = "Vehicle Fly (FE)",
Default = g.vehicle_fly or false,
Flag = "Vehicle_Fly_Toggle_UI",
Callback = function(state)
    g.toggle_vehicle_fly()
end}, "Vehicle_Fly_Toggle_UI")
wait(0.25)
if g.vehicle_fly then pcall(function() g.stop_vehicle_fly() end) end
if g.Vehicle_Fly_Toggle_UI then g.Vehicle_Fly_Toggle_UI:Set(false, false) end

g.create_ui_element("Slider", Vehicles_Section, {
Name = "Vehicle Fly Speed",
Min = 1,
Max = 15,
Default = g.vehicle_fly_speed or 3,
Flag = "Vehicle_Fly_Speed_Slider_UI",
Callback = function(val)
    g.vehicle_fly_speed = val
end}, "Vehicle_Fly_Speed_Slider_UI")

local function get_color_names()
    local names = {}
    for name in pairs(g.all_available_colors) do table.insert(names, name) end
    table.sort(names)
    return names
end

g.create_ui_element("Dropdown", Vehicles_Section, {
Name = "Paint Vehicle Color (FE)",
Options = get_color_names(),
DefaultItemSelected = "None",
ItemSelecting = false,
Flag = "Vehicle_Paint_Dropdown_UI",
Callback = function(selected)
    local hex = g.all_available_colors[selected]
    if not hex then g.notify("Error", "Unknown color selected.", 2.5); return end
    g.Apply_Paint_Customization(hex)
    g.notify("Success", "Painting vehicle: " ..tostring(selected), 1)
end}, "Vehicle_Paint_Dropdown_UI")

g.Vehicle_Boost_Speed_BV_Toggle_UI = g.create_ui_element("Toggle", Vehicles_Section, {
Name = "Vehicle Speed Boost (FE)",
Default = g.vehicle_boost_running or false,
Flag = "Vehicle_Boost_Toggle_UI",
Callback = function(state)
    if state then
        g.start_vehicle_boost()
    else
        g.stop_vehicle_boost()
    end
end}, "Vehicle_Boost_Toggle_UI")

g.Vehicle_Boost_Speed_Slider_UI = g.create_ui_element("Slider", Vehicles_Section, {
Name = "Vehicle Boost Speed",
Min = 10,
Max = 300,
Default = g.vehicle_boost_speed or 100,
Flag = "Vehicle_Boost_Speed_Slider_UI",
Callback = function(val)
    g.vehicle_boost_speed = val
end}, "Vehicle_Boost_Speed_Slider_UI")
wait(0.1)
if g.vehicle_boost_speed and g.Vehicle_Boost_Speed_Slider_UI then g.Vehicle_Boost_Speed_Slider_UI:Set(g.vehicle_boost_speed) end

g.create_ui_element("Button", UI_Section, {
Name = "Destroy GUI",
Callback = function()
    if g.stop_vehicle_fly and typeof(g.stop_vehicle_fly) == "function" then g.stop_vehicle_fly() end
    if g.Vehicle_Fly_Toggle_UI then g.Vehicle_Fly_Toggle_UI:Set(false, false) end
    if g.Vehicle_Float_Toggle_UI then g.Vehicle_Float_Toggle_UI:Set(false, false) end
    if g.stop_vehicle_float and typeof(g.stop_vehicle_float) == "function" then g.stop_vehicle_float() end
    if g.stop_hay_farm and typeof(g.stop_hay_farm) == "function" then g.stop_hay_farm() end
    if g.Auto_Farm_Hay_Hauling_Toggle_UI then g.Auto_Farm_Hay_Hauling_Toggle_UI:Set(false, false) end
    if g.stop_log_farm and typeof(g.stop_log_farm) == "function" then g.stop_log_farm() end
    if g.Auto_Farm_Log_Farm_Toggle_UI then g.Auto_Farm_Log_Farm_Toggle_UI:Set(false, false) end
    if g.Log_Farm_Semi_Toggle_UI then g.Log_Farm_Semi_Toggle_UI:Set(false, false) end
    getgenv().Carolina_Leaners_Script_Hub_Executed = false
    pcall(function() Midnight:Unload() end)
    wait(0.1)
    if Window and Window.Parent and Window:IsDescendantOf(game) then pcall(function() Window:Destroy() end) end
end,})

g.create_ui_element("Button", Vehicles_Section, {
Name = "Fully Upgrade Vehicle",
Callback = function()
    g.fully_upgrade_current_vehicle()
end,})

g.create_ui_element("Slider", Vehicles_Section, {
Name = "Vehicle Lights Brightness",
Min = 1,
Max = 20,
Default = 1,
Flag = "Vehicle_Lights_Slider_UI",
Callback = function(val)
    g.set_vehicle_lights(val)
end}, "Vehicle_Lights_Slider_UI")

g.create_ui_element("Button", Vehicles_Section, {
Name = "Reset Vehicle Lights",
Callback = function()
    g.reset_vehicle_lights()
end})

g.create_ui_element("Button", Vehicles_Section, {
Name = "Unstuck / Right Vehicle",
Callback = function()
    g.unstuck_vehicle()
end})

g.create_ui_element("Button", Vehicles_Section, {
Name = "Despawn Current Vehicle (FE)",
Callback = function()
    g.despawn_current_vehicle()
end,})

g.create_ui_element("Input", Vehicles_Section, {
Name = "Teleport Vehicle To Position (FE)",
PlaceholderText = "X, Y, Z",
Flag = "Vehicle_Teleport_Input_UI",
Callback = function(input)
    local x, y, z = input:match("([%-%.%d]+),%s*([%-%.%d]+),%s*([%-%.%d]+)")
    if not x or not y or not z then
        g.notify("Error", "Invalid format. Use: X, Y, Z", 3)
        return
    end
    g.teleport_vehicle(Vector3.new(tonumber(x), tonumber(y), tonumber(z)))
end}, "Vehicle_Teleport_Input_UI")

g.create_ui_element("Input", Vehicles_Section, {
Name = "Teleport Vehicle To Player (FE)",
PlaceholderText = "Player name",
Flag = "Vehicle_Teleport_Player_UI",
Callback = function(input)
    if not input or input == "" then
        g.notify("Error", "Enter a player name.", 3)
        return
    end
    local target_player = g.findplr(input)
    if not target_player then
        g.notify("Error", "Player not found.", 3)
        return
    end
    local target_char = target_player.Character or g.get_char(target_player)
    if not target_char or not target_char:IsDescendantOf(game or Workspace) then
        g.notify("Error", "Target character is not loaded.", 3)
        return
    end
    local target_root = target_char and target_char:FindFirstChild("HumanoidRootPart") or g.get_root(target_player)
    if not target_root or not target_root.Parent then
        g.notify("Error", "Could not resolve target HumanoidRootPart.", 3)
        return
    end
    g.teleport_vehicle(target_root.CFrame)
end}, "Vehicle_Teleport_Player_UI")

g.vehicle_return_delay = g.vehicle_return_delay or 3
g.vehicle_saved_return_cf = g.vehicle_saved_return_cf or nil
g.create_ui_element("Input", Vehicles_Section, {
Name = "Teleport Vehicle & Return (FE)",
PlaceholderText = "X, Y, Z",
Flag = "Vehicle_Teleport_Return_UI",
Callback = function(input)
    local x, y, z = input:match("([%-%.%d]+),%s*([%-%.%d]+),%s*([%-%.%d]+)")
    if not x or not y or not z then
        g.notify("Error", "Invalid format. Use: X, Y, Z", 3)
        return
    end
    local hrp = g.HumanoidRootPart or g.Character and g.Character:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    if not hrp or not hrp.Parent then
        g.notify("Error", "Could not resolve HumanoidRootPart.", 3)
        return
    end
    local saved_cf = hrp.CFrame
    g.vehicle_saved_return_cf = saved_cf
    g.teleport_vehicle(Vector3.new(tonumber(x), tonumber(y), tonumber(z)))
    task.delay(g.vehicle_return_delay, function()
        if not g.vehicle_saved_return_cf then return end
        local car = g.get_vehicle() or g.Get_Current_Sitting_In_Vehicle()
        if not car or not car:IsDescendantOf(game or Workspace) then
            g.vehicle_saved_return_cf = nil
            return
        end
        g.teleport_vehicle(g.vehicle_saved_return_cf)
        wait(0.15)
        g.vehicle_saved_return_cf = nil
    end)
    g.notify("Info", "Returning in: " .. g.vehicle_return_delay .. " second(s).", g.vehicle_return_delay)
end}, "Vehicle_Teleport_Return_UI")

local location_map = {}
local location_names = {}
local function get_all_job_sites()
    local job_sites = g.Job_Sites_Folder_Found_WS or Find_Job_Sites_Folder()
    if not job_sites or not job_sites:IsA("Folder") then return {}, {} end
    for _, v in ipairs(job_sites:GetDescendants()) do
        if v:IsA("BasePart") then
            location_map[v.Name] = v.CFrame * CFrame.new(0, 5, 0)
            table.insert(location_names, v.Name)
        end
    end
    return location_map, location_names
end

g.create_ui_element("Dropdown", Vehicles_Section, {
Name = "TP Vehicle To Job Site (FE)",
Options = (function() local _, names = get_all_job_sites(); return names end)(),
DefaultItemSelected = "None",
ItemSelecting = false,
Flag = "Vehicle_Teleport_Dropdown_UI",
Callback = function(selected)
    local location_map = get_all_job_sites()
    local target = location_map[selected]
    if not target then g.notify("Error", "Unknown location selected.", 2.5); return end
    g.teleport_vehicle(target)
    g.notify("Success", "Teleporting vehicle to: " .. tostring(selected), 3)
end}, "Vehicle_Teleport_Dropdown_UI")

g.create_ui_element("Slider", Vehicles_Section, {
Name = "Teleport Duration / Time",
Min = 0,
Max = 10,
Default = g.vehicle_tp_duration or 1,
Flag = "Vehicle_TP_Duration_Slider_UI",
Callback = function(val)
    g.vehicle_tp_duration = val
end}, "Vehicle_TP_Duration_Slider_UI")