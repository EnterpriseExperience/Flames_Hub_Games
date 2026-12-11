if not game:IsLoaded() then game.Loaded:Wait() end
local g = {}
g.MidnightSources = {
    "https://gitlab.com/flames2431233/Starter/-/raw/main/UIs/Midnight.lua?ref_type=heads",
    "https://raw.githubusercontent.com/EnterpriseExperience/Flames_Hub_Games/refs/heads/main/UIs/Midnight.lua",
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
local MarketplaceService = cloneref and cloneref(game:GetService("MarketplaceService")) or game:GetService("MarketplaceService")
local AssetService = cloneref and cloneref(game:GetService("AssetService")) or game:GetService("AssetService")
local StarterPlayer = cloneref and cloneref(game:GetService("StarterPlayer")) or game:GetService("StarterPlayer")
local speaker = Players.LocalPlayer
local PlayerGui = speaker:FindFirstChildOfClass("PlayerGui") or speaker:FindFirstChildWhichIsA("PlayerGui") or speaker:WaitForChild("PlayerGui")
local parent_gui = get_hidden_gui and get_hidden_gui() or gethui and gethui() or get_hui and get_hui() or CoreGui or PlayerGui
local ClipboardF = setclipboard or toclipboard or set_clipboard or (Clipboard and Clipboard.set) or g.blank_F
local Place_ID = game.PlaceId
local Job_ID = game.JobId
local Raw_Version = "V2.5.2"
local Script_Version = tostring(Raw_Version).."-MAT"
if getgenv().Military_Army_Tycoon_Script_Hub_Executed then return end
getgenv().Military_Army_Tycoon_Script_Hub_Executed = true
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

	return {
		send = send,
	}
end)()

local function Notify(type, text, duration) Notification_Library.send(tostring(type), tostring(text), tonumber(duration) or 5) end
local Midnight = loadstring(game:HttpGet(LIB_URL))()
local Window = Midnight:Window({
	Name = "Flames Hub | Military Army Tycoon | "..tostring(Script_Version),
})
local function hb(t)
    if not t or t <= 0 then RunService.Heartbeat:Wait(); return end
    local ok = pcall(task.wait, t)
    if not ok then RunService.Heartbeat:Wait() end
end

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

g.find_client_sync_Remote_Event_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("RemoteEvent") and v.Name:lower():find("client") and v.Name:lower():find("sync") then
            return v
        end
    end
    return nil
end

g.find_map_Folder_in_Workspace = function()
    for _, v in ipairs(Workspace:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("map") then
            return v
        end
    end
    return nil
end

g.find_creatures_in_Map_Folder_in_Workspace = function()
    local map = g.find_map_Folder_in_Workspace()
    if not map or not map:IsA("Folder") then return nil end
    for _, v in ipairs(map:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("creatures") then
            return v
        end
    end
    return nil
end

g.find_Use_Tool_Ability_Remote_Event_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("RemoteEvent") and v.Name:lower():find("use") and v.Name:lower():find("tool") and v.Name:lower():find("ability") then
            return v
        end
    end
    return nil
end

g.find_Spin_The_Wheel_Remote_Function_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("RemoteFunction") and v.Name:lower():find("spin") and v.Name:lower():find("wheel") then
            return v
        end
    end
    return nil
end

g.find_Sprint_Switch_Remote_Event_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("RemoteEvent") and v.Name:lower():find("sprint") and v.Name:lower():find("switch") then
            return v
        end
    end
    return nil
end
hb(0.1)
g.Get_Leaderstats_Folder_Player = function(player)
    if not player or not player:IsA("Player") then return nil end
    for _, v in ipairs(player:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("leaderstat") then
            return v
        end
    end
    return nil
end

g.Get_Current_Cash_Amount = function()
    local leader_stats_lp = g.Get_Leaderstats_Folder_Player(speaker)
    if not leader_stats_lp or not leader_stats_lp:IsA("Folder") then return 0 end
    local cash_value = leader_stats_lp:FindFirstChild("Money")
    if cash_value and cash_value:IsA("StringValue") then return cash_value.Value end
    return 0
end

g.Get_Current_Rebirths_Amount = function()
    local leader_stats_lp = g.Get_Leaderstats_Folder_Player(speaker)
    if not leader_stats_lp or not leader_stats_lp:IsA("Folder") then return 0 end
    local rebirths_value = leader_stats_lp:FindFirstChild("Rebirths")
    if rebirths_value and rebirths_value:IsA("StringValue") then return rebirths_value.Value end
    return 0
end

g.notif_styles = {
    Bonus = { Sound = 136728103067860, Volume = 0.5, Color = Color3.new(0.541176, 1, 0.490196) },
    None = { Color = Color3.new(1, 1, 1) },
    Money = { Sound = 102265069119715, Volume = 0.5, Color = Color3.new(0.541176, 1, 0.490196) },
    Negative = { Sound = 131998135929430, Volume = 1, Color = Color3.new(1, 0.239216, 0.239216) },
    MegaBonus = { Sound = 108168692709989, Volume = 0.5, Color = Color3.new(1, 0.666667, 0) },
    PlutoniumReward = { Sound = 104003605923230, Volume = 0.5, Color = Color3.new(0.8, 0, 1) },
    ArmoredTrain = { Sound = 73292002268424, Volume = 0.5, Color = Color3.new(1, 0.35, 0.2) },
}

g.notif_gui = g.notif_gui or (function()
    local gui = CoreGui:FindFirstChild("g_notifs") or Instance.new("ScreenGui")
    gui.Name = "g_notifs"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    gui.Parent = CoreGui
    return gui
end)()

g.send_notif = function(style_name, text, play_sound)
    local style = style_name and g.notif_styles[style_name] or g.notif_styles.None
    local count = #g.notif_gui:GetChildren()
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.fromOffset(420, 30)
    lbl.Position = UDim2.new(0.5, -210, 1, -60 - (count * 34))
    lbl.BackgroundTransparency = 1
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 18
    lbl.TextColor3 = style.Color or Color3.new(1, 1, 1)
    lbl.Text = text or ""
    lbl.TextTransparency = 1
    lbl.TextStrokeTransparency = 1
    lbl.Parent = g.notif_gui
    pcall(function()
        TweenService:Create(lbl, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            TextTransparency = 0,
            TextStrokeTransparency = 0.4,
        }):Play()
    end)

    local lifetime = (string.len(text or "") / 5) + 2
    task.delay(lifetime, function()
        if not lbl or not lbl.Parent then return end
        pcall(function()
            local fade = TweenService:Create(lbl, TweenInfo.new(0.4, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
                TextTransparency = 1,
                TextStrokeTransparency = 1,
            })
            fade:Play()
            fade.Completed:Connect(function() 
                if lbl and lbl.Parent then lbl:Destroy() end 
            end)
        end)
    end)

    if style.Sound and (play_sound == nil or play_sound) then
        pcall(function()
            local snd = Instance.new("Sound")
            snd.SoundId = "rbxassetid://" .. style.Sound
            snd.Volume = style.Volume or 0.5
            snd.Parent = game:GetService("SoundService")
            snd:Play()
            snd.Ended:Connect(function() snd:Destroy() end)
        end)
    end
end

g.infinite_premium = function()
    if getgenv().GET_LOADED_IY then return end
    if getgenv().IY_LOADED then return end
    loadstring(game:HttpGet("https://gitlab.com/flames2431233/Starter/-/raw/main/Extra/Infinite_Premium.lua?ref_type=heads"))()
end

g.remote = g.find_client_sync_Remote_Event_RS()
g.ac_enabled = false
g.exempt_thread = nil
g.attr_conns = {}
g.hooks = { 
    walkspeed = StarterPlayer.CharacterWalkSpeed or 16, 
    jumppower = StarterPlayer.CharacterJumpPower or 50,
    jumpheight = StarterPlayer.CharacterJumpHeight or 7.2,
    gravity = Workspace.Gravity
}

if g.remote and g.remote:IsA("RemoteEvent") then
    if hookmetamethod and newcclosure and typeof(newcclosure) == "function" and typeof(hookmetamethod) == "function" then
        local namecall_original
        namecall_original = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
            if getnamecallmethod() == "FireServer" and self == g.remote and g.ac_enabled then
                local args = {...}
                if args[1] == "flag" then
                    local flag_type = args[2]
                    if flag_type == "WalkSpeed" then
                        local sv = g.hooks.walkspeed
                        return namecall_original(self, "flag", "WalkSpeed", string.format("%.0f, server %.0f", sv, sv))
                    elseif flag_type == "Jump" then
                        local sv = g.hooks.jumppower
                        return namecall_original(self, "flag", "Jump", string.format("%.0f, server %.0f", sv, sv))
                    elseif flag_type == "JumpHeight" then
                        local sv = g.hooks.jumpheight
                        return namecall_original(self, "flag", "JumpHeight", string.format("%.0f, server %.0f", sv, sv))
                    elseif flag_type == "Gravity" then
                        local sv = g.hooks.gravity
                        return namecall_original(self, "flag", "Gravity", string.format("%.0f, server %.0f", sv, sv))
                    elseif flag_type == "Hover" or flag_type == "Mover" then
                        return namecall_original(self, "flag", flag_type, "0, server 0")
                    end
                end
            end
            return namecall_original(self, ...)
        end))
    end
end

if hookmetamethod and newcclosure and typeof(newcclosure) == "function" and typeof(hookmetamethod) == "function" then
    local index_original
    local newindex_original
    index_original = hookmetamethod(game, "__index", newcclosure(function(self, property)
        if not checkcaller() and g.ac_enabled and typeof(self) == "Instance" and self:IsA("Humanoid") then
            local char = speaker.Character or g.get_char(speaker)
            if char and self:IsDescendantOf(char) and g.hooks[property:lower()] then return g.hooks[property:lower()] end
        end
        return index_original(self, property)
    end))

    newindex_original = hookmetamethod(game, "__newindex", newcclosure(function(self, property, value)
        if not checkcaller() and g.ac_enabled and typeof(self) == "Instance" and self:IsA("Humanoid") then
            local char = speaker.Character or g.get_char(speaker)
            if char and self:IsDescendantOf(char) and g.hooks[property:lower()] then return end
        end
        return newindex_original(self, property, value)
    end))
end

local function lock_attrs(char)
    for _, conn in ipairs(g.attr_conns) do conn:Disconnect() end
    g.attr_conns = {}
    table.insert(g.attr_conns, Workspace:GetPropertyChangedSignal("Gravity"):Connect(function()
        if g.ac_enabled then
            Workspace.Gravity = g.hooks.gravity
            task.spawn(function()
                task.wait()
                if g.ac_enabled and Workspace.Gravity ~= g.hooks.gravity then Workspace.Gravity = g.hooks.gravity end
            end)
        end
    end))
end

g.setup_char = function(char)
    if not g.ac_enabled then return end
    lock_attrs(char)
end

