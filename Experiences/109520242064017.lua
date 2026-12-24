if not game:IsLoaded() then game.Loaded:Wait() end
local g = {}
if getgenv().Sneaky_Thief_Script_Hub_Executed then return end
getgenv().Sneaky_Thief_Script_Hub_Executed = true
local In_Studio = false
-- [[ Really secure checking below. ]] --
if game:GetService("RunService"):IsStudio() then In_Studio = true end
wait(0.25)
if game:GetService("RunService"):IsServer() then warn("This script can only be run on the client."); return end
if game.PlaceId ~= 109520242064017 and game.PlaceId ~= 124077160807180 and game.GameId ~= 10774788635 then
    warn("This game isn't allowed to run this script. (Only: Sneaky Thief).")
    return 
end
wait(0.1)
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
wait(0.1)
local cloneref = typeof(cloneref) == "function" and cloneref or function(instance) return instance end
-- [[ Should no longer break in Roblox Studio. 😈🚬 ]] --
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
local StarterGui = cloneref and cloneref(game:GetService("StarterGui")) or game:GetService("StarterGui")
local Players = cloneref and cloneref(game:GetService("Players")) or game:GetService("Players") -- up here to let everything load first.
local localPlayer = Players.LocalPlayer or Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
local speaker = localPlayer
local LocalPlayer = localPlayer
if In_Studio and script.Parent ~= StarterGui then script.Parent = StarterGui end
local RunService = cloneref and cloneref(game:GetService("RunService")) or game:GetService("RunService")
local Workspace = cloneref and cloneref(game:GetService("Workspace")) or game:GetService("Workspace")
local UserInputService = cloneref and cloneref(game:GetService("UserInputService")) or game:GetService("UserInputService")
local CoreGui = cloneref and cloneref(game:GetService("CoreGui")) or game:GetService("CoreGui")
local ReplicatedStorage = cloneref and cloneref(game:GetService("ReplicatedStorage")) or game:GetService("ReplicatedStorage")
local TweenService = cloneref and cloneref(game:GetService("TweenService")) or game:GetService("TweenService")
local HttpService = cloneref and cloneref(game:GetService("HttpService")) or game:GetService("HttpService")
local ProximityPromptService = cloneref and cloneref(game:GetService("ProximityPromptService")) or game:GetService("ProximityPromptService")
local StarterPlayer = cloneref and cloneref(game:GetService("StarterPlayer")) or game:GetService("StarterPlayer")
local CollectionService = cloneref and cloneref(game:GetService("CollectionService")) or game:GetService("CollectionService")
local service_cache = {} :: {[string]: any}
local get_gc_func = getconnections or get_signal_conns
local Raw_Version = "V1.6.4"
g.Script_Version = Raw_Version .. "-" .. HttpService:GenerateGUID(false):gsub("-", ""):sub(1, 8)
local function easy_wrapper(s)
    local service_map = {
        ["runservice"]             = "RunService",
        ["players"]                = "Players",
        ["userinputservice"]       = "UserInputService",
        ["tweenservice"]           = "TweenService",
        ["httpservice"]            = "HttpService",
        ["marketplaceservice"]     = "MarketplaceService",
        ["coregui"]                = "CoreGui",
        ["starterplayer"]          = "StarterPlayer",
        ["startergui"]             = "StarterGui",
        ["starterpack"]            = "StarterPack",
        ["workspace"]              = "Workspace",
        ["replicatedstorage"]      = "ReplicatedStorage",
        ["chat"]                   = "Chat",
        ["teams"]                  = "Teams",
        ["soundservice"]           = "SoundService",
        ["pathfindingservice"]     = "PathfindingService",
        ["physicsservice"]         = "PhysicsService",
        ["textservice"]            = "TextService",
        ["textchatservice"]        = "TextChatService",
        ["virtualuser"]            = "VirtualUser",
        ["guiservice"]             = "GuiService",
        ["contextactionservice"]   = "ContextActionService",
        ["contentprovider"]        = "ContentProvider",
        ["badgeservice"]           = "BadgeService",
        ["datastoreservice"]       = "DataStoreService",
        ["groupservice"]           = "GroupService",
        ["insertservice"]          = "InsertService",
        ["localizationservice"]    = "LocalizationService",
        ["logservice"]             = "LogService",
        ["memorystoreservice"]     = "MemoryStoreService",
        ["messagingservice"]       = "MessagingService",
        ["notificationservice"]    = "NotificationService",
        ["policyservice"]          = "PolicyService",
        ["socialservice"]          = "SocialService",
        ["stats"]                  = "Stats",
        ["teleportservice"]        = "TeleportService",
        ["vrservice"]              = "VRService",
        ["scriptcontext"]          = "ScriptContext",
        ["rendersettings"]         = "RenderSettings",
        ["selection"]              = "Selection",
        ["testservice"]            = "TestService",
        ["lighting"]               = "Lighting",
        ["collectionservice"]      = "CollectionService",
        ["debris"]                 = "Debris",
        ["geometryservice"]        = "GeometryService",
        ["replicatedfirst"]        = "ReplicatedFirst",
        ["assetservice"]           = "AssetService",
        ["hapticservice"]          = "HapticService",
        ["userservice"]            = "UserService",
        ["proximatepromptservice"] = "ProximityPromptService",
        ["avatareditservice"]      = "AvatarEditorService",
        ["analyticsservice"]       = "AnalyticsService",
    }

    local instance
    local service_name
    if typeof(s) == "Instance" then
        instance = s
    elseif type(s) == "string" then
        local normalized = s:lower():gsub("%s+", "")
        if service_cache[normalized] then return service_cache[normalized] end
        service_name = service_map[normalized]
        if not service_name then
            warn("[easy_wrapper]: unknown service -> " .. tostring(s))
            return nil
        end
        local ok, result = pcall(function() return game:GetService(service_name) end)
        if not ok or not result then
            warn("[easy_wrapper]: GetService failed -> " .. tostring(service_name))
            return nil
        end
        instance = result
    else
        warn("[easy_wrapper]: invalid argument type -> " .. tostring(typeof(s)))
        return nil
    end

    if cloneref and typeof(cloneref) == "function" then
        local ok, cloned = pcall(cloneref, instance)
        if ok and cloned then instance = cloned end
    end

    if service_name then
        service_cache[service_name:lower():gsub("%s+", "")] = instance
        g[service_name] = instance
    end
    return instance
end
wait(0.1)
easy_wrapper("Players")
easy_wrapper("Workspace")
easy_wrapper("HttpService")
easy_wrapper("CoreGui")
easy_wrapper("RunService")
easy_wrapper("UserInputService")
easy_wrapper("TweenService")
easy_wrapper("MarketplaceService")
easy_wrapper("TeleportService")
easy_wrapper("ReplicatedStorage")
easy_wrapper("StarterPlayer")
easy_wrapper("StarterGui")
easy_wrapper("Lighting")
easy_wrapper("CollectionService")
easy_wrapper("TextChatService")
easy_wrapper("SoundService")
easy_wrapper("PathfindingService")
easy_wrapper("GuiService")
easy_wrapper("ContextActionService")
easy_wrapper("Debris")
easy_wrapper("Chat")
easy_wrapper("VRService")
local roblox_hidden_gui_location = nil
local has_gethui = (typeof(gethui) == "function")
local has_gethidden = (typeof(get_hidden_gui) == "function")
if not has_gethui and not has_gethidden and not roblox_hidden_gui_location then
	if not roblox_hidden_gui_location then
		for _, v in ipairs(CoreGui:GetChildren()) do
			if v:IsA("ScreenGui") and v.Name == "RobloxGui" then
				roblox_hidden_gui_location = v
			end
		end
	end
end
wait(0.1)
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
local Window = Midnight:Window({Name = "Flames Hub | Sneaky Thief | "..tostring(g.Script_Version)})
local function hb(t)
    if not t or t <= 0 then RunService.Heartbeat:Wait(); return end
    local ok = pcall(task.wait, t)
    if not ok then RunService.Heartbeat:Wait() end
end

g.blank_F = function(...) return ... end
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

g.Find_Remotes_Folder_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower() == "remotes" then
            return v
        end
    end
    return nil
end