g.toggle_ac = function(state)
    g.ac_enabled = state
    if state then
        local char = speaker.Character or g.get_char(speaker)
        if char and char:IsDescendantOf(game or Workspace) then 
            lock_attrs(char) 
            g.setup_char(char)
        else
            repeat task.wait(Players.RespawnTime + 1) until speaker.Character and speaker.Character:FindFirstChild("Humanoid")
            lock_attrs(speaker.Character) 
            g.setup_char(speaker.Character)
        end
        if not g.exempt_thread then
            g.exempt_thread = task.spawn(function()
                while g.ac_enabled and task.wait(4) do speaker:SetAttribute("ACExemptUntil", Workspace:GetServerTimeNow() + 60)  end
                g.exempt_thread = nil
            end)
        end
    else
        g.exempt_thread = nil
        for _, conn in ipairs(g.attr_conns) do conn:Disconnect() end
        g.attr_conns = {}
    end
end

if g.char_conn then g.char_conn:Disconnect(); task.wait(); g.char_conn = nil end
g.char_conn = speaker.CharacterAdded:Connect(function(char) 
    task.wait(1)
    g.setup_char(char)
end)
g.toggle_ac(true)
if g.fov_conn then g.fov_conn:Disconnect(); g.fov_conn = nil end
g.allowed_hit_parts = {"HumanoidRootPart", "Head", "Torso"}
g.enabled_aimbot = false
g.prediction = 0.1
g.smoothness = 0.25
g.fov = 150
g.fov_enabled = true
g.fov_visible = true
g.locked_target = nil
g.get_target = function()
    local camera = Workspace.CurrentCamera
    if not camera then return nil end
    local closest_dist = math.huge
    local closest_part = nil
    local center = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
    local function check_char(char)
        if not char or char == speaker.Character then return end
        local human = char:FindFirstChildOfClass("Humanoid")
        if not human or not human.Parent or human.Health <= 0 then return end
        local best_part = nil
        for _, part_name in ipairs(g.allowed_hit_parts) do
            local part = char:FindFirstChild(part_name)
            if part and part:IsA("BasePart") then
                best_part = part
                break
            end
        end

        if not best_part then return end
        local screen_pos, on_screen = camera:WorldToViewportPoint(best_part.Position)
        if not on_screen then return end
        local dist = (Vector2.new(screen_pos.X, screen_pos.Y) - center).Magnitude
        if g.fov_enabled and dist > g.fov then return end
        if dist < closest_dist then
            closest_dist = dist
            closest_part = best_part
        end
    end

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= speaker then
            local char = player.Character
            if char and char:IsDescendantOf(Workspace) then check_char(char) end
        end
    end

    local creatures = g.find_creatures_in_Map_Folder_in_Workspace()
    if creatures and creatures:IsA("Folder") then
        for _, obj in ipairs(creatures:GetChildren()) do
            if obj:IsA("Model") and obj:FindFirstChildOfClass("Humanoid") then
                if obj.Name:lower():find("enemy") then
                    check_char(obj)
                end
            end
        end
    end
    return closest_part
end

g.set_hit_parts = function(parts) g.allowed_hit_parts = parts end
g.toggle_aimbot = function(state) 
    g.enabled_aimbot = state
    if not state then g.locked_target = nil end
end
g.set_prediction = function(val) g.prediction = val end
g.set_smoothness = function(val) g.smoothness = math.clamp(val, 0.01, 1) end
g.set_fov = function(val) g.fov = val end
g.toggle_fov = function(state) g.fov_enabled = state end
g.toggle_fov_visible = function(state) g.fov_visible = state end
g.toggle_fov_follow_mouse = function(state) g.fov_follow_mouse = state end
g.fov_circle = Drawing.new("Circle")
g.fov_circle.Thickness = 1
g.fov_circle.Color = Color3.fromRGB(255, 255, 255)
g.fov_circle.Transparency = 0.7
g.fov_circle.NumSides = 64
g.fov_circle.Filled = false
g.fov_circle.Visible = false
g.fov_conn = RunService.RenderStepped:Connect(function()
    local camera = Workspace.CurrentCamera
    if not camera then return end
    if g.fov_visible and g.fov_enabled and g.enabled_aimbot then
        local target_pos
        if g.fov_follow_mouse then
            target_pos = UserInputService:GetMouseLocation()
        else
            target_pos = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
        end
        g.fov_circle.Visible = true
        g.fov_circle.Position = target_pos
        g.fov_circle.Radius = g.fov
    else
        g.fov_circle.Visible = false
    end

    if g.enabled_aimbot then
        local is_aiming = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
        if is_aiming then
            g.locked_target = g.get_target()
        else
            g.locked_target = nil
        end

        if g.locked_target and g.locked_target.Parent then
            local target_pos = g.locked_target.Position
            if g.prediction > 0 and g.locked_target.AssemblyLinearVelocity.Magnitude > 0 then target_pos = target_pos + (g.locked_target.AssemblyLinearVelocity * g.prediction) end
            local goal_cframe = CFrame.new(camera.CFrame.Position, target_pos)
            if g.smoothness >= 1 then
                camera.CFrame = goal_cframe
            else
                camera.CFrame = camera.CFrame:Lerp(goal_cframe, g.smoothness)
            end
        end
    end
end)

g.cleanup_aimbot = function()
    if g.fov_conn then
        g.fov_conn:Disconnect()
        g.fov_conn = nil
    end
    if g.fov_circle then
        g.fov_circle:Remove()
        g.fov_circle = nil
    end
end

local noclip_connection = nil
local noclip_parts = {}
g.Noclip = function(state)
	if noclip_connection then
		noclip_connection:Disconnect()
		noclip_connection = nil
	end
	for part, original in noclip_parts do
		if part.Parent then
			part.CanCollide = original
		end
	end
	table.clear(noclip_parts)
	if not state then return end
	noclip_connection = RunService.Stepped:Connect(function()
		local character = speaker.Character
		if not character then return end
		for _, part in character:GetDescendants() do
			if part:IsA("BasePart") and noclip_parts[part] == nil then
				noclip_parts[part] = part.CanCollide
				part.CanCollide = false
			end
		end
	end)
end

g.Spin_Wheel = function()
    local remote = g.find_Spin_The_Wheel_Remote_Function_RS()
    if not remote or not remote:IsA("RemoteFunction") then return false, "SpinTheWheel remote not found." end
    return pcall(remote.InvokeServer, remote)
end

g.Get_Tycoons_Folder = function()
    local map = Workspace:FindFirstChild("Map")
    if map and map:IsA("Folder") then
        local tycoons = map:FindFirstChild("Tycoons")
        if tycoons and tycoons.Parent and tycoons:IsA("Folder") then return tycoons end
    end
    for _, v in ipairs(Workspace:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("tycoons") then return v end
    end
    return nil
end

g.Get_LocalPlayer_Tycoon = function()
    local tycoons_folder = g.Get_Tycoons_Folder()
    if not tycoons_folder then return nil end
    for _, v in ipairs(tycoons_folder:GetChildren()) do
        if v.Name == tostring(speaker.UserId) then
            return v
        end
    end
    return nil
end

g.Get_Player_Tycoon = function(player)
    if not player or not player:IsA("Player") then return nil end
    local tycoons_folder = g.Get_Tycoons_Folder()
    if not tycoons_folder or not tycoons_folder:IsA("Folder") then return nil end
    for _, v in ipairs(tycoons_folder:GetChildren()) do
        if v:IsA("Folder") and v.Name == tostring(player.UserId) then
            return v
        end
    end
    return nil
end

g.Get_LocalPlayer_ATM_Model_In_Tycoon = function()
    local tycoon = g.Get_LocalPlayer_Tycoon()
    if not tycoon or not tycoon:IsA("Model") then return nil end
    for _, v in ipairs(tycoon:GetDescendants()) do
        if v:IsA("Model") and v.Name:lower():find("atm") then
            return v
        end
    end
    return nil
end

g.Get_Cash_In_ATM_Model_Attribute = function()
    local localplayer_atm = g.Get_LocalPlayer_ATM_Model_In_Tycoon()
    if not localplayer_atm or not localplayer_atm:IsA("Model") then return nil end
    if localplayer_atm:GetAttribute("CurrencyInside") == nil then return nil end
    return localplayer_atm:GetAttribute("CurrencyInside")
end

g.auto_collect_atm = {
    enabled = false,
    thread = nil,
    interval = 0
}

g.stop_auto_collect_atm = function()
    g.auto_collect_atm.enabled = false
    if g.auto_collect_atm.thread then
        pcall(function() task.cancel(g.auto_collect_atm.thread) end)
        g.auto_collect_atm.thread = nil
    end
end

g.Auto_Collect_Cash_From_ATM = function(state)
    if state == false or (state == nil and g.auto_collect_atm.enabled) then
        g.stop_auto_collect_atm()
        return false
    end

    if g.auto_collect_atm.thread then return true end
    g.auto_collect_atm.enabled = true
    g.auto_collect_atm.thread = task.spawn(function()
        while g.auto_collect_atm.enabled == true do
            task.wait(g.auto_collect_atm.interval)
            local cash = g.Get_Cash_In_ATM_Model_Attribute()
            if cash and cash > 0 then g.Collect_Cash_From_ATM() end
        end
        g.auto_collect_atm.thread = nil
    end)

    return true
end

g.touch_pad_helper = function(pad_part)
    if not firetouchinterest or typeof(firetouchinterest) ~= "function" then return false end
    local char = speaker.Character or g.get_char(speaker)
    if not char or typeof(char) ~= "Instance" or not char:IsDescendantOf(game or Workspace) then return false end
    local root = char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    if not root or typeof(root) ~= "Instance" or not root.Parent then return false end
    if not pad_part or typeof(pad_part) ~= "Instance" or not pad_part:IsA("BasePart") then return false end
    local on, off = 1, 0
    if g.executor_contains("potassium") then on, off = true, false end
    pcall(firetouchinterest, pad_part, root, on)
    task.wait(0.1)
    pcall(firetouchinterest, pad_part, root, off)
    task.wait(0.2)
    return true
end

g.Collect_Cash_From_ATM = function()
    local atm = g.Get_LocalPlayer_ATM_Model_In_Tycoon()
    if not atm or not atm:IsA("Model") then return false end
    local touched = false
    for _, v in ipairs(atm:GetDescendants()) do
        if typeof(v) == "Instance" and (v:IsA("TouchTransmitter") or v.Name == "TouchInterest") then
            local part = v.Parent
            if typeof(part) == "Instance" and part:IsA("BasePart") then 
                g.touch_pad_helper(part)
                touched = true
            end
        end
    end
    return touched
end

g.Get_Nearest_Button_Tycoon = function()
    local tycoon = g.Get_LocalPlayer_Tycoon()
    if not tycoon or typeof(tycoon) ~= "Instance" then return nil end
    local char = speaker.Character or g.get_char(speaker)
    if not char or typeof(char) ~= "Instance" or not char:IsDescendantOf(game or Workspace) then return nil end
    local root = char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    if not root or not root.Parent then return nil end
    local nearest_button = nil
    local max_distance = 500
    local player_position = root.Position
    local unlockables = tycoon:FindFirstChild("Unlockables") or tycoon
    if not unlockables or typeof(unlockables) ~= "Instance" then return nil end
    for _, button in ipairs(unlockables:GetDescendants()) do
        if typeof(button) == "Instance" and button:IsA("Model") and button.Name:lower():find("button") then
            local is_robux = false
            for _, d in ipairs(button:GetDescendants()) do
                if d:IsA("TextLabel") and d.Name == "PriceLabel" then
                    if d.Text:find("R$") then
                        is_robux = true
                        break
                    end
                end
            end
            
            if not is_robux then
                local ok, cf = pcall(function() return button:GetPivot() end)
                local button_position = ok and cf.Position or (button.PrimaryPart and button.PrimaryPart.Position)
                if button_position then
                    local distance = (button_position - player_position).Magnitude
                    if distance < max_distance then
                        max_distance = distance
                        nearest_button = button
                    end
                end
            end
        end
    end
    return nearest_button
end

g.Buy_Nearest_Button = function()
    local button = g.Get_Nearest_Button_Tycoon()
    if not button or typeof(button) ~= "Instance" then return false, "No nearest button found." end
    local touched_any = false
    for _, v in ipairs(button:GetDescendants()) do
        if typeof(v) == "Instance" and (v:IsA("TouchTransmitter") or v.Name == "TouchInterest") then
            local part = v.Parent
            if typeof(part) == "Instance" and part:IsA("BasePart") then
                local success = g.touch_pad_helper(part)
                if success then touched_any = true end
            end
        end
    end
    if touched_any then return true end
    return false, "No valid touch parts found."
end

g.Buy_All_Current_Barracks_Available = function()
    local tycoon = g.Get_LocalPlayer_Tycoon()
    if not tycoon or typeof(tycoon) ~= "Instance" then return false, "No local player tycoon found." end
    local bought = 0
    for _, v in ipairs(tycoon:GetDescendants()) do
        if typeof(v) == "Instance" and v:IsA("Model") and v.Name:lower():find("button") then
            local id = v:GetAttribute("ButtonId")
            if type(id) == "string" and id:lower():find("barracks") then
                local is_robux = false
                for _, d in ipairs(v:GetDescendants()) do
                    if d:IsA("TextLabel") and d.Name == "PriceLabel" then
                        if d.Text:find("R$") then
                            is_robux = true
                            break
                        end
                    end
                end
                if not is_robux then
                    for _, d in ipairs(v:GetDescendants()) do
                        if typeof(d) == "Instance" and (d:IsA("TouchTransmitter") or d.Name == "TouchInterest") then
                            local part = d.Parent
                            if typeof(part) == "Instance" and part:IsA("BasePart") and part.Name:lower():find("base") then
                                local success = g.touch_pad_helper(part)
                                if success then bought = bought + 1 end
                                break
                            end
                        end
                    end
                end
            end
        end
    end
    if bought > 0 then return true, bought end
    return false, "No barracks available to buy."
end

g.hidden_buttons = {}
g.hide_robux_buttons_toggled = false
g.toggle_hide_robux_buttons = function(state)
    g.hide_robux_buttons_toggled = state and true or false
    local tycoon = g.Get_LocalPlayer_Tycoon()
    if not tycoon or typeof(tycoon) ~= "Instance" then return end
    local unlockables = tycoon:FindFirstChild("Unlockables") or tycoon
    if not unlockables or typeof(unlockables) ~= "Instance" then return end
    if g.hide_robux_buttons_toggled then
        for _, button in ipairs(unlockables:GetDescendants()) do
            if typeof(button) == "Instance" and button:IsA("Model") and button.Name:lower():find("button") then
                local is_robux = false
                for _, d in ipairs(button:GetDescendants()) do
                    if d:IsA("TextLabel") and d.Name == "PriceLabel" then
                        if d.Text:find("R$") then
                            is_robux = true
                            break
                        end
                    end
                end
                
                if is_robux and not g.hidden_buttons[button] then
                    local original_parent = button.Parent
                    if original_parent then
                        g.hidden_buttons[button] = original_parent
                        button.Parent = AssetService
                    end
                end
            end
        end
    else
        for button, original_parent in pairs(g.hidden_buttons) do
            if typeof(button) == "Instance" and typeof(original_parent) == "Instance" and original_parent.Parent then
                button.Parent = original_parent
            end
        end
        table.clear(g.hidden_buttons)
    end
end

g.Get_Ability_Functions_Module_Script = function()
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("ModuleScript") and v.Name:lower():find("ability") and v.Name:lower():find("functions") then
            return v
        end
    end
    return nil
end

g.Find_Ammo_UpValues_MS = function(fn)
    if g.low_level_executor() then return nil end
    if type(fn) ~= "function" then return nil end
    for _, u in next, getupvalues(fn) do
        if type(u) == "table" then
            for k, v in next, u do
                if typeof(k) == "Instance" and k:IsA("Tool") and type(v) == "number" then
                    return u
                end
            end
        end
    end
    return nil
end

g.Get_Ammo_Table = function()
    local mod = g.Get_Ability_Functions_Module_Script()
    if not mod or not mod:IsA("ModuleScript") then return nil end
    local ok, abil = pcall(require, mod)
    if not ok or type(abil) ~= "table" then return nil end
    return g.Find_Ammo_UpValues_MS(abil.BasicInstaShot)
end

g.ammo_table = {}
g.Set_Ammo = function(tool, n)
    if g.ammo_table and tool and g.ammo_table[tool] ~= nil then g.ammo_table[tool] = n or 999 end
end

g.inf_ammo_humanoid = nil
g.inf_ammo_died_conn = nil
g.inf_ammo_dead = false
g.Inf_Ammo_Watch_Humanoid = function(char)
    if g.inf_ammo_died_conn then
        pcall(function() g.inf_ammo_died_conn:Disconnect() end)
        g.inf_ammo_died_conn = nil
    end
    local hum = char and char:FindFirstChildOfClass("Humanoid") or g.get_human(speaker)
    if not hum then
        g.inf_ammo_dead = true
        return
    end
    g.inf_ammo_humanoid = hum
    g.inf_ammo_dead = hum.Health <= 0
    g.inf_ammo_died_conn = hum.Died:Connect(function()
        g.inf_ammo_dead = true
        local tool = char and char:FindFirstChildOfClass("Tool")
        if tool and g.ammo_table then g.ammo_table[tool] = nil end
    end)
end

g.Inf_Ammo = function(state)
    g.inf_ammo_toggled = state and true or false
    if g.inf_ammo_toggled then
        if g.inf_ammo_thread then return g.inf_ammo_toggled end
        g.inf_ammo_thread = task.spawn(function()
            local last_refresh = 0
            local watched_char = nil
            while g.inf_ammo_toggled do
                task.wait(0)
                local now = os.clock()
                if now - last_refresh > 2 then
                    last_refresh = now
                    local fresh = g.Get_Ammo_Table()
                    if fresh then g.ammo_table = fresh end
                end
                local char = speaker.Character
                if not char or not char.Parent or not char:IsDescendantOf(workspace) then char = g.get_char(speaker) end
                if char ~= watched_char then
                    watched_char = char
                    g.Inf_Ammo_Watch_Humanoid(char)
                end
                if g.inf_ammo_dead then continue end
                local tool = char and char:FindFirstChildOfClass("Tool")
                if tool and tool.Parent and g.ammo_table then g.ammo_table[tool] = 999 end
            end
            if g.inf_ammo_died_conn then
                pcall(function() g.inf_ammo_died_conn:Disconnect() end)
                g.inf_ammo_died_conn = nil
            end
            g.inf_ammo_thread = nil
        end)
    else
        if g.inf_ammo_thread then
            pcall(function() task.cancel(g.inf_ammo_thread) end)
            g.inf_ammo_thread = nil
        end
        if g.inf_ammo_died_conn then
            pcall(function() g.inf_ammo_died_conn:Disconnect() end)
            g.inf_ammo_died_conn = nil
        end
        g.inf_ammo_dead = false
    end
    return g.inf_ammo_toggled
end

g.Inf_Ammo_Toggle = function() return g.Inf_Ammo(not g.inf_ammo_toggled) end
g.ammo_table = g.Get_Ammo_Table()
g.inf_ammo_toggled = false
g.inf_ammo_thread = nil
g.esp = {
    enabled = false,
    objects = {},
    players = true,
    creatures = true,
    box = true,
    name = true,
    health = true,
    tracer = true,
    highlight = true,
    tracer_from = "bottom",
    conn = nil,
    char_conns = {},
    player_added_conn = nil,
}

g.esp_clear = function()
    for _, obj in next, g.esp.objects do
        if obj.box then pcall(function() obj.box:Remove() end) end
        if obj.name then pcall(function() obj.name:Remove() end) end
        if obj.health then pcall(function() obj.health:Remove() end) end
        if obj.tracer then pcall(function() obj.tracer:Remove() end) end
        if obj.hl then pcall(function() obj.hl:Destroy() end) end
    end
    g.esp.objects = {}
    for _, c in next, g.esp.char_conns do pcall(function() c:Disconnect() end) end
    g.esp.char_conns = {}
    if g.esp.player_added_conn then
        pcall(function() g.esp.player_added_conn:Disconnect() end)
        g.esp.player_added_conn = nil
    end
end

g.esp_watch_player = function(player)
    if not player or not player:IsA("Player") then return end
    if g.esp.char_conns[player] then return end
    local conns = {}
    g.esp.char_conns[player] = conns
    local function teardown(char)
        local obj = g.esp.objects[char]
        if obj then
            if obj.box then pcall(function() obj.box:Remove() end) end
            if obj.name then pcall(function() obj.name:Remove() end) end
            if obj.health then pcall(function() obj.health:Remove() end) end
            if obj.tracer then pcall(function() obj.tracer:Remove() end) end
            if obj.hl then pcall(function() obj.hl:Destroy() end) end
            g.esp.objects[char] = nil
        end
    end

    local function watch_char(char)
        if not char then return end
        local hum = g.get_human(player) or char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        table.insert(conns, hum.Died:Connect(function() teardown(char) end))
    end

    watch_char(player.Character)
    table.insert(conns, player.CharacterAdded:Connect(watch_char))
    table.insert(conns, player.CharacterRemoving:Connect(teardown))
end

g.esp_set = function(state)
    g.esp.enabled = state and true or false
    if not g.esp.enabled then
        if g.esp.conn then
            pcall(function() g.esp.conn:Disconnect() end)
            g.esp.conn = nil
        end
        g.esp_clear()
        return g.esp.enabled
    end
    if g.esp.conn then return g.esp.enabled end
    for _, player in ipairs(Players:GetPlayers()) do g.esp_watch_player(player) end
    g.esp.player_added_conn = Players.PlayerAdded:Connect(function(player) g.esp_watch_player(player) end)
    g.esp.conn = RunService.RenderStepped:Connect(function()
        local camera = Workspace.CurrentCamera
        if not camera then return end
        local seen = {}
        local screen_center = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
        local function process(char, is_player)
            if not char or char == speaker.Character then return end
            if not char:IsDescendantOf(Workspace) then return end
            local hum = g.get_human(is_player and Players:GetPlayerFromCharacter(char) or nil) or char:FindFirstChildOfClass("Humanoid")
            local head = char:FindFirstChild("Head")
            local root = g.get_root(is_player and Players:GetPlayerFromCharacter(char) or nil) or char:FindFirstChild("HumanoidRootPart")
            if not hum or not head or not root then return end
            if hum.Health <= 0 then
                g.esp_clear_char(char)
                return
            end

            seen[char] = true
            local obj = g.esp.objects[char]
            if not obj then
                obj = {
                    box = Drawing.new("Square"),
                    name = Drawing.new("Text"),
                    health = Drawing.new("Square"),
                    tracer = Drawing.new("Line"),
                    hl = Instance.new("Highlight"),
                }
                obj.box.Thickness = 1
                obj.box.Color = is_player and Color3.fromRGB(120, 200, 255) or Color3.fromRGB(255, 90, 90)
                obj.box.Filled = false
                obj.name.Size = 14
                obj.name.Center = true
                obj.name.Outline = true
                obj.name.Color = Color3.fromRGB(255, 255, 255)
                obj.health.Filled = true
                obj.health.Color = Color3.fromRGB(0, 255, 0)
                obj.tracer.Thickness = 1
                obj.tracer.Color = is_player and Color3.fromRGB(120, 200, 255) or Color3.fromRGB(255, 90, 90)
                obj.hl.FillColor = is_player and Color3.fromRGB(120, 200, 255) or Color3.fromRGB(255, 90, 90)
                obj.hl.OutlineColor = obj.hl.FillColor
                obj.hl.FillTransparency = 0.65
                obj.hl.OutlineTransparency = 0.3
                obj.hl.Adornee = char
                obj.hl.Parent = CoreGui
                g.esp.objects[char] = obj
            end

            local top = camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))
            local bottom = camera:WorldToViewportPoint(root.Position - Vector3.new(0, 2.5, 0))
            local on_screen = top.Z > 0 and bottom.Z > 0
            local height = math.abs(bottom.Y - top.Y)
            local width = height * 0.5
            local x = top.X - width / 2
            local y = top.Y
            obj.box.Visible = g.esp.box and on_screen
            if obj.box.Visible then
                obj.box.Size = Vector2.new(width, height)
                obj.box.Position = Vector2.new(x, y)
            end

            obj.name.Visible = g.esp.name and on_screen
            if obj.name.Visible then
                obj.name.Position = Vector2.new(top.X, top.Y - 18)
                obj.name.Text = (is_player and "[P] " or "[N] ") .. char.Name .. " [" .. math.floor(hum.Health) .. "]"
            end

            local hp_frac = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
            obj.health.Visible = g.esp.health and on_screen
            if obj.health.Visible then
                obj.health.Size = Vector2.new(3, height * hp_frac)
                obj.health.Position = Vector2.new(x - 6, y + height - height * hp_frac)
            end

            obj.tracer.Visible = g.esp.tracer and on_screen
            if obj.tracer.Visible then
                local from = g.esp.tracer_from == "top" and Vector2.new(screen_center.X, 0) or Vector2.new(screen_center.X, camera.ViewportSize.Y)
                obj.tracer.From = from
                obj.tracer.To = Vector2.new(top.X, bottom.Y)
            end

            obj.hl.Enabled = g.esp.highlight
        end

        if g.esp.players then
            for _, player in ipairs(Players:GetPlayers()) do
                if player ~= speaker then
                    local char = player.Character
                    if char and char:IsDescendantOf(Workspace) then
                        process(char, true)
                    end
                end
            end
        end

        if g.esp.creatures then
            local creatures = g.find_creatures_in_Map_Folder_in_Workspace()
            if creatures and creatures:IsA("Folder") then
                for _, npc in ipairs(creatures:GetChildren()) do
                    process(npc, false)
                end
            end
        end

        for char, obj in next, g.esp.objects do
            if not seen[char] then
                if obj.box then pcall(function() obj.box:Remove() end) end
                if obj.name then pcall(function() obj.name:Remove() end) end
                if obj.health then pcall(function() obj.health:Remove() end) end
                if obj.tracer then pcall(function() obj.tracer:Remove() end) end
                if obj.hl then pcall(function() obj.hl:Destroy() end) end
                g.esp.objects[char] = nil
            end
        end
    end)
    return g.esp.enabled