g.Find_Folder_RS = function(folder_name)
    if not folder_name or folder_name == "" then return nil end
    folder_name = folder_name:lower()
    local RemotesFolder = g.Find_Remotes_Folder_RS()
    if not RemotesFolder or not RemotesFolder:IsA("Folder") then return nil end
    for _, v in ipairs(RemotesFolder:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower() == folder_name then
            return v
        end
    end
    return nil
end

g.Find_Replicated_Modules_Folder_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower() == "replicatedmodules" then
            return v
        end
    end
    return nil
end

g.Find_Module_Script_ReplicatedModules_RS = function(module_name)
    local f = g.Find_Replicated_Modules_Folder_RS()
    if not f or not f:IsA("Folder") then return end
    for _, v in ipairs(f:GetDescendants()) do
        if v:IsA("ModuleScript") and v.Name:lower() == module_name:lower() then
            return v
        end
    end
    return nil
end

g.Find_Client_Loose_Loot_Folder_WS = function()
    for _, v in ipairs(Workspace:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("client") and v.Name:lower():find("loose") and v.Name:lower():find("loot") then
            return v
        end
    end
    return nil
end

g.Find_Remote_In_RS = function(folder_name, remote_name)
    if not folder_name or folder_name == "" then return nil end
    if not remote_name or remote_name == "" then return nil end
    remote_name = remote_name:lower()
    local TargetFolder = g.Find_Folder_RS(folder_name)
    if not TargetFolder or not TargetFolder:IsA("Folder") then return nil end
    for _, v in ipairs(TargetFolder:GetChildren()) do
        if v:IsA("RemoteEvent") and v.Name:lower() == remote_name then
            return v
        end
    end
    return nil
end

g.Find_Cutscene_Done_Remote_Event = function() return g.Find_Remote_In_RS("cutscene", "cutscenedone") end
g.Auto_Close_State = {
    enabled = false,
    Close_Thread = nil
}

g.Get_Newspaper_Close_Button = function()
    local PlayerGui = speaker:FindFirstChildOfClass("PlayerGui")
    local PaperGui = PlayerGui and PlayerGui:FindFirstChild("RobberyPaper")
    if not PaperGui or not PaperGui:IsA("ScreenGui") or not PaperGui.Enabled then return nil end
    local Content = PaperGui:FindFirstChild("Content")
    local CloseSlot = Content and Content:FindFirstChild("CloseSlot")
    if not CloseSlot or not CloseSlot:IsA("GuiObject") or not CloseSlot.Visible then return nil end
    local CloseButton = CloseSlot:FindFirstChild("Close")
    if not CloseButton or not CloseButton:IsA("GuiButton") then return nil end
    return CloseButton
end

g.Auto_Close_Newspaper = function(state)
    if state ~= true and state ~= false then return end
    local Manager = g.Auto_Close_State
    if state == Manager.enabled then return end
    if state then
        if not firesignal or typeof(firesignal) ~= "function" then
            g.notify("Error", "Your executor doesn't support firesignal.", 3)
            return
        end

        Manager.enabled = true
        Manager.Close_Thread = task.spawn(function()
            if setthreadidentity and typeof(setthreadidentity) == "function" then pcall(setthreadidentity, 2) end
            while Manager.enabled do
                if speaker:GetAttribute("RobberyPaperState") == "Up" then
                    local CloseButton = g.Get_Newspaper_Close_Button()
                    if CloseButton then
                        local ok, err = pcall(firesignal, CloseButton.Activated)
                        if not ok then warn("Auto Close Newspaper: " .. tostring(err)) end
                        task.wait(0.5)
                    end
                end
                task.wait(0.1)
            end
        end)
    else
        Manager.enabled = false
        if Manager.Close_Thread then
            pcall(task.cancel, Manager.Close_Thread)
            Manager.Close_Thread = nil
        end
    end
end

g.Auto_Skip_State = {
    enabled = false,
    SkipPrompt = nil,
    original_bind = nil,
    wrapped_bind = nil
}

g.Get_Skip_Prompt_Module = function()
    local PromptModule = g.Find_Module_Script_ReplicatedModules_RS("SkipVotePrompt")
    if not PromptModule then return nil end
    local ok, SkipPrompt = pcall(require, PromptModule)
    if not ok or typeof(SkipPrompt) ~= "table" or typeof(SkipPrompt.BindInput) ~= "function" then return nil end
    return SkipPrompt
end

g.Auto_Press_Skip = function(Skip_Bind, press_skip)
    task.spawn(function()
        if setthreadidentity and typeof(setthreadidentity) == "function" then pcall(setthreadidentity, 2) end
        task.wait()
        while g.Auto_Skip_State.enabled == true and Skip_Bind.is_active do
            local ok, err = pcall(press_skip, "action")
            if not ok then
                warn("Auto Skip Cutscenes: " .. tostring(err))
                return
            end
            task.wait(0.25)
        end
    end)
end

g.Auto_Skip_Cutscenes = function(state)
    if state ~= true and state ~= false then return end
    local Manager = g.Auto_Skip_State
    if state == Manager.enabled then return end
    if state then
        local SkipPrompt = g.Get_Skip_Prompt_Module()
        if not SkipPrompt then
            g.notify("Error", "ModuleScript: SkipVotePrompt was not found.", 3)
            return
        end

        local original_bind = SkipPrompt.BindInput
        Manager.enabled = true
        Manager.SkipPrompt = SkipPrompt
        Manager.original_bind = original_bind
        Manager.wrapped_bind = function(action_name, press_skip)
            local unbind_skip = original_bind(action_name, press_skip)
            local Skip_Bind = {is_active = true}
            g.Auto_Press_Skip(Skip_Bind, press_skip)
            return function()
                Skip_Bind.is_active = false
                unbind_skip()
            end
        end
        SkipPrompt.BindInput = Manager.wrapped_bind
    else
        Manager.enabled = false
        if Manager.SkipPrompt and Manager.SkipPrompt.BindInput == Manager.wrapped_bind then
            Manager.SkipPrompt.BindInput = Manager.original_bind
        end
    end
end

g.Get_HideOut_Lot_Model_WS = function()
    for _, v in ipairs(Workspace:GetChildren()) do
        if v:IsA("Model") and v.Name:lower():find("hideout") and v.Name:lower():find("lot") then
            return v
        end
    end
    return nil
end

g.Get_HideOut_Pile_Folder = function()
    local m = g.Get_HideOut_Lot_Model_WS()
    if not m or not m:IsA("Model") then return nil end
    for _, v in ipairs(m:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("unload") and v.Name:lower():find("pile") then
            return v
        end
    end
    return nil
end

g.Find_Request_Pickup_Remote_Event = function() return g.Find_Remote_In_RS("inventory", "requestpickup") end
g.Find_Glow_Spawn_Pad_WS = function()
    for _, v in ipairs(Workspace:GetDescendants()) do
        if v:IsA("Model") and v.Name:lower():find("pad") and v.Parent.Name:lower():find("spawn") then
            return v
        end
    end
    return nil
end

local function GetSackCapacity()
    for _, v in ipairs(LocalPlayer:GetDescendants()) do
        if v:IsA("IntValue") and v.Name:lower():find("sack") and v.Name:lower():find("capacity") then
            return v.Value
        end
    end
    return 0
end

local function Validate_Number(str)
	if tonumber(str) ~= nil or str == "inf" then return true end
	return false
end

g.MovementLockManager = {
	target_walkspeed = 16,
	target_jump_power = 50,
	target_jump_height = 7.2,
	connections = {},
	enabled = false
}

g.MovementLockManager.Set_Walkspeed_Char = function(speed)
	local Manager = g.MovementLockManager
	if not Validate_Number(speed) then speed = Manager.target_walkspeed end
	Manager.target_walkspeed = speed
	local Char = speaker.Character or g.get_char(speaker)
	if not Char or not Char:IsDescendantOf(game) then return end
	local Human = Char and Char:FindFirstChildWhichIsA("Humanoid") or g.get_human(speaker)
	if not Human or not Human.Parent or not Human:IsDescendantOf(game) then return end
	pcall(function() Human.WalkSpeed = speed end)
end

g.MovementLockManager.Set_Jump_Power_Height_Char = function(value)
	local Manager = g.MovementLockManager
	local Use_Jump_Power = StarterPlayer.CharacterUseJumpPower
	if Use_Jump_Power then
		if not Validate_Number(value) then value = Manager.target_jump_power end
		Manager.target_jump_power = value
	else
		if not Validate_Number(value) then value = Manager.target_jump_height end
		Manager.target_jump_height = value
	end

	local Char = speaker.Character or g.get_char(speaker)
	if not Char or not Char:IsDescendantOf(game) then return end
	local Human = Char and Char:FindFirstChildWhichIsA("Humanoid") or g.get_human(speaker)
	if not Human or not Human.Parent or not Human:IsDescendantOf(game) then return end
	if Use_Jump_Power then
		Human.JumpPower = value
	else
		Human.JumpHeight = value
	end
end

g.MovementLockManager.Start_Movement_Lock = function()
	local Manager = g.MovementLockManager
	Manager.enabled = true
	local Char = speaker.Character or g.get_char(speaker)
	if not Char or not Char:IsDescendantOf(game) then return end
	local Human = Char and Char:FindFirstChildWhichIsA("Humanoid") or g.get_human(speaker)
	if not Human or not Human.Parent or not Human:IsDescendantOf(game) then return end
	if Manager.connections.walkspeed then Manager.connections.walkspeed:Disconnect() end
	if Manager.connections.jump then Manager.connections.jump:Disconnect() end
	Manager.connections.walkspeed = Human:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
		if Human.WalkSpeed ~= Manager.target_walkspeed then
			Human.WalkSpeed = Manager.target_walkspeed
		end
	end)

	local Use_Jump_Power = StarterPlayer.CharacterUseJumpPower
	if Use_Jump_Power then
		Manager.connections.jump = Human:GetPropertyChangedSignal("JumpPower"):Connect(function()
			if Human.JumpPower ~= Manager.target_jump_power then
				Human.JumpPower = Manager.target_jump_power
			end
		end)
	else
		Manager.connections.jump = Human:GetPropertyChangedSignal("JumpHeight"):Connect(function()
			if Human.JumpHeight ~= Manager.target_jump_height then
				Human.JumpHeight = Manager.target_jump_height
			end
		end)
	end
end

g.MovementLockManager.Stop_Movement_Lock = function()
	local Manager = g.MovementLockManager
	Manager.enabled = false
	if Manager.connections.walkspeed then
		Manager.connections.walkspeed:Disconnect()
		Manager.connections.walkspeed = nil
	end
	if Manager.connections.jump then
		Manager.connections.jump:Disconnect()
		Manager.connections.jump = nil
	end
end

if getgenv().Character_Added_Movement_Lock_Connection then
    getgenv().Character_Added_Movement_Lock_Connection:Disconnect()
    getgenv().Character_Added_Movement_Lock_Connection = nil
end
wait(0.25)
getgenv().Character_Added_Movement_Lock_Connection = speaker.CharacterAdded:Connect(function()
	if g.MovementLockManager.enabled then
		task.wait(0.1)
		g.MovementLockManager.Start_Movement_Lock()
	end
end)

wait(0.1)
g.MovementLockManager.Start_Movement_Lock()
g.Toggle_Movement_Lock = function(enabled)
	if enabled then
		g.MovementLockManager.Start_Movement_Lock()
	else
		g.MovementLockManager.Stop_Movement_Lock()
	end
end

g.NoClipManager = {
	connections = {},
	enabled = false
}

g.NoClipManager.Start_NoClip = function()
	local Manager = g.NoClipManager
	Manager.enabled = true
	local Char = speaker.Character or g.get_char(speaker)
	if not Char or not Char:IsDescendantOf(game) then return end
	if Manager.connections.stepped then Manager.connections.stepped:Disconnect() end
	if Manager.connections.descendant then Manager.connections.descendant:Disconnect() end
	Manager.connections.stepped = RunService.Stepped:Connect(function()
		if not Manager.enabled then return end
		local CurrentChar = speaker.Character or g.get_char(speaker)
		if not CurrentChar or not CurrentChar:IsDescendantOf(game) then return end
		for _, Part in ipairs(CurrentChar:GetDescendants()) do
			if Part:IsA("BasePart") and Part.CanCollide then
				Part.CanCollide = false
			end
		end
	end)

	Manager.connections.descendant = Char.DescendantAdded:Connect(function(Desc)
		if Manager.enabled and Desc:IsA("BasePart") then
			Desc.CanCollide = false
		end
	end)
end

g.NoClipManager.Stop_NoClip = function()
	local Manager = g.NoClipManager
	Manager.enabled = false
	if Manager.connections.stepped then
		Manager.connections.stepped:Disconnect()
		Manager.connections.stepped = nil
	end
	if Manager.connections.descendant then
		Manager.connections.descendant:Disconnect()
		Manager.connections.descendant = nil
	end

	local Char = speaker.Character or g.get_char(speaker)
	if Char and Char:IsDescendantOf(game) then
		for _, Part in ipairs(Char:GetDescendants()) do
			if Part:IsA("BasePart") then
				Part.CanCollide = true
			end
		end
	end
end

if getgenv().Character_Added_NoClip_Connection then
    getgenv().Character_Added_NoClip_Connection:Disconnect()
    getgenv().Character_Added_NoClip_Connection = nil
end
wait(0.25)
getgenv().Character_Added_NoClip_Connection = speaker.CharacterAdded:Connect(function()
	if g.NoClipManager.enabled then
		task.wait(0.1)
		g.NoClipManager.Start_NoClip()
	end
end)
wait(0.1)
g.Toggle_NoClip = function(enabled)
	if enabled then
		g.NoClipManager.Start_NoClip()
	else
		g.NoClipManager.Stop_NoClip()
	end
end

g.Kill_Remote = function(inst, fake_payload, new_parent)
    if not firesignal or typeof(firesignal) ~= "function" then return end
    if not get_gc_func or typeof(get_gc_func) ~= "function" then return end
    if not inst then return end
    for _, Conn in get_gc_func(inst.OnClientEvent) do Conn:Disable() end
    inst.Parent = new_parent
    if fake_payload then firesignal(inst.OnClientEvent, fake_payload) end
end

g.SuppressNoiseManager = {
    connections = {},
    enabled = false,
    speaker = nil,
    new_parent = nil,
}

g.SuppressNoiseManager.Apply = function()
    local Manager = g.SuppressNoiseManager
    local PersonalNoise = g.Find_Remote_In_RS("stealth", "personalnoise")
    local NoiseEvent = g.Find_Remote_In_RS("stealth", "noiseevent")
    g.Kill_Remote(PersonalNoise, {Level = 0, Threshold = nil}, Manager.new_parent)
    g.Kill_Remote(NoiseEvent, {UserId = Manager.speaker.UserId, Level = 0, Radius = 0}, Manager.new_parent)
    local char = Manager.speaker.Character or g.get_char(Manager.speaker)
    if not char or not char:IsDescendantOf(game or Workspace) then return end
    if Manager.connections.level then Manager.connections.level:Disconnect() end
    if Manager.connections.radius then Manager.connections.radius:Disconnect() end
    char:SetAttribute("NoiseLevel", 0)
    char:SetAttribute("NoiseRadius", 0)
    Manager.connections.level = char:GetAttributeChangedSignal("NoiseLevel"):Connect(function() if Manager.enabled then char:SetAttribute("NoiseLevel", 0) end end)
    Manager.connections.radius = char:GetAttributeChangedSignal("NoiseRadius"):Connect(function() if Manager.enabled then char:SetAttribute("NoiseRadius", 0) end end)
end

g.Suppress_Noise = function(speaker)
    local Manager = g.SuppressNoiseManager
    Manager.enabled = true
    Manager.speaker = speaker
    Manager.Apply()
end

g.Stop_Suppress_Noise = function()
    local Manager = g.SuppressNoiseManager
    Manager.enabled = false
    if Manager.connections.level then Manager.connections.level:Disconnect(); Manager.connections.level = nil end
    if Manager.connections.radius then Manager.connections.radius:Disconnect(); Manager.connections.radius = nil end
end

if getgenv().Suppress_Noise_CharAdded_Conn then
    getgenv().Suppress_Noise_CharAdded_Conn:Disconnect()
    getgenv().Suppress_Noise_CharAdded_Conn = nil
end
wait(0.25)
getgenv().Suppress_Noise_CharAdded_Conn = speaker.CharacterAdded:Connect(function()
    if g.SuppressNoiseManager.enabled then
        task.wait(0.1)
        g.SuppressNoiseManager.Apply()
    end
end)

getgenv().Punch_Aura_Toggle = false
g.Punch_Aura = function(state)
    if state ~= true and state ~= false then return end
    if state then
        local Punch = g.Find_Remote_In_RS("combat", "punch")
        if not Punch or not Punch:IsA("RemoteEvent") then return end
        getgenv().Punch_Aura_Toggled = true
        g.Punch_Aura_Thread_Main = task.spawn(function()
            while getgenv().Punch_Aura_Toggled == true do
                task.wait(0)
                Punch:FireServer({hand = "Left", look = Vector3.new(0.98424786329269409, 0.1232120543718338, -0.12678726017475128)})
                task.wait(0.1)
                Punch:FireServer({hand = "Right", look = Vector3.new(0.98837697505950928, -0.10739080607891083, 0.10760161280632019)})
            end
            g.Punch_Aura_Thread_Main = nil
        end)
    else
        getgenv().Punch_Aura_Toggled = false
        pcall(function() task.cancel(g.Punch_Aura_Thread_Main) end)
        g.Punch_Aura_Thread_Main = nil
    end
end

if getgenv().Hide_Anywhere_Toggled then getgenv().Hide_Anywhere_Toggled = false end
g.Hide_Anywhere = function(state)
    if state ~= true and state ~= false then return end
    if state then
        getgenv().Hide_Anywhere_Toggled = true
        g.Hide_Anywhere_Thread_Main = task.spawn(function()
            while getgenv().Hide_Anywhere_Toggled == true do
                task.wait(0.1)
                LocalPlayer:SetAttribute("HidingSpot", "Bush")
                task.wait(0.1)
                LocalPlayer:SetAttribute("HidingKind", "Bush")
            end
            g.Hide_Anywhere_Thread_Main = nil
        end)
    else
        getgenv().Hide_Anywhere_Toggled = false
        pcall(function() task.cancel(g.Hide_Anywhere_Thread_Main) end)
        g.Hide_Anywhere_Thread_Main = nil
        LocalPlayer:SetAttribute("HidingSpot", nil)
        LocalPlayer:SetAttribute("HidingKind", nil)
    end
end

g.Item_ESP_Rarity_Colors = {
    Junk = Color3.fromRGB(20, 20, 20),
    Common = Color3.fromRGB(80, 220, 120),
    Uncommon = Color3.fromRGB(80, 160, 255),
    Rare = Color3.fromRGB(230, 200, 60),
    Exceptional = Color3.fromRGB(160, 60, 220),
}

local function Is_Basement_Key(Container)
	local Lower_Name = Container.Name:lower()
	return Lower_Name:find("basement") ~= nil and Lower_Name:find("key") ~= nil
end

local Camera = Workspace.CurrentCamera
g.Item_ESP_Toggled = false
g.Item_ESP_Boxes = {}
local function Create_Box()
	local Box = Drawing.new("Square")
	Box.Thickness = 1
	Box.Filled = false
	Box.Visible = false
	return Box
end

g.Item_ESP = function(state)
    if state ~= true and state ~= false then return end
    if state then
        if g.Item_ESP_Toggled then return end
        g.Item_ESP_Toggled = true

        g.Item_ESP_Thread_Main = task.spawn(function()
            while g.Item_ESP_Toggled == true do
                local LootFolder = Workspace:FindFirstChild("_ClientLooseLoot")
                local Seen = {}

                if LootFolder and LootFolder:IsA("Folder") then
                    for _, Container in ipairs(LootFolder:GetChildren()) do
                        if Container:IsA("Model") or Container:IsA("Tool") then
                            local Chip = Container:FindFirstChild("LootChip", true)
                            if Chip and Chip:IsA("BillboardGui") then
                                local TargetPart
                                if Container:IsA("Model") then
                                    TargetPart = Container.PrimaryPart or Container:FindFirstChildWhichIsA("BasePart", true)
                                else
                                    TargetPart = Container:FindFirstChildWhichIsA("BasePart", true)
                                end

                                if TargetPart then
                                    Seen[Container] = true
                                    local Box = g.Item_ESP_Boxes[Container]
                                    if not Box then
                                        Box = Create_Box()
                                        g.Item_ESP_Boxes[Container] = Box
                                    end

                                    local ScreenPos, OnScreen = Camera:WorldToViewportPoint(TargetPart.Position)
                                    if OnScreen and ScreenPos.Z > 0 then
                                        local Size = math.clamp(400 / ScreenPos.Z, 9, 43)
                                        local Color
                                        if Is_Basement_Key(Container) then
                                            local Hue = (tick() % 3) / 3
                                            Color = Color3.fromHSV(Hue, 1, 1)
                                        else
                                            local Rarity = Container:GetAttribute("Rarity")
                                            Color = g.Item_ESP_Rarity_Colors[Rarity] or Color3.fromRGB(0, 255, 0)
                                        end
                                        Box.Color = Color
                                        Box.Size = Vector2.new(Size, Size)
                                        Box.Position = Vector2.new(ScreenPos.X - Size / 2, ScreenPos.Y - Size / 2)
                                        Box.Visible = true
                                    else
                                        Box.Visible = false
                                    end
                                end
                            end
                        end
                    end
                end

                for Container, Box in pairs(g.Item_ESP_Boxes) do
                    if not Seen[Container] or not Container.Parent then
                        Box:Remove()
                        g.Item_ESP_Boxes[Container] = nil
                    end
                end
                task.wait(0)
            end
            for _, Box in pairs(g.Item_ESP_Boxes) do Box:Remove() end
            g.Item_ESP_Boxes = {}
            g.Item_ESP_Thread_Main = nil
        end)
    else
        g.Item_ESP_Toggled = false
    end
end

g.Get_All_NPCs = function()
    local Npcs = {}
    for _, v in ipairs(Workspace:GetChildren()) do
        if v:IsA("Model") and v.Name:match("^NPC_SpawnPart_%d+$") then
            table.insert(Npcs, v)
        end
    end
    return Npcs
end

if getgenv().NPC_ESP_Toggled then getgenv().NPC_ESP_Toggled = false end
getgenv().NPC_ESP_Toggled = false
g.NPC_ESP_Boxes = {}
g.NPC_ESP = function(state)
    if state ~= true and state ~= false then return end
    if state then
        if g.NPC_ESP_Toggled then return end
        getgenv().NPC_ESP_Toggled = true
        g.NPC_ESP_Thread_Main = task.spawn(function()
            while getgenv().NPC_ESP_Toggled == true do
                local Seen = {}
                for _, Npc in ipairs(g.Get_All_NPCs()) do
                    Seen[Npc] = true
                    local Box = g.NPC_ESP_Boxes[Npc]
                    if not Box then
                        Box = Create_Box()
                        g.NPC_ESP_Boxes[Npc] = Box
                    end

                    local Cf, Size
                    local ok = pcall(function() Cf, Size = Npc:GetBoundingBox() end)
                    if ok and Cf then
                        local Top = Cf.Position + Vector3.new(0, Size.Y / 2, 0)
                        local Bottom = Cf.Position - Vector3.new(0, Size.Y / 2, 0)
                        local TopPos, TopOn = Camera:WorldToViewportPoint(Top)
                        local BotPos, BotOn = Camera:WorldToViewportPoint(Bottom)
                        if TopOn and BotOn and TopPos.Z > 0 then
                            local Height = math.abs(TopPos.Y - BotPos.Y)
                            local Width = Height * 0.6
                            Box.Color = Color3.fromRGB(255, 0, 0)
                            Box.Size = Vector2.new(Width, Height)
                            Box.Position = Vector2.new(BotPos.X - Width / 2, TopPos.Y)
                            Box.Visible = true
                        else
                            Box.Visible = false
                        end
                    else
                        Box.Visible = false
                    end
                end

                for Npc, Box in pairs(g.NPC_ESP_Boxes) do
                    if not Seen[Npc] or not Npc.Parent then
                        Box:Remove()
                        g.NPC_ESP_Boxes[Npc] = nil
                    end
                end
                task.wait(0)
            end
            for _, Box in pairs(g.NPC_ESP_Boxes) do Box:Remove() end
            g.NPC_ESP_Boxes = {}
            g.NPC_ESP_Thread_Main = nil
        end)
    else
        getgenv().NPC_ESP_Toggled = false
    end
end

if getgenv().NPC_No_Awareness_Toggled then getgenv().NPC_No_Awareness_Toggled = false end
g.No_Awareness_Toggle_UI = nil
g.Turn_Off_No_Awareness = function()
    local ToggleUI = g.No_Awareness_Toggle_UI
    if ToggleUI and typeof(ToggleUI) == "table" and ToggleUI.Set and typeof(ToggleUI.Set) == "function" then
        pcall(function() ToggleUI:Set(false) end)
    end
    if getgenv().NPC_No_Awareness_Toggled then g.NPC_No_Awareness(false) end
end

g.NPC_No_Awareness = function(state)
    if state ~= true and state ~= false then return end
    if state and g.Auto_Farm_Running() then
        g.Turn_Off_No_Awareness()
        g.notify("Warning", "No Awareness stays off while Auto Farm is running, it hides who noticed you.", 5)
        return
    end
    if state then
        getgenv().NPC_No_Awareness_Toggled = true
        g.NPC_No_Awareness_Connections = {}
        local function WireNpc(Npc)
            if g.NPC_No_Awareness_Connections[Npc] then return end
            Npc:SetAttribute("NpcAwareness", 0)
            Npc:SetAttribute("NpcAwarenessPhase", 0)
            Npc:SetAttribute("NpcSpotted", false)
            local Conns = {}
            table.insert(Conns, Npc:GetAttributeChangedSignal("NpcAwareness"):Connect(function()
                Npc:SetAttribute("NpcAwareness", 0)
            end))
            
            table.insert(Conns, Npc:GetAttributeChangedSignal("NpcAwarenessPhase"):Connect(function()
                Npc:SetAttribute("NpcAwarenessPhase", 0)
            end))

            table.insert(Conns, Npc:GetAttributeChangedSignal("NpcSpotted"):Connect(function()
                Npc:SetAttribute("NpcSpotted", false)
            end))
            g.NPC_No_Awareness_Connections[Npc] = Conns
        end

        g.NPC_No_Awareness_Thread_Main = task.spawn(function()
            while getgenv().NPC_No_Awareness_Toggled == true do
                for _, Npc in ipairs(g.Get_All_NPCs()) do WireNpc(Npc) end
                task.wait(0.1)
            end
        end)
    else
        getgenv().NPC_No_Awareness_Toggled = false
        pcall(function() task.cancel(g.NPC_No_Awareness_Thread_Main) end)
        g.NPC_No_Awareness_Thread_Main = nil
        if g.NPC_No_Awareness_Connections then
            for _, Conns in pairs(g.NPC_No_Awareness_Connections) do
                for _, Conn in ipairs(Conns) do
                    Conn:Disconnect()
                end
            end
        end
        g.NPC_No_Awareness_Connections = nil
    end
end

g.No_Wanted_Stars = function()
    Workspace:SetAttribute("WantedStars", 0)
    Workspace:SetAttribute("PoliceSearchTotal", 0)
    Workspace:SetAttribute("PoliceSearchEndsAt", nil)
    Workspace:SetAttribute("PoliceSearchLeft", 0)
    Workspace:SetAttribute("PoliceSearchPaused", false)
end

g.NPC_Spot_Report = function()
    local NPCSpotReport = g.Find_Remote_In_RS("stealth", "npcspotreport")
    if not NPCSpotReport or not NPCSpotReport:IsA("RemoteEvent") then return end
    for _, Npc in ipairs(g.Get_All_NPCs()) do
        local NpcId = Npc:GetAttribute("NpcId")
        if NpcId ~= nil then NPCSpotReport:FireServer({npcId = NpcId}) end
    end
end

g.Find_Spotting_Director_Module_Script_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("ModuleScript") and v.Name:lower():find("spotting") and v.Name:lower():find("director") and v.Parent.Name:lower():find("shared") then
            return v
        end
    end
    return nil
end

g.Anti_Spot_State = {
    enabled = false,
    original_raycast = nil,
    original_cone = nil,
    thread = nil
}

g.Anti_Spot_From_NPC = function(state)
    if state ~= true and state ~= false then return end
    local Manager = g.Anti_Spot_State
    if state == Manager.enabled then return end
    if state then
        Manager.enabled = true
        Manager.thread = task.spawn(function()
            while Manager.enabled do
                local Spotting_Director = g.Find_Spotting_Director_Module_Script_RS()
                if Spotting_Director and Spotting_Director:IsA("ModuleScript") and require and typeof(require) == "function" then
                    local ok, SpottingDirector = pcall(require, Spotting_Director)
                    if ok and typeof(SpottingDirector) == "table" and typeof(SpottingDirector.Detection) == "table" then
                        local Detection = SpottingDirector.Detection
                        if typeof(Detection.PiercingRaycastVisible) == "function" and Detection.PiercingRaycastVisible ~= Manager.original_raycast then
                            if not Manager.original_raycast then
                                Manager.original_raycast = Detection.PiercingRaycastVisible
                            end
                            Detection.PiercingRaycastVisible = function() return false end
                        end
                        if typeof(Detection.IsWithinCone) == "function" and Detection.IsWithinCone ~= Manager.original_cone then
                            if not Manager.original_cone then
                                Manager.original_cone = Detection.IsWithinCone
                            end
                            Detection.IsWithinCone = function() return false end
                        end
                    end
                end
                task.wait(0.5)
            end

            local Spotting_Director = g.Find_Spotting_Director_Module_Script_RS()
            if Spotting_Director and require then
                local ok, SpottingDirector = pcall(require, Spotting_Director)
                if ok and typeof(SpottingDirector) == "table" and typeof(SpottingDirector.Detection) == "table" then
                    if Manager.original_raycast then
                        SpottingDirector.Detection.PiercingRaycastVisible = Manager.original_raycast
                    end
                    if Manager.original_cone then
                        SpottingDirector.Detection.IsWithinCone = Manager.original_cone
                    end
                end
            end
            Manager.original_raycast = nil
            Manager.original_cone = nil
            Manager.thread = nil
        end)
    else
        Manager.enabled = false
    end
end

g.Set_Inventory_Constant = function(key, value)
    if typeof(key) ~= "string" or key == "" then return end
    if require and typeof(require) == "function" then
        local ModuleScript = g.Find_Module_Script_ReplicatedModules_RS("inventoryconstants")
        if not ModuleScript or not ModuleScript:IsA("ModuleScript") then return end
        local success, InventoryConstants = pcall(require, ModuleScript)
        if not success or typeof(InventoryConstants) ~= "table" then return end
        InventoryConstants[key] = value
    end
end

getgenv().Inventory_Constant_Loops = getgenv().Inventory_Constant_Loops or {}
wait(0.1)
g.Loop_Set_Inventory_Constant = function(state, key, value)
    if state ~= true and state ~= false then return end
    if state then
        getgenv().Inventory_Constant_Loops[key] = true
        task.spawn(function()
            while getgenv().Inventory_Constant_Loops[key] == true do
                g.Set_Inventory_Constant(key, value)
                task.wait(0.5)
            end
        end)
    else
        getgenv().Inventory_Constant_Loops[key] = false
    end
end

g.Set_Target_Walkspeed = function(value)
	local Manager = g.MovementLockManager
	Manager.target_walkspeed = value
	Manager.Set_Walkspeed_Char(value)
end

g.Fast_Walk_Speed = function(enabled)
	local speed = enabled and 50 or 16
	g.Set_Target_Walkspeed(speed)
end

g.Get_Item_Position = function(Container)
    if Container:IsA("Model") then
        local Primary = Container.PrimaryPart or Container:FindFirstChildWhichIsA("BasePart", true)
        if Primary then return Primary.Position end
    elseif Container:IsA("Tool") then
        local Handle = Container:FindFirstChild("Handle") or Container:FindFirstChildWhichIsA("BasePart", true)
        if Handle then return Handle.Position end
    elseif Container:IsA("BasePart") then
        return Container.Position
    end
    return nil
end

g.Get_Character_Position = function()
    local Character = speaker.Character or g.get_char(speaker)
    if not Character or not Character:IsDescendantOf(game or Workspace) then return nil end
    local Root = Character and Character:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    if not Root or not Root.Parent then return nil end
    return Root.Position
end

getgenv().Auto_Sack_Cycle_Toggled = false
g.Auto_Farm_Skip = {}
g.Auto_Farm_Skip_Reasons = {}
g.Auto_Farm_Heavy_Rejects = {}
g.Auto_Farm_Status_After = 0
g.Auto_Farm_Last_Reject = nil
g.Auto_Farm_Fail_Points = {}
g.Auto_Farm_Stuck_Held = 0
g.Auto_Farm_Clear_Since = nil
g.Auto_Farm_Rechecked = false
g.Auto_Farm_Leave_After = 0
g.Auto_Farm_House_Epoch = nil
g.Auto_Farm_Hide_Point = nil
g.Auto_Farm_Cops_Epoch = nil
g.Auto_Farm_Hold_Conn = nil
g.Auto_Farm_Police_At = nil
g.Auto_Farm_Cops_Banked = false
g.Auto_Farm_Alarm_Conns = {}
g.Laser_Retry_After = 0
g.Laser_House_Spent = false
getgenv().Auto_Leave_House = true
getgenv().Auto_Hack_Lasers = true
getgenv().Auto_Crack_Vault = true
g.Vault_Retry_After = 0
g.Vault_Crack_Until = nil
getgenv().Auto_Farm_Reject_Counts = {}
g.Auto_Farm_Running = function() return getgenv().Auto_Sack_Cycle_Toggled == true end
g.Find_Inventory_Snapshot_Remote_Function = function()
    local Folder = g.Find_Folder_RS("inventory")
    if not Folder or not Folder:IsA("Folder") then return nil end
    for _, v in ipairs(Folder:GetChildren()) do
        if v:IsA("RemoteFunction") and v.Name:lower() == "requestinventorysnapshot" then
            return v
        end
    end
    return nil
end

g.Get_Sack_Slots = function()
    local SnapshotRemote = g.Find_Inventory_Snapshot_Remote_Function()
    if not SnapshotRemote then return nil, nil, 0 end
    local ok, Snapshot = pcall(function() return SnapshotRemote:InvokeServer() end)
    if not ok or typeof(Snapshot) ~= "table" or typeof(Snapshot.sack) ~= "table" then return nil, nil, 0 end
    local used_slots = tonumber(Snapshot.sack.usedSlots)
    local max_slots = tonumber(Snapshot.sack.maxSlots) or GetSackCapacity()
    if not used_slots then return nil, nil, 0 end
    local held_count = 0
    local Toolbar = typeof(Snapshot.toolbar) == "table" and Snapshot.toolbar.items
    if typeof(Toolbar) == "table" then
        for _, Entry in pairs(Toolbar) do
            if typeof(Entry) == "table" and g.Is_Held_Loot(Entry.id) then held_count += 1 end
        end
    end
    return used_slots, max_slots, held_count
end

g.Auto_Farm_Release_Hold = function()
    if g.Auto_Farm_Hold_Conn then g.Auto_Farm_Hold_Conn:Disconnect() end
    g.Auto_Farm_Hold_Conn = nil
end

g.Auto_Farm_Hold_At = function(position)
    g.Auto_Farm_Release_Hold()
    g.Auto_Farm_Hold_Conn = RunService.Heartbeat:Connect(function()
        local Char = speaker.Character
        local Root = Char and Char:FindFirstChild("HumanoidRootPart")
        if not Root or not Root.Parent then return end
        Char:PivotTo(CFrame.new(position))
        Root.AssemblyLinearVelocity = Vector3.zero
    end)
end

g.Auto_Farm_Move_To = function(position)
    g.Auto_Farm_Release_Hold()
    local Char = speaker.Character or g.get_char(speaker)
    if not Char or not Char:IsDescendantOf(game or Workspace) then return false end
    local Root = Char and Char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    if not Root or not Root.Parent then return false end
    Char:PivotTo(CFrame.new(position))
    Root.AssemblyLinearVelocity = Vector3.zero
    return true
end

g.Auto_Farm_Is_Skipped = function(key)
    local skip_until = g.Auto_Farm_Skip[key]
    return skip_until ~= nil and os.clock() < skip_until
end

g.Auto_Farm_Note = function(reason)
    local Counts = getgenv().Auto_Farm_Reject_Counts
    reason = tostring(reason)
    Counts[reason] = (Counts[reason] or 0) + 1
end

g.Auto_Farm_Status = function(message)
    if os.clock() < g.Auto_Farm_Status_After then return end
    g.Auto_Farm_Status_After = os.clock() + 3
    g.notify("Warning", message, 3)
end

g.Loot_Constants_Module = nil
g.Get_Loot_Constants = function()
    if g.Loot_Constants_Module ~= nil then return g.Loot_Constants_Module or nil end
    local Module = ReplicatedStorage
    for _, child_name in ipairs({"ReplicatedModules", "Shared", "LootDirector", "LootConstants"}) do
        Module = Module and Module:FindFirstChild(child_name)
    end
    if not Module or not Module:IsA("ModuleScript") then return nil end
    local ok, Constants = pcall(require, Module)
    g.Loot_Constants_Module = ok and typeof(Constants) == "table" and Constants or false
    return g.Loot_Constants_Module or nil
end

g.Is_Held_Loot = function(item_id)
    local LootConstants = g.Get_Loot_Constants()
    local Items = LootConstants and LootConstants.ItemById
    local Item = typeof(Items) == "table" and Items[item_id]
    if typeof(Item) == "table" then return Item.heldLoot == true end
    return item_id == "camera"
end

g.Fallback_Lift_Levels = {
    shipping_crate = 1,
    big_tv = 1,
    wall_tv = 1,
    boxed_smart_tv = 1,
    flatscreen_tv = 1,
    desktop_pc = 1,
    telescope = 1,
    metal_guitar = 1,
    gold_bar = 2,
    master_painting = 2,
    home_safe = 4,
    tall_safe = 5
}

g.Get_Needed_Strength = function(item_id)
    local LootConstants = g.Get_Loot_Constants()
    local needed_level = nil
    if LootConstants and typeof(LootConstants.LiftLevelFor) == "function" then
        local ok, level = pcall(LootConstants.LiftLevelFor, item_id)
        needed_level = ok and tonumber(level) or nil
    end
    needed_level = needed_level or g.Fallback_Lift_Levels[item_id] or 0
    return math.max(needed_level, g.Auto_Farm_Heavy_Rejects[item_id] or 0)
end

g.Can_Lift_Item = function(item_id)
    local strength_level = tonumber(speaker:GetAttribute("SkillLiftLevel"))
    local needed_level = g.Get_Needed_Strength(item_id)
    return strength_level == nil or strength_level >= needed_level, needed_level
end

g.Auto_Farm_Settle_Time = function()
    local ok, ping = pcall(function() return speaker:GetNetworkPing() end)
    return math.clamp(0.25 + (ok and tonumber(ping) or 0) * 2, 0.3, 0.8)
end

g.Auto_Farm_Path_Clear = function(from_position, to_position, Ignore_List, see_through)
    local Params = RaycastParams.new()
    Params.FilterType = Enum.RaycastFilterType.Exclude
    Params.RespectCanCollide = true
    local Ignored = table.clone(Ignore_List)
    for _ = 1, 6 do
        Params.FilterDescendantsInstances = Ignored
        local Hit = Workspace:Raycast(from_position, to_position - from_position, Params)
        if not Hit then return true end
        if not see_through or Hit.Instance.Transparency < 0.5 then return false end
        table.insert(Ignored, Hit.Instance)
    end
    return false
end

g.Auto_Farm_Get_Watchers = function()
    local Watchers, Seen = {}, {}
    for _, List in ipairs({g.Get_All_NPCs(), CollectionService:GetTagged("StealthNPC")}) do
        for _, Npc in ipairs(List) do
            if not Seen[Npc] and Npc:IsA("Model") and Npc:IsDescendantOf(Workspace) then
                Seen[Npc] = true
                table.insert(Watchers, Npc)
            end
        end
    end
    return Watchers
end

g.Auto_Farm_Alert_Reactions = {
    Suspicious = true,
    Recognising = true,
    Searching = true,
    Alert = true,
    Calling = true,
    Embarrassed = true,
    Angry = true
}

g.Auto_Farm_Awareness_Log = setmetatable({}, {__mode = "k"})

g.Auto_Farm_Is_Npc_Alerted = function(Npc)
    local reaction = Npc:GetAttribute("NpcReaction")
    if reaction ~= nil and g.Auto_Farm_Alert_Reactions[reaction] then return true end
    local awareness = tonumber(Npc:GetAttribute("NpcAwareness")) or 0
    local Last_Entry = g.Auto_Farm_Awareness_Log[Npc]
    if not Last_Entry or Last_Entry.awareness ~= awareness then
        Last_Entry = {awareness = awareness, changed_at = os.clock()}
        g.Auto_Farm_Awareness_Log[Npc] = Last_Entry
    end
    if awareness <= 0 then return false end
    if awareness <= 0.1 and Npc:GetAttribute("NpcAwarenessPhase") ~= 0 then return false end
    return os.clock() - Last_Entry.changed_at < 4
end

g.Auto_Farm_Is_Alerted = function()
    local is_alerted = false
    for _, Npc in ipairs(g.Auto_Farm_Get_Watchers()) do
        if g.Auto_Farm_Is_Npc_Alerted(Npc) then is_alerted = true end
    end
    return is_alerted
end

g.Auto_Farm_Is_Seen_At = function(position)
    local head_position = position + Vector3.new(0, 1.5, 0)
    local Body_Points = {head_position, position, position - Vector3.new(0, 2.6, 0)}
    for _, Npc in ipairs(g.Auto_Farm_Get_Watchers()) do
        local NpcRoot = Npc:FindFirstChild("HumanoidRootPart")
        local NpcHead = Npc:FindFirstChild("Head") or NpcRoot
        if NpcRoot and NpcHead then
            local eye_position = NpcHead.Position
            local offset = head_position - eye_position
            local distance = offset.Magnitude
            if distance < 11 then return true end
            local facing = math.max(NpcRoot.CFrame.LookVector:Dot(offset.Unit), NpcHead.CFrame.LookVector:Dot(offset.Unit))
            if distance < 14 and (facing > -0.5 or Npc:GetAttribute("RoutinePhase") ~= "Perform") then return true end
            if distance <= 120 and Npc:GetAttribute("NpcReaction") ~= "Sleep" then
                if facing >= (distance <= 20 and 0 or 0.3) then
                    local Ignore_List = {Npc, speaker.Character}
                    for _, body_position in ipairs(Body_Points) do
                        if g.Auto_Farm_Path_Clear(eye_position, body_position, Ignore_List, true) then return true end
                    end
                end
            end
        end
    end
    return false
end

g.Find_Laser_Field = function()
    local TwistProps = Workspace:FindFirstChild("RunTwistProps")
    local LaserField = TwistProps and TwistProps:FindFirstChild("LaserField")
    if not LaserField or not LaserField:IsA("Model") then return nil end
    return LaserField
end

g.Laser_On_States = {
    Armed = true,
    Arming = true,
    Tripped = true
}

g.Get_Laser_Pause_Left = function()
    local LaserField = g.Find_Laser_Field()
    if not LaserField or LaserField:GetAttribute("State") ~= "Paused" then return nil end
    return (tonumber(LaserField:GetAttribute("StateUntil")) or 0) - Workspace:GetServerTimeNow()
end

g.Are_Lasers_On = function()
    local LaserField = g.Find_Laser_Field()
    if not LaserField then return false end
    local pause_left = g.Get_Laser_Pause_Left()
    if pause_left then return pause_left < 6 end
    return g.Laser_On_States[LaserField:GetAttribute("State")] == true
end

g.Get_Laser_Beams = function()
    local Beams = {}
    local LaserField = g.Find_Laser_Field()
    local NodeFolder = LaserField and LaserField:FindFirstChild("Nodes")
    if not NodeFolder then return Beams end
    for _, Node in ipairs(NodeFolder:GetChildren()) do
        local Partner = Node:FindFirstChild("Partner")
        local PartnerNode = Partner and Partner:IsA("ObjectValue") and Partner.Value
        if PartnerNode and PartnerNode:IsA("PVInstance") and Node:IsA("PVInstance") then
            table.insert(Beams, {start_position = Node:GetPivot().Position, end_position = PartnerNode:GetPivot().Position})
        end
    end
    return Beams
end

g.Is_Near_Laser_Beam = function(position, Beams)
    for _, Beam in ipairs(Beams) do
        local flat_start = Vector3.new(Beam.start_position.X, 0, Beam.start_position.Z)
        local flat_line = Vector3.new(Beam.end_position.X, 0, Beam.end_position.Z) - flat_start
        local flat_offset = Vector3.new(position.X, 0, position.Z) - flat_start
        local line_length = flat_line:Dot(flat_line)
        local along = line_length > 0.001 and math.clamp(flat_offset:Dot(flat_line) / line_length, 0, 1) or 0
        if (flat_offset - flat_line * along).Magnitude < 2.5 and math.abs(position.Y - Beam.start_position.Y) < 12 then return true end
    end
    return false
end

g.Auto_Farm_Active_Beams = function()
    local LaserField = g.Find_Laser_Field()
    if not LaserField or LaserField:GetAttribute("State") == "Unpowered" then return {} end
    if LaserField:GetAttribute("State") == "Paused" and not g.Are_Lasers_On() then return {} end
    return g.Get_Laser_Beams()
end

g.Is_In_Laser_Room = function(position)
    local Beams = g.Get_Laser_Beams()
    if #Beams == 0 then return false end
    local low_x, high_x, low_z, high_z = math.huge, -math.huge, math.huge, -math.huge
    for _, Beam in ipairs(Beams) do
        for _, beam_position in ipairs({Beam.start_position, Beam.end_position}) do
            low_x, high_x = math.min(low_x, beam_position.X), math.max(high_x, beam_position.X)
            low_z, high_z = math.min(low_z, beam_position.Z), math.max(high_z, beam_position.Z)
        end
    end
    if position.X < low_x - 1 or position.X > high_x + 1 or position.Z < low_z - 1 or position.Z > high_z + 1 then return false end
    return math.abs(position.Y - Beams[1].start_position.Y) < 12
end

g.Is_Behind_Lasers = function(Container)
    if not g.Find_Laser_Field() then return false end
    if g.Auto_Farm_Skip_Reasons[Container:GetAttribute("SourceNode")] == "Guarded" then return true end
    local item_position = g.Get_Item_Position(Container)
    return item_position ~= nil and g.Is_In_Laser_Room(item_position)
end

g.Auto_Farm_Loot_Ignore_List = function(Openable)
    local Ignore_List = CollectionService:GetTagged("LooseLootNode")
    table.insert(Ignore_List, speaker.Character)
    table.insert(Ignore_List, g.Find_Client_Loose_Loot_Folder_WS())
    if Openable then
        local Furniture = Openable.Parent
        table.insert(Ignore_List, Openable)
        if Furniture and Furniture ~= Workspace and Furniture:IsA("Model") then
            local furniture_size = Furniture:GetExtentsSize()
            if math.max(furniture_size.X, furniture_size.Y, furniture_size.Z) <= 40 then table.insert(Ignore_List, Furniture) end
        end
    end
    return Ignore_List
end

g.Auto_Farm_Find_Spots = function(target_position, max_reach, Sight_Ignore_List)
    local Spots, was_seen = {}, false
    local Body_Ignore_List = {speaker.Character, g.Find_Client_Loose_Loot_Folder_WS()}
    local FloorParams = RaycastParams.new()
    FloorParams.FilterType = Enum.RaycastFilterType.Exclude
    FloorParams.RespectCanCollide = true
    FloorParams.FilterDescendantsInstances = Body_Ignore_List
    local BodyParams = OverlapParams.new()
    BodyParams.FilterType = Enum.RaycastFilterType.Exclude
    BodyParams.RespectCanCollide = true
    BodyParams.MaxParts = 1
    BodyParams.FilterDescendantsInstances = Body_Ignore_List
    local Laser_Beams = g.Auto_Farm_Active_Beams()
    for _, radius in ipairs({2.5, 4, 5.5, 7.5, 9.5}) do
        for step = 0, 7 do
            local angle = math.rad(step * 45)
            local probe_position = target_position + Vector3.new(math.cos(angle) * radius, 1, math.sin(angle) * radius)
            local FloorHit = Workspace:Raycast(probe_position, Vector3.new(0, -14, 0), FloorParams)
            if FloorHit then
                local stand_position = FloorHit.Position + Vector3.new(0, 3.1, 0)
                local head_position = stand_position + Vector3.new(0, 1.5, 0)
                local in_reach = (stand_position - target_position).Magnitude <= max_reach
                if in_reach and not g.Is_Near_Laser_Beam(stand_position, Laser_Beams) and #Workspace:GetPartBoundsInBox(CFrame.new(stand_position), Vector3.new(2, 4.2, 2), BodyParams) == 0 and g.Auto_Farm_Path_Clear(head_position, target_position, Sight_Ignore_List) then
                    if g.Auto_Farm_Is_Seen_At(stand_position) then
                        was_seen = true
                    else
                        table.insert(Spots, stand_position)
                        if #Spots >= 4 then return Spots, was_seen end
                    end
                end
            end
        end
    end
    return Spots, was_seen
end

g.Auto_Farm_Find_Tight_Spots = function(target_position, max_reach, Sight_Ignore_List)
    local Clear_Spots, Blocked_Spots, Air_Spots, was_seen = {}, {}, {}, false
    local Body_Ignore_List = {speaker.Character, g.Find_Client_Loose_Loot_Folder_WS()}
    local FloorParams = RaycastParams.new()
    FloorParams.FilterType = Enum.RaycastFilterType.Exclude
    FloorParams.RespectCanCollide = true
    FloorParams.FilterDescendantsInstances = Body_Ignore_List
    local BodyParams = OverlapParams.new()
    BodyParams.FilterType = Enum.RaycastFilterType.Exclude
    BodyParams.RespectCanCollide = true
    BodyParams.MaxParts = 1
    BodyParams.FilterDescendantsInstances = Body_Ignore_List
    local Near_Params = RaycastParams.new()
    Near_Params.FilterType = Enum.RaycastFilterType.Exclude
    Near_Params.RespectCanCollide = true
    Near_Params.FilterDescendantsInstances = Sight_Ignore_List
    local Laser_Beams = g.Auto_Farm_Active_Beams()
    local function add_spot(stand_position, needs_hold)
        if (stand_position - target_position).Magnitude > max_reach or g.Is_Near_Laser_Beam(stand_position, Laser_Beams) then return end
        local body_size = needs_hold and Vector3.new(1, 2, 1) or Vector3.new(1.2, 3.6, 1.2)
        if #Workspace:GetPartBoundsInBox(CFrame.new(stand_position), body_size, BodyParams) > 0 then return end
        local head_position = stand_position + Vector3.new(0, 1.5, 0)
        local SightHit = Workspace:Raycast(head_position, target_position - head_position, Near_Params)
        if SightHit and (needs_hold or (SightHit.Position - target_position).Magnitude > 3.5) then return end
        local List = needs_hold and Air_Spots or SightHit and Blocked_Spots or Clear_Spots
        if #List >= 4 then return end
        for _, Spot in ipairs(List) do
            if (Spot.position - stand_position).Magnitude < 1 then return end
        end
        if g.Auto_Farm_Is_Seen_At(stand_position) then
            was_seen = true
            return
        end
        table.insert(List, {position = stand_position, needs_hold = needs_hold})
    end

    for _, radius in ipairs({1.5, 3, 4.5, 6, 8, 10, 11.5}) do
        for step = 0, 15 do
            local angle = math.rad(step * 22.5)
            local flat_offset = Vector3.new(math.cos(angle) * radius, 0, math.sin(angle) * radius)
            for _, probe_height in ipairs({4, 1, -2}) do
                local FloorHit = Workspace:Raycast(target_position + flat_offset + Vector3.new(0, probe_height, 0), Vector3.new(0, -14, 0), FloorParams)
                if FloorHit then add_spot(FloorHit.Position + Vector3.new(0, 3.1, 0), false) end
            end
            for _, air_height in ipairs({0, 3, -3}) do add_spot(target_position + flat_offset + Vector3.new(0, air_height, 0), true) end
        end
        if #Clear_Spots >= 4 then break end
    end
    local Spots = {}
    for _, List in ipairs({Clear_Spots, Air_Spots, Blocked_Spots}) do
        for _, Spot in ipairs(List) do
            if #Spots < 6 then table.insert(Spots, Spot) end
        end
    end
    return Spots, was_seen
end

g.Auto_Farm_Hide = function()
    local bank_position = g.Get_Bank_Position()
    if not bank_position then return false end
    local char_position = g.Get_Character_Position()
    local hide_position = g.Auto_Farm_Hide_Point
    if char_position and hide_position and (char_position - hide_position).Magnitude <= 6 and not g.Auto_Farm_Is_Seen_At(char_position) then return true end
    hide_position = not g.Auto_Farm_Is_Seen_At(bank_position) and bank_position or nil
    if not hide_position then
        local SpawnModel = Workspace:FindFirstChild("Spawn")
        local VanModel = SpawnModel and SpawnModel:FindFirstChild("Van")
        local VanRoot = VanModel and VanModel:FindFirstChild("Root")
        local Centers = {bank_position}
        if VanRoot and VanRoot:IsA("BasePart") then table.insert(Centers, VanRoot.Position) end
        for _, center_position in ipairs(Centers) do
            local Spots = g.Auto_Farm_Find_Spots(center_position, 12, {speaker.Character, SpawnModel})
            if #Spots > 0 then
                hide_position = Spots[1]
                break
            end
        end
    end
    g.Auto_Farm_Hide_Point = hide_position or bank_position
    return g.Auto_Farm_Move_To(g.Auto_Farm_Hide_Point)
end

g.Auto_Farm_Watch_Wait = function(seconds, Is_Finished)
    local start_time = os.clock()
    while os.clock() - start_time < seconds do
        if Is_Finished and Is_Finished() then return "Finished" end
        local char_position = g.Get_Character_Position()
        if g.Auto_Farm_Is_Alerted() or char_position and g.Auto_Farm_Is_Seen_At(char_position) then
            g.Auto_Farm_Hide()
            return "Seen"
        end
        task.wait(0.05)
    end
    return "TimedOut"
end

g.Auto_Farm_Cops_Called = function()
    local house_epoch = Workspace:GetAttribute("HouseEpoch") or 0
    if g.Auto_Farm_Cops_Epoch == house_epoch then return true end
    local was_called = (tonumber(Workspace:GetAttribute("PoliceSearchLeft")) or 0) > 0
    if not was_called then
        for _, Npc in ipairs(g.Auto_Farm_Get_Watchers()) do
            if Npc:GetAttribute("NpcReaction") == "Calling" then
                was_called = true
                break
            end
        end
    end
    if was_called then g.Auto_Farm_Cops_Epoch = house_epoch end
    return was_called
end

g.Auto_Farm_Alarm_Raised = function(seconds_left)
    if Workspace:GetAttribute("HousePhase") ~= "House" then return end
    g.Auto_Farm_Cops_Epoch = Workspace:GetAttribute("HouseEpoch") or 0
    if seconds_left then g.Auto_Farm_Police_At = os.clock() + seconds_left end
end

g.Auto_Farm_Stop_Alarm_Watch = function()
    for _, Conn in ipairs(g.Auto_Farm_Alarm_Conns) do Conn:Disconnect() end
    g.Auto_Farm_Alarm_Conns = {}
end

g.Auto_Farm_Watch_Alarms = function()
    g.Auto_Farm_Stop_Alarm_Watch()
    local Alarm_Readers = {
        alarmraised = function(Payload) return typeof(Payload) == "table" and tonumber(Payload.TotalSeconds) or nil end,
        alarmtick = function(Payload) return typeof(Payload) == "table" and tonumber(Payload.RemainingSeconds) or nil end,
        policearrived = function() return 0 end
    }
    for remote_name, Read_Seconds in pairs(Alarm_Readers) do
        local AlarmRemote = g.Find_Remote_In_RS("stealth", remote_name)
        if AlarmRemote then
            table.insert(g.Auto_Farm_Alarm_Conns, AlarmRemote.OnClientEvent:Connect(function(Payload)
                g.Auto_Farm_Alarm_Raised(Read_Seconds(Payload))
            end))
        end
    end
    if #g.Auto_Farm_Alarm_Conns == 0 then g.notify("Warning", "The game's police alarm was not found, Auto Farm may miss the cops.", 5) end
end

g.Auto_Farm_Can_Leave = function()
    if speaker:GetAttribute("HeistCleared") == true or Workspace:GetAttribute("VanLeaveNeedsClear") ~= true then return true end
    return (tonumber(speaker:GetAttribute("HeistTarget")) or 0) <= 0
end

g.Auto_Farm_Should_Flee = function()
    return getgenv().Auto_Leave_House and g.Auto_Farm_Can_Leave() and g.Auto_Farm_Cops_Called()
end

g.Find_Loot_Openable = function(node_id)
    for _, LootNode in ipairs(CollectionService:GetTagged("LooseLootNode")) do
        if LootNode:GetAttribute("LootNodeId") == node_id then
            local Ancestor = LootNode.Parent
            while Ancestor and Ancestor ~= Workspace do
                if CollectionService:HasTag(Ancestor, "Openable") then return Ancestor end
                Ancestor = Ancestor.Parent
            end
            return nil
        end
    end
    return nil
end

g.Find_Blocking_Openable = function(item_position)
    local Params = RaycastParams.new()
    Params.FilterType = Enum.RaycastFilterType.Exclude
    Params.RespectCanCollide = true
    Params.FilterDescendantsInstances = {speaker.Character, g.Find_Client_Loose_Loot_Folder_WS()}
    local Best_Openable, best_distance = nil, math.huge
    for step = 0, 15 do
        local angle = math.rad(step * 22.5)
        local Hit = Workspace:Raycast(item_position, Vector3.new(math.cos(angle) * 4, 0, math.sin(angle) * 4), Params)
        local Ancestor = Hit and Hit.Distance < best_distance and Hit.Instance or nil
        while Ancestor and Ancestor ~= Workspace do
            if CollectionService:HasTag(Ancestor, "Openable") then
                if Ancestor:GetAttribute("OpenState") ~= "Open" then Best_Openable, best_distance = Ancestor, Hit.Distance end
                break
            end
            Ancestor = Ancestor.Parent
        end
    end
    return Best_Openable
end

g.Auto_Farm_Find_Prompt_Spots = function(prompt_position, prompt_reach, Sight_Ignore_List)
    local Holds = {}
    local Spots, was_seen = g.Auto_Farm_Find_Spots(prompt_position, prompt_reach, Sight_Ignore_List)
    if #Spots > 0 or was_seen then return Spots, was_seen, Holds end
    local Tight_Spots, tight_seen = g.Auto_Farm_Find_Tight_Spots(prompt_position, prompt_reach, Sight_Ignore_List)
    for _, Spot in ipairs(Tight_Spots) do
        table.insert(Spots, Spot.position)
        Holds[Spot.position] = Spot.needs_hold
    end
    return Spots, tight_seen, Holds
end

g.Auto_Farm_Open = function(Openable)
    if Openable:GetAttribute("OpenState") == "Open" then return "Open" end
    if Openable:GetAttribute("OpenableLocked") == true and Openable:GetAttribute("OpenableUnlocked") ~= true then return "Locked" end
    local OpenPrompt = Openable:FindFirstChild("OpenablePrompt", true)
    if not OpenPrompt or not OpenPrompt:IsA("ProximityPrompt") then return "NoDrawerPrompt" end
    if not fireproximityprompt or typeof(fireproximityprompt) ~= "function" then return "NoPromptSupport" end
    local PromptParent = OpenPrompt.Parent
    local prompt_position = PromptParent:IsA("Attachment") and PromptParent.WorldPosition or PromptParent:IsA("BasePart") and PromptParent.Position or Openable:GetPivot().Position
    local Spots, was_seen, Holds = g.Auto_Farm_Find_Prompt_Spots(prompt_position, 5.5, g.Auto_Farm_Loot_Ignore_List(Openable))
    if #Spots == 0 then return was_seen and "OwnerWatching" or "NoDrawerSpot" end
    for _, spot_position in ipairs(Spots) do
        if g.Auto_Farm_Should_Flee() then return "CopsCalled" end
        if g.Auto_Farm_Is_Alerted() or g.Auto_Farm_Is_Seen_At(spot_position) then return "OwnerWatching" end
        if not g.Auto_Farm_Move_To(spot_position) then return "NoCharacter" end
        if Holds[spot_position] then g.Auto_Farm_Hold_At(spot_position) end
        if g.Auto_Farm_Watch_Wait(g.Auto_Farm_Settle_Time()) == "Seen" then return "TurnedAround" end
        if Openable:GetAttribute("OpenState") ~= "Open" then
            OpenPrompt.Enabled = true
            fireproximityprompt(OpenPrompt)
        end
        local open_result = g.Auto_Farm_Watch_Wait(1.2, function() return Openable:GetAttribute("OpenState") == "Open" end)
        if open_result == "Finished" then open_result = g.Auto_Farm_Watch_Wait(0.4) == "Seen" and "Seen" or "Open" end
        if open_result == "Seen" then return "TurnedAround" end
        if open_result == "Open" then return "Open" end
    end
    return "DrawerStayedShut"
end

g.Auto_Farm_Fail_Costs = {
    OwnerWatching = 1,
    TurnedAround = 2,
    HandsFull = 0,
    CarryOccupied = 0,
    SackFull = 0,
    ToolbarFull = 0,
    Locked = 13,
    NoPromptSupport = 25,
    UnknownNode = 25,
    AlreadyClaimed = 25,
    UnknownItem = 25,
    ItemMismatch = 25,
    AlreadyHeld = 25
}

g.Auto_Farm_Add_Fail = function(node_id, reason)
    local fail_cost = g.Auto_Farm_Fail_Costs[reason] or 5
    g.Auto_Farm_Fail_Points[node_id] = (g.Auto_Farm_Fail_Points[node_id] or 0) + fail_cost
end

g.Auto_Farm_Required_Items = function()
    local Required = {}
    if speaker:GetAttribute("HeistCleared") == true then return Required end
    local mark_list = speaker:GetAttribute("HeistMarks")
    if typeof(mark_list) ~= "string" then mark_list = speaker:GetAttribute("HeistMark") end
    if typeof(mark_list) ~= "string" then return Required end
    for item_id in mark_list:gmatch("[^,]+") do table.insert(Required, item_id) end
    return Required
end

g.Auto_Farm_Is_Required = function(item_id)
    local LootConstants = g.Get_Loot_Constants()
    for _, required_id in ipairs(g.Auto_Farm_Required_Items()) do
        if item_id == required_id then return true end
        if LootConstants and typeof(LootConstants.IsSameItem) == "function" then
            local ok, is_same = pcall(LootConstants.IsSameItem, item_id, required_id)
            if ok and is_same == true then return true end
        end
    end
    return false
end

g.Auto_Farm_Required_Names = function()
    local Names = {}
    for _, item_id in ipairs(g.Auto_Farm_Required_Items()) do table.insert(Names, (item_id:gsub("_", " "))) end
    return table.concat(Names, ", ")
end

g.Auto_Farm_Gave_Up = function(node_id) return (g.Auto_Farm_Fail_Points[node_id] or 0) >= 25 end
g.Auto_Farm_Skip_Loot = function(node_id, seconds, reason)
    g.Auto_Farm_Add_Fail(node_id, reason)
    g.Auto_Farm_Skip[node_id] = os.clock() + seconds
    g.Auto_Farm_Skip_Reasons[node_id] = reason
    g.Auto_Farm_Note(reason)
    return reason
end

g.Auto_Farm_Categories = {
    Sack = true,
    TwoHanded = true,
    Tool = true,
    Objective = true
}

g.Auto_Farm_Ignored_Items = {
    house_firewood = true
}

g.Auto_Farm_Keep_Rarities = {
    Rare = true,
    Exceptional = true,
    Legendary = true
}

g.Auto_Farm_Few_Left_Limit = 5
g.Auto_Farm_Vault_Drawers = {}
g.Auto_Farm_Vault_Drawers_At = -math.huge
g.Auto_Farm_Is_Vault_Drawer = function(node_id)
    if os.clock() - g.Auto_Farm_Vault_Drawers_At > 2 then
        g.Auto_Farm_Vault_Drawers_At = os.clock()
        g.Auto_Farm_Vault_Drawers = {}
        for _, LootNode in ipairs(CollectionService:GetTagged("LooseLootNode")) do
            local NodeId = LootNode:GetAttribute("LootNodeId")
            local is_drawer = LootNode:GetAttribute("GuaranteeGroup") == "VaultDepositDrawers" or LootNode:GetAttribute("SourceType") == "Vault" and LootNode.Name == "OpenableLootNode"
            if NodeId ~= nil and is_drawer then g.Auto_Farm_Vault_Drawers[NodeId] = true end
        end
    end
    return g.Auto_Farm_Vault_Drawers[node_id] == true
end

g.Auto_Farm_Leave_Reason = function(Container, few_left)
    local ItemId = Container:GetAttribute("ItemId")
    if g.Auto_Farm_Is_Required(ItemId) then return nil end
    if g.Auto_Farm_Ignored_Items[ItemId] then return "Firewood" end
    if g.Auto_Farm_Is_Vault_Drawer(Container:GetAttribute("SourceNode")) then return "VaultDrawer" end
    if few_left and Container:GetAttribute("Category") ~= "Objective" and not g.Auto_Farm_Keep_Rarities[Container:GetAttribute("Rarity")] then return "FewLeft" end
    return nil
end

g.Auto_Farm_Objectives_Done = function()
    if speaker:GetAttribute("HeistCleared") == true then return true end
    if g.Auto_Farm_Required_Names() ~= "" then return false end
    local banked_value = tonumber(speaker:GetAttribute("HeistBanked")) or 0
    return banked_value > 0 and banked_value >= (tonumber(speaker:GetAttribute("HeistTarget")) or 0)
end

g.Auto_Farm_Is_Few_Left = function()
    if not getgenv().Auto_Leave_House or not g.Auto_Farm_Can_Leave() or not g.Auto_Farm_Objectives_Done() then return false end
    local LootFolder = g.Find_Client_Loose_Loot_Folder_WS()
    if not LootFolder or not LootFolder:IsA("Folder") then return false end
    local item_count = 0
    for _, Container in ipairs(LootFolder:GetChildren()) do
        local ItemId = Container:GetAttribute("ItemId")
        if Container:GetAttribute("SourceNode") ~= nil and ItemId ~= nil and g.Auto_Farm_Categories[Container:GetAttribute("Category")] and g.Can_Lift_Item(ItemId) and not g.Auto_Farm_Leave_Reason(Container, false) then
            item_count += 1
            if item_count > g.Auto_Farm_Few_Left_Limit then return false end
        end
    end
    return item_count > 0
end

g.Auto_Farm_Next_Loot = function()
    local LootFolder = g.Find_Client_Loose_Loot_Folder_WS()
    if not LootFolder or not LootFolder:IsA("Folder") then return nil end
    local Best_Item, best_value = nil, -math.huge
    local few_left = g.Auto_Farm_Is_Few_Left()
    local lasers_on, pause_left = g.Are_Lasers_On(), g.Get_Laser_Pause_Left()
    for _, Container in ipairs(LootFolder:GetChildren()) do
        local NodeId = Container:GetAttribute("SourceNode")
        local ItemId = Container:GetAttribute("ItemId")
        if NodeId ~= nil and ItemId ~= nil and g.Auto_Farm_Categories[Container:GetAttribute("Category")] and not g.Auto_Farm_Leave_Reason(Container, few_left) and not g.Auto_Farm_Is_Skipped(NodeId) and g.Can_Lift_Item(ItemId) and (not g.Auto_Farm_Gave_Up(NodeId) or g.Auto_Farm_Is_Required(ItemId)) then
            local item_value = tonumber(Container:GetAttribute("Value")) or 0
            if g.Auto_Farm_Is_Required(ItemId) then item_value += 1e9 end
            if (lasers_on or pause_left) and g.Is_Behind_Lasers(Container) then item_value += lasers_on and -1e10 or 1e10 end
            if item_value > best_value and g.Get_Item_Position(Container) then
                Best_Item, best_value = Container, item_value
            end
        end
    end
    return Best_Item
end

g.Auto_Farm_Wait_Texts = {
    NoStandingSpot = "no open spot to stand",
    OwnerWatching = "an owner can see it",
    TurnedAround = "someone looked over",
    Guarded = "lasers in the way",
    Locked = "locked drawer",
    NoDrawerSpot = "no open spot by the drawer",
    DrawerStayedShut = "drawer won't open",
    ThroughWall = "wall in the way",
    OutOfRange = "too far away",
    HandsFull = "hands full",
    CarryOccupied = "hands full",
    ToolbarFull = "toolbar full"
}

g.Auto_Farm_Wait_Message = function()
    local LootFolder = g.Find_Client_Loose_Loot_Folder_WS()
    if not LootFolder or not LootFolder:IsA("Folder") then return "Waiting for the loot to load.", 1, 0, 0 end
    local Reason_Counts, Parts = {}, {}
    local waiting_count, heavy_count, lowest_needed, soonest_retry = 0, 0, math.huge, math.huge
    local gave_up_count, ignored_count, seen_value = 0, 0, 0
    local few_left = g.Auto_Farm_Is_Few_Left()
    local Leave_Counts = {}
    for _, Container in ipairs(LootFolder:GetChildren()) do
        local NodeId = Container:GetAttribute("SourceNode")
        local ItemId = Container:GetAttribute("ItemId")
        if NodeId ~= nil and ItemId ~= nil and g.Auto_Farm_Categories[Container:GetAttribute("Category")] then
            local can_lift, needed_level = g.Can_Lift_Item(ItemId)
            seen_value += tonumber(Container:GetAttribute("Value")) or 0
            local leave_reason = g.Auto_Farm_Leave_Reason(Container, few_left)
            if leave_reason then
                ignored_count += 1
                Leave_Counts[leave_reason] = (Leave_Counts[leave_reason] or 0) + 1
            elseif not can_lift then
                heavy_count += 1
                lowest_needed = math.min(lowest_needed, needed_level)
            elseif g.Auto_Farm_Gave_Up(NodeId) and not g.Auto_Farm_Is_Required(ItemId) then
                gave_up_count += 1
            else
                local wait_text = g.Auto_Farm_Wait_Texts[g.Auto_Farm_Skip_Reasons[NodeId]] or "pickup didn't work"
                waiting_count += 1
                Reason_Counts[wait_text] = (Reason_Counts[wait_text] or 0) + 1
                soonest_retry = math.min(soonest_retry, g.Auto_Farm_Skip[NodeId] or 0)
            end
        end
    end
    for wait_text, count in pairs(Reason_Counts) do table.insert(Parts, count .. " " .. wait_text) end
    if heavy_count > 0 then table.insert(Parts, heavy_count .. " too heavy, needs Strength " .. lowest_needed) end
    if gave_up_count > 0 then table.insert(Parts, gave_up_count .. " it couldn't reach") end
    if Leave_Counts.Firewood then table.insert(Parts, Leave_Counts.Firewood .. " firewood it's leaving") end
    if Leave_Counts.VaultDrawer then table.insert(Parts, Leave_Counts.VaultDrawer .. " in the vault drawers") end
    if Leave_Counts.FewLeft then table.insert(Parts, Leave_Counts.FewLeft .. " not worth grabbing") end
    local left_count = heavy_count + gave_up_count + ignored_count
    if #Parts == 0 then return "Everything's collected.", waiting_count, left_count, seen_value end
    local message = "Items left: " .. table.concat(Parts, ", ") .. "."
    if waiting_count > 0 then message ..= " Trying again in " .. math.max(math.ceil(soonest_retry - os.clock()), 1) .. "s." end
    return message, waiting_count, left_count, seen_value
end

g.Auto_Farm_Only_Junk_Left = function()
    if not getgenv().Auto_Leave_House or not g.Auto_Farm_Can_Leave() or g.Auto_Farm_Required_Names() ~= "" then return false end
    local LootFolder = g.Find_Client_Loose_Loot_Folder_WS()
    if not LootFolder or not LootFolder:IsA("Folder") then return false end
    local junk_count, untried_count, ignored_count = 0, 0, 0
    local few_left = g.Auto_Farm_Is_Few_Left()
    for _, Container in ipairs(LootFolder:GetChildren()) do
        local NodeId = Container:GetAttribute("SourceNode")
        local ItemId = Container:GetAttribute("ItemId")
        local category = Container:GetAttribute("Category")
        if NodeId ~= nil and ItemId ~= nil and g.Auto_Farm_Categories[category] and g.Can_Lift_Item(ItemId) then
            if g.Auto_Farm_Leave_Reason(Container, few_left) then
                ignored_count += 1
            elseif Container:GetAttribute("Rarity") == "Junk" and category ~= "Objective" then
                junk_count += 1
                if (g.Auto_Farm_Fail_Points[NodeId] or 0) == 0 and not (g.Are_Lasers_On() and g.Is_Behind_Lasers(Container)) then untried_count += 1 end
            elseif not g.Auto_Farm_Rechecked or not g.Auto_Farm_Gave_Up(NodeId) then
                return false
            end
        end
    end
    return junk_count == 1 or junk_count + ignored_count > 0 and untried_count == 0
end

g.Auto_Farm_Dead_Rejects = {
    UnknownNode = true,
    AlreadyClaimed = true,
    UnknownItem = true,
    ItemMismatch = true,
    AlreadyHeld = true
}

g.Auto_Farm_Collect = function(Container)
    local RequestPickup = g.Find_Request_Pickup_Remote_Event()
    if not RequestPickup or not RequestPickup:IsA("RemoteEvent") then return "NoRemote" end
    local LootFolder = Container.Parent
    local NodeId = Container:GetAttribute("SourceNode")
    local ItemId = Container:GetAttribute("ItemId")
    local Openable = g.Find_Loot_Openable(NodeId)
    if Openable then
        local open_result = g.Auto_Farm_Open(Openable)
        if open_result == "CopsCalled" then return open_result end
        if open_result == "OwnerWatching" then return g.Auto_Farm_Skip_Loot(NodeId, 5, open_result) end
        if open_result == "TurnedAround" then return g.Auto_Farm_Skip_Loot(NodeId, 10, open_result) end
        if open_result ~= "Open" then return g.Auto_Farm_Skip_Loot(NodeId, 45, open_result) end
    end

    local item_position = g.Get_Item_Position(Container)
    if Container.Parent ~= LootFolder or not item_position then return "Collected" end
    local Sight_Ignore_List = g.Auto_Farm_Loot_Ignore_List(Openable)
    local Spots, was_seen = g.Auto_Farm_Find_Spots(item_position, 12, Sight_Ignore_List)
    local last_reason = g.Auto_Farm_Skip_Reasons[NodeId]
    local Holds = {}
    local door_result = nil
    if not Openable and (#Spots == 0 and not was_seen or last_reason == "ThroughWall") then
        for _ = 1, 2 do
            local BlockingDoor = g.Find_Blocking_Openable(item_position)
            if not BlockingDoor then break end
            door_result = g.Auto_Farm_Open(BlockingDoor)
            if door_result == "CopsCalled" or door_result == "NoCharacter" then return door_result end
            if door_result == "OwnerWatching" then return g.Auto_Farm_Skip_Loot(NodeId, 5, door_result) end
            if door_result == "TurnedAround" then return g.Auto_Farm_Skip_Loot(NodeId, 10, door_result) end
            if door_result ~= "Open" then break end
            Spots, was_seen = g.Auto_Farm_Find_Spots(item_position, 12, Sight_Ignore_List)
            if #Spots > 0 then break end
        end
    end
    if #Spots == 0 and (not was_seen or (g.Auto_Farm_Fail_Points[NodeId] or 0) >= 3) or last_reason == "ThroughWall" or last_reason == "OutOfRange" then
        local Tight_Spots, tight_seen = g.Auto_Farm_Find_Tight_Spots(item_position, 12, Sight_Ignore_List)
        was_seen = was_seen or tight_seen
        if #Tight_Spots > 0 then Spots = {} end
        for _, Spot in ipairs(Tight_Spots) do
            table.insert(Spots, Spot.position)
            Holds[Spot.position] = Spot.needs_hold
        end
    end
    if #Spots == 0 then
        if was_seen then return g.Auto_Farm_Skip_Loot(NodeId, 5, "OwnerWatching") end
        return g.Auto_Farm_Skip_Loot(NodeId, 15, door_result and door_result ~= "Open" and door_result or "NoStandingSpot")
    end

    last_reason = "NoReply"
    for _, spot_position in ipairs(Spots) do
        if g.Auto_Farm_Should_Flee() then return "CopsCalled" end
        if g.Are_Lasers_On() and g.Is_Behind_Lasers(Container) then return "LasersBack" end
        if g.Auto_Farm_Is_Alerted() or g.Auto_Farm_Is_Seen_At(spot_position) then return g.Auto_Farm_Skip_Loot(NodeId, 5, "OwnerWatching") end
        if not g.Auto_Farm_Move_To(spot_position) then return "NoCharacter" end
        if Holds[spot_position] then g.Auto_Farm_Hold_At(spot_position) end
        if g.Auto_Farm_Watch_Wait(g.Auto_Farm_Settle_Time()) == "Seen" then return g.Auto_Farm_Skip_Loot(NodeId, 10, "TurnedAround") end
        g.Auto_Farm_Last_Reject = nil
        RequestPickup:FireServer({
            nodeId = NodeId,
            itemId = ItemId
        })

        local reject_reason = "NoReply"
        local wait_result = g.Auto_Farm_Watch_Wait(1.5, function()
            local Reject = g.Auto_Farm_Last_Reject
            if Reject and Reject.nodeId == NodeId then reject_reason = tostring(Reject.reason) end
            return Container.Parent ~= LootFolder or reject_reason ~= "NoReply"
        end)
        if wait_result == "Seen" and Container.Parent == LootFolder then
            local start_time = os.clock()
            while Container.Parent == LootFolder and os.clock() - start_time < 0.5 do task.wait(0.05) end
        end
        if Container.Parent ~= LootFolder then
            g.Auto_Farm_Note("Collected")
            return "Collected"
        end
        if wait_result == "Seen" then return g.Auto_Farm_Skip_Loot(NodeId, 10, "TurnedAround") end
        if reject_reason == "SackFull" or reject_reason == "ToolbarFull" then return g.Auto_Farm_Skip_Loot(NodeId, 5, reject_reason) end
        if reject_reason == "HandsFull" or reject_reason == "CarryOccupied" then return g.Auto_Farm_Skip_Loot(NodeId, 5, reject_reason) end
        local heavy_level = tonumber(reject_reason:match("^TooHeavy(%d+)$"))
        if heavy_level then
            g.Auto_Farm_Heavy_Rejects[ItemId] = heavy_level
            return g.Auto_Farm_Skip_Loot(NodeId, 5, reject_reason)
        end
        if reject_reason == "Guarded" then return g.Auto_Farm_Skip_Loot(NodeId, 10, reject_reason) end
        if g.Auto_Farm_Dead_Rejects[reject_reason] then return g.Auto_Farm_Skip_Loot(NodeId, 60, reject_reason) end
        last_reason = reject_reason
        g.Auto_Farm_Note(reject_reason)
        if g.Auto_Farm_Watch_Wait(0.35) == "Seen" then return g.Auto_Farm_Skip_Loot(NodeId, 10, "TurnedAround") end
    end
    g.Auto_Farm_Add_Fail(NodeId, last_reason)
    g.Auto_Farm_Skip[NodeId] = os.clock() + 30
    g.Auto_Farm_Skip_Reasons[NodeId] = last_reason
    return "Failed"
end

g.Get_Bank_Position = function()
    local PadModel = g.Find_Glow_Spawn_Pad_WS()
    local PadHitbox = PadModel and PadModel:FindFirstChild("Hitbox")
    local SpawnGlow = PadModel and PadModel:FindFirstChild("Glow")
    local BankPart = PadHitbox or SpawnGlow
    if not BankPart or not BankPart:IsA("BasePart") then return nil end
    local floor_height = SpawnGlow and SpawnGlow:IsA("BasePart") and SpawnGlow.Position.Y or BankPart.Position.Y - BankPart.Size.Y / 2
    return Vector3.new(BankPart.Position.X, floor_height + 3.5, BankPart.Position.Z)
end

g.Auto_Farm_Go_To_Van = function()
    local bank_position = g.Get_Bank_Position()
    if not bank_position then return false end
    local char_position = g.Get_Character_Position()
    if not char_position or (char_position - bank_position).Magnitude > 5 then return g.Auto_Farm_Move_To(bank_position) end
    return true
end

g.Auto_Farm_Bank = function()
    local start_time = os.clock()
    while g.Auto_Farm_Running() and os.clock() - start_time < 25 do
        if Workspace:GetAttribute("HousePhase") ~= "House" then return false end
        if not g.Auto_Farm_Go_To_Van() then return false end
        if g.Auto_Farm_Police_At and os.clock() - start_time > 3 and os.clock() > g.Auto_Farm_Police_At - 8 and g.Auto_Farm_Should_Flee() then return false end
        task.wait(0.75)
        local used_slots, _, held_count = g.Get_Sack_Slots()
        if used_slots == 0 and speaker:GetAttribute("VanUnloading") ~= true and speaker:GetAttribute("CarryingHeavy") ~= true then
            if held_count <= g.Auto_Farm_Stuck_Held then return true end
            if os.clock() - start_time > 12 then
                g.Auto_Farm_Stuck_Held = held_count
                g.notify("Warning", "The van didn't take " .. held_count .. " item(s) from your toolbar.", 5)
                return true
            end
        end
        if os.clock() - start_time > 3 then g.Auto_Farm_Status("Waiting for the van to take your loot.") end
    end
    return false
end

g.Get_Owned_Tool_Count = function(tool_id)
    local Folder = g.Find_Folder_RS("tooluse")
    if not Folder or not Folder:IsA("Folder") then return nil end
    for _, v in ipairs(Folder:GetChildren()) do
        if v:IsA("RemoteFunction") and v.Name:lower() == "requestownedtoolssnapshot" then
            local ok, Snapshot = pcall(function() return v:InvokeServer() end)
            if not ok or typeof(Snapshot) ~= "table" then return nil end
            local Entry = Snapshot[tool_id]
            return typeof(Entry) == "table" and tonumber(Entry.owned) or 0
        end
    end
    return nil
end

g.Get_Gear_Entry = function(item_id)
    local SnapshotRemote = g.Find_Upgrade_Remote_Function("requestgearsnapshot")
    if not SnapshotRemote then return nil, 0 end
    local ok, Snapshot = pcall(function() return SnapshotRemote:InvokeServer() end)
    if not ok or typeof(Snapshot) ~= "table" or typeof(Snapshot.items) ~= "table" then return nil, 0 end
    for _, Entry in pairs(Snapshot.items) do
        if typeof(Entry) == "table" and Entry.itemId == item_id then return Entry, tonumber(Snapshot.coins) or 0 end
    end
    return nil, 0
end

g.Buy_Gear = function(item_id, item_name)
    local PurchaseRemote = g.Find_Remote_In_RS("gearstore", "requestpurchase")
    local ResultRemote = g.Find_Remote_In_RS("gearstore", "purchaseresult")
    local Entry, run_cash = g.Get_Gear_Entry(item_id)
    if not PurchaseRemote or not ResultRemote or not Entry then return false, "The gear shop didn't answer" end
    local gear_price = tonumber(Entry.price) or 0
    if Entry.locked == true then return false, "The " .. item_name .. " needs level " .. tostring(Entry.levelRequired) end
    if run_cash < gear_price then return false, "A " .. item_name .. " costs $" .. gear_price .. " and you have $" .. run_cash end
    local stand_position = g.Get_Van_Door_Position()
    if not stand_position or not g.Auto_Farm_Move_To(stand_position) then return false, "The van's computer was not found" end
    if g.Auto_Farm_Watch_Wait(g.Auto_Farm_Settle_Time()) == "Seen" then return false, "Someone looked over" end
    local PurchaseReply = nil
    local ResultConn = ResultRemote.OnClientEvent:Connect(function(Payload)
        if typeof(Payload) == "table" and (Payload.itemId == item_id or Payload.itemId == nil) then PurchaseReply = Payload end
    end)
    PurchaseRemote:FireServer({
        count = 1,
        itemId = item_id
    })
    local start_time = os.clock()
    while not PurchaseReply and os.clock() - start_time < 3 do task.wait(0.05) end
    ResultConn:Disconnect()
    if PurchaseReply and PurchaseReply.ok then
        g.notify("Success", "Bought a " .. item_name .. " for $" .. tostring(PurchaseReply.spent or gear_price) .. ".", 4)
        return true
    end
    local reject_reason = PurchaseReply and tostring(PurchaseReply.reason) or "NoReply"
    return false, "Couldn't buy a " .. item_name .. " (" .. reject_reason .. ")", reject_reason
end

g.Buy_Hacking_Device = function()
    local was_bought, fail_message, reject_reason = g.Buy_Gear("hacking_device", "Hacking Device")
    if reject_reason == "HouseUsesSpent" then g.Laser_House_Spent = true end
    return was_bought, fail_message
end

g.Find_Laser_Prompt = function(LaserField)
    local PanelModel = LaserField:FindFirstChild("Panel")
    local Panel_Prompt = nil
    for _, v in ipairs(LaserField:GetDescendants()) do
        if v:IsA("ProximityPrompt") then
            if v.ActionText:lower():find("hack", 1, true) then return v end
            if PanelModel and v:IsDescendantOf(PanelModel) then Panel_Prompt = Panel_Prompt or v end
        end
    end
    return Panel_Prompt
end

g.Hack_Lasers = function()
    local LaserField = g.Find_Laser_Field()
    if not LaserField or not g.Are_Lasers_On() then return "Off" end
    if g.Laser_House_Spent or os.clock() < g.Laser_Retry_After then return "Guarded" end
    g.Laser_Retry_After = os.clock() + 15
    if not fireproximityprompt or typeof(fireproximityprompt) ~= "function" then return "Guarded" end
    local HackPrompt = g.Find_Laser_Prompt(LaserField)
    local PromptParent = HackPrompt and HackPrompt.Parent
    if not PromptParent then
        g.notify("Warning", "The laser panel was not found in this house.", 5)
        return "Guarded"
    end
    if g.Get_Owned_Tool_Count("hacking_device") == 0 then
        g.Auto_Farm_Status("Buying a Hacking Device for the lasers.")
        local was_bought, fail_message = g.Buy_Hacking_Device()
        if not was_bought then
            g.notify("Warning", fail_message .. ", so the lasers stay on.", 5)
            return "Guarded"
        end
    end

    local prompt_position = PromptParent:IsA("Attachment") and PromptParent.WorldPosition or PromptParent:IsA("PVInstance") and PromptParent:GetPivot().Position
    if not prompt_position then return "Guarded" end
    local prompt_reach = math.clamp(HackPrompt.MaxActivationDistance - 0.5, 3, 9.5)
    local Spots, was_seen = g.Auto_Farm_Find_Spots(prompt_position, prompt_reach, {speaker.Character, LaserField, g.Find_Client_Loose_Loot_Folder_WS()})
    if #Spots == 0 then
        g.Laser_Retry_After = was_seen and 0 or g.Laser_Retry_After
        return was_seen and "OwnerWatching" or "Guarded"
    end
    for _, spot_position in ipairs(Spots) do
        if g.Auto_Farm_Should_Flee() then return "CopsCalled" end
        if g.Auto_Farm_Is_Alerted() or g.Auto_Farm_Is_Seen_At(spot_position) then
            g.Laser_Retry_After = 0
            return "OwnerWatching"
        end
        if not g.Auto_Farm_Move_To(spot_position) then return "NoCharacter" end
        if g.Auto_Farm_Watch_Wait(g.Auto_Farm_Settle_Time()) == "Seen" then
            g.Laser_Retry_After = 0
            return "TurnedAround"
        end
        fireproximityprompt(HackPrompt)
        local hack_result = g.Auto_Farm_Watch_Wait(HackPrompt.HoldDuration + 2, function() return not g.Are_Lasers_On() end)
        if hack_result == "Finished" then
            local pause_left = g.Get_Laser_Pause_Left()
            g.Laser_Retry_After = 0
            g.notify("Success", pause_left and "Hacked the lasers, they're off for " .. math.floor(pause_left) .. "s." or "The lasers are off.", 4)
            return "Off"
        end
        if hack_result == "Seen" then
            g.Laser_Retry_After = 0
            return "TurnedAround"
        end
    end
    g.notify("Warning", "The laser panel didn't respond, trying again soon.", 5)
    return "Guarded"
end

g.Auto_Farm_Lasers_Block = function(Next_Item)
    if not g.Are_Lasers_On() or not g.Is_Behind_Lasers(Next_Item) then return false end
    if g.Get_Laser_Pause_Left() then
        g.Auto_Farm_Hide()
        g.Auto_Farm_Status("The lasers are about to come back on. Waiting to hack them again.")
        task.wait(0.5)
        return true
    end
    local hack_result = getgenv().Auto_Hack_Lasers and g.Hack_Lasers() or "Guarded"
    if hack_result == "Off" then return false end
    if hack_result ~= "CopsCalled" and hack_result ~= "NoCharacter" then g.Auto_Farm_Skip_Loot(Next_Item:GetAttribute("SourceNode"), hack_result == "OwnerWatching" and 5 or 10, hack_result) end
    g.Auto_Farm_Go_To_Van()
    return true
end

g.Auto_Farm_Press_Prompt = function(Prompt, Sight_Ignore_List, Is_Finished)
    if not fireproximityprompt or typeof(fireproximityprompt) ~= "function" then return "NoPromptSupport" end
    local PromptParent = Prompt.Parent
    local prompt_position = PromptParent and (PromptParent:IsA("Attachment") and PromptParent.WorldPosition or PromptParent:IsA("PVInstance") and PromptParent:GetPivot().Position)
    if not prompt_position then return "NoStandingSpot" end
    local prompt_reach = math.clamp(Prompt.MaxActivationDistance - 0.5, 3, 9.5)
    local Spots, was_seen, Holds = g.Auto_Farm_Find_Prompt_Spots(prompt_position, prompt_reach, Sight_Ignore_List)
    if #Spots == 0 then return was_seen and "OwnerWatching" or "NoStandingSpot" end
    for _, spot_position in ipairs(Spots) do
        if g.Auto_Farm_Should_Flee() then return "CopsCalled" end
        if g.Auto_Farm_Is_Alerted() or g.Auto_Farm_Is_Seen_At(spot_position) then return "OwnerWatching" end
        if not g.Auto_Farm_Move_To(spot_position) then return "NoCharacter" end
        if Holds[spot_position] then g.Auto_Farm_Hold_At(spot_position) end
        if g.Auto_Farm_Watch_Wait(g.Auto_Farm_Settle_Time()) == "Seen" then return "TurnedAround" end
        if not Is_Finished() then fireproximityprompt(Prompt) end
        local press_result = g.Auto_Farm_Watch_Wait(Prompt.HoldDuration + 2, Is_Finished)
        if press_result == "Finished" then return "Pressed" end
        if press_result == "Seen" then return "TurnedAround" end
    end
    return "NoReply"
end

g.Find_Treasure_Props = function()
    local TwistProps = Workspace:FindFirstChild("RunTwistProps")
    if not TwistProps then return nil, nil end
    local TreasureMap = TwistProps:FindFirstChild("TreasureMap")
    local DigSpot = TwistProps:FindFirstChild("BuriedTreasureSpot")
    return TreasureMap and TreasureMap:IsA("Model") and TreasureMap or nil, DigSpot and DigSpot:IsA("Model") and DigSpot or nil
end

g.Is_Treasure_Marked = function()
    local _, DigSpot = g.Find_Treasure_Props()
    return DigSpot ~= nil and DigSpot:GetAttribute("Revealed") == true
end

g.Is_Chest_Loaded = function()
    local LootFolder = g.Find_Client_Loose_Loot_Folder_WS()
    if not LootFolder then return false end
    for _, Container in ipairs(LootFolder:GetChildren()) do
        if Container:GetAttribute("ItemId") == "treasure_chest" then return true end
    end
    return false
end

g.Is_Root_Anchored = function()
    local Char = speaker.Character
    local Root = Char and Char:FindFirstChild("HumanoidRootPart")
    return Root ~= nil and Root.Anchored
end

g.Stop_Digging = function(DigSpot)
    local StopRemote = g.Find_Remote_In_RS("buriedtreasure", "requestdigstop")
    local dig_session = DigSpot:GetAttribute("DigSession")
    if StopRemote and dig_session ~= nil then StopRemote:FireServer(dig_session) end
    local start_time = os.clock()
    while g.Is_Root_Anchored() and os.clock() - start_time < 2.5 do task.wait(0.05) end
    g.Auto_Farm_Hide()
end

g.Watch_Dig = function(DigSpot)
    local start_time = os.clock()
    while g.Auto_Farm_Running() and DigSpot.Parent and os.clock() - start_time < 30 do
        local is_dug = DigSpot:GetAttribute("ChestRevealAt") ~= nil
        if is_dug and not g.Is_Root_Anchored() then return "Dug" end
        if not is_dug then
            if DigSpot:GetAttribute("DiggerUserId") ~= speaker.UserId then return "Stopped" end
            local char_position = g.Get_Character_Position()
            if g.Auto_Farm_Should_Flee() or g.Auto_Farm_Is_Alerted() or char_position and g.Auto_Farm_Is_Seen_At(char_position) then
                g.Stop_Digging(DigSpot)
                return "TurnedAround"
            end
        end
        task.wait(0.05)
    end
    if DigSpot.Parent and DigSpot:GetAttribute("ChestRevealAt") ~= nil then return "Dug" end
    if DigSpot.Parent then g.Stop_Digging(DigSpot) end
    return "Stopped"
end

g.Auto_Farm_Dig_Treasure = function()
    if not g.Auto_Farm_Is_Required("treasure_chest") or g.Is_Chest_Loaded() or g.Auto_Farm_Is_Skipped("buried_treasure") then return false end
    local TreasureMap, DigSpot = g.Find_Treasure_Props()
    if not TreasureMap and not DigSpot then return false end
    if DigSpot and DigSpot:GetAttribute("ChestRevealAt") ~= nil then
        g.Auto_Farm_Status("Waiting for the treasure chest to load.")
        g.Auto_Farm_Skip.buried_treasure = os.clock() + 2
        return true
    end
    local is_marked = g.Is_Treasure_Marked()
    local TargetModel = is_marked and DigSpot or TreasureMap
    local TreasurePrompt = TargetModel and TargetModel:FindFirstChildWhichIsA("ProximityPrompt", true)
    local Sight_Ignore_List = {speaker.Character, Workspace:FindFirstChild("RunTwistProps"), g.Find_Client_Loose_Loot_Folder_WS()}
    local treasure_result = "NoPrompt"
    if TreasurePrompt and TreasurePrompt.Enabled then
        g.Auto_Farm_Status(is_marked and "Digging up the treasure chest." or "Reading the treasure map.")
        treasure_result = g.Auto_Farm_Press_Prompt(TreasurePrompt, Sight_Ignore_List, function()
            if not is_marked then return g.Is_Treasure_Marked() end
            return DigSpot:GetAttribute("DiggerUserId") == speaker.UserId or DigSpot:GetAttribute("ChestRevealAt") ~= nil
        end)
        g.Auto_Farm_Release_Hold()
        if is_marked and treasure_result == "Pressed" then treasure_result = g.Watch_Dig(DigSpot) end
    end
    if treasure_result == "Dug" then
        g.notify("Success", "Dug up the treasure chest.", 4)
        return true
    end
    if treasure_result == "Pressed" then
        g.notify("Success", "Read the treasure map. Digging at the red X next.", 4)
        return true
    end
    g.Auto_Farm_Note("Treasure" .. treasure_result)
    local was_watched = treasure_result == "OwnerWatching" or treasure_result == "TurnedAround"
    g.Auto_Farm_Skip.buried_treasure = os.clock() + (was_watched and 5 or 10)
    local place_name = is_marked and "The dig spot" or "The treasure map"
    g.Auto_Farm_Status(place_name .. (was_watched and " is being watched, trying again in 5s." or " didn't respond, trying again in 10s."))
    if not was_watched then g.Auto_Farm_Go_To_Van() end
    return true
end

g.Find_Vault_Door = function()
    for _, DoorModel in ipairs(CollectionService:GetTagged("Door")) do
        if DoorModel:IsDescendantOf(Workspace) and DoorModel:GetAttribute("DoorType") == "Vault" then return DoorModel end
    end
    return nil
end

g.Is_Required_Loaded = function()
    local LootFolder = g.Find_Client_Loose_Loot_Folder_WS()
    if not LootFolder then return false end
    for _, Container in ipairs(LootFolder:GetChildren()) do
        local ItemId = Container:GetAttribute("ItemId")
        if ItemId ~= nil and g.Auto_Farm_Is_Required(ItemId) then return true end
    end
    return false
end

g.Find_Vault_Prompt = function(VaultDoor)
    for _, v in ipairs(VaultDoor:GetDescendants()) do
        if v:IsA("ProximityPrompt") and v.Name == "DoorPrompt" and v.Enabled then
            local prompt_verb = v:GetAttribute("InteractionVerb")
            if prompt_verb == "VaultCrack" or prompt_verb == "Vault" then return v, prompt_verb end
        end
    end
    return nil, nil
end

g.Auto_Farm_Crack_Vault = function()
    if not getgenv().Auto_Crack_Vault or g.Auto_Farm_Required_Names() == "" or g.Is_Required_Loaded() then return false end
    local VaultDoor = g.Find_Vault_Door()
    if not VaultDoor or VaultDoor:GetAttribute("DoorState") ~= "Closed" then return false end
    if g.Vault_Crack_Until and os.clock() < g.Vault_Crack_Until and VaultDoor:GetAttribute("VaultCracked") ~= true then
        g.Auto_Farm_Hide()
        g.Auto_Farm_Status("Cracking the vault, about " .. math.ceil(g.Vault_Crack_Until - os.clock()) .. "s left.")
        task.wait(0.5)
        return true
    end
    if os.clock() < g.Vault_Retry_After then return false end
    g.Vault_Retry_After = os.clock() + 15
    local VaultPrompt, prompt_verb = g.Find_Vault_Prompt(VaultDoor)
    if not VaultPrompt then
        g.notify("Warning", "The vault door has nothing to press right now.", 5)
        return false
    end
    if prompt_verb == "VaultCrack" and g.Get_Owned_Tool_Count("safe_cracker") == 0 then
        g.Auto_Farm_Status("Buying a Safe Cracker for the vault.")
        local was_bought, fail_message = g.Buy_Gear("safe_cracker", "Safe Cracker")
        if not was_bought then
            g.notify("Warning", fail_message .. ", so the vault stays shut.", 5)
            return false
        end
    end

    local crack_duration = nil
    local StartedRemote = g.Find_Remote_In_RS("vault", "vaultcrackstarted")
    local StartedConn = StartedRemote and StartedRemote.OnClientEvent:Connect(function(Payload)
        if typeof(Payload) == "table" and Payload.doorId == VaultDoor:GetAttribute("DoorId") then crack_duration = tonumber(Payload.duration) or 15 end
    end)
    g.Auto_Farm_Status("Opening the vault.")
    local vault_result = g.Auto_Farm_Press_Prompt(VaultPrompt, {speaker.Character, VaultDoor, g.Find_Client_Loose_Loot_Folder_WS()}, function()
        return crack_duration ~= nil or VaultDoor:GetAttribute("DoorState") ~= "Closed"
    end)
    if StartedConn then StartedConn:Disconnect() end
    g.Auto_Farm_Release_Hold()
    if crack_duration then
        g.Vault_Crack_Until = os.clock() + crack_duration + 5
        g.notify("Success", "The Safe Cracker is on the vault. Hiding until it opens.", 4)
        g.Auto_Farm_Hide()
        return true
    end
    if VaultDoor:GetAttribute("DoorState") ~= "Closed" then
        g.notify("Success", "The vault is open.", 4)
        return true
    end
    g.Auto_Farm_Note("Vault" .. vault_result)
    local was_watched = vault_result == "OwnerWatching" or vault_result == "TurnedAround"
    if was_watched then g.Vault_Retry_After = os.clock() + 5 end
    g.Auto_Farm_Status(was_watched and "The vault door is being watched, trying again in 5s." or "The vault door didn't respond, trying again in 15s.")
    g.Auto_Farm_Hide()
    return true
end

g.Auto_Farm_Reset_House = function()
    g.Laser_Retry_After = 0
    g.Laser_House_Spent = false
    g.Vault_Retry_After = 0
    g.Vault_Crack_Until = nil
    g.Auto_Farm_Skip = {}
    g.Auto_Farm_Skip_Reasons = {}
    g.Auto_Farm_Fail_Points = {}
    g.Auto_Farm_Stuck_Held = 0
    g.Auto_Farm_Clear_Since = nil
    g.Auto_Farm_Rechecked = false
    g.Auto_Farm_Leave_After = 0
    g.Auto_Farm_Hide_Point = nil
    g.Auto_Farm_Cops_Epoch = nil
    g.Auto_Farm_Police_At = nil
    g.Auto_Farm_Cops_Banked = false
end

g.Auto_Farm_Is_Leaving = function()
    return speaker:GetAttribute("Extracted") == true or speaker:GetAttribute("LeftByVan") ~= nil or speaker:GetAttribute("ExtractEndsAt") ~= nil
end

g.Get_Van_Door_Position = function()
    local SpawnModel = Workspace:FindFirstChild("Spawn")
    local VanModel = SpawnModel and SpawnModel:FindFirstChild("Van")
    local VanRoot = VanModel and VanModel:FindFirstChild("Root")
    if not VanRoot or not VanRoot:IsA("BasePart") then return nil end
    local stand_position = VanRoot.CFrame:PointToWorldSpace(Vector3.new(-9.2, 5.6, -11.4))
    local Params = RaycastParams.new()
    Params.FilterType = Enum.RaycastFilterType.Exclude
    Params.RespectCanCollide = true
    Params.FilterDescendantsInstances = {speaker.Character}
    local FloorHit = Workspace:Raycast(stand_position, Vector3.new(0, -10, 0), Params)
    return FloorHit and FloorHit.Position + Vector3.new(0, 3.1, 0) or stand_position
end

g.Auto_Farm_Press_Leave = function(leave_message)
    local ExtractRequest = g.Find_Remote_In_RS("van", "vanextractrequest")
    local Leave_Spots = {
        {source_name = "Button", Get_Position = g.Get_Van_Start_Position},
        {source_name = "Button", Get_Position = g.Get_Van_Start_Position},
        {source_name = "Door", Get_Position = g.Get_Van_Door_Position}
    }
    local press_count = 0
    for _, Leave_Spot in ipairs(Leave_Spots) do
        local leave_position = ExtractRequest and Leave_Spot.Get_Position()
        if leave_position then
            if not g.Auto_Farm_Move_To(leave_position) then return end
            task.wait(g.Auto_Farm_Settle_Time())
            if Workspace:GetAttribute("HousePhase") ~= "House" or g.Auto_Farm_Is_Leaving() or not getgenv().Auto_Leave_House then return end
            press_count += 1
            if press_count == 1 then
                g.notify("Success", leave_message, 5)
            else
                g.Auto_Farm_Status("The van hasn't left yet, trying again.")
            end
            ExtractRequest:FireServer(Leave_Spot.source_name)
            local start_time = os.clock()
            while g.Auto_Farm_Running() and os.clock() - start_time < 3 do
                if Workspace:GetAttribute("HousePhase") ~= "House" or g.Auto_Farm_Is_Leaving() then return end
                task.wait(0.1)
            end
            if not g.Auto_Farm_Running() then return end
        end
    end
    if press_count == 0 then
        g.Auto_Farm_Leave_After = os.clock() + 5
        g.notify("Error", "The van's leave button was not found.", 5)
        return
    end
    if g.Auto_Farm_Cops_Called() or g.Auto_Farm_Is_Alerted() then return end
    g.Auto_Farm_Leave_After = os.clock() + 10
    g.notify("Warning", "The van didn't leave, trying again soon.", 5)
end

g.Auto_Farm_Leave_House = function(noticed_message)
    local wait_message, waiting_count, left_count, seen_value = g.Auto_Farm_Wait_Message()
    local required_names = g.Auto_Farm_Required_Names()
    local only_junk = g.Auto_Farm_Only_Junk_Left()
    if waiting_count > 0 and not only_junk then
        g.Auto_Farm_Clear_Since = nil
        g.Auto_Farm_Status(required_names ~= "" and "Still needs: " .. required_names .. ". " .. wait_message or wait_message)
        return
    end
    if not g.Auto_Farm_Rechecked and not noticed_message and not only_junk then
        g.Auto_Farm_Rechecked = true
        g.Auto_Farm_Skip = {}
        g.Auto_Farm_Skip_Reasons = {}
        for node_id, fail_points in pairs(g.Auto_Farm_Fail_Points) do
            g.Auto_Farm_Fail_Points[node_id] = math.min(fail_points, 14)
        end
        g.Auto_Farm_Status("Re-checking the house for anything missed.")
        return
    end
    if not getgenv().Auto_Leave_House then
        g.Auto_Farm_Status(wait_message .. " Auto Leave House is off.")
        return
    end

    local total_value = tonumber(Workspace:GetAttribute("HouseLootTotal")) or 0
    local remaining_value = tonumber(Workspace:GetAttribute("HouseLootRemaining")) or 0
    local banked_value = tonumber(speaker:GetAttribute("HeistBanked")) or 0
    if total_value > 0 and remaining_value >= total_value or total_value <= 0 and banked_value <= 0 then
        g.Auto_Farm_Clear_Since = nil
        g.Auto_Farm_Status("Waiting for the loot to load.")
        return
    end
    if Workspace:GetAttribute("VanLeaveNeedsClear") == true and speaker:GetAttribute("HeistCleared") ~= true then
        local owed_value = (tonumber(speaker:GetAttribute("HeistTarget")) or 0) - banked_value
        if owed_value > 0 then
            g.Auto_Farm_Status("The van won't leave until you've robbed $" .. math.ceil(owed_value) .. " more.")
            return
        end
    end

    if required_names ~= "" then
        g.Auto_Farm_Clear_Since = nil
        g.Auto_Farm_Status("Can't move on from this house without: " .. required_names .. ".")
        return
    end

    g.Auto_Farm_Clear_Since = g.Auto_Farm_Clear_Since or os.clock()
    local check_time = remaining_value > seen_value and 20 or 4
    if only_junk and remaining_value - seen_value <= total_value * 0.01 then check_time = 4 end
    if noticed_message then check_time = remaining_value > seen_value and 4 or 0 end
    if os.clock() - g.Auto_Farm_Clear_Since < check_time or os.clock() < g.Auto_Farm_Leave_After then
        g.Auto_Farm_Status(only_junk and "Nothing left worth grabbing. Checking one last time before leaving." or "Checking the house one last time before leaving.")
        return
    end
    if only_junk and not noticed_message then
        g.Auto_Farm_Press_Leave("Nothing left worth grabbing. Leaving for the hideout.")
        return
    end
    g.Auto_Farm_Press_Leave(noticed_message or left_count > 0 and wait_message .. " Leaving for the hideout." or "Everything's collected. Leaving for the hideout.")
end

g.Auto_Farm_Has_All_Loot = function()
    if g.Auto_Farm_Only_Junk_Left() then return true end
    if g.Auto_Farm_Next_Loot() then return false end
    local _, waiting_count = g.Auto_Farm_Wait_Message()
    return waiting_count == 0 and g.Auto_Farm_Required_Names() == ""
end

g.Auto_Farm_Handle_Alert = function()
    local is_alerted = g.Auto_Farm_Is_Alerted()
    local cops_called = g.Auto_Farm_Cops_Called()
    if not is_alerted and not cops_called then return false end
    local can_leave = g.Auto_Farm_Can_Leave()
    if cops_called and can_leave and getgenv().Auto_Leave_House then
        if os.clock() >= g.Auto_Farm_Leave_After then
            g.Auto_Farm_Status("The cops were called. Banking your loot and leaving.")
            g.Auto_Farm_Bank()
            if Workspace:GetAttribute("HousePhase") == "House" and g.Auto_Farm_Running() then g.Auto_Farm_Press_Leave("The cops were called. Leaving for the hideout.") end
            return true
        end
        g.Auto_Farm_Hide()
        g.Auto_Farm_Status("The cops were called. The van's leave button is missing, hiding for a moment.")
        task.wait(0.25)
        return true
    end
    local police_left = g.Auto_Farm_Police_At and g.Auto_Farm_Police_At - os.clock() or nil
    local cops_searching = (tonumber(Workspace:GetAttribute("PoliceSearchLeft")) or 0) > 0 or police_left ~= nil and police_left <= 0 and police_left > -5
    if cops_called and not can_leave and not cops_searching and (not g.Auto_Farm_Cops_Banked or police_left and police_left < 10) then
        g.Auto_Farm_Cops_Banked = true
        local used_slots, _, held_count = g.Get_Sack_Slots()
        if used_slots and (used_slots > 0 or held_count > g.Auto_Farm_Stuck_Held or speaker:GetAttribute("CarryingHeavy") == true) then
            g.Auto_Farm_Status("The cops were called. Banking what you've got to reach the target.")
            g.Auto_Farm_Bank()
            return true
        end
    end
    if not is_alerted and not cops_searching then return false end
    if getgenv().Auto_Leave_House and os.clock() >= g.Auto_Farm_Leave_After and g.Auto_Farm_Has_All_Loot() then
        local used_slots, _, held_count = g.Get_Sack_Slots()
        if used_slots and (used_slots > 0 or held_count > g.Auto_Farm_Stuck_Held or speaker:GetAttribute("CarryingHeavy") == true) then
            g.Auto_Farm_Status("Someone noticed you. Banking the last of your loot.")
            if not g.Auto_Farm_Bank() then return true end
        else
            g.Auto_Farm_Hide()
        end
        if used_slots then g.Auto_Farm_Leave_House("Someone noticed you and the loot's all in. Leaving for the hideout.") end
        task.wait(0.25)
        return true
    end
    g.Auto_Farm_Hide()
    g.Auto_Farm_Status(cops_searching and "The cops are searching. Hiding until they leave." or "Someone noticed you. Hiding until they calm down.")
    task.wait(0.25)
    return true
end

g.Auto_Farm_House_Step = function()
    g.Auto_Farm_Lot_Idle_Since = nil
    if g.Auto_Farm_Is_Leaving() then
        g.Auto_Farm_Status("Heading to the hideout.")
        task.wait(0.5)
        return
    end
    local house_epoch = Workspace:GetAttribute("HouseEpoch")
    if house_epoch ~= g.Auto_Farm_House_Epoch then
        g.Auto_Farm_House_Epoch = house_epoch
        g.Auto_Farm_Reset_House()
    end
    if g.Auto_Farm_Handle_Alert() then return end
    if speaker:GetAttribute("CarryingHeavy") == true then
        g.Auto_Farm_Bank()
        return
    end
    if g.Auto_Farm_Dig_Treasure() then return end

    local used_slots, max_slots, held_count = g.Get_Sack_Slots()
    if not used_slots then
        g.Auto_Farm_Go_To_Van()
        g.Auto_Farm_Status("Waiting for the game to send your sack.")
        task.wait(1)
        return
    end
    g.Auto_Farm_Stuck_Held = math.min(g.Auto_Farm_Stuck_Held, held_count)
    local Next_Item = not g.Auto_Farm_Only_Junk_Left() and g.Auto_Farm_Next_Loot() or nil
    if not Next_Item and used_slots == 0 and held_count <= g.Auto_Farm_Stuck_Held then
        if g.Auto_Farm_Crack_Vault() then return end
        g.Auto_Farm_Hide()
        g.Auto_Farm_Leave_House()
        task.wait(1)
        return
    end
    g.Auto_Farm_Clear_Since = nil
    if used_slots >= max_slots or not Next_Item then
        g.Auto_Farm_Bank()
        return
    end
    if g.Auto_Farm_Lasers_Block(Next_Item) then return end
    local is_two_handed = Next_Item:GetAttribute("Category") == "TwoHanded"
    local collect_result = g.Auto_Farm_Collect(Next_Item)
    if g.Auto_Farm_Hold_Conn then g.Auto_Farm_Go_To_Van() end
    g.Auto_Farm_Release_Hold()
    if collect_result == "SackFull" and used_slots > 0 or collect_result == "ToolbarFull" and held_count > g.Auto_Farm_Stuck_Held then
        g.Auto_Farm_Bank()
    elseif collect_result == "ToolbarFull" then
        g.Auto_Farm_Fail_Points[Next_Item:GetAttribute("SourceNode")] = 25
    end
    if collect_result == "Collected" and is_two_handed then
        local start_time = os.clock()
        while speaker:GetAttribute("CarryingHeavy") ~= true and os.clock() - start_time < 1 do task.wait(0.05) end
        g.Auto_Farm_Bank()
    end
end

g.Find_Sell_Lift_WS = function()
    local HideoutLot = g.Get_HideOut_Lot_Model_WS()
    local ArtFolder = HideoutLot and HideoutLot:FindFirstChild("Art")
    local SellYard = ArtFolder and ArtFolder:FindFirstChild("SellYard")
    return SellYard and SellYard:FindFirstChild("SellLift") or nil
end

g.Find_Sell_Lever_Prompt = function()
    local SellLift = g.Find_Sell_Lift_WS()
    local LeverModel = SellLift and SellLift:FindFirstChild("Lever")
    local LeverPrompt = LeverModel and LeverModel:FindFirstChild("SellLeverPrompt", true)
    if not LeverPrompt or not LeverPrompt:IsA("ProximityPrompt") or not LeverPrompt.Parent:IsA("BasePart") then return nil end
    return LeverPrompt
end

g.Get_Sell_Position = function()
    local SellLift = g.Find_Sell_Lift_WS()
    local LeverPrompt = g.Find_Sell_Lever_Prompt()
    if not SellLift or not LeverPrompt then return nil end
    local lift_position = SellLift:GetPivot().Position
    local lever_position = LeverPrompt.Parent.Position
    return Vector3.new((lift_position.X + lever_position.X) / 2, lever_position.Y, lever_position.Z + 2.5)
end

g.Auto_Farm_Next_Piece = function()
    for _, Piece in ipairs(CollectionService:GetTagged("LotUnloadProp")) do
        if Piece:IsA("Model") and Piece:IsDescendantOf(Workspace) and Piece:GetAttribute("LotShelfSlot") == nil and not g.Auto_Farm_Is_Skipped(Piece) then
            return Piece
        end
    end
    return nil
end

g.Get_Piece_Position = function(Piece)
    for _, v in ipairs(Piece:GetDescendants()) do
        if v:IsA("BasePart") and v:GetAttribute("LotUnloadAnchor") == true then return v.Position end
    end
    return g.Get_Item_Position(Piece)
end

g.Auto_Farm_Wait_For_Carry = function(should_carry, time_out)
    local start_time = os.clock()
    while g.Auto_Farm_Running() and os.clock() - start_time < time_out do
        if (speaker:GetAttribute("LotCarry") ~= nil) == should_carry then return true end
        task.wait(0.05)
    end
    return (speaker:GetAttribute("LotCarry") ~= nil) == should_carry
end

getgenv().Auto_Start_Next_Robbery = true
g.Auto_Farm_Lot_Idle_Since = nil
g.Auto_Farm_Start_After = 0
g.Get_Van_Start_Position = function()
    local SpawnModel = Workspace:FindFirstChild("Spawn")
    local VanModel = SpawnModel and SpawnModel:FindFirstChild("Van")
    local VanRoot = VanModel and VanModel:FindFirstChild("Root")
    local ButtonPoint = VanRoot and VanRoot:FindFirstChild("RollOutButtonPoint")
    if not ButtonPoint or not ButtonPoint:IsA("Attachment") then return nil end
    local button_offset = VanRoot.CFrame:PointToObjectSpace(ButtonPoint.WorldPosition)
    local stand_position = VanRoot.CFrame:PointToWorldSpace(button_offset - Vector3.new(math.sign(button_offset.X) * 3, 0, 0))
    local Params = RaycastParams.new()
    Params.FilterType = Enum.RaycastFilterType.Exclude
    Params.RespectCanCollide = true
    Params.FilterDescendantsInstances = {speaker.Character}
    local FloorHit = Workspace:Raycast(stand_position, Vector3.new(0, -10, 0), Params)
    return FloorHit and FloorHit.Position + Vector3.new(0, 3.1, 0) or stand_position
end

g.Auto_Farm_Has_Unsold = function()
    for _, Piece in ipairs(CollectionService:GetTagged("LotUnloadProp")) do
        if Piece:IsDescendantOf(Workspace) and Piece:GetAttribute("LotShelfSlot") == nil then return true end
    end
    for _, Player in ipairs(Players:GetPlayers()) do
        if Player:GetAttribute("LotCarry") ~= nil then return true end
    end
    return false
end

g.Auto_Upgrade_State = {
    enabled = false,
    Buy_Thread = nil,
    busy_until = 0,
    retry_after = 0,
    Checked_Cash = nil
}

g.Upgrade_Order = {"deep_pockets", "strong_back", "soft_soles", "fast_feet", "lungs", "second_wind"}
g.Upgrade_Names = {
    deep_pockets = "Deep Pockets",
    strong_back = "Strength",
    soft_soles = "Soft Soles",
    fast_feet = "Fast Feet",
    lungs = "Lungs",
    second_wind = "Second Wind"
}

g.Find_Upgrade_Remote_Function = function(remote_name)
    local Folder = g.Find_Folder_RS("gearstore")
    if not Folder or not Folder:IsA("Folder") then return nil end
    for _, v in ipairs(Folder:GetChildren()) do
        if v:IsA("RemoteFunction") and v.Name:lower() == remote_name then return v end
    end
    return nil
end

g.Get_Upgrade_Snapshot = function()
    local SnapshotRemote = g.Find_Upgrade_Remote_Function("requestskillsnapshot")
    if not SnapshotRemote then return nil end
    local ok, Snapshot = pcall(function() return SnapshotRemote:InvokeServer() end)
    if not ok or typeof(Snapshot) ~= "table" or typeof(Snapshot.skills) ~= "table" then return nil end
    return Snapshot
end

g.Next_Upgrade = function(Snapshot)
    if typeof(Snapshot) ~= "table" or typeof(Snapshot.skills) ~= "table" then return nil end
    local run_cash = tonumber(Snapshot.cash) or 0
    for _, upgrade_id in ipairs(g.Upgrade_Order) do
        for _, Upgrade in pairs(Snapshot.skills) do
            if typeof(Upgrade) == "table" and Upgrade.id == upgrade_id then
                local next_price = tonumber(Upgrade.nextPrice)
                if next_price and not Upgrade.locked and run_cash >= next_price then return Upgrade end
            end
        end
    end
    return nil
end

g.Get_Upgrade_Stand_Position = function()
    for _, Computer in ipairs(CollectionService:GetTagged("LotComputer")) do
        local ComputerPoint = Computer:IsDescendantOf(Workspace) and Computer:FindFirstChild("GearComputer", true)
        local ScreenPart = Computer:FindFirstChild("ComputerScreenA", true)
        if ComputerPoint and ComputerPoint:IsA("Attachment") and ScreenPart and ScreenPart:IsA("BasePart") then
            local point_position = ComputerPoint.WorldPosition
            local offset = point_position - ScreenPart.Position
            local flat_offset = Vector3.new(offset.X, 0, offset.Z)
            if flat_offset.Magnitude > 0.05 then
                local stand_position = point_position + flat_offset.Unit * 4
                local Params = RaycastParams.new()
                Params.FilterType = Enum.RaycastFilterType.Exclude
                Params.RespectCanCollide = true
                Params.FilterDescendantsInstances = {speaker.Character}
                local FloorHit = Workspace:Raycast(stand_position + Vector3.new(0, 1, 0), Vector3.new(0, -14, 0), Params)
                if FloorHit then return FloorHit.Position + Vector3.new(0, 3.1, 0) end
            end
        end
    end
    return nil
end

g.Buy_Upgrades = function()
    local Manager = g.Auto_Upgrade_State
    if not Manager.enabled or os.clock() < Manager.busy_until or os.clock() < Manager.retry_after then return false end
    if Workspace:GetAttribute("HousePhase") ~= "Hideout" or speaker:GetAttribute("LotCarry") ~= nil then return false end
    local run_cash = tonumber(speaker:GetAttribute("RunCash"))
    if not run_cash or run_cash == Manager.Checked_Cash then return false end
    local PurchaseRemote = g.Find_Upgrade_Remote_Function("requestskillpurchase")
    local Snapshot = g.Get_Upgrade_Snapshot()
    if not PurchaseRemote or not Snapshot then
        Manager.retry_after = os.clock() + 5
        return false
    end
    local Upgrade = g.Next_Upgrade(Snapshot)
    if not Upgrade then
        Manager.Checked_Cash = run_cash
        return false
    end

    local old_position = g.Get_Character_Position()
    local stand_position = g.Get_Upgrade_Stand_Position()
    if not old_position or not stand_position or not g.Auto_Farm_Move_To(stand_position) then
        Manager.retry_after = os.clock() + 5
        return false
    end
    Manager.busy_until = os.clock() + 10
    task.wait(g.Auto_Farm_Settle_Time())
    local limited_count = 0
    while Upgrade and Manager.enabled and Workspace:GetAttribute("HousePhase") == "Hideout" do
        Manager.busy_until = os.clock() + 10
        local upgrade_name = g.Upgrade_Names[Upgrade.id]
        local ok, Result = pcall(function() return PurchaseRemote:InvokeServer(Upgrade.id) end)
        local reject_reason = ok and typeof(Result) == "table" and Result.reason or "NoReply"
        if ok and typeof(Result) == "table" and Result.ok then
            limited_count = 0
            g.notify("Success", "Bought " .. upgrade_name .. " level " .. tostring(Result.level or (tonumber(Upgrade.level) or 0) + 1) .. " for $" .. tostring(Result.price or Upgrade.nextPrice) .. ".", 4)
            Snapshot = typeof(Result.snapshot) == "table" and Result.snapshot or g.Get_Upgrade_Snapshot()
        elseif reject_reason == "RateLimited" and limited_count < 3 then
            limited_count += 1
            task.wait(1)
        else
            Manager.retry_after = os.clock() + 30
            g.notify("Warning", "Couldn't buy " .. upgrade_name .. " (" .. tostring(reject_reason) .. "), trying again in 30s.", 5)
            break
        end
        task.wait(0.5)
        Upgrade = g.Next_Upgrade(Snapshot)
    end
    Manager.busy_until = 0
    if not g.Auto_Farm_Running() and Workspace:GetAttribute("HousePhase") == "Hideout" then g.Auto_Farm_Move_To(old_position) end
    return true
end

g.Auto_Buy_Upgrades = function(state)
    if state ~= true and state ~= false then return end
    local Manager = g.Auto_Upgrade_State
    if state == Manager.enabled then return end
    if state then
        if not g.Find_Upgrade_Remote_Function("requestskillpurchase") then
            g.notify("Error", "RemoteFunction: RequestSkillPurchase was not found.", 3)
            return
        end

        Manager.enabled = true
        Manager.busy_until = 0
        Manager.retry_after = 0
        Manager.Checked_Cash = nil
        Manager.Buy_Thread = task.spawn(function()
            while Manager.enabled do
                if not g.Auto_Farm_Running() then
                    local ok, err = pcall(g.Buy_Upgrades)
                    if not ok then warn("Auto Buy Upgrades: " .. tostring(err)) end
                end
                task.wait(1)
            end
        end)
    else
        Manager.enabled = false
        if Manager.Buy_Thread then
            pcall(task.cancel, Manager.Buy_Thread)
            Manager.Buy_Thread = nil
        end
    end
end

g.Auto_Farm_Start_Next = function()
    if g.Buy_Upgrades() then return end
    if not getgenv().Auto_Start_Next_Robbery then
        g.Auto_Farm_Status("Everything's sold. Auto Start Next Robbery is off.")
        task.wait(0.5)
        return
    end
    if g.Auto_Farm_Has_Unsold() then
        g.Auto_Farm_Lot_Idle_Since = nil
        g.Auto_Farm_Status("Something in the van hasn't sold, so the next robbery is on hold.")
        task.wait(0.5)
        return
    end

    g.Auto_Farm_Lot_Idle_Since = g.Auto_Farm_Lot_Idle_Since or os.clock()
    if os.clock() - g.Auto_Farm_Lot_Idle_Since < 8 or os.clock() < g.Auto_Farm_Start_After then
        g.Auto_Farm_Status("Everything's sold. Waiting to start the next robbery.")
        task.wait(0.5)
        return
    end
    local LotAction = g.Find_Remote_In_RS("party", "requestlotaction")
    local start_position = g.Get_Van_Start_Position()
    if not LotAction or not start_position then
        g.Auto_Farm_Start_After = os.clock() + 30
        g.notify("Error", "The van's start button was not found.", 5)
        return
    end

    if not g.Auto_Farm_Move_To(start_position) then task.wait(1); return end
    task.wait(g.Auto_Farm_Settle_Time())
    if Workspace:GetAttribute("HousePhase") ~= "Hideout" or not getgenv().Auto_Start_Next_Robbery then return end
    LotAction:FireServer("Start", "Lever")
    local start_time = os.clock()
    while g.Auto_Farm_Running() and os.clock() - start_time < 12 do
        if Workspace:GetAttribute("HousePhase") ~= "Hideout" then return end
        g.Auto_Farm_Status("Waiting for the next robbery to start.")
        task.wait(0.25)
    end
    if Workspace:GetAttribute("LotStartPending") ~= true then g.notify("Warning", "The next robbery didn't start, trying again soon.", 5) end
    g.Auto_Farm_Start_After = os.clock() + 15
end

g.Auto_Farm_Hideout_Step = function()
    g.Auto_Farm_House_Epoch = nil
    local LotGrab = g.Find_Remote_In_RS("party", "lotgrab")
    local sell_position = g.Get_Sell_Position()
    if not LotGrab or not sell_position then
        g.Auto_Farm_Status("Waiting for the hideout to load.")
        task.wait(1)
        return
    end
    if speaker:GetAttribute("LotCarry") ~= nil then
        g.Auto_Farm_Move_To(sell_position)
        task.wait(0.25)
        LotGrab:FireServer("Sell")
        if not g.Auto_Farm_Wait_For_Carry(false, 2) then task.wait(1) end
        return
    end

    local Piece = g.Auto_Farm_Next_Piece()
    if Piece then
        local piece_position = g.Get_Piece_Position(Piece)
        if piece_position and g.Auto_Farm_Move_To(piece_position + Vector3.new(0, 3, 0)) then
            task.wait(0.25)
            LotGrab:FireServer("Grab", Piece)
            if g.Auto_Farm_Wait_For_Carry(true, 1.5) then return end
        end
        g.Auto_Farm_Skip[Piece] = os.clock() + 10
        return
    end

    if (tonumber(Workspace:GetAttribute("LotBinUnits")) or 0) <= 0 then g.Auto_Farm_Start_Next(); return end
    local LeverPrompt = g.Find_Sell_Lever_Prompt()
    g.Auto_Farm_Move_To(sell_position)
    task.wait(0.5)
    if LeverPrompt and LeverPrompt.Enabled and fireproximityprompt and typeof(fireproximityprompt) == "function" then fireproximityprompt(LeverPrompt) end
    g.Auto_Farm_Start_After = os.clock() + 16
    task.wait(1.5)
end

g.Auto_Sack_Cycle = function(state)
    if state ~= true and state ~= false then return end
    if state == getgenv().Auto_Sack_Cycle_Toggled then return end
    if state then
        local PickupRejected = g.Find_Remote_In_RS("inventory", "pickuprejected")
        if not g.Find_Request_Pickup_Remote_Event() then
            g.notify("Error", "RemoteEvent: RequestPickup was not found.", 3)
            return
        end

        if not g.Find_Inventory_Snapshot_Remote_Function() then
            g.notify("Error", "RemoteFunction: RequestInventorySnapshot was not found.", 3)
            return
        end

        if getgenv().NPC_No_Awareness_Toggled then
            g.Turn_Off_No_Awareness()
            g.notify("Warning", "Turned off No Awareness so Auto Farm can tell when someone notices you.", 5)
        end
        getgenv().Auto_Sack_Cycle_Toggled = true
        g.Auto_Farm_Reset_House()
        g.Auto_Farm_Lot_Idle_Since = nil
        g.Auto_Farm_Start_After = 0
        g.Auto_Farm_Status_After = 0
        getgenv().Auto_Farm_Reject_Counts = {}
        if PickupRejected then
            g.Auto_Farm_Reject_Conn = PickupRejected.OnClientEvent:Connect(function(Payload)
                if typeof(Payload) == "table" then g.Auto_Farm_Last_Reject = Payload end
            end)
        end

        g.Auto_Farm_Watch_Alarms()
        g.Auto_Sack_Cycle_Thread = task.spawn(function()
            while g.Auto_Farm_Running() do
                local house_phase = Workspace:GetAttribute("HousePhase")
                local ok, err = true, nil
                if house_phase == "House" then
                    ok, err = pcall(g.Auto_Farm_House_Step)
                elseif house_phase == "Hideout" then
                    ok, err = pcall(g.Auto_Farm_Hideout_Step)
                else
                    g.Auto_Farm_Status("Waiting for the next house.")
                    task.wait(1)
                end
                if not ok then
                    warn("Auto Farm: " .. tostring(err))
                    task.wait(1)
                end
                task.wait(0.1)
            end
        end)
    else
        getgenv().Auto_Sack_Cycle_Toggled = false
        if g.Auto_Sack_Cycle_Thread then
            pcall(task.cancel, g.Auto_Sack_Cycle_Thread)
            g.Auto_Sack_Cycle_Thread = nil
        end
        if g.Auto_Farm_Reject_Conn then
            g.Auto_Farm_Reject_Conn:Disconnect()
            g.Auto_Farm_Reject_Conn = nil
        end
        g.Auto_Farm_Stop_Alarm_Watch()
        g.Auto_Farm_Release_Hold()
    end
end

if getgenv().Auto_Collect_Toggled then getgenv().Auto_Collect_Toggled = false end
g.Auto_Collect = function(state, max_distance)
    if state ~= true and state ~= false then return end
    if state then
        local RequestPickup = g.Find_Remote_In_RS("inventory", "requestpickup")
        if not RequestPickup or not RequestPickup:IsA("RemoteEvent") then return end
        getgenv().Auto_Collect_Toggled = true
        getgenv().Auto_Collect_Seen = {}
        local Radius = max_distance or 10
        g.Auto_Collect_Thread_Main = task.spawn(function()
            while getgenv().Auto_Collect_Toggled == true do
                local CharPos = g.Get_Character_Position()
                local LootFolder = g.Find_Client_Loose_Loot_Folder_WS()
                if CharPos and LootFolder and LootFolder:IsA("Folder") then
                    for _, Container in ipairs(LootFolder:GetChildren()) do
                        local NodeId = Container:GetAttribute("SourceNode")
                        local ItemId = Container:GetAttribute("ItemId")
                        local ItemPos = g.Get_Item_Position(Container)
                        if NodeId ~= nil and ItemId ~= nil and ItemPos and not getgenv().Auto_Collect_Seen[NodeId] then
                            if (ItemPos - CharPos).Magnitude <= Radius then
                                getgenv().Auto_Collect_Seen[NodeId] = true
                                RequestPickup:FireServer({
                                    nodeId = NodeId,
                                    itemId = ItemId
                                })
                            end
                        end
                    end
                end
                task.wait(0.1)
            end
            g.Auto_Collect_Thread_Main = nil
        end)

        g.Auto_Collect_Prompt_Conn = ProximityPromptService.PromptShown:Connect(function(Prompt)
            Prompt.HoldDuration = 0
            wait(0)
            if fireproximityprompt and typeof(fireproximityprompt) == "function" then fireproximityprompt(Prompt) end
        end)
    else
        getgenv().Auto_Collect_Toggled = false
        pcall(function() task.cancel(g.Auto_Collect_Thread_Main) end)
        g.Auto_Collect_Thread_Main = nil
        if g.Auto_Collect_Prompt_Conn then
            g.Auto_Collect_Prompt_Conn:Disconnect()
            g.Auto_Collect_Prompt_Conn = nil
        end
    end
end

g.Instant_Prompts_Toggled = false
g.Instant_Prompts = function(state)
	if state ~= true and state ~= false then return end
	if state then
		if g.Instant_Prompts_Toggled then return end
		g.Auto_Collect(false)
		g.Instant_Prompts_Toggled = true
		g.Instant_Prompts_Conn = ProximityPromptService.PromptShown:Connect(function(Prompt) Prompt.HoldDuration = 0 end)
	else
		g.Instant_Prompts_Toggled = false
		if g.Instant_Prompts_Conn then
			g.Instant_Prompts_Conn:Disconnect()
			g.Instant_Prompts_Conn = nil
		end
	end
end

g.Auto_Collect_Random = function(max_distance)
    local RequestPickup = g.Find_Remote_In_RS("inventory", "requestpickup")
    if not RequestPickup or not RequestPickup:IsA("RemoteEvent") then return end
    local LootFolder = g.Find_Client_Loose_Loot_Folder_WS()
    if not LootFolder or not LootFolder:IsA("Folder") then return end
    local CharPos = g.Get_Character_Position()
    if not CharPos then return end
    local Radius = max_distance or 5
    local Candidates = {}
    for _, Container in ipairs(LootFolder:GetChildren()) do
        local NodeId = Container:GetAttribute("SourceNode")
        local ItemId = Container:GetAttribute("ItemId")
        local ItemPos = g.Get_Item_Position(Container)
        if NodeId ~= nil and ItemId ~= nil and ItemPos and (ItemPos - CharPos).Magnitude <= Radius then
            table.insert(Candidates, {NodeId = NodeId, ItemId = ItemId})
        end
    end

    if #Candidates == 0 then g.notify("Warning", "Did not find any items to collect.", 3); return end
    local Pick = Candidates[math.random(1, #Candidates)]
    RequestPickup:FireServer({
        nodeId = Pick.NodeId,
        itemId = Pick.ItemId
    })
end

g.Collect_Random_Rarity = function(rarity, max_distance)
    if typeof(rarity) ~= "string" or rarity == "" then return end
    local RequestPickup = g.Find_Remote_In_RS("inventory", "requestpickup")
    if not RequestPickup or not RequestPickup:IsA("RemoteEvent") then return end
    local LootFolder = g.Find_Client_Loose_Loot_Folder_WS()
    if not LootFolder or not LootFolder:IsA("Folder") then return end
    local CharPos = g.Get_Character_Position()
    if not CharPos then return end
    local Radius = max_distance or 14
    local Candidates = {}
    for _, Container in ipairs(LootFolder:GetChildren()) do
        local NodeId = Container:GetAttribute("SourceNode")
        local ItemId = Container:GetAttribute("ItemId")
        local Rarity = Container:GetAttribute("Rarity")
        local ItemPos = g.Get_Item_Position(Container)
        if NodeId ~= nil and ItemId ~= nil and Rarity == rarity and ItemPos and (ItemPos - CharPos).Magnitude <= Radius then
            table.insert(Candidates, {NodeId = NodeId, ItemId = ItemId})
        end
    end

    if #Candidates == 0 then g.notify("Warning", "Did not find any items to collect (or items of the specified rarity).", 5); return end
    local Pick = Candidates[math.random(1, #Candidates)]
    RequestPickup:FireServer({
        nodeId = Pick.NodeId,
        itemId = Pick.ItemId
    })
end

g.Rename_NPC = function(npc_name, new_display_name)
    if typeof(npc_name) ~= "string" or npc_name == "" then return end
    if typeof(new_display_name) ~= "string" or new_display_name == "" then return end
    for _, Npc in ipairs(g.Get_All_NPCs()) do
        if Npc.Name == npc_name then
            Npc:SetAttribute("NpcDisplayName", new_display_name)
            return
        end
    end
end

local Names = {}
local function Get_NPC_Names()
    for _, NPC in ipairs(g.Get_All_NPCs()) do table.insert(Names, NPC.Name) end
    return Names
end

local StealthPage = Window:Page({Name = "Stealth", Icon = "rbxassetid://7368471234", Columns = 2})
local CombatPage = Window:Page({Name = "Combat", Icon = "rbxassetid://7368471234", Columns = 1})
local LootPage = Window:Page({Name = "Loot", Icon = "rbxassetid://7368471234", Columns = 2})
local UIPage = Window:Page({Name = "UI", Icon = "rbxassetid://7368471234", Columns = 2})
local NoiseSection = StealthPage:Section({Name = "Noise", Side = 1})
local HidingSection = StealthPage:Section({Name = "Hiding", Side = 1})
local WantedSection = StealthPage:Section({Name = "Wanted", Side = 2})
local NpcSection = StealthPage:Section({Name = "NPCs", Side = 2})
local PunchSection = CombatPage:Section({Name = "Punch", Side = 1})
local ItemEspSection = LootPage:Section({Name = "ESP", Side = 1})
local CollectSection = LootPage:Section({Name = "Collection", Side = 1})
local InventorySection = LootPage:Section({Name = "Inventory", Side = 2})
local UISection = UIPage:Section({Name = "UI", Side = 1})

NoiseSection:Toggle({
Name = "Suppress Noise",
Flag = "SuppressNoise",
Default = false,
Callback = function(value)
    if value then
        g.Suppress_Noise(speaker)
    else
        g.Stop_Suppress_Noise()
    end
end,})

HidingSection:Toggle({
Name = "Hide Anywhere (Semi-Working)",
Flag = "HideAnywhere",
Default = false,
Callback = function(value)
    g.Hide_Anywhere(value)
end,})

WantedSection:Button():Add("No Wanted Stars", function()
    g.No_Wanted_Stars()
end)

NpcSection:Toggle({
Name = "NPC ESP",
Flag = "NpcEsp",
Default = false,
Callback = function(value)
    g.NPC_ESP(value)
end,})

g.No_Awareness_Toggle_UI = NpcSection:Toggle({
Name = "No Awareness (Broken?)",
Flag = "NpcNoAwareness",
Default = false,
Callback = function(value)
    g.NPC_No_Awareness(value)
end,})

NpcSection:Button():Add("Spot NPC Instantly (FE)", function()
    g.NPC_Spot_Report()
end)

NpcSection:Toggle({
Name = "Anti Spot (NPC)",
Flag = "AntiSpotFromNpcToggleUI",
Default = false,
Callback = function(value)
    g.Anti_Spot_From_NPC(value)
end,})

PunchSection:Toggle({
Name = "Punch Aura (FE)",
Flag = "PunchAuraToggleUI",
Default = false,
Callback = function(value)
    g.Punch_Aura(value)
end,})

ItemEspSection:Toggle({
Name = "Item ESP",
Flag = "ItemEspToggleUI",
Default = false,
Callback = function(value)
    g.Item_ESP(value)
end,})

CollectSection:Toggle({
Name = "Auto Farm",
Flag = "AutoSackCycleToggleUI",
Default = false,
Callback = function(value)
    g.Auto_Sack_Cycle(value)
end,})

CollectSection:Toggle({
Name = "Auto Leave House",
Flag = "AutoLeaveHouseToggleUI",
Default = true,
Callback = function(value)
    getgenv().Auto_Leave_House = value
end,})

CollectSection:Toggle({
Name = "Auto Hack Lasers",
Flag = "AutoHackLasersToggleUI",
Default = true,
Callback = function(value)
    getgenv().Auto_Hack_Lasers = value
end,})

CollectSection:Toggle({
Name = "Auto Crack Vault",
Flag = "AutoCrackVaultToggleUI",
Default = true,
Callback = function(value)
    getgenv().Auto_Crack_Vault = value
end,})

CollectSection:Toggle({
Name = "Auto Start Next Robbery",
Flag = "AutoStartNextRobberyToggleUI",
Default = true,
Callback = function(value)
    getgenv().Auto_Start_Next_Robbery = value
end,})

CollectSection:Toggle({
Name = "Auto Buy Upgrades",
Flag = "AutoBuyUpgradesToggleUI",
Default = false,
Callback = function(value)
    g.Auto_Buy_Upgrades(value)
end,})

CollectSection:Toggle({
Name = "Auto Skip Cutscenes",
Flag = "AutoSkipCutscenesToggleUI",
Default = false,
Callback = function(value)
    g.Auto_Skip_Cutscenes(value)
end,})

CollectSection:Toggle({
Name = "Auto Close Newspaper",
Flag = "AutoCloseNewspaperToggleUI",
Default = false,
Callback = function(value)
    g.Auto_Close_Newspaper(value)
end,})

CollectSection:Toggle({
Name = "Auto Collect (FE)",
Flag = "AutoCollectToggleUI",
Default = false,
Callback = function(value)
    g.Auto_Collect(value)
end,})

CollectSection:Toggle({
Name = "Instant Prompts",
Flag = "InstantPromptsToggleUI",
Default = false,
Callback = function(value)
    g.Instant_Prompts(value)
end,})

NpcSection:Dropdown({
Name = "Target NPC",
Flag = "RenameTargetNpc",
Items = Get_NPC_Names(),
Default = nil,
Callback = function(value)
    getgenv().RenameTargetNpc = value
end,})

NpcSection:Textbox({
Name = "New Display Name",
Flag = "RenameNewName",
Default = "",
Callback = function(value)
    getgenv().RenameNewName = value
end,})

NpcSection:Button():Add("Rename", function()
    g.Rename_NPC(getgenv().RenameTargetNpc, getgenv().RenameNewName)
end)

CollectSection:Button():Add("Collect Random Item", function()
    g.Auto_Collect_Random()
end)

CollectSection:Dropdown({
Name = "Rarity Filter",
Flag = "RarityFilter",
Items = {"Common", "Uncommon", "Rare", "Exceptional"},
Default = "Common",
Callback = function(value)
    getgenv().RarityFilter = value
end,})

CollectSection:Button():Add("Collect Random (Rarity)", function()
    g.Collect_Random_Rarity(getgenv().RarityFilter)
end)

InventorySection:Slider({
Name = "WalkSpeed",
Flag = "WalkSpeed",
Min = 0, Max = 100, Default = 16, Decimals = 0,
Callback = function(value)
    g.Set_Target_Walkspeed(value)
end,})

InventorySection:Toggle({
Name = "WalkSpeed Lock",
Flag = "MovementLockToggleUI",
Default = false,
Callback = function(value)
    g.Toggle_Movement_Lock(value)
end,})

InventorySection:Toggle({
Name = "NoClip",
Flag = "NoClipToggleUI",
Default = false,
Callback = function(value)
    g.Toggle_NoClip(value)
end,})

--Midnight:Watermark("Flames Hub | Where creativity, innovation and quality is the default.")
UISection:Button():Add("Destroy UI", function()
    g.Auto_Sack_Cycle(false)
    g.Auto_Skip_Cutscenes(false)
    g.Auto_Close_Newspaper(false)
    g.Auto_Buy_Upgrades(false)
    pcall(function() Midnight:Unload() end)
    getgenv().Sneaky_Thief_Script_Hub_Executed = false
    wait(0.1)
    if Window and Window.Parent and Window:IsDescendantOf(game) then pcall(function() Window:Destroy() end) end
end)