end

g.sprint_switch_toggle = function(state)
    local r = g.find_Sprint_Switch_Remote_Event_RS()
    if not r or not r:IsA("RemoteEvent") then return end
    if state == true then
        g.Sprint_Switch_Enabled = true
        g.Sprint_Switch_Keep_State_Thread = task.spawn(function()
            while g.Sprint_Switch_Enabled do
                if r and r:IsA("RemoteEvent") then
                    r:FireServer(true)
                else
                    g.Sprint_Switch_Enabled = false
                    break
                end
                task.wait()
            end
        end)
    else
        g.Sprint_Switch_Enabled = false
        pcall(function() task.cancel(g.Sprint_Switch_Keep_State_Thread) end)
        g.Sprint_Switch_Keep_State_Thread = nil
    end
end

g.ranks = {
    { MinRebirths = 0,   Name = "Private",               Color = Color3.fromRGB(215, 215, 215) },
    { MinRebirths = 1,   Name = "Private First Class",   Color = Color3.fromRGB(215, 215, 215) },
    { MinRebirths = 2,   Name = "Corporal",              Color = Color3.fromRGB(215, 215, 215) },
    { MinRebirths = 3,   Name = "Sergeant",              Color = Color3.fromRGB(255, 148, 60) },
    { MinRebirths = 5,   Name = "Staff Sergeant",        Color = Color3.fromRGB(255, 148, 60) },
    { MinRebirths = 7,   Name = "Sergeant First Class",  Color = Color3.fromRGB(255, 148, 60) },
    { MinRebirths = 10,  Name = "Master Sergeant",       Color = Color3.fromRGB(255, 148, 60) },
    { MinRebirths = 13,  Name = "Sergeant Major",        Color = Color3.fromRGB(255, 148, 60) },
    { MinRebirths = 16,  Name = "Warrant Officer",       Color = Color3.fromRGB(80, 220, 210) },
    { MinRebirths = 20,  Name = "Lieutenant",            Color = Color3.fromRGB(100, 175, 255) },
    { MinRebirths = 25,  Name = "Captain",               Color = Color3.fromRGB(100, 175, 255) },
    { MinRebirths = 30,  Name = "Major",                 Color = Color3.fromRGB(190, 120, 255) },
    { MinRebirths = 40,  Name = "Colonel",               Color = Color3.fromRGB(190, 120, 255) },
    { MinRebirths = 50,  Name = "Brigadier General",     Color = Color3.fromRGB(255, 200, 60) },
    { MinRebirths = 65,  Name = "Major General",         Color = Color3.fromRGB(255, 200, 60) },
    { MinRebirths = 80,  Name = "Lieutenant General",    Color = Color3.fromRGB(255, 200, 60) },
    { MinRebirths = 100, Name = "General",               Color = Color3.fromRGB(255, 200, 60) },
    { MinRebirths = 150, Name = "General of the Army",   Color = Color3.fromRGB(255, 90, 60) },
    { MinRebirths = 250, Name = "General of the Armies", Color = Color3.fromRGB(255, 90, 60) },
}

g.get_rank = function(rebirths)
    local num_rebirths = tonumber((tostring(rebirths):gsub(",", ""))) or 0
    local idx = 1
    for i, r in ipairs(g.ranks) do
        if r.MinRebirths > num_rebirths then break end
        idx = i
    end
    return g.ranks[idx], idx
end

g.get_next_rank = function(rebirths)
    local _, idx = g.get_rank(rebirths)
    return g.ranks[idx + 1]
end

local ok, res = pcall(function() g.send_notif("None ", "Your current rank is: "..tostring(g.get_rank(g.Get_Current_Rebirths_Amount()).Name)) end)
if not ok then print("Failed to send notification: "..tostring(res).." | something may not be working correctly, please check back later.") end
g.rocks = g.rocks or (function()
    local folder = Workspace:FindFirstChild("g_rocks")
    if not folder then
        folder = Instance.new("Folder")
        folder.Name = "g_rocks"
        folder.Parent = Workspace
    end
    return {
        folder = folder,
        enabled = true,
        cooldown = 0.25,
        max_parts = 250,
        max_lifetime = 30,
        last_call = 0,
        sweeper = nil,
    }
end)()

g.rocks_count = function()
    local n = 0
    for _ in next, g.rocks.folder:GetChildren() do n = n + 1 end
    return n
end

g.rocks_can_spawn = function(n)
    if not g.rocks.enabled then return false end
    if os.clock() - g.rocks.last_call < g.rocks.cooldown then return false end
    if g.rocks_count() + (n or 0) > g.rocks.max_parts then return false end
    return true
end

g.rocks_sweep = function()
    local now = os.clock()
    for _, p in next, g.rocks.folder:GetChildren() do
        local b = p:GetAttribute("birth")
        if b and now - b > g.rocks.max_lifetime then pcall(function() p:Destroy() end) end
    end
end

g.rocks_start_sweeper = function()
    if g.rocks.sweeper then return end
    g.rocks.sweeper = task.spawn(function()
        while g.rocks.enabled == true do
            task.wait(5)
            pcall(g.rocks_sweep)
        end
        g.rocks.sweeper = nil
    end)
end

g.rocks_set_enabled = function(state)
    g.rocks.enabled = state and true or false
    if g.rocks.enabled then
        g.rocks_start_sweeper()
    else
        if g.rocks.sweeper then
            pcall(function() task.cancel(g.rocks.sweeper) end)
            g.rocks.sweeper = nil
        end
        for _, p in next, g.rocks.folder:GetChildren() do
            pcall(function() p:Destroy() end)
        end
    end
    return g.rocks.enabled
end

g.rock_appearance = function(part, hit, is_ice, is_dark)
    if is_ice then
        if is_dark then
            part.BrickColor = BrickColor.new("Pastel light blue")
            part.Material = Enum.Material.Ice
            return
        end
        part.BrickColor = BrickColor.new("Lily white")
        part.Material = Enum.Material.Sand
        return
    end
    local inst = hit and hit.Instance
    if inst == Workspace.Terrain then
        if not is_dark then
            part.Color = Color3.fromRGB(194, 178, 128)
            part.Material = hit.Material
            return
        end
        part.Color = Color3.fromRGB(105, 100, 90)
        local m = hit.Material
        if m == Enum.Material.Concrete or m == Enum.Material.Wood or m == Enum.Material.WoodPlanks or m == Enum.Material.Rock or m == Enum.Material.Slate or m == Enum.Material.Basalt or m == Enum.Material.Limestone then
            part.Material = m
        else
            part.Material = Enum.Material.Concrete
        end
        return
    end
    if not (inst and inst:IsA("BasePart")) then
        part.Color = is_dark and Color3.fromRGB(105, 100, 90) or Color3.fromRGB(194, 178, 128)
        part.Material = is_dark and Enum.Material.Concrete or Enum.Material.Sand
        return
    end
    if not is_dark then
        part.Color = inst.Color
        part.Material = inst.Material
        return
    end
    part.Color = Color3.fromRGB(105, 100, 90)
    local m = inst.Material
    if m == Enum.Material.Concrete or m == Enum.Material.Wood or m == Enum.Material.Neon or m == Enum.Material.WoodPlanks then
        part.Material = m
    else
        part.Material = Enum.Material.Concrete
    end
end

g.rock_part = function()
    local p = Instance.new("Part")
    p.TopSurface = Enum.SurfaceType.Smooth
    p.BottomSurface = Enum.SurfaceType.Smooth
    p.CastShadow = true
    p.Anchored = true
    p.CanCollide = false
    p.CanTouch = false
    p.CanQuery = false
    p.Massless = false
    p.Transparency = 0
    p.Size = Vector3.new(1, 1, 1)
    p:SetAttribute("birth", os.clock())
    p.Parent = g.rocks.folder
    return p
end

g.spawn_flying_rock = function(origin, anchor, base_size, hit, is_ice, lifetime, rng)
    if g.rocks_count() + 1 > g.rocks.max_parts then return end
    local part = g.rock_part()
    local scale = rng:NextNumber(0.15, 0.4)
    part.Size = Vector3.new(math.max(base_size.X * scale, 0.2), math.max(base_size.Y * scale, 0.2), math.max(base_size.Z * scale, 0.2))
    part.CFrame = CFrame.new(origin) * CFrame.Angles(rng:NextNumber(-math.pi, math.pi), rng:NextNumber(-math.pi, math.pi), rng:NextNumber(-math.pi, math.pi))
    g.rock_appearance(part, hit, is_ice, true)
    part.Anchored = false
    part.CanCollide = true
    local dir = part.Position - anchor
    if dir.Magnitude <= 0.01 then dir = Vector3.new(rng:NextNumber(-1, 1), 0, rng:NextNumber(-1, 1)) end
    local flat = Vector3.new(dir.X, 0, dir.Z)
    local unit = flat.Magnitude <= 0.01 and Vector3.new(0, 0, 1) or flat.Unit
    local perp = Vector3.new(-unit.Z, 0, unit.X)
    part.AssemblyLinearVelocity = unit * rng:NextNumber(12, 28) + perp * rng:NextNumber(-8, 8) + Vector3.new(0, rng:NextNumber(28, 48), 0)
    part.AssemblyAngularVelocity = Vector3.new(rng:NextNumber(-15, 15), rng:NextNumber(-15, 15), rng:NextNumber(-15, 15))
    task.delay(lifetime, function()
        if not part.Parent then return end
        part.CanCollide = false
        part.Anchored = true
        part.AssemblyLinearVelocity = Vector3.zero
        part.AssemblyAngularVelocity = Vector3.zero
        TweenService:Create(part, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = Vector3.new(0.01, 0.01, 0.01),
            Transparency = 1
        }):Play()
        task.delay(0.4, function()
            if part.Parent then part:Destroy() end
        end)
    end)
end

g.spawn_ground_rock = function(hit, origin, base_size, is_ice, lifetime, rng, is_dark)
    if g.rocks_count() + 2 > g.rocks.max_parts then return end
    local p1 = g.rock_part()
    local p2 = g.rock_part()
    if is_dark then
        p1.CFrame = CFrame.new(hit.Position - Vector3.new(0, base_size.Y * 0.4, 0), origin) * CFrame.fromEulerAnglesXYZ(rng:NextNumber(-1, -0.3), rng:NextNumber(-0.15, 0.15), rng:NextNumber(-0.15, 0.15))
        p1.Size = Vector3.new(base_size.X * 1.3, base_size.Y * 0.7, base_size.Z * 1.3) * rng:NextNumber(1, 1.5)
    else
        p1.CFrame = CFrame.new(hit.Position - Vector3.new(0, 0.5, 0), origin) * CFrame.fromEulerAnglesXYZ(rng:NextNumber(-0.25, 0.5), rng:NextNumber(-0.25, 0.25), rng:NextNumber(-0.25, 0.25))
        p1.Size = Vector3.new(base_size.X * 1.3, base_size.Y / 1.4, base_size.Z * 1.3) * rng:NextNumber(1, 1.5)
    end

    p2.Size = Vector3.new(p1.Size.X * 1.01, p1.Size.Y * 0.25, p1.Size.Z * 1.01)
    p2.CFrame = p1.CFrame * CFrame.new(0, p1.Size.Y / 2 - p2.Size.Y / 2.1, 0)
    g.rock_appearance(p1, hit, is_ice, true)
    if is_ice then
        p2.BrickColor = BrickColor.new("Lily white")
        p2.Material = Enum.Material.Sand
    elseif hit.Instance == Workspace.Terrain then
        p2.Color = Color3.fromRGB(194, 178, 128)
        p2.Material = hit.Material
    else
        local inst = hit.Instance
        if inst and inst:IsA("BasePart") then
            p2.Color = inst.Color
            p2.Material = inst.Material
        else
            p2.Color = Color3.fromRGB(194, 178, 128)
            p2.Material = Enum.Material.Sand
        end
    end

    p1.Anchored = true
    p1.CanTouch = false
    p1.CanCollide = false
    p1.CanQuery = false
    p1.Transparency = 0
    p2.Anchored = true
    p2.CanTouch = false
    p2.CanCollide = false
    p2.CanQuery = false
    p2.Transparency = 0
    if rng:NextInteger(1, 5) == 1 then
        local off = Vector3.new(rng:NextNumber(-p1.Size.X * 0.4, p1.Size.X * 0.4), rng:NextNumber(0, p1.Size.Y * 0.6), rng:NextNumber(-p1.Size.Z * 0.4, p1.Size.Z * 0.4))
        g.spawn_flying_rock(origin + Vector3.new(0, base_size.Y * 0.5, 0) + off, origin, p1.Size, hit, is_ice, lifetime, rng)
    end

    task.delay(lifetime, function()
        if not (p1.Parent and p2.Parent) then return end
        p1.Anchored = true
        p2.Anchored = true
        p1.CanCollide = false
        p2.CanCollide = false
        TweenService:Create(p1, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), { Size = Vector3.new(0.01, 0.01, 0.01) }):Play()
        TweenService:Create(p2, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), { Size = Vector3.new(0.01, 0.01, 0.01) }):Play()
        task.delay(0.6, function()
            if p1.Parent then p1:Destroy() end
            if p2.Parent then p2:Destroy() end
        end)
    end)
end

g.rock_ground = function(origin, radius, size, ignore, lifetime, count)
    radius = radius or 3
    size = size or Vector3.new(2, 2, 2)
    lifetime = lifetime or 20
    count = count or 3
    if not g.rocks_can_spawn(count * 3) then return false end
    g.rocks.last_call = os.clock()
    local rng = Random.new()
    local step = 360 / count
    local angle = 30
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    local filter = {}
    if ignore then for _, v in ipairs(ignore) do table.insert(filter, v) end end
    if speaker.Character then table.insert(filter, speaker.Character) end
    table.insert(filter, g.rocks.folder)
    params.FilterDescendantsInstances = filter
    local function ring(offset, dark)
        for i = 1, count do
            if g.rocks_count() >= g.rocks.max_parts then break end
            local cf = CFrame.new(origin) * CFrame.fromEulerAnglesXYZ(0, math.rad(angle), 0) * CFrame.new(offset, 10, 0)
            local hit = Workspace:Raycast(cf.Position, Vector3.new(0, -20, 0), params)
            angle = angle + step
            if hit then g.spawn_ground_rock(hit, origin, size, false, lifetime, rng, dark) end
        end
    end

    ring(radius / 2 + radius / 10, true)
    ring(radius / 2 + radius / 2.7, false)
    return true
end

g.jump_rocks = {
    enabled = false,
    char = nil,
    thread = nil,
    landed_conn = nil,
    jump_conn = nil
}

g.stop_jump_rocks = function()
    g.jump_rocks.enabled = false
    if g.jump_rocks.thread then
        pcall(function() task.cancel(g.jump_rocks.thread) end)
        g.jump_rocks.thread = nil
    end
    if g.jump_rocks.landed_conn then
        pcall(function() g.jump_rocks.landed_conn:Disconnect() end)
        g.jump_rocks.landed_conn = nil
    end
    if g.jump_rocks.jump_conn then
        pcall(function() g.jump_rocks.jump_conn:Disconnect() end)
        g.jump_rocks.jump_conn = nil
    end
    g.jump_rocks.char = nil
end

g.toggle_jump_rocks = function(state)
    if state == false or (state == nil and g.jump_rocks.enabled) then
        g.stop_jump_rocks()
        return false
    end

    if g.jump_rocks.enabled then return true end
    g.jump_rocks.enabled = true
    g.jump_rocks.thread = task.spawn(function()
        while g.jump_rocks.enabled == true do
            task.wait(0.5)
            local char = speaker.Character or g.get_char(speaker)
            if char and char ~= g.jump_rocks.char and char:IsDescendantOf(game or Workspace) then
                g.jump_rocks.char = char
                if g.jump_rocks.landed_conn then pcall(function() g.jump_rocks.landed_conn:Disconnect() end) end
                if g.jump_rocks.jump_conn then pcall(function() g.jump_rocks.jump_conn:Disconnect() end) end
                local hum = char and char:FindFirstChildOfClass("Humanoid") or g.get_human(speaker)
                if hum and hum.Parent and hum:IsDescendantOf(game or Workspace) then
                    local was_airborne = false
                    g.jump_rocks.jump_conn = hum.StateChanged:Connect(function(_, new)
                        if new == Enum.HumanoidStateType.Jumping or new == Enum.HumanoidStateType.Freefall then was_airborne = true end
                    end)
                    
                    g.jump_rocks.landed_conn = hum.StateChanged:Connect(function(_, new)
                        if new == Enum.HumanoidStateType.Landed and was_airborne then
                            was_airborne = false
                            local root = char and char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
                            if root and root.Parent then pcall(function() g.rock_ground(root.Position, 6, Vector3.new(2, 2, 2), nil, 3, 4) end) end
                        end
                    end)
                end
            end
        end
        g.jump_rocks.thread = nil
    end)

    return true
end

g.muzzle_fire = {
    enabled = false,
    color = Color3.fromRGB(60, 170, 255),
    secondary = Color3.fromRGB(140, 220, 255),
    size = 0.35,
    rate = 30,
    conn = nil,
    died_conn = nil,
    emitters = {},
    watched_char = nil,
}

g.muzzle_clear = function()
    for _, m in next, g.muzzle_fire.emitters do
        if m and m.Parent then
            for _, child in next, m:GetChildren() do
                if child.Name == "g_fire_blue" or child.Name == "g_spark_blue" or child.Name == "g_fire_light" then
                    pcall(function() child:Destroy() end)
                end
            end
        end
    end
    g.muzzle_fire.emitters = {}
end

g.muzzle_watch_char = function(char)
    if g.muzzle_fire.died_conn then
        pcall(function() g.muzzle_fire.died_conn:Disconnect() end)
        g.muzzle_fire.died_conn = nil
    end
    if not char or not char:IsDescendantOf(game or Workspace) then return end
    local hum = char and char:FindFirstChildOfClass("Humanoid") or g.get_human(speaker)
    if not hum then return end
    g.muzzle_fire.died_conn = hum.Died:Connect(function() g.muzzle_clear() end)
end

g.muzzle_fire_set = function(state)
    g.muzzle_fire.enabled = state and true or false
    if not g.muzzle_fire.enabled then
        if g.muzzle_fire.conn then
            pcall(function() g.muzzle_fire.conn:Disconnect() end)
            g.muzzle_fire.conn = nil
        end
        if g.muzzle_fire.died_conn then
            pcall(function() g.muzzle_fire.died_conn:Disconnect() end)
            g.muzzle_fire.died_conn = nil
        end
        g.muzzle_fire.watched_char = nil
        g.muzzle_clear()
        return g.muzzle_fire.enabled
    end

    if g.muzzle_fire.conn then return g.muzzle_fire.enabled end
    g.muzzle_fire.conn = RunService.RenderStepped:Connect(function()
        local char = speaker.Character
        if not char or not char:IsDescendantOf(game or Workspace) then
            g.muzzle_clear()
            return
        end

        if char ~= g.muzzle_fire.watched_char then
            g.muzzle_fire.watched_char = char
            g.muzzle_watch_char(char)
        end

        local tool = char and char:FindFirstChildOfClass("Tool")
        local muzzle = tool and tool:FindFirstChild("MuzzleFlash")
        if not (muzzle and muzzle:IsA("BasePart")) then
            g.muzzle_clear()
            return
        end

        local attached = g.muzzle_fire.emitters[muzzle]
        if not attached or not attached.Parent then
            for _, other in next, g.muzzle_fire.emitters do
                if other ~= muzzle then
                    g.muzzle_fire.emitters[other] = nil
                end
            end

            local a0 = Instance.new("Attachment")
            a0.Name = "g_fire_0"
            a0.Parent = muzzle

            local a1 = Instance.new("Attachment")
            a1.Name = "g_fire_1"
            a1.Position = Vector3.new(0, 0, -0.15)
            a1.Parent = muzzle

            local fire = Instance.new("ParticleEmitter")
            fire.Name = "g_fire_blue"
            fire.Texture = "rbxassetid://243098098"
            fire.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, g.muzzle_fire.secondary),
                ColorSequenceKeypoint.new(0.4, g.muzzle_fire.color),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 60, 140)),
            })
            fire.LightEmission = 1
            fire.LightInfluence = 0
            fire.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, g.muzzle_fire.size),
                NumberSequenceKeypoint.new(0.5, g.muzzle_fire.size * 1.6),
                NumberSequenceKeypoint.new(1, 0),
            })
            fire.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.2),
                NumberSequenceKeypoint.new(0.6, 0.5),
                NumberSequenceKeypoint.new(1, 1),
            })
            fire.Lifetime = NumberRange.new(0.18, 0.32)
            fire.Rate = g.muzzle_fire.rate
            fire.Speed = NumberRange.new(2, 4)
            fire.SpreadAngle = Vector2.new(12, 12)
            fire.Rotation = NumberRange.new(0, 360)
            fire.RotSpeed = NumberRange.new(-180, 180)
            fire.Acceleration = Vector3.new(0, 6, 0)
            fire.Drag = 3
            fire.ZOffset = 1
            fire.Parent = muzzle

            local spark = Instance.new("ParticleEmitter")
            spark.Name = "g_spark_blue"
            spark.Texture = "rbxassetid://656118852"
            spark.Color = ColorSequence.new(g.muzzle_fire.secondary, Color3.fromRGB(200, 240, 255))
            spark.LightEmission = 1
            spark.LightInfluence = 0
            spark.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.12),
                NumberSequenceKeypoint.new(1, 0),
            })
            spark.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(1, 1),
            })
            spark.Lifetime = NumberRange.new(0.08, 0.18)
            spark.Rate = math.floor(g.muzzle_fire.rate * 0.6)
            spark.Speed = NumberRange.new(6, 14)
            spark.SpreadAngle = Vector2.new(25, 25)
            spark.Acceleration = Vector3.new(0, -20, 0)
            spark.Drag = 1
            spark.ZOffset = 2
            spark.Parent = muzzle

            local light = Instance.new("PointLight")
            light.Name = "g_fire_light"
            light.Color = g.muzzle_fire.color
            light.Brightness = 3
            light.Range = 6
            light.Shadows = false
            light.Parent = muzzle

            g.muzzle_fire.emitters[muzzle] = muzzle
        end
    end)
    return g.muzzle_fire.enabled
end

g.muzzle_fire_pulse = function()
    local char = speaker.Character
    if not char or not char:IsDescendantOf(game or Workspace) then return end
    local tool = char and char:FindFirstChildOfClass("Tool")
    local muzzle = tool and tool:FindFirstChild("MuzzleFlash")
    if not muzzle then return end
    for _, child in next, muzzle:GetChildren() do
        if child.Name == "g_fire_blue" or child.Name == "g_spark_blue" then pcall(function() child:Emit(8) end) end
        if child.Name == "g_fire_light" then
            child.Brightness = 6
            task.delay(0.08, function() if child and child.Parent then child.Brightness = 3 end end)
        end
    end
end

g.auto_farm_prompt = {
    enabled = false,
    thread = nil,
    cframe_thread = nil,
    target = nil,
    interval = 0.1,
    offset = Vector3.new(0, 3, 0)
}

g.find_prompt_fuzzy = function()
    local tycoon = g.Get_LocalPlayer_Tycoon()
    if not tycoon or not tycoon:IsA("Model") then return nil end
    local unlockables = tycoon:FindFirstChild("Unlockables")
    if not unlockables then return nil end
    for _, v in next, unlockables:GetDescendants() do
        if v:IsA("ProximityPrompt") then
            local parent_name = v.Parent and v.Parent.Name:lower() or ""
            local grand_name = v.Parent and v.Parent.Parent and v.Parent.Parent.Name:lower() or ""
            if parent_name:find("clicker") or grand_name:find("clicker") or parent_name:find("dropper") or grand_name:find("dropper") then
                return v
            end
        end
    end
    for _, v in next, unlockables:GetDescendants() do
        if v:IsA("ProximityPrompt") then
            return v
        end
    end
    return nil
end

g.stop_auto_farm = function()
    g.auto_farm_prompt.enabled = false
    if g.auto_farm_prompt.thread then
        pcall(function() task.cancel(g.auto_farm_prompt.thread) end)
        g.auto_farm_prompt.thread = nil
    end
    if g.auto_farm_prompt.cframe_thread then
        pcall(function() task.cancel(g.auto_farm_prompt.cframe_thread) end)
        g.auto_farm_prompt.cframe_thread = nil
    end
    g.auto_farm_prompt.target = nil
end

g.toggle_auto_farm = function(state)
    if state == false or (state == nil and g.auto_farm_prompt.enabled) then
        g.stop_auto_farm()
        return false
    end

    g.stop_auto_farm()
    g.auto_farm_prompt.enabled = true
    g.auto_farm_prompt.thread = task.spawn(function()
        while g.auto_farm_prompt.enabled do
            task.wait(g.auto_farm_prompt.interval)
            local prompt = g.auto_farm_prompt.target or g.find_prompt_fuzzy()
            if prompt and prompt.Parent then
                if not g.auto_farm_prompt.target then
                    g.auto_farm_prompt.target = prompt
                end
                pcall(function()
                    if fireproximityprompt and typeof(fireproximityprompt) == "function" then
                        local ok = pcall(fireproximityprompt, prompt)
                        if not ok then
                            pcall(fireproximityprompt, prompt)
                        end
                    else
                        prompt:InputHoldBegin()
                        task.wait(prompt.HoldDuration > 0 and prompt.HoldDuration or 0.1)
                        prompt:InputHoldEnd()
                    end
                end)
            else
                g.auto_farm_prompt.target = nil
            end
        end
    end)

    g.auto_farm_prompt.cframe_thread = task.spawn(function()
        while g.auto_farm_prompt.enabled == true do
            task.wait(0)
            local char = speaker.Character
            if char and char:IsDescendantOf(game or Workspace) then
                local root = char:FindFirstChild("HumanoidRootPart")
                if root and g.auto_farm_prompt.target and g.auto_farm_prompt.target.Parent and g.auto_farm_prompt.target.Parent.Parent then
                    local prompt_pos = g.auto_farm_prompt.target.Parent.Position
                    if prompt_pos then
                        if (root.Position - prompt_pos).Magnitude > 5 then
                            root.CFrame = CFrame.new(prompt_pos + g.auto_farm_prompt.offset)
                            root.AssemblyLinearVelocity = Vector3.zero
                        end
                    end
                end
            end
        end
    end)

    return true
end

g.find_Ability_Functions_Module_Script_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("ModuleScript") and v.Name:lower():find("ability") and v.Name:lower():find("functions") then
            return v
        end
    end
    return nil
end

g.find_ability_stats_Module_Script_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("ModuleScript") and v.Name:lower():find("ability") and v.Name:lower():find("stats") then
            return v
        end
    end
    return nil
end

g.find_inventory_v2_item_data_Module_Script_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("ModuleScript") and v.Name:lower():find("inventory") and v.Name:lower():find("v2") and v.Name:lower():find("item") and v.Name:lower():find("data") then
            return v
        end
    end
    return nil
end

g.Mod_Fire_Rate = function(state)
    g.inf_firerate_toggled = state and true or false
    local AbilityStats = require(g.find_ability_stats_Module_Script_RS())
    if not AbilityStats or typeof(AbilityStats) ~= "table" then g.send_notif("Negative", "AbilityStats not found or is not a ModuleScript."); return end
    local InventoryV2ItemData = require(g.find_inventory_v2_item_data_Module_Script_RS())
    if not InventoryV2ItemData or typeof(InventoryV2ItemData) ~= "table" then g.send_notif("Negative", "InventoryV2ItemData not found or is not a ModuleScript."); return end
    if g.inf_firerate_toggled then
        if not g.original_cooldowns then g.original_cooldowns = {} end
        local char = speaker.Character
        local tool = char and char:FindFirstChildOfClass("Tool")
        if tool and InventoryV2ItemData[tool.Name] then
            local ability_name = InventoryV2ItemData[tool.Name].AbilityOnUse
            if AbilityStats[ability_name] then
                if not g.original_cooldowns[ability_name] then  g.original_cooldowns[ability_name] = AbilityStats[ability_name].cooldown  end
                AbilityStats[ability_name].cooldown = 0.01
            end
        end
        if not getupvalues or typeof(getupvalues) ~= "function" then g.send_notif("Negative", "getupvalues not found or is not a function."); return end
        if not g.inf_firerate_thread then
            g.inf_firerate_thread = task.spawn(function()
                local mod = require(g.find_Ability_Functions_Module_Script_RS())
                local state_table = nil
                for _, u in next, getupvalues(mod.BasicInstaShot) do
                    if type(u) == "table" then
                        for k, v in next, u do
                            if typeof(k) == "Instance" and k:IsA("Tool") and type(v) == "table" and rawget(v, "Recoil") ~= nil then
                                state_table = u
                                break
                            end
                        end
                    end
                end
                
                while g.inf_firerate_toggled == true do
                    task.wait(0.1)
                    local c = speaker.Character or g.get_char(speaker)
                    local t = c and c:FindFirstChildOfClass("Tool")
                    if t and InventoryV2ItemData[t.Name] then
                        local a_name = InventoryV2ItemData[t.Name].AbilityOnUse
                        if AbilityStats[a_name] then
                            if not g.original_cooldowns[a_name] then  g.original_cooldowns[a_name] = AbilityStats[a_name].cooldown  end
                            AbilityStats[a_name].cooldown = 0.01
                        end
                        
                        if state_table and state_table[t] then
                            local s = state_table[t]
                            if s.GunMotor and s.BaseGunC0 then s.GunMotor.C0 = s.BaseGunC0 end
                        end
                    end
                end
                g.inf_firerate_thread = nil
            end)
        end
    else
        if g.inf_firerate_thread then
            pcall(function() task.cancel(g.inf_firerate_thread) end)
            g.inf_firerate_thread = nil
        end
        if g.original_cooldowns then
            for ability_name, original_cd in pairs(g.original_cooldowns) do
                if AbilityStats[ability_name] then
                    AbilityStats[ability_name].cooldown = original_cd
                end
            end
            g.original_cooldowns = nil
        end
    end
    return g.inf_firerate_toggled
end

local HomePage = Window:Page({
	Name = "🏡Home🏡",
	Icon = "rbxassetid://7368471234",
	Columns = 2,
})

local LocalPlayerPage = Window:Page({
    Name = "👤LocalPlayer👤",
    Icon = "rbxassetid://7368471234",
    Columns = 2,
})

local FarmSection = HomePage:Section({
    Name = "Farming",
    Side = 2,
})

local LPSection = LocalPlayerPage:Section({
    Name = "LocalPlayer",
    Side = 1,
})

local LPEffectsSection = LocalPlayerPage:Section({
    Name = "Effects",
    Side = 2,
})

local InformationPage = Window:Page({
	Name = "📝Information📝",
	Icon = "rbxassetid://7368471234",
	Columns = 2,
})

local Extras = Window:Page({
	Name = "⚒️Extra⚒️",
	Icon = "rbxassetid://7368471234",
	Columns = 2,
})

local ESPVisualsSection = Extras:Section({
    Name = "ESP Visuals",
    Side = 2,
})

local UI = Window:Page({
	Name = "🖥️UI🖥️",
	Icon = "rbxassetid://7368471234",
	Columns = 2,
})

local MainSection = HomePage:Section({
	Name = "Main",
	Side = 1,
})

local InformationSection = InformationPage:Section({
	Name = "Information",
	Side = 1,
})

local ExtrasSection = Extras:Section({
	Name = "Extra",
	Side = 1,
})

local UISection = UI:Section({
	Name = "UI",
	Side = 1,
})

g.cleanup_all = function()
    if g.Inf_Ammo then pcall(function() g.Inf_Ammo(false) end) end
    if g.Inf_Firerate then pcall(function() g.Inf_Firerate(false) end) end
    if g.No_Recoil then pcall(function() g.No_Recoil(false) end) end
    if g.toggle_aimbot then pcall(function() g.toggle_aimbot(false) end) end
    if g.cleanup_aimbot then pcall(g.cleanup_aimbot) end
    if g.Noclip then pcall(function() g.Noclip(false) end) end
    if g.esp_set then pcall(function() g.esp_set(false) end) end
    if g.muzzle_fire_set then pcall(function() g.muzzle_fire_set(false) end) end
    if g.toggle_jump_rocks then pcall(function() g.toggle_jump_rocks(false) end) end
    if g.toggle_auto_farm then pcall(function() g.toggle_auto_farm(false) end) end
    if g.Auto_Collect_Cash_From_ATM then pcall(function() g.Auto_Collect_Cash_From_ATM(false) end) end
    if g.toggle_hide_robux_buttons then pcall(function() g.toggle_hide_robux_buttons(false) end) end
    for _, value in pairs(g) do
        if type(value) == "table" then
            for _, v in pairs(value) do
                if v and type(v) == "userdata" and v.Disconnect then
                    pcall(function() v:Disconnect() end)
                elseif v and type(v) == "userdata" and v.Remove then
                    pcall(function() v:Remove() end)
                end
            end
        elseif value and type(value) == "userdata" and value.Disconnect then
            pcall(function() value:Disconnect() end)
        elseif value and type(value) == "userdata" and value.Remove then
            pcall(function() value:Remove() end)
        elseif type(value) == "thread" then
            pcall(function() task.cancel(value) end)
        end
    end
    
    for _, p in ipairs(Workspace:GetChildren()) do
        if p.Name == "g_rocks" then
            pcall(function() p:Destroy() end)
        end
    end

    if g.esp_clear then pcall(g.esp_clear) end
    if g.muzzle_clear then pcall(g.muzzle_clear) end
    if g.stop_auto_farm then pcall(g.stop_auto_farm) end
    if g.stop_auto_collect_atm then pcall(g.stop_auto_collect_atm) end
    if g.stop_jump_rocks then pcall(g.stop_jump_rocks) end
end

function Destroy_UI()
	getgenv().Military_Army_Tycoon_Script_Hub_Executed = false
    pcall(g.cleanup_all)
	pcall(function() Midnight:Unload() end)
	pcall(function() Window:Destroy() end)
	for _, v in ipairs(parent_gui:GetChildren()) do
		if v:IsA("ScreenGui") and (v.Name == "" or v.Name == " ") then
			pcall(function() v:Destroy() end)
		end
	end
end

InformationSection:Button():Add("Copy Discord", function()
    if ClipboardF and typeof(ClipboardF) == "function" then
        ClipboardF("https://discord.gg/Xhvm6eu6tx")
        Notify("Success", "Copied Discord invite link.", 3)
    else
        Notify("Info", "https://discord.gg/Xhvm6eu6tx", 5)
    end
end)

InformationSection:Button():Add("Copy Website", function()
    if ClipboardF and typeof(ClipboardF) == "function" then
        ClipboardF("enterpriseexperience.github.io")
        Notify("Success", "Copied website / API link.", 3)
    else
        Notify("Info", "enterpriseexperience.github.io", 5)
    end
end)

local Join_Script = string.format(
	'game:GetService("TeleportService"):TeleportToPlaceInstance(%d, "%s", game.Players.LocalPlayer)',
	Place_ID, Job_ID
)

local Creator_Name = "..."
local Creator_Type = game.CreatorType == Enum.CreatorType.Group and "Group" or "User"
task.spawn(function()
	local Ok, Info = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId) end)
	if Ok and Info and Info.Creator then Creator_Name = Info.Creator.Name end
end)

local function Create_Info_Panel()
	local Existing = parent_gui:FindFirstChild("FH_Info_Panel")
	if Existing and Existing:IsA("ScreenGui") then Existing:Destroy() end
    wait(0.1)
	local Panel = Instance.new("ScreenGui")
	Panel.Name = "FH_Info_Panel"
	Panel.ResetOnSpawn = false
	Panel.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	Panel.Parent = parent_gui

	local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(0, 320, 0, 340)
    Frame.Position = UDim2.new(0.5, -160, 0.5, -170)
	Frame.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
	Frame.BorderSizePixel = 0
	Frame.Parent = Panel

	local Corner = Instance.new("UICorner")
	Corner.CornerRadius = UDim.new(0, 8)
	Corner.Parent = Frame

	local Title = Instance.new("TextLabel")
	Title.Size = UDim2.new(1, -50, 0, 36)
	Title.Position = UDim2.new(0, 12, 0, 0)
	Title.BackgroundTransparency = 1
	Title.Text = "Game Info"
	Title.TextColor3 = Color3.fromRGB(255, 255, 255)
	Title.TextSize = 15
	Title.Font = Enum.Font.GothamBold
	Title.TextXAlignment = Enum.TextXAlignment.Left
	Title.Parent = Frame

	local Close = Instance.new("TextButton")
	Close.Size = UDim2.new(0, 28, 0, 28)
	Close.Position = UDim2.new(1, -34, 0, 4)
	Close.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
	Close.Text = "X"
	Close.TextColor3 = Color3.fromRGB(200, 200, 200)
	Close.TextSize = 13
	Close.Font = Enum.Font.GothamBold
	Close.BorderSizePixel = 0
	Close.Parent = Frame

	local Close_Corner = Instance.new("UICorner")
	Close_Corner.CornerRadius = UDim.new(0, 6)
	Close_Corner.Parent = Close

	Close.MouseButton1Click:Connect(function() Panel:Destroy() end)
	local Divider = Instance.new("Frame")
	Divider.Size = UDim2.new(1, -24, 0, 1)
	Divider.Position = UDim2.new(0, 12, 0, 38)
	Divider.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
	Divider.BorderSizePixel = 0
	Divider.Parent = Frame

	local function Make_Row(label, value, y)
		local Row = Instance.new("Frame")
		Row.Size = UDim2.new(1, -24, 0, 28)
		Row.Position = UDim2.new(0, 12, 0, y)
		Row.BackgroundTransparency = 1
		Row.Parent = Frame

		local Label = Instance.new("TextLabel")
		Label.Size = UDim2.new(0.4, 0, 1, 0)
		Label.BackgroundTransparency = 1
		Label.Text = label
		Label.TextColor3 = Color3.fromRGB(150, 150, 150)
		Label.TextSize = 13
		Label.Font = Enum.Font.Gotham
		Label.TextXAlignment = Enum.TextXAlignment.Left
		Label.Parent = Row

		local Value = Instance.new("TextLabel")
		Value.Size = UDim2.new(0.6, 0, 1, 0)
		Value.Position = UDim2.new(0.4, 0, 0, 0)
		Value.BackgroundTransparency = 1
		Value.Text = tostring(value)
		Value.TextColor3 = Color3.fromRGB(255, 255, 255)
		Value.TextSize = 13
		Value.Font = Enum.Font.Gotham
		Value.TextXAlignment = Enum.TextXAlignment.Left
		Value.TextTruncate = Enum.TextTruncate.AtEnd
		Value.Parent = Row
	end

	local function Make_Button(label, y, callback)
		local Btn = Instance.new("TextButton")
		Btn.Size = UDim2.new(1, -24, 0, 28)
		Btn.Position = UDim2.new(0, 12, 0, y)
		Btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
		Btn.Text = label
		Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
		Btn.TextSize = 13
		Btn.Font = Enum.Font.Gotham
		Btn.BorderSizePixel = 0
		Btn.Parent = Frame

		local Btn_Corner = Instance.new("UICorner")
		Btn_Corner.CornerRadius = UDim.new(0, 6)
		Btn_Corner.Parent = Btn
		Btn.MouseButton1Click:Connect(callback)
	end

	local function Do_Copy(text)
		if ClipboardF and typeof(ClipboardF) == "function" then
			ClipboardF(text)
			Notify("Success", "Copied.", 3)
		else
			Notify("Info", text, 5)
		end
	end

    Make_Row("Place ID", Place_ID, 48)
    Make_Row("Job ID", string.sub(Job_ID, 1, 24).."...", 80)
    Make_Row("Players", #Players:GetPlayers().." / "..Players.MaxPlayers, 112)
    Make_Row("Creator Type", Creator_Type, 144)
    Make_Row("Creator Name", Creator_Name, 176)
    Make_Row("Creator ID", tostring(game.CreatorId), 208)
    Make_Button("Copy Join Script", 244, function() Do_Copy(Join_Script) end)
    Make_Button("Copy All", 280, function()
        local All = string.format(
            "Place ID: %d\nJob ID: %s\nPlayers: %s / %s\nCreator Type: %s\nCreator Name: %s\nCreator ID: %s",
            Place_ID, Job_ID,
            tostring(#Players:GetPlayers()), tostring(Players.MaxPlayers),
            Creator_Type, Creator_Name, tostring(game.CreatorId)
        )
        Do_Copy(All)
    end)

	local Dragging = false
	local Drag_Start = nil
	local Start_Pos = nil
	local function Update_Drag(input)
		local Delta = input.Position - Drag_Start
		Frame.Position = UDim2.new(
			Start_Pos.X.Scale, Start_Pos.X.Offset + Delta.X,
			Start_Pos.Y.Scale, Start_Pos.Y.Offset + Delta.Y
		)
	end

	Title.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			Dragging = true
			Drag_Start = input.Position
			Start_Pos = Frame.Position
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					Dragging = false
				end
			end)
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if Dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			Update_Drag(input)
		end
	end)
end

InformationSection:Button():Add("Copy Place Name", function()
	local Name = MarketplaceService:GetProductInfo(Place_ID).Name
	if ClipboardF and typeof(ClipboardF) == "function" then
		ClipboardF(Name)
		Notify("Success", "Copied Place Name.", 3)
	else
		Notify("Info", Name, 5)
	end
end)

InformationSection:Button():Add("Copy PlaceID", function()
	if ClipboardF and typeof(ClipboardF) == "function" then
		ClipboardF(tostring(Place_ID))
		Notify("Success", "Copied PlaceID.", 3)
	else
		Notify("Info", tostring(Place_ID), 5)
	end
end)

InformationSection:Button():Add("Copy JobID", function()
	if ClipboardF and typeof(ClipboardF) == "function" then
		ClipboardF(Job_ID)
		Notify("Success", "Copied JobID.", 3)
	else
		Notify("Info", Job_ID, 5)
	end
end)

InformationSection:Button():Add("Copy as JSON", function()
	local Json = string.format(
		'{\n\t"place_id": %d,\n\t"job_id": "%s",\n\t"players": %d,\n\t"max_players": %d,\n\t"creator_type": "%s",\n\t"creator_name": "%s",\n\t"creator_id": %d\n}',
		Place_ID, Job_ID,
		#Players:GetPlayers(), Players.MaxPlayers,
		Creator_Type, Creator_Name, game.CreatorId
	)
	if ClipboardF and typeof(ClipboardF) == "function" then
		ClipboardF(Json)
		Notify("Success", "Copied as JSON.", 3)
	else
		Notify("Info", Json, 5)
	end
end)

InformationSection:Button():Add("Copy as Table", function()
	local Dump = string.format(
		'local game_details = {\n\tplace_id = %d,\n\tjob_id = "%s",\n\tplayers = %d,\n\tmax_players = %d,\n\tcreator_type = "%s",\n\tcreator_name = "%s",\n\tcreator_id = %d\n}',
		Place_ID, Job_ID,
		#Players:GetPlayers(), Players.MaxPlayers,
		Creator_Type, Creator_Name, game.CreatorId
	)
	if ClipboardF and typeof(ClipboardF) == "function" then
		ClipboardF(Dump)
		Notify("Success", "Copied as table.", 3)
	else
		Notify("Info", Dump, 5)
	end
end)

InformationSection:Button():Add("Game Info", function()
	Create_Info_Panel()
end)

MainSection:Toggle({
Name = "Infinite Ammo",
Flag = "InfAmmo_Toggle_UI",
Default = false,
Callback = function(value)
    g.Inf_Ammo(value)
end,})

MainSection:Toggle({
Name = "Mod FireRate",
Flag = "ModFirRate_Toggle_UI",
Default = false,
Callback = function(value)
    g.Mod_Fire_Rate(value)
end,})

MainSection:Toggle({
Name = "Aimbot",
Flag = "Aimbot_Toggle_UI",
Default = false,
Callback = function(value)
    g.toggle_aimbot(value)
end,})

MainSection:Toggle({
Name = "Toggle FOV Circle",
Flag = "ShowFOV_Toggle_UI",
Default = true,
Callback = function(value)
    g.toggle_fov_visible(value)
end,})

MainSection:Dropdown({
Name = "FOV Drawing Method",
Flag = "FOVMethod",
Items = { "Screen", "Mouse" },
Default = "Screen",
Callback = function(value)
    g.toggle_fov_follow_mouse(value:lower() == "mouse")
end,})

MainSection:Slider({
Name = "Aimbot FOV",
Flag = "AimbotFOV_Slider_UI",
Min = 10,
Max = 500,
Default = 150,
Decimals = 0,
Suffix = " px",
Callback = function(value) 
    g.set_fov(value)
end,})

MainSection:Slider({
Name = "Prediction",
Flag = "Prediction_Slider_UI",
Min = 0,
Max = 0.5,
Default = 0.1,
Decimals = 2,
Suffix = "s",
Callback = function(value) 
    if type(value) == "number" and value == value then g.set_prediction(value) end
end,})

MainSection:Slider({
Name = "Smoothness",
Flag = "Smoothness_Slider_UI",
Min = 0.01,
Max = 1,
Default = 0.25,
Decimals = 2,
Suffix = "",
Callback = function(value) 
    if type(value) == "number" and value == value then g.set_smoothness(value) end
end,})

FarmSection:Toggle({
Name = "Auto Collect ATM",
Flag = "AutoATM",
Default = false,
Callback = function(value)
    g.Auto_Collect_Cash_From_ATM(value)
end,})

FarmSection:Toggle({
Name = "Auto Farm Prompt (Clicker)",
Flag = "AutoFarmPrompt",
Default = false,
Callback = function(value)
    g.toggle_auto_farm(value)
end,})

FarmSection:Button():Add("Buy Nearest Button", function()
    local success, err = g.Buy_Nearest_Button()
    if success then
        g.send_notif("Money", "Successfully bought nearest button.", nil)
    else
        g.send_notif("Negative", "Failed: " .. tostring(err), nil)
    end
end)

FarmSection:Button():Add("Buy All Barracks", function()
    local success, result = g.Buy_All_Current_Barracks_Available()
    if success then
        g.send_notif("Money", "Bought " .. tostring(result) .. " barracks.", nil)
    else
        g.send_notif("Negative", "Failed: " .. tostring(result), nil)
    end
end)

ExtrasSection:Button():Add("Infinite Premium", function()
    g.infinite_premium()
end)

ExtrasSection:Toggle({
Name = "Player ESP",
Flag = "PlayerESP",
Default = false,
Callback = function(value)
    g.esp.players = value
    if g.esp.enabled == false and value == true then
        g.esp_set(true)
    elseif g.esp.players == false and g.esp.creatures == false then
        g.esp_set(false)
    end
end,})

ExtrasSection:Toggle({
    Name = "NPC ESP",
    Flag = "NpcESP",
    Default = false,
    Callback = function(value)
        g.esp.creatures = value
        if g.esp.enabled == false and value == true then
            g.esp_set(true)
        elseif g.esp.players == false and g.esp.creatures == false then
            g.esp_set(false)
        end
    end,
})

ExtrasSection:Dropdown({
    Name = "ESP Tracer Origin",
    Flag = "ESPTracerOrigin",
    Items = { "Top", "Bottom" },
    Default = "Bottom",
    Callback = function(value) g.esp.tracer_from = value:lower() end,
})

ESPVisualsSection:Toggle({
    Name = "ESP Boxes",
    Flag = "ESPBox",
    Default = true,
    Callback = function(value) g.esp.box = value end,
})

ESPVisualsSection:Toggle({
    Name = "ESP Names",
    Flag = "ESPName",
    Default = true,
    Callback = function(value) g.esp.name = value end,
})

ESPVisualsSection:Toggle({
    Name = "ESP Health",
    Flag = "ESPHealth",
    Default = true,
    Callback = function(value) g.esp.health = value end,
})

ESPVisualsSection:Toggle({
    Name = "ESP Tracers",
    Flag = "ESPTracer",
    Default = true,
    Callback = function(value) g.esp.tracer = value end,
})

ESPVisualsSection:Toggle({
    Name = "ESP Highlights",
    Flag = "ESPHighlight",
    Default = true,
    Callback = function(value) g.esp.highlight = value end,
})

LPSection:Toggle({
Name = "Sprint Switch (FE)",
Flag = "SprintSwitch_Toggle_UI",
Default = false,
Callback = function(value)
    g.sprint_switch_toggle(true)
end,})

LPSection:Button():Add("Unlock All", function()
    g.Buy_All_Current_Barracks_Available()
end)

LPSection:Button():Add("Spin Wheel", function()
    local ok, err = g.Spin_Wheel()
    if ok then
        g.send_notif("Bonus", "Wheel Spun!")
    else
        g.send_notif("Negative", "Failed: " .. tostring(err))
    end
end)

LPSection:Button():Add("Collect ATM", function()
    g.Collect_Cash_From_ATM()
end)

LPEffectsSection:Toggle({
    Name = "Jump Rocks VFX",
    Flag = "JumpRocks",
    Default = false,
    Callback = function(value) g.toggle_jump_rocks(value) end,
})

local muzzle_toggle = LPEffectsSection:Toggle({
    Name = "Blue Muzzle Fire",
    Flag = "BlueMuzzle",
    Default = false,
    Callback = function(value) g.muzzle_fire_set(value) end,
})

muzzle_toggle:Colorpicker({
    Name = "Primary Color",
    Flag = "MuzzleColor",
    Default = Color3.fromRGB(60, 170, 255),
    Alpha = 1,
    Callback = function(color) g.muzzle_fire.color = color end,
})

muzzle_toggle:Colorpicker({
    Name = "Secondary Color",
    Flag = "MuzzleColor2",
    Default = Color3.fromRGB(140, 220, 255),
    Alpha = 1,
    Callback = function(color) g.muzzle_fire.secondary = color end,
})

LPEffectsSection:Slider({
    Name = "Muzzle Particle Size",
    Flag = "MuzzleSize",
    Min = 0.1,
    Max = 2,
    Default = 0.35,
    Decimals = 2,
    Callback = function(value) g.muzzle_fire.size = value end,
})

LPEffectsSection:Slider({
    Name = "Muzzle Fire Size",
    Flag = "MuzzleSize",
    Min = 0.1,
    Max = 2,
    Default = 0.35,
    Decimals = 2,
    Callback = function(value) g.muzzle_fire.size = value end,
})

LPEffectsSection:Button():Add("Spawn Rock Ring", function()
    local char = speaker.Character or g.get_char(speaker)
    if not char or not char:IsDescendantOf(game or Workspace) then return end
    local root = char and char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    if root and root.Parent then g.rock_ground(root.Position, 6, Vector3.new(2, 2, 2), nil, 5, 4) end
end)

UISection:Button():Add("Destroy UI", function()
    Destroy_UI()
    g.send_notif("Negative", "UI Unloaded.")
end)