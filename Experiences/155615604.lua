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

-- [[     INITIALIZATION (Roblox Environment)     ]] --
if getgenv().Prison_Life_Script_Hub_Executed_Main then return end
getgenv().Prison_Life_Script_Hub_Executed_Main = true
local In_Studio = false
local g = {}
wait(0.25)
if game:GetService("RunService"):IsServer() then warn("This script can only be run on the client."); return end
if game.GameId ~= 73885730 then
    warn("This game isn't allowed to run with this script (only: Prison Life)."); return
end
wait(0.1)
local blank_F = function(...) return ... end
local cloneref = typeof(cloneref) == "function" and cloneref or function(instance) return instance end
-- [[ Should no longer break in Roblox Studio. 😈🚬 ]] --
local http_game
if In_Studio then
    http_game = blank_F
else
    http_game = (g["game"] or game)["HttpGet"]
    g.http_get = function(url) return http_game(game, url) end
end
wait(0.1)
local Raw_Version = "V2.2.5"
g.Script_Version = tostring(Raw_Version).."-PrisonLife"
local StarterGui = cloneref and cloneref(game:GetService("StarterGui")) or game:GetService("StarterGui")
local StarterPlayer = cloneref and cloneref(game:GetService("StarterPlayer")) or game:GetService("StarterPlayer")
local Players = cloneref and cloneref(game:GetService("Players")) or game:GetService("Players") -- up here to let everything load first.
local speaker = Players.LocalPlayer or Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
if In_Studio and script.Parent ~= StarterGui then script.Parent = StarterGui end
g.colors = g.colors or {
    Color3.fromRGB(255,255,255),
    Color3.fromRGB(128,128,128),
    Color3.fromRGB(0,0,0),
    Color3.fromRGB(0,0,255),
    Color3.fromRGB(0,255,0),
    Color3.fromRGB(0,255,255),
    Color3.fromRGB(255,165,0),
    Color3.fromRGB(139,69,19),
    Color3.fromRGB(255,255,0),
    Color3.fromRGB(50,205,50),
    Color3.fromRGB(255,0,0),
    Color3.fromRGB(255,155,172),
    Color3.fromRGB(128,0,128),
}
wait(0.1)
g.anti_jump_enabled = false
g.fullbright_enabled = false
g.anti_taze_on = false
g.walkspeed_on = false
g.walkspeed_value = StarterPlayer.CharacterWalkSpeed
g.noclip_on = false
g.gun_mods_on = false
g.auto_reload_on = false
g.silent_aim_on = false
g.silent_aim_fov = 120
g.silent_aim_fov_visible = true
g.fence_transmitters = {}
g.fence_godmode_on = false
g.silent_aim_team_check = true
g.esp_cache = {}
g.esp_active = false
g.inf_jump_on = false
g.inf_jump_debounce = false
local has_gethui = (typeof(gethui) == "function")
local has_gethidden = (typeof(get_hidden_gui) == "function")
local RunService = cloneref and cloneref(game:GetService("RunService")) or game:GetService("RunService")
local CoreGui = cloneref and cloneref(game:GetService("CoreGui")) or game:GetService("CoreGui")
local Workspace = cloneref and cloneref(game:GetService("Workspace")) or game:GetService("Workspace")
local ReplicatedStorage = cloneref and cloneref(game:GetService("ReplicatedStorage")) or game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer
local Teams = cloneref and cloneref(game:GetService("Teams")) or game:GetService("Teams")
local Debris = cloneref and cloneref(game:GetService("Debris")) or game:GetService("Debris")
local Lighting = cloneref and cloneref(game:GetService("Lighting")) or game:GetService("Lighting")
local UserInputService = cloneref and cloneref(game:GetService("UserInputService")) or game:GetService("UserInputService")
local AssetService = cloneref and cloneref(game:GetService("AssetService")) or game:GetService("AssetService")
local player_gui = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:FindFirstChildWhichIsA("PlayerGui")
local g_c = getconnections or get_signal_cons or get_signal_conns
g.roblox_hidden_gui_location = CoreGui
if not has_gethui and not has_gethidden then
    if In_Studio then
        g.roblox_hidden_gui_location = player_gui
    else
        for _, v in ipairs(CoreGui:GetChildren()) do
            if v:IsA("ScreenGui") and v.Name == "RobloxGui" then
                g.roblox_hidden_gui_location = v
                break
            end
        end
    end
    local function resolve_gui()
        if In_Studio then return player_gui end
        if g.roblox_hidden_gui_location and g.roblox_hidden_gui_location.Parent and g.roblox_hidden_gui_location:IsA("ScreenGui") then return g.roblox_hidden_gui_location end
        return CoreGui
    end
    g.get_hui = resolve_gui
    g.get_hidden_gui = resolve_gui
end

local function Get_Camera()
    if Workspace.CurrentCamera then
        return Workspace.CurrentCamera
    elseif Workspace:FindFirstChildOfClass("Camera") then
        return Workspace:FindFirstChildOfClass("Camera")
    elseif Workspace:FindFirstChildWhichIsA("Camera") then
        return Workspace:FindFirstChildWhichIsA("Camera")
    else
        return nil
    end
end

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

local Camera = Get_Camera()
local GUN_MODS = {
    ["MP5"] = {
        FireRate = 0.009,
        MaxAmmo = 30,
        CurrentAmmo = 30,
        Local_CurrentAmmo = 30,
    },
    ["Remington 870"] = {
        FireRate = 0.1,
        ReloadTime = 0.1,
        MaxAmmo = 9,
        CurrentAmmo = 9,
        Local_CurrentAmmo = 9,
        AutoFire = true,
        AccurateRange = 100,
    },
    ["M9"] = {
        AutoFire = true
    }
}

local function find_gooeys_from_HUD()
    for _, v in ipairs(ReplicatedStorage:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("gooeys") then
            return v
        end
    end

    return nil
end

local function find_Home_ScreenGui()
    for _, v in ipairs(player_gui:GetChildren()) do
        if v:IsA("ScreenGui") and v.Name == "Home" then
            return v
        end
    end

    return nil
end

g.spawn_announcement = function(text, title)
	local home_gui = find_Home_ScreenGui()
	if not home_gui or not home_gui:IsA("ScreenGui") then return end
	local announcements_frame = home_gui:FindFirstChild("hud") and home_gui.hud:FindFirstChild("AnnouncementsFrame")
	if not announcements_frame or not announcements_frame:IsA("Frame") then return end
	local gooeys = find_gooeys_from_HUD()
    if not gooeys or not gooeys:IsA("Folder") then return end
	local msg_gui = gooeys and gooeys:FindFirstChild("messageGui")
	local frame
	if msg_gui and msg_gui:IsA("Frame") then
		frame = msg_gui:Clone()
		frame.Desc.Text = text
		for _, child in ipairs(frame:GetDescendants()) do
			if child:IsA("TextLabel") and child.Name ~= "Desc" then
				child.Text = title or ""
			end
		end
	else
		frame = Instance.new("Frame")
		frame.Size = UDim2.new(0.4, 0, 0.08, 0)
		frame.Position = UDim2.new(0.5, 0, -0.2, 0)
		frame.AnchorPoint = Vector2.new(0.5, 0)
		frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
		frame.BackgroundTransparency = 0.2
		frame.BorderSizePixel = 0
		local corner = Instance.new("UICorner", frame)
		corner.CornerRadius = UDim.new(0, 8)
		local label = Instance.new("TextLabel", frame)
		label.Name = "Desc"
		label.Size = UDim2.new(1, -20, 1, 0)
		label.Position = UDim2.new(0, 10, 0, 0)
		label.BackgroundTransparency = 1
		label.TextColor3 = Color3.fromRGB(255, 255, 255)
		label.TextScaled = true
		label.Font = Enum.Font.GothamBold
		label.Text = text
		label.TextXAlignment = Enum.TextXAlignment.Center
	end
	frame.Visible = true
	frame.Parent = announcements_frame
	frame:TweenPosition(UDim2.new(0.5, 0, 0.2, 0), "Out", "Quint", 1, false)
	task.wait(5)
	frame:TweenPosition(UDim2.new(0.5, 0, -0.4, 0), "In", "Quint", 1, false)
	Debris:AddItem(frame, 2)
end

g.spawn_announcement("Flames Hub", "Welcome to Flames Hub's Prison Life script hub gang.")
g.announcement_already_called_PL = true
g.find_anti_jump_controller_LS = function()
	local char = speaker.Character or g.get_char(speaker)
	if not char then repeat task.wait(); char = speaker.Character or g.get_char(speaker) until char end
	for _, v in ipairs(char:GetChildren()) do
		if v:IsA("LocalScript") and v.Name:lower():find("anti") and v.Name:lower():find("jump") then
			return v
		end
	end
	return nil
end

g.prison_life_connections = {}
g.prison_life_threads = {}
g.infinite_stamina_toggle = function(state)
    g.infinite_stamina_on = state
    local stamina_script = g.find_anti_jump_controller_LS()
    if not stamina_script then return end
    stamina_script.Disabled = state
    if state then
        if g.prison_life_connections.infinite_stamina_respawn then g.prison_life_connections.infinite_stamina_respawn:Disconnect() end
        g.prison_life_connections.infinite_stamina_respawn = speaker.CharacterAdded:Connect(function()
            if not g.infinite_stamina_on then return end
            if g.prison_life_threads.infinite_stamina_respawn_delay then
                task.cancel(g.prison_life_threads.infinite_stamina_respawn_delay)
            end
            g.prison_life_threads.infinite_stamina_respawn_delay = task.delay(0, function()
                g.infinite_stamina_toggle(true)
            end)
        end)
    else
        if g.prison_life_connections.infinite_stamina_respawn then
            g.prison_life_connections.infinite_stamina_respawn:Disconnect()
            g.prison_life_connections.infinite_stamina_respawn = nil
        end
    end
end

g.infinite_stamina_toggle = function(state)
    g.infinite_stamina_on = state
    local stamina_script = g.find_anti_jump_controller_LS()
    if not stamina_script then return end
    stamina_script.Disabled = state
    if state then
        g.prison_life_connections.infinite_stamina_respawn = speaker.CharacterAdded:Connect(function()
            if not g.infinite_stamina_on then return end
            g.prison_life_threads.infinite_stamina_respawn_delay = task.delay(0, function()
                g.infinite_stamina_toggle(true)
            end)
        end)
    else
        if g.prison_life_connections.infinite_stamina_respawn then
            g.prison_life_connections.infinite_stamina_respawn:Disconnect()
            g.prison_life_connections.infinite_stamina_respawn = nil
        end
        if g.prison_life_threads.infinite_stamina_respawn_delay then
            task.cancel(g.prison_life_threads.infinite_stamina_respawn_delay)
            g.prison_life_threads.infinite_stamina_respawn_delay = nil
        end
    end
end

g.fullbright_toggle = function(state)
    g.fullbright_enabled = state
    if state then
        Lighting.Brightness = 3
        Lighting.Ambient = Color3.fromRGB(255, 255, 255)
        g.prison_life_connections.full_bright_cap = Lighting:GetPropertyChangedSignal("Brightness"):Connect(function()
            if g.fullbright_enabled and Lighting.Brightness ~= 3 then Lighting.Brightness = 3 end
        end)
        g.prison_life_connections.full_bright_ambient = Lighting:GetPropertyChangedSignal("Ambient"):Connect(function()
            if g.fullbright_enabled and Lighting.Ambient ~= Color3.fromRGB(255, 255, 255) then Lighting.Ambient = Color3.fromRGB(255, 255, 255) end
        end)
    else
        if g.prison_life_connections.full_bright_cap then
            g.prison_life_connections.full_bright_cap:Disconnect()
            g.prison_life_connections.full_bright_cap = nil
        end
        if g.prison_life_connections.full_bright_ambient then
            g.prison_life_connections.full_bright_ambient:Disconnect()
            g.prison_life_connections.full_bright_ambient = nil
        end
        Lighting.Brightness = 1
        Lighting.Ambient = Color3.fromRGB(70, 70, 70)
    end
end

local function find_player_tased_remote()
    local gun_remotes = ReplicatedStorage:FindFirstChild("GunRemotes")
    if not gun_remotes then return nil end
    for _, v in ipairs(gun_remotes:GetChildren()) do
        if v:IsA("RemoteEvent") and v.Name:lower():find("player") and v.Name:lower():find("tased") then
            return v
        end
    end
    return nil
end

g.cih_state_table = nil
local function find_cih_state()
    local cache = g.cih_state_table
    if cache ~= nil and cache.isTazed ~= nil then return cache end
    for _, fn in pairs(getgc(true)) do
        if typeof(fn) == "function" then
            local ok, ups = pcall(getupvalues, fn)
            if ok then
                for _, v in pairs(ups) do
                    if typeof(v) == "table" and v.isTazed ~= nil and v.isArrested ~= nil and v.isCrouching ~= nil then
                        g.cih_state_table = v
                        return v
                    end
                end
            end
        end
    end
    return nil
end

local function restore_from_taze()
    local char = speaker.Character or g.get_char(speaker)
    if not char or not char:IsDescendantOf(game or Workspace) then return end
    local hum = char and char:FindFirstChildOfClass("Humanoid") or g.get_human(speaker)
    if not hum or not hum.Parent or not hum:IsDescendantOf(game or Workspace) then return end
    local state = find_cih_state()
    if state then state.isTazed = false end
    hum.WalkSpeed = 16
    hum.JumpHeight = 5.5
    speaker:SetAttribute("BackpackEnabled", true)
    task.defer(function()
        for i = 1, 8 do
            if pcall(StarterGui.SetCore, StarterGui, "ResetButtonCallback", true) then break end
            task.wait()
        end
    end)
end

g.anti_taze_toggle = function(state)
    if state then
        local team = speaker.Team
        local inmates = Teams:FindFirstChild("Inmates")
        local criminal = Teams:FindFirstChild("Criminals")
        if team ~= inmates and team ~= criminal then return end
    end
    g.anti_taze_on = state
    local player_tased = find_player_tased_remote()
    if not player_tased or not player_tased:IsA("RemoteEvent") then return end
    if state then
        if g_c and typeof(g_c) == "function" then
            for _, c in pairs(g_c(player_tased.OnClientEvent)) do c:Disable() end
            if g.prison_life_connections.anti_taze_restore then
                g.prison_life_connections.anti_taze_restore:Disconnect()
                g.prison_life_connections.anti_taze_restore = nil
            end
        else
            g.prison_life_connections.anti_taze_restore = player_tased.OnClientEvent:Connect(function()
                task.defer(restore_from_taze)
            end)
        end
    else
        if g_c and typeof(g_c) == "function" then
            for _, c in pairs(g_c(player_tased.OnClientEvent)) do c:Enable() end
        end
        if g.prison_life_connections.anti_taze_restore then
            g.prison_life_connections.anti_taze_restore:Disconnect()
            g.prison_life_connections.anti_taze_restore = nil
        end
    end
end

local function find_giver_remote()
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    if not remotes or not remotes:IsA("Folder") then return nil end
    for _, v in ipairs(remotes:GetChildren()) do
        if v:IsA("RemoteEvent") and v.Name == "GiverPressed" then
            return v
        end
    end
    return nil
end

local function find_touch_giver_by_name(name)
    local lower_name = name:lower()
    for _, v in ipairs(Workspace:QueryDescendants("#TouchGiver")) do
        if v:IsA("Model") then
            local tool_name = v:GetAttribute("ToolName")
            if tool_name and tostring(tool_name):lower():find(lower_name, 1, true) then
                return v
            end
        end
    end
    return nil
end

g.get_weapons = function(choice)
    local remote = find_giver_remote()
    if not remote or not remote:IsA("RemoteEvent") then return end
    local char = speaker.Character or g.get_char(speaker)
    if not char or not char:IsDescendantOf(workspace or game) then return end
    local hrp = char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    if not hrp or not hrp.Parent then return end
    local backpack = speaker:FindFirstChildOfClass("Backpack") or speaker:FindFirstChildWhichIsA("Backpack")
    if not backpack then return end
    local target_name = choice or "Remington 870"
    local maximum_attempts = 10
    local function has_in_backpack(name) return backpack:FindFirstChild(name) ~= nil end
    local function fire_at_giver(giver)
        local old_cf = hrp.CFrame
        hrp.CFrame = CFrame.new(giver:GetPivot().Position + Vector3.new(0, 0, 2))
        task.wait(0.2)
        local start = os.clock()
        while (os.clock() - start) < maximum_attempts do
            if has_in_backpack(target_name) then break end
            pcall(remote.FireServer, remote, giver)
            task.wait(0.5)
        end
        hrp.CFrame = old_cf
    end
    local giver = find_touch_giver_by_name(target_name)
    if not giver then return end
    fire_at_giver(giver)
end

g.hvh_ff_busy = false
g.hvh2_team_busy = false
g.hvh2_busy_owner = nil
g.hvh2_busy_until = 0
g.HVH2_Busy_By_Other = function(Owner_Name)
    if not g.hvh2_busy_owner or g.hvh2_busy_owner == Owner_Name then return false end
    if os.clock() >= g.hvh2_busy_until then
        g.hvh2_busy_owner = nil
        return false
    end
    return true
end

g.HVH2_Busy_Set = function(Owner_Name, Hold_Time)
    g.hvh2_busy_owner = Owner_Name
    g.hvh2_busy_until = os.clock() + Hold_Time
end

g.HVH2_Busy_Clear = function(Owner_Name)
    if g.hvh2_busy_owner == Owner_Name then
        g.hvh2_busy_owner = nil
        g.hvh2_busy_until = 0
    end
end

g.auto_reset_team_toggle = function(state)
    g.auto_reset_team_on = state
    if state then
        local prev_team = speaker.Team
        g.prison_life_connections.auto_reset_team = speaker:GetPropertyChangedSignal("Team"):Connect(function()
            local curr_team = speaker.Team
            if g.hvh2_team_busy or g.hvh_ff_busy or g.HVH2_Busy_By_Other("reset") then
                prev_team = curr_team
                return
            end
            if prev_team == Teams:FindFirstChild("Inmates") and curr_team == Teams:FindFirstChild("Criminals") then
                local char = speaker.Character or g.get_char(speaker)
                if not char or not char:IsDescendantOf(game or Workspace) then prev_team = curr_team; return end
                local hum = char and char:FindFirstChildOfClass("Humanoid") or g.get_human(speaker)
                if hum and hum.Parent and hum:IsDescendantOf(game or Workspace) then hum.Health = 0 end
            end
            prev_team = curr_team
        end)
    else
        if g.prison_life_connections.auto_reset_team then
            g.prison_life_connections.auto_reset_team:Disconnect()
            g.prison_life_connections.auto_reset_team = nil
        end
    end
end

task.spawn(function()
    for _, v in ipairs(Workspace:GetChildren()) do
        if v.Name == "BOUNDARY" then
            pcall(function() v:Destroy() end)
        end
    end
end)

local function find_arrest_remote()
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    if not remotes then return nil end
    for _, v in ipairs(remotes:GetChildren()) do
        if v:IsA("RemoteFunction") and v.Name:lower():find("arrest") and v.Name:lower():find("player") then
            return v
        end
    end
    return nil
end

local function find_prison_fences()
    for _, v in ipairs(Workspace:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("prison") and v.Name:lower():find("fences") then
            g.prison_fences_WS = v
            return v
        end
    end
    return nil
end

g.fence_godmode_toggle = function(state)
    local folder = find_prison_fences()
    if not folder or not folder:IsA("Folder") then return end
    g.fence_godmode_on = state
    if state then
        for _, v in ipairs(folder:GetDescendants()) do
            if v:IsA("BasePart") and v:FindFirstChildWhichIsA("TouchTransmitter") then
                g.fence_transmitters[v] = v.Parent
                pcall(function() v.Parent = AssetService end)
            end
        end
    else
        for part, original_parent in pairs(g.fence_transmitters) do
            pcall(function() part.Parent = original_parent end)
        end
        g.fence_transmitters = {}
    end
end

g.arrest_player = function(target_player)
    if speaker.Team ~= Teams:FindFirstChild("Guards") then return end
    local target_char = target_player.Character or g.get_char(target_player)
    if not target_char then return end
    local is_criminal = target_player.Team == Teams:FindFirstChild("Criminals")
    local is_hostile_inmate = target_player.Team == Teams:FindFirstChild("Inmates") and target_char:GetAttribute("Hostile") == true
    if not is_criminal and not is_hostile_inmate then return end
    local remote = find_arrest_remote()
    if not remote or not remote:IsA("RemoteFunction") then return end
    local char = speaker.Character or g.get_char(speaker)
    if not char or not char:IsDescendantOf(workspace or game) then return end
    local handcuffs = speaker.Backpack:FindFirstChild("Handcuffs") or char and char:FindFirstChild("Handcuffs")
    if not handcuffs or not handcuffs:IsA("Tool") then return end
    local hrp = char and char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    if not hrp or not hrp.Parent then return end
    local target_hrp = target_char:FindFirstChild("HumanoidRootPart") or g.get_root(target_player)
    if not target_hrp then return end
    local old_cf = hrp.CFrame
    hrp.CFrame = CFrame.new(target_hrp.Position + Vector3.new(0, 0, 3))
    local ok, result = pcall(remote.InvokeServer, remote, target_player, 1)
    RunService:BindToRenderStep("arrest_restore", 101, function()
        hrp.CFrame = old_cf
        RunService:UnbindFromRenderStep("arrest_restore")
    end)
    return ok and result
end

local function find_interact_remote()
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    if not remotes then return nil end
    for _, v in ipairs(remotes:GetChildren()) do
        if v:IsA("RemoteFunction") and v.Name:lower():find("interact") and v.Name:lower():find("item") then
            return v
        end
    end
    return nil
end

local function find_vending_machine()
    for _, v in ipairs(Workspace:GetChildren()) do
        if v:IsA("Model") and v.Name:lower():find("vending") and v.Name:lower():find("machine") then
            return v
        end
    end
    return nil
end

local function find_vending_part(choice)
    local machine = find_vending_machine()
    if not machine then return nil end
    local lower_choice = choice:lower()
    for _, v in ipairs(machine:GetChildren()) do
        if v:IsA("BasePart") and v.Name:lower():find(lower_choice, 1, true) then
            return v
        end
    end
    return nil
end

local function find_vending_item(choice)
    local lower_choice = choice:lower()
    for _, v in ipairs(Workspace:GetChildren()) do
        if v.Name:lower():find(lower_choice, 1, true) then
            return v
        end
    end
    return nil
end

local function wait_for_snack(choice, timeout)
    local lower_choice = choice:lower()
    local elapsed = 0
    repeat
        task.wait(0.1)
        elapsed = elapsed + 0.1
        for _, v in ipairs(speaker.Backpack:GetChildren()) do
            if v.Name:lower():find(lower_choice, 1, true) then return true end
        end
        local char = speaker.Character
        if char then
            for _, v in ipairs(char:GetChildren()) do
                if v:IsA("Tool") and v.Name:lower():find(lower_choice, 1, true) then return true end
            end
        end
    until elapsed >= (timeout or 10)
    return false
end

g.get_snack = function(choice)
    local char = speaker.Character or g.get_char(speaker)
    if not char or not char:IsDescendantOf(workspace or game) then return end
    local hrp = char and char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    if not hrp or not hrp.Parent then return end
    local giver_remote = find_giver_remote()
    if not giver_remote or not giver_remote:IsA("RemoteEvent") then return end
    local item = find_vending_item(choice or "soda")
    if item then
        local old_cf = char:GetPivot()
        char:PivotTo(item:GetPivot() + Vector3.new(0, 2, 0))
        wait(0.2)
        pcall(giver_remote.FireServer, giver_remote, item)
        wait_for_snack(choice or "soda", 10)
        char:PivotTo(old_cf)
    else
        local interact_remote = find_interact_remote()
        if not interact_remote or not interact_remote:IsA("RemoteFunction") then return end
        local part = find_vending_part(choice or "soda")
        if not part then return end
        local old_cf = char:GetPivot()
        char:PivotTo(part:GetPivot() + Vector3.new(0, 2, 0))
        wait(0.2)
        local timeout = 10
        local start = os.clock()
        local last_invoke = os.clock()
        pcall(interact_remote.InvokeServer, interact_remote, part)
        local dropped_item = nil
        while not dropped_item and (os.clock() - start) < timeout do
            task.wait(0.1)
            dropped_item = find_vending_item(choice or "soda")
            if not dropped_item and (os.clock() - last_invoke) >= 1.5 then
                pcall(interact_remote.InvokeServer, interact_remote, part)
                last_invoke = os.clock()
            end
        end

        if not dropped_item then
            char:PivotTo(old_cf)
            return
        end

        char:PivotTo(dropped_item:GetPivot() + Vector3.new(0, 2, 0))
        wait(0.1)
        pcall(giver_remote.FireServer, giver_remote, dropped_item)
        wait_for_snack(choice or "soda", 10)
        char:PivotTo(old_cf)
    end
end

g.walkspeed_toggle = function(state, speed)
    g.walkspeed_on = state
    g.walkspeed_value = speed or g.walkspeed_value or StarterPlayer.CharacterWalkSpeed
    if state then
        g.prison_life_connections.walkspeed_cf = RunService.Heartbeat:Connect(function()
            local char = speaker.Character or g.get_char(speaker)
            if not char or not char:IsDescendantOf(workspace or game) then return end
            local human = char and char:FindFirstChildWhichIsA("Humanoid") or g.get_human(speaker)
            if not human or not human.Parent then return end
            if human.WalkSpeed ~= g.walkspeed_value then human.WalkSpeed = g.walkspeed_value end
        end)
        g.prison_life_connections.walkspeed_respawn = speaker.CharacterAdded:Connect(function()
            if not g.walkspeed_on then return end
            g.prison_life_threads.walkspeed_respawn_delay = task.delay(0, function()
                g.walkspeed_toggle(true, g.walkspeed_value)
            end)
        end)
    else
        if g.prison_life_connections.walkspeed_cf then
            g.prison_life_connections.walkspeed_cf:Disconnect()
            g.prison_life_connections.walkspeed_cf = nil
        end
        if g.prison_life_connections.walkspeed_respawn then
            g.prison_life_connections.walkspeed_respawn:Disconnect()
            g.prison_life_connections.walkspeed_respawn = nil
        end
        if g.prison_life_threads.walkspeed_respawn_delay then
            task.cancel(g.prison_life_threads.walkspeed_respawn_delay)
            g.prison_life_threads.walkspeed_respawn_delay = nil
        end
        local char = speaker.Character or g.get_char(speaker)
        if not char or not char:IsDescendantOf(workspace or game) then return end
        local human = char and char:FindFirstChildWhichIsA("Humanoid") or g.get_human(speaker)
        if not human or not human.Parent then return end
        human.WalkSpeed = StarterPlayer.CharacterWalkSpeed
    end
end

local R6_PARTS = {"Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg", "HumanoidRootPart"}
local function find_character_collision_script()
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("Script") and v.Name:lower():find("character") and v.Name:lower():find("collision") then
            return v
        end
    end
    return nil
end

g.noclip_original_collide = {}
g.noclip_last_char = nil

g.Noclip_Restore_Parts = function()
    for Part_Obj, Original_Collide in pairs(g.noclip_original_collide) do
        if Part_Obj and Part_Obj:IsA("BasePart") and Part_Obj.Parent then
            Part_Obj.CanCollide = Original_Collide
        end
    end
    local char = speaker.Character or g.get_char(speaker)
    local root = char and char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    if root and root:IsA("BasePart") and root.Parent then
        root.CanCollide = false
    end
    table.clear(g.noclip_original_collide)
    g.noclip_last_char = nil
end

g.Noclip_Disconnect = function()
    if g.prison_life_connections.noclip_heartbeat then
        g.prison_life_connections.noclip_heartbeat:Disconnect()
        g.prison_life_connections.noclip_heartbeat = nil
    end
    if g.prison_life_connections.noclip_respawn then
        g.prison_life_connections.noclip_respawn:Disconnect()
        g.prison_life_connections.noclip_respawn = nil
    end
    if g.prison_life_threads.noclip_respawn_delay then
        pcall(task.cancel, g.prison_life_threads.noclip_respawn_delay)
        g.prison_life_threads.noclip_respawn_delay = nil
    end
end

g.noclip_toggle = function(state)
    g.Noclip_Disconnect()
    g.noclip_on = state
    local collision_script = find_character_collision_script()
    if state then
        if collision_script and (collision_script:IsA("Script") or collision_script:IsA("LocalScript")) then
            collision_script.Disabled = true
        end
        g.Noclip_Restore_Parts()
        g.prison_life_connections.noclip_heartbeat = RunService.Heartbeat:Connect(function()
            if not g.noclip_on then return end
            local char = speaker.Character or g.get_char(speaker)
            if not char or not char:IsDescendantOf(game or Workspace) then return end
            if char ~= g.noclip_last_char then
                table.clear(g.noclip_original_collide)
                g.noclip_last_char = char
            end
            for _, part_name in ipairs(R6_PARTS) do
                local Part_Obj = char:FindFirstChild(part_name)
                if Part_Obj and Part_Obj:IsA("BasePart") then
                    if g.noclip_original_collide[Part_Obj] == nil then
                        g.noclip_original_collide[Part_Obj] = Part_Obj.CanCollide
                    end
                    if Part_Obj.CanCollide then
                        Part_Obj.CanCollide = false
                    end
                end
            end
        end)
        g.prison_life_connections.noclip_respawn = speaker.CharacterAdded:Connect(function(New_Char)
            if not g.noclip_on then return end
            table.clear(g.noclip_original_collide)
            g.noclip_last_char = New_Char
            local Fresh_Script = find_character_collision_script()
            if Fresh_Script and (Fresh_Script:IsA("Script") or Fresh_Script:IsA("LocalScript")) then
                Fresh_Script.Disabled = true
            end
        end)
    else
        g.Noclip_Restore_Parts()
        if collision_script and (collision_script:IsA("Script") or collision_script:IsA("LocalScript")) then
            collision_script.Disabled = false
        end
    end
end

g.inf_jump_toggle = function(state)
    g.inf_jump_on = state
    if state then
        g.prison_life_connections.inf_jump = UserInputService.JumpRequest:Connect(function()
            if g.inf_jump_debounce then return end
            local Char = speaker.Character or g.get_char(speaker)
            if not Char or not Char:IsDescendantOf(workspace or game) then return end
            local Human = Char:FindFirstChildWhichIsA("Humanoid") or g.get_human(speaker)
            if not Human or not Human.Parent then return end
            g.inf_jump_debounce = true
            Human:ChangeState(Enum.HumanoidStateType.Jumping)
            task.wait()
            g.inf_jump_debounce = false
        end)
    else
        if g.prison_life_connections.inf_jump then
            g.prison_life_connections.inf_jump:Disconnect()
            g.prison_life_connections.inf_jump = nil
        end
        g.inf_jump_debounce = false
    end
end

g.set_autofire_all = function(state, exclude_names)
    exclude_names = exclude_names or { "Remington 870" }
    local containers = {}
    local Backpack = speaker:FindFirstChildOfClass("Backpack") or speaker:FindFirstChildWhichIsA("Backpack")
    local Char = speaker.Character or g.get_char(speaker)
    if Backpack then table.insert(containers, Backpack) end
    if Char then table.insert(containers, Char) end
    for _, container in ipairs(containers) do
        for _, tool in ipairs(container:GetChildren()) do
            if tool:IsA("Tool") then
                local skip = false
                for _, name in ipairs(exclude_names) do
                    if tool.Name == name then
                        skip = true
                        break
                    end
                end
                if not skip then tool:SetAttribute("AutoFire", state) end
            end
        end
    end
end

local AMMO_KEYS = {MaxAmmo = true, CurrentAmmo = true, Local_CurrentAmmo = true}
local function find_gun_remotes_folder()
    for _, v in ipairs(ReplicatedStorage:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("gun") and v.Name:lower():find("remotes") then
            return v
        end
    end
    return nil
end

local function find_func_reload()
    local gun_remotes = find_gun_remotes_folder()
    if not gun_remotes then return nil end
    for _, v in ipairs(gun_remotes:GetChildren()) do
        if v:IsA("RemoteFunction") and v.Name:lower():find("func") and v.Name:lower():find("reload") then
            return v
        end
    end
    return nil
end
task.wait(0.1)
pcall(function() find_func_reload() end)
local function has_drawing_lib() return typeof(Drawing) == "table" and typeof(Drawing.new) == "function" end
local hostile_attributes = {"Hostile", "Trespassing", "PunchedSomeone", "EnteredArmory", "EquippedHostileTool",}
g.is_hostile = function(Player)
    local Char = Player.Character or g.get_char(Player)
    if not Char then return false end
    for _, attr in ipairs(hostile_attributes) do
        local ok, val = pcall(function() return Char:GetAttribute(attr) end)
        if ok and val == true then return true end
    end
    return false
end

g.get_team_color = function(Player)
    if Player.Team and Player.Team.Name == "Inmates" then return Color3.fromRGB(255, 140, 0) end
    if g.is_hostile(Player) then return Color3.fromRGB(255, 0, 0) end
    if Player.Team and speaker.Team and Player.Team == speaker.Team then return Player.Team.TeamColor.Color end
    return Color3.fromRGB(255, 0, 0)
end

g.get_local_origin = function()
    local Char = speaker.Character or g.get_char(speaker)
    if not Char or not Char:IsDescendantOf(game or Workspace) then return nil end
    for _, Desc in ipairs(Char:GetDescendants()) do
        if Desc:IsA("BasePart") and Desc.Name == "Handle" then
            return Desc.Position
        end
    end
    local Root = Char and Char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    if not Root or not Root.Parent then return nil end
    return Root and Root.Position or nil
end

g.detect_char_type = function(Char)
    if not Char then return nil end
    if Char:FindFirstChild("HumanoidRootPart") and Char:FindFirstChild("Torso") then return "r6" end
    for _, Desc in ipairs(Char:GetDescendants()) do
        if Desc:IsA("BasePart") and Desc.Name == "Handle" then
            return "handle"
        end
    end
    return nil
end

g.esp_cache = {}
g.esp_connections = {}
local function get_char_parts(Char)
    local parts = {}
    for _, Desc in ipairs(Char:GetDescendants()) do
        if Desc:IsA("BasePart") then
            table.insert(parts, Desc)
        end
    end
    return parts
end

local function new_esp_entry(Player, Handle, head_part, char_type, Humanoid)
    local Box_Outline = Drawing.new("Square")
    Box_Outline.Thickness = 3
    Box_Outline.Color = Color3.fromRGB(0, 0, 0)
    Box_Outline.Filled = false
    Box_Outline.Visible = false

    local Box_Fill = Drawing.new("Square")
    Box_Fill.Thickness = 1
    Box_Fill.Filled = true
    Box_Fill.Transparency = 0.25
    Box_Fill.Color = g.get_team_color(Player)
    Box_Fill.Visible = false

    local Box_Border = Drawing.new("Square")
    Box_Border.Thickness = 1
    Box_Border.Filled = false
    Box_Border.Color = g.get_team_color(Player)
    Box_Border.Visible = false

    local Name_Text = Drawing.new("Text")
    Name_Text.Size = 15
    Name_Text.Center = true
    Name_Text.Outline = true
    Name_Text.Color = g.get_team_color(Player)
    Name_Text.Text = Player.DisplayName
    Name_Text.Visible = false

    local Dist_Text = Drawing.new("Text")
    Dist_Text.Size = 13
    Dist_Text.Center = true
    Dist_Text.Outline = true
    Dist_Text.Color = Color3.fromRGB(255, 255, 255)
    Dist_Text.Text = "..."
    Dist_Text.Visible = false

    local Health_Back = Drawing.new("Square")
    Health_Back.Thickness = 1
    Health_Back.Filled = true
    Health_Back.Color = Color3.fromRGB(20, 20, 20)
    Health_Back.Visible = false

    local Health_Fill = Drawing.new("Square")
    Health_Fill.Thickness = 1
    Health_Fill.Filled = true
    Health_Fill.Color = Color3.fromRGB(0, 255, 0)
    Health_Fill.Visible = false

    return {
        box_outline = Box_Outline,
        box_fill = Box_Fill,
        box_border = Box_Border,
        name_text = Name_Text,
        dist_text = Dist_Text,
        health_back = Health_Back,
        health_fill = Health_Fill,
        handle = Handle,
        head = head_part,
        humanoid = Humanoid,
        health = 100,
        max_health = 100,
        player = Player,
        type = char_type,
    }
end

local function destroy_esp_entry(entry)
    pcall(function() entry.box_outline:Remove() end)
    pcall(function() entry.box_fill:Remove() end)
    pcall(function() entry.box_border:Remove() end)
    pcall(function() entry.name_text:Remove() end)
    pcall(function() entry.dist_text:Remove() end)
    pcall(function() entry.health_back:Remove() end)
    pcall(function() entry.health_fill:Remove() end)
end

g.make_r6_esp = function(Player)
    local Char = Player.Character or g.get_char(Player, 3)
    if not Char or not Char:IsDescendantOf(game or Workspace) then return end
    local key = tostring(Player.UserId) .. "_r6"
    if g.esp_cache[key] then return end
    local Head = Char:FindFirstChild("Head") or g.get_head(Player, 3)
    local Root = Char:FindFirstChild("HumanoidRootPart") or g.get_root(Player, 3)
    local Humanoid = Char:FindFirstChildOfClass("Humanoid")
    local entry = new_esp_entry(Player, Root, Head, "r6", Humanoid)
    if Humanoid then
        entry.health = Humanoid.Health
        entry.max_health = Humanoid.MaxHealth
        entry.health_conn = Humanoid.HealthChanged:Connect(function(h)
            entry.health = h
        end)
    end
    g.esp_cache[key] = entry
end

g.make_esp = function(Player, Handle)
    local key = Player.UserId .. "_" .. Handle:GetFullName()
    if g.esp_cache[key] then return end
    local Char = Player.Character
    local Humanoid = Char and Char:FindFirstChildOfClass("Humanoid")
    local entry = new_esp_entry(Player, Handle, Handle, "handle", Humanoid)
    if Humanoid then
        entry.health = Humanoid.Health
        entry.max_health = Humanoid.MaxHealth
        entry.health_conn = Humanoid.HealthChanged:Connect(function(h)
            entry.health = h
        end)
    end
    g.esp_cache[key] = entry
end

g.scan_handles = function(Player)
    local Char = Player.Character
    if not Char then return end
    for _, Desc in ipairs(Char:GetDescendants()) do
        if Desc:IsA("BasePart") and Desc.Name == "Handle" then
            g.make_esp(Player, Desc)
        end
    end
end

g.scan_player = function(Player)
    local Char = Player.Character
    if not Char then return end
    local char_type = g.detect_char_type(Char)
    if char_type == "r6" then
        g.make_r6_esp(Player)
    elseif char_type == "handle" then
        g.scan_handles(Player)
    end
end

g.clear_esp = function(Player)
    local to_remove = {}
    local uid = tostring(Player.UserId)
    for key, entry in pairs(g.esp_cache) do
        if key:sub(1, #uid) == uid then
            if entry.health_conn then entry.health_conn:Disconnect() end
            destroy_esp_entry(entry)
            to_remove[#to_remove + 1] = key
        end
    end
    for _, key in ipairs(to_remove) do g.esp_cache[key] = nil end
end

g.clear_all_esp = function()
    for _, entry in pairs(g.esp_cache) do
        if entry.health_conn then entry.health_conn:Disconnect() end
        destroy_esp_entry(entry)
    end
    g.esp_cache = {}
end

g.setup_player = function(Player)
    if Player == speaker then return end
    g.scan_player(Player)
    g.esp_connections[Player.UserId] = g.esp_connections[Player.UserId] or {}
    local conns = g.esp_connections[Player.UserId]
    conns.char_added = Player.CharacterAdded:Connect(function()
        g.clear_esp(Player)
        task.wait(1)
        if g.esp_active then g.scan_player(Player) end
    end)
    conns.char_removing = Player.CharacterRemoving:Connect(function() g.clear_esp(Player) end)
    conns.desc_added = Player.DescendantAdded:Connect(function(Desc)
        if not g.esp_active then return end
        if Desc:IsA("BasePart") and Desc.Name == "Handle" then g.make_esp(Player, Desc) end
    end)
end

local function disconnect_player_esp(Player)
    local conns = g.esp_connections[Player.UserId]
    if not conns then return end
    for _, c in pairs(conns) do c:Disconnect() end
    g.esp_connections[Player.UserId] = nil
end

g.esp_start = function()
    for _, Player in ipairs(Players:GetPlayers()) do g.setup_player(Player) end
    g.prison_life_connections.esp_player_added = Players.PlayerAdded:Connect(function(Player) if g.esp_active then g.setup_player(Player) end end)
    g.prison_life_connections.esp_player_removing = Players.PlayerRemoving:Connect(function(Player) g.clear_esp(Player) end)
    g.prison_life_connections.esp_heartbeat = RunService.Heartbeat:Connect(function()
        if not g.esp_active then
            if g.prison_life_connections.esp_heartbeat then
                g.prison_life_connections.esp_heartbeat:Disconnect()
                g.prison_life_connections.esp_heartbeat = nil
            end
            return
        end
        local Cam = Workspace.CurrentCamera
        local src = g.get_local_origin()
        for key, entry in pairs(g.esp_cache) do
            local Char = entry.player.Character
            local esp_human = entry.humanoid or Char and Char:FindFirstChildWhichIsA("Humanoid")
            local Is_Dead = esp_human and (not esp_human.Parent or esp_human.Health <= 0 or esp_human:GetState() == Enum.HumanoidStateType.Dead)
            local alive = Char
                and not Is_Dead
                and Char == entry.handle.Parent
                and entry.handle.Parent ~= nil
                and (entry.head == nil or entry.head.Parent ~= nil)

            if not alive then
                if entry.health_conn then entry.health_conn:Disconnect() end
                destroy_esp_entry(entry)
                g.esp_cache[key] = nil
                continue
            end

            local min_x, min_y, max_x, max_y = math.huge, math.huge, -math.huge, -math.huge
            local any_on_screen = false
            for _, Part in ipairs(get_char_parts(Char)) do
                local pos, on_screen = Cam:WorldToViewportPoint(Part.Position)
                if on_screen and pos.Z > 0 then
                    any_on_screen = true
                    min_x = math.min(min_x, pos.X)
                    max_x = math.max(max_x, pos.X)
                    min_y = math.min(min_y, pos.Y)
                    max_y = math.max(max_y, pos.Y)
                end
            end

            local visible = any_on_screen
            entry.box_outline.Visible = visible
            entry.box_fill.Visible = visible
            entry.box_border.Visible = visible
            entry.name_text.Visible = visible
            entry.dist_text.Visible = visible
            entry.health_back.Visible = visible
            entry.health_fill.Visible = visible

            if visible then
                local pad = 4
                min_x -= pad; max_x += pad; min_y -= pad; max_y += pad
                local size = Vector2.new(max_x - min_x, max_y - min_y)
                local pos = Vector2.new(min_x, min_y)

                entry.box_outline.Size = size
                entry.box_outline.Position = pos
                entry.box_fill.Size = size
                entry.box_fill.Position = pos
                entry.box_fill.Color = g.get_team_color(entry.player)
                entry.box_border.Size = size
                entry.box_border.Position = pos
                entry.box_border.Color = g.get_team_color(entry.player)

                entry.name_text.Position = Vector2.new(min_x + size.X / 2, min_y - 16)
                entry.name_text.Color = g.get_team_color(entry.player)

                if src then
                    local dist = (entry.handle.Position - src).Magnitude
                    entry.dist_text.Text = string.format("%.1f studs", dist)
                end
                entry.dist_text.Position = Vector2.new(min_x + size.X / 2, max_y + 4)

                local bar_w = 4
                local pct = math.clamp(entry.health / math.max(entry.max_health, 1), 0, 1)
                entry.health_back.Size = Vector2.new(bar_w, size.Y)
                entry.health_back.Position = Vector2.new(min_x - bar_w - 3, min_y)
                entry.health_fill.Size = Vector2.new(bar_w, size.Y * pct)
                entry.health_fill.Position = Vector2.new(min_x - bar_w - 3, min_y + size.Y * (1 - pct))
                entry.health_fill.Color = Color3.fromRGB(255 * (1 - pct), 255 * pct, 0)
            end
        end
    end)
end

g.esp_stop = function()
    g.clear_all_esp()
    if g.prison_life_connections.esp_heartbeat then
        g.prison_life_connections.esp_heartbeat:Disconnect()
        g.prison_life_connections.esp_heartbeat = nil
    end
    if g.prison_life_connections.esp_player_added then
        g.prison_life_connections.esp_player_added:Disconnect()
        g.prison_life_connections.esp_player_added = nil
    end
    if g.prison_life_connections.esp_player_removing then
        g.prison_life_connections.esp_player_removing:Disconnect()
        g.prison_life_connections.esp_player_removing = nil
    end
    for _, Player in ipairs(Players:GetPlayers()) do
        disconnect_player_esp(Player)
    end
end

g.toggle_esp = function(state)
    g.esp_active = state
    if g.esp_active then
        g.esp_start()
    else
        g.esp_stop()
    end
end

g.Get_Shoot_Remote_Event_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("RemoteEvent") and v.Name:lower():find("shoot") and v.Name:lower():find("event") then
            return v
        end
    end
    return nil
end

local shoot_event_ref = nil
local function get_shoot_event()
    if shoot_event_ref and shoot_event_ref.Parent then return shoot_event_ref end
    shoot_event_ref = g.Get_Shoot_Remote_Event_RS()
    return shoot_event_ref
end

g.silent_aim_fov_circle = g.silent_aim_fov_circle or nil
local rand = Random.new()
g.silent_aim_fov = 120
g.silent_aim_fov_visible = true
g.silent_aim_circle_filled = false
g.silent_aim_circle_transparency = 0.5
g.silent_aim_circle_color = Color3.fromRGB(255, 255, 255)
g.silent_aim_team_check = true
g.silent_aim_hit_chance = 85
g.silent_aim_headshot_chance = 65
g.silent_aim_hitpart = "Head"
g.silent_aim_mode = "Mouse"
g.silent_aim_wallbang_on = false
g.silent_aim_team_blacklist_on = false
g.silent_aim_team_blacklist = {Inmates = false, Criminals = false, Guards = false}
g.silent_aim_ignore_friends = false
g.silent_aim_autofire_on = false
g.silent_aim_autofire_rate = 60
g.silent_aim_autofire_ignore_tased = false
g.silent_aim_autofire_autoswitch = false
g.silent_aim_cached_part = nil
g.silent_aim_cached_hrp = nil
local function create_fov_circle()
    local existing = g.silent_aim_fov_circle
    if existing then return existing end
    if not has_drawing_lib() then return nil end
    local circle = Drawing.new("Circle")
    circle.Visible = false
    circle.Radius = g.silent_aim_fov
    circle.Color = g.silent_aim_circle_color
    circle.Transparency = 1 - g.silent_aim_circle_transparency
    circle.Filled = g.silent_aim_circle_filled
    circle.NumSides = 100
    local mouse_pos = UserInputService:GetMouseLocation()
    circle.Position = Vector2.new(mouse_pos.X, mouse_pos.Y)
    g.silent_aim_fov_circle = circle
    return circle
end

local function destroy_fov_circle()
    local circle = g.silent_aim_fov_circle
    if circle then
        pcall(function() circle:Remove() end)
        g.silent_aim_fov_circle = nil
    end
end

local function get_mouse_position()
    if UserInputService.TouchEnabled then return Camera.ViewportSize / 2 end
    return UserInputService:GetMouseLocation()
end

g.killaura_friend_cache = {}
g.Killaura_Is_Friend = function(Target_Player)
    local friend_id = Target_Player.UserId
    local Cached_Result = g.killaura_friend_cache[friend_id]
    if Cached_Result ~= nil then return Cached_Result end

    g.killaura_friend_cache[friend_id] = true
    task.spawn(function()
        local Check_Ok, is_friend = pcall(speaker.IsFriendsWith, speaker, friend_id)
        if Check_Ok then
            g.killaura_friend_cache[friend_id] = is_friend
        else
            task.wait(5)
            g.killaura_friend_cache[friend_id] = nil
        end
    end)
    return true
end

local function is_valid_target(Player)
    if g.silent_aim_team_check and Player.Team and speaker.Team and Player.Team == speaker.Team then return false end
    if g.silent_aim_team_blacklist_on and Player.Team and g.silent_aim_team_blacklist[Player.Team.Name] then return false end
    if g.silent_aim_ignore_friends and g.Killaura_Is_Friend(Player) then return false end
    local char = Player.Character
    if char and char:FindFirstChildWhichIsA("ForceField") then return false end
    if g.is_hostile and g.is_hostile(Player) then return true end
    if Player.Team and Player.Team.Name == "Criminals" then return true end
    if Player.Team and Player.Team.Name == "Guards" then return true end
    if not g.is_hostile then return true end
    return false
end

local function find_equipped_gun(min_range)
    local char = speaker.Character or g.get_char(speaker)
    if not char then return nil end
    local tool = char:FindFirstChildWhichIsA("Tool")
    if tool and tool:GetAttribute("FireRate") and not tool:GetAttribute("Local_IsShooting")
        and (tool:GetAttribute("Local_ReloadSession") or 0) <= 0 and (tool:GetAttribute("Local_CurrentAmmo") or 1) > 0 then
        if (tool:GetAttribute("Range") or 0) > min_range then return tool end
    end
    local backpack = speaker:FindFirstChildOfClass("Backpack")
    if backpack then
        for _, t in ipairs(backpack:GetChildren()) do
            if t:IsA("Tool") and t:GetAttribute("FireRate") and not t:GetAttribute("Local_IsShooting")
                and (t:GetAttribute("Local_ReloadSession") or 0) <= 0 and t.Name ~= "Taser" then
                if (t:GetAttribute("Range") or 0) > min_range then return t end
            end
        end
    end
    return nil
end

local function find_max_range_gun()
    local best, best_range = nil, 0
    local char = speaker.Character or g.get_char(speaker)
    if not char then return nil, 0 end
    local tool = char:FindFirstChildWhichIsA("Tool")
    if tool and tool:GetAttribute("Range") and (tool:GetAttribute("Local_ReloadSession") or 0) <= 0 then
        local r = tool:GetAttribute("Range")
        if r > best_range then best, best_range = tool, r end
    end
    local backpack = speaker:FindFirstChildOfClass("Backpack")
    if backpack then
        for _, t in ipairs(backpack:GetChildren()) do
            if t:IsA("Tool") and t:GetAttribute("Range") and (t:GetAttribute("Local_ReloadSession") or 0) <= 0 and t.Name ~= "Taser" then
                local r = t:GetAttribute("Range")
                if r > best_range then best, best_range = t, r end
            end
        end
    end
    return best, best_range
end

g.silent_aim_cached_origin = nil
g.silent_aim_cached_hit = nil
g.Origin_Scanner = {
    Cache = {},
    Offset = 0,
    local_positions = {},
    ray_params = RaycastParams.new(),
    overlap_params = OverlapParams.new(),
    Scan_Directions = {
        Vector3.new(0, 1, 0),
        Vector3.new(1, 0, 0),
        Vector3.new(0.7, -0.5, -0.5),
        Vector3.new(-0.1, -0.8, -0.8),
        Vector3.new(-0.8, -0.5, -0.5),
        Vector3.new(-1, 0, 0),
        Vector3.new(-0.8, 0.4, 0.4),
        Vector3.new(0, 0.7, 0.7),
        Vector3.new(0.7, 0.5, 0.5),
        Vector3.new(0.7, 0, -0.8),
        Vector3.new(-0.1, 0, -1),
        Vector3.new(-0.8, 0, -0.8),
        Vector3.new(-0.8, 0, 0.7),
        Vector3.new(0, 0, 1),
        Vector3.new(0.7, 0, 0.7),
        Vector3.new(0.7, 0.4, -0.5),
        Vector3.new(-0.1, 0.7, -0.8),
        Vector3.new(-0.8, 0.4, -0.5),
        Vector3.new(-1, -0.1, 0),
        Vector3.new(-0.8, -0.5, 0.4),
        Vector3.new(0, -0.8, 0.7),
        Vector3.new(0.7, -0.6, 0.5),
        Vector3.new(0, -1, 0),
    },
}

g.vehicle_wallbang_on = false
g.Origin_Scanner.ray_params.CollisionGroup = "ClientBullet"
g.Origin_Scanner.ray_params.FilterType = Enum.RaycastFilterType.Exclude
g.Origin_Scanner.overlap_params.CollisionGroup = "ClientBullet"
g.Origin_Scanner.overlap_params.FilterType = Enum.RaycastFilterType.Exclude
g.Origin_Check_Point = function(Pos_Vec)
    local Bounds_List = Workspace:GetPartBoundsInRadius(Pos_Vec, 0, g.Origin_Scanner.overlap_params)
    for _, Bound_Part in ipairs(Bounds_List) do
        if Bound_Part and Bound_Part:IsA("BasePart") and Bound_Part.CanCollide then
            local Closest_Ok, Closest_Pos = pcall(Bound_Part.GetClosestPointOnSurface, Bound_Part, Pos_Vec)
            if Closest_Ok and Closest_Pos and (Closest_Pos - Pos_Vec).Magnitude <= 0.0001 then
                return false
            end
        end
    end
    return true
end

g.Origin_Update_Ignore = function()
    local ignore_list = {}
    local char = speaker.Character or g.get_char(speaker)
    if char and char:IsDescendantOf(game or Workspace) then
        ignore_list[#ignore_list + 1] = char
    end
    if g.vehicle_wallbang_on then
        local Car_Folder = Workspace:FindFirstChild("CarContainer")
        if Car_Folder and Car_Folder:IsA("Folder") then
            ignore_list[#ignore_list + 1] = Car_Folder
        end
    end
    for _, Plr_Obj in ipairs(Players:GetPlayers()) do
        if Plr_Obj ~= speaker and Plr_Obj.Character and Plr_Obj.Character:IsDescendantOf(game or Workspace) then
            ignore_list[#ignore_list + 1] = Plr_Obj.Character
        end
    end
    g.Origin_Scanner.ray_params.FilterDescendantsInstances = ignore_list
    g.Origin_Scanner.overlap_params.FilterDescendantsInstances = ignore_list
end

g.Origin_Track_Offset = function(Root_Pos)
    local positions = g.Origin_Scanner.local_positions
    local Now_Time = os.clock()
    while #positions > 0 and (Now_Time - positions[1][2]) > 0.1 do
        table.remove(positions, 1)
    end
    positions[#positions + 1] = {Root_Pos, Now_Time}
    local Oldest_Pos = positions[1] and positions[1][1] or Root_Pos
    g.Origin_Scanner.Offset = (Root_Pos - Oldest_Pos).Magnitude
end

g.Origin_Scan = function(Origin_Vec, Target_Pos, Extra_Pos, Target_Part, Target_Root)
    local Cached_Entry = g.Origin_Scanner.Cache[Target_Part]
    if Cached_Entry then
        if Cached_Entry[1] == false then return nil, nil end
        return Cached_Entry[1], Cached_Entry[2]
    end

    local hitbox_positions = {}
    if g.Origin_Check_Point(Target_Pos) then
        if Extra_Pos and (Origin_Vec - Extra_Pos).Magnitude < 7.5 and g.Origin_Check_Point(Extra_Pos) then
            local Check_Ray = Workspace:Raycast(Target_Pos, Extra_Pos - Target_Pos, g.Origin_Scanner.ray_params)
            if not Check_Ray then
                g.Origin_Scanner.Cache[Target_Part] = {Extra_Pos, nil}
                return Extra_Pos, nil
            end
        end
        hitbox_positions[#hitbox_positions + 1] = Target_Pos
    end

    local Flat_Origin = Origin_Vec * Vector3.new(1, 0, 1)
    local Flat_Target = Target_Pos * Vector3.new(1, 0, 1)
    local Diff_Vec = (Flat_Target - Flat_Origin).Magnitude > 0.001 and CFrame.lookAt(Flat_Origin, Flat_Target).LookVector or Vector3.new(0, 0, -1)

    if Target_Root and Target_Root:IsA("BasePart") then
        for _, Normal_Id in ipairs(Enum.NormalId:GetEnumItems()) do
            local Normal_Vec = Vector3.fromNormalId(Normal_Id)
            if (Normal_Vec * Vector3.new(1, 0, 1)):Dot(-Diff_Vec) > -0.5 then
                local Candidate_Hit = Target_Root.Position + Normal_Vec * 7.4
                if g.Origin_Check_Point(Candidate_Hit) then
                    hitbox_positions[#hitbox_positions + 1] = Candidate_Hit
                end
            end
        end
    end

    local scan_positions = {}
    if g.Origin_Check_Point(Origin_Vec) then
        scan_positions[#scan_positions + 1] = Origin_Vec
    end
    local Reach_Dist = 7 - math.min(g.Origin_Scanner.Offset, 1)
    for _, Dir_Vec in ipairs(g.Origin_Scanner.Scan_Directions) do
        if (Dir_Vec * Vector3.new(1, 0, 1)):Dot(Diff_Vec) > -0.5 then
            local Candidate_Origin = Origin_Vec + Dir_Vec * Reach_Dist
            if g.Origin_Check_Point(Candidate_Origin) then
                scan_positions[#scan_positions + 1] = Candidate_Origin
            end
        end
    end

    for _, Hitbox_Pos in ipairs(hitbox_positions) do
        for _, Scan_Pos in ipairs(scan_positions) do
            local Hit_Ray = Workspace:Raycast(Hitbox_Pos, Scan_Pos - Hitbox_Pos, g.Origin_Scanner.ray_params)
            if not Hit_Ray then
                local Reverse_Ray = Workspace:Raycast(Scan_Pos, Hitbox_Pos - Scan_Pos, g.Origin_Scanner.ray_params)
                if not Reverse_Ray then
                    local Alt_Hit = Hitbox_Pos ~= Target_Pos and Hitbox_Pos or nil
                    g.Origin_Scanner.Cache[Target_Part] = {Scan_Pos, Alt_Hit}
                    return Scan_Pos, Alt_Hit
                end
            end
        end
    end

    g.Origin_Scanner.Cache[Target_Part] = {false, nil}
    return nil, nil
end

local function get_target(origin, limit)
    if rand:NextNumber(0, 100) > (g.silent_aim_autofire_on and 100 or g.silent_aim_hit_chance) then return nil end
    local prefer_head = rand:NextNumber(0, 100) < (g.silent_aim_autofire_on and 100 or g.silent_aim_headshot_chance)
    local hitpart_name = prefer_head and "Head" or g.silent_aim_hitpart
    local range = g.silent_aim_mode == "Position" and math.min(g.silent_aim_fov, limit) or g.silent_aim_fov
    local char = speaker.Character or g.get_char(speaker)
    if not char or not char:IsDescendantOf(game or Workspace) then return nil end
    local local_root = char and char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    if not local_root or not local_root.Parent then return nil end
    local local_head = char and char:FindFirstChild("Head") or g.get_head(speaker)
    local ray_origin = (local_head and local_head.Parent) and local_head.Position or local_root.Position
    g.Origin_Update_Ignore()
    local best_dist, best_part, best_hrp, best_player, best_wall_origin, best_wall_hit = math.huge, nil, nil, nil, nil, nil
    for _, p in ipairs(Players:GetPlayers()) do
        if p == speaker then continue end
        if not is_valid_target(p) then continue end
        local target_char = p.Character or g.get_char(p)
        if not target_char or not target_char:IsDescendantOf(game or Workspace) then continue end
        local target_part = target_char:FindFirstChild(hitpart_name) or target_char:FindFirstChild("Head") or g.get_head(p)
        local target_hrp = target_char:FindFirstChild("HumanoidRootPart") or g.get_root(p)
        local target_hum = target_char:FindFirstChildWhichIsA("Humanoid") or g.get_human(p)
        if not (target_part and target_hrp and target_hum and target_hum.Health > 0) then continue end

        local ray_back = Workspace:Raycast(target_part.Position, ray_origin - target_part.Position, g.Origin_Scanner.ray_params)
        local ray_fwd = ray_back or Workspace:Raycast(ray_origin, target_part.Position - ray_origin, g.Origin_Scanner.ray_params)
        local wall_origin = nil
        local wall_hit = nil
        if ray_fwd then
            if not g.silent_aim_wallbang_on then continue end
            local Extra_Pos = ray_back and (ray_back.Position + ray_back.Normal * 0.01) or nil
            local Scan_Origin, Scan_Hit = g.Origin_Scan(local_root.Position, target_part.Position, Extra_Pos, target_part, target_hrp)
            if not Scan_Origin then continue end
            wall_origin = Scan_Origin
            wall_hit = Scan_Hit
        end

        if g.silent_aim_mode == "Mouse" then
            local screen_pos, on_screen = Camera:WorldToViewportPoint(target_part.Position)
            if not on_screen then continue end
            local mouse_pos = get_mouse_position()
            local dist = (Vector2.new(screen_pos.X, screen_pos.Y) - Vector2.new(mouse_pos.X, mouse_pos.Y)).Magnitude
            if dist <= range and dist < best_dist then
                best_dist, best_part, best_hrp, best_player, best_wall_origin, best_wall_hit = dist, target_part, target_hrp, p, wall_origin, wall_hit
            end
        else
            local world_dist = (target_hrp.Position - local_root.Position).Magnitude
            if world_dist <= range and world_dist < best_dist then
                best_dist, best_part, best_hrp, best_player, best_wall_origin, best_wall_hit = world_dist, target_part, target_hrp, p, wall_origin, wall_hit
            end
        end
    end

    if not best_part then return nil end
    return best_part, best_hrp, best_player, best_wall_origin, best_wall_hit
end

local function update_fov_and_target()
    table.clear(g.Origin_Scanner.Cache)
    local char = speaker.Character or g.get_char(speaker)
    local local_root = char and char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    if local_root and local_root.Parent then
        g.Origin_Track_Offset(local_root.Position)
    else
        table.clear(g.Origin_Scanner.local_positions)
    end
    local circle = g.silent_aim_fov_circle
    local mouse_pos = get_mouse_position()
    local center = Vector2.new(mouse_pos.X, mouse_pos.Y)
    if circle then
        circle.Position = center
        circle.Radius = g.silent_aim_fov
        circle.Visible = g.silent_aim_on and g.silent_aim_fov_visible and g.silent_aim_mode == "Mouse"
    end

    local best_part, best_hrp, _, best_wall_origin, best_wall_hit = get_target(center, g.silent_aim_fov)
    g.silent_aim_cached_part = best_part
    g.silent_aim_cached_hrp = best_hrp
    g.silent_aim_cached_origin = best_wall_origin
    g.silent_aim_cached_hit = best_wall_hit
end

local function run_autofire()
    local tool = find_equipped_gun(0)
    if g.silent_aim_autofire_autoswitch then
        local switched = find_max_range_gun()
        if switched then tool = switched end
    end
    if not tool then return end

    local limit = g.silent_aim_autofire_autoswitch and select(2, find_max_range_gun()) or (tool:GetAttribute("Range") or 1000)
    local local_head = g.get_head(speaker) or g.get_root(speaker)
    if not local_head then return end
    local part, _, target_player, wall_origin, wall_hit = get_target(local_head.Position, limit)
    if not part or not target_player then return end
    local target_hum = target_player.Character and target_player.Character:FindFirstChildWhichIsA("Humanoid")
    if not target_hum or target_hum.Health <= 0 then return end
    local ammo = tool:GetAttribute("Local_CurrentAmmo") or 0
    local can_fire = not tool:GetAttribute("Local_IsShooting") and ammo > 0
    if g.silent_aim_autofire_autoswitch then
        local char = speaker.Character or g.get_char(speaker)
        local equipped = char and char:FindFirstChildWhichIsA("Tool")
        if equipped ~= tool then
            local human = char and char:FindFirstChildOfClass("Humanoid")
            if human then human:EquipTool(tool) end
            can_fire = false
        end
    end

    local tased_or_arrested = target_player.Character and
        (target_player.Character:GetAttribute("Tased") or target_player.Character:GetAttribute("Arrested"))
    if can_fire and not (g.silent_aim_autofire_ignore_tased and tased_or_arrested) then
        local shoot_event = get_shoot_event()
        if not shoot_event then return end
        local fire_origin = wall_origin or local_head.Position
        local fire_hit = wall_hit or part.Position
        pcall(shoot_event.FireServer, shoot_event, {{fire_origin, fire_hit, part}})
    end
end

local cast_ray_ref = nil
local cast_ray_original = nil
local function find_cast_ray()
    if not filtergc or typeof(filtergc) ~= "function" then return nil end
    local Shoot_Functions = filtergc("function", {Name = "shoot"}, false)
    if not Shoot_Functions or typeof(Shoot_Functions) ~= "table" then return nil end
    for _, shoot_function in ipairs(Shoot_Functions) do
        local Upvalues_Ok, shoot_upvalues = pcall(debug.getupvalues, shoot_function)
        if not Upvalues_Ok or typeof(shoot_upvalues) ~= "table" then continue end
        for _, Upvalue in pairs(shoot_upvalues) do
            if typeof(Upvalue) == "function" and debug.info(Upvalue, "n") == "castRay" then return Upvalue end
        end
    end
    return nil
end

local function find_bullet_func()
    if not filtergc or typeof(filtergc) ~= "function" then return nil end
    local results = filtergc("function", {Name = "Bullet"}, false)
    return results and results[1] or nil
end

g.silent_aim_toggle = function(state)
    if state and not has_drawing_lib() then return end
    if state and not (typeof(hookfunction) == "function" and typeof(newcclosure) == "function" and typeof(filtergc) == "function") then return end
    g.silent_aim_on = state
    if state then
        local circle = create_fov_circle()
        if not circle then return end
        circle.Visible = g.silent_aim_fov_visible and g.silent_aim_mode == "Mouse"
        g.prison_life_connections.silent_aim_update = RunService.RenderStepped:Connect(function() update_fov_and_target() end)
        g.prison_life_connections.silent_aim_autofire = RunService.Heartbeat:Connect(function()
            if g.silent_aim_autofire_on then run_autofire() end
        end)
        if cast_ray_original then return end
        local hook_target = find_cast_ray() or find_bullet_func()
        if not hook_target then return end

        cast_ray_ref = hook_target
        cast_ray_original = hookfunction(hook_target, newcclosure(function(origin, aim, spread)
            if g.silent_aim_on then
                local part = g.silent_aim_cached_part
                local hrp = g.silent_aim_cached_hrp
                if part and hrp and part.Parent then
                    local Wall_Origin = g.silent_aim_cached_origin
                    local Wall_Hit = g.silent_aim_cached_hit
                    if g.silent_aim_wallbang_on and Wall_Origin then
                        if debug and typeof(debug.getstack) == "function" and typeof(debug.setstack) == "function" then
                            local Shoot_Level = nil
                            for Level_Idx = 2, 8 do
                                if debug.info(Level_Idx, "n") == "shoot" then
                                    Shoot_Level = Level_Idx
                                    break
                                end
                            end
                            local Stack_Table = Shoot_Level and debug.getstack(Shoot_Level)
                            if Stack_Table and typeof(Stack_Table) == "table" then
                                for Stack_Idx, Stack_Val in pairs(Stack_Table) do
                                    if Stack_Val == origin then
                                        debug.setstack(Shoot_Level, Stack_Idx, Wall_Origin)
                                    end
                                end
                            end
                        end
                        return part, Wall_Hit or part.Position
                    end
                    return part, part.Position
                end
            end
            return cast_ray_original(origin, aim, spread)
        end))
    else
        destroy_fov_circle()
        if g.prison_life_connections.silent_aim_update then
            g.prison_life_connections.silent_aim_update:Disconnect()
            g.prison_life_connections.silent_aim_update = nil
        end
        if g.prison_life_connections.silent_aim_autofire then
            g.prison_life_connections.silent_aim_autofire:Disconnect()
            g.prison_life_connections.silent_aim_autofire = nil
        end
        g.silent_aim_cached_part = nil
        g.silent_aim_cached_hrp = nil
        g.silent_aim_cached_origin = nil
        g.silent_aim_cached_hit = nil
        table.clear(g.Origin_Scanner.Cache)
        table.clear(g.Origin_Scanner.local_positions)
        if cast_ray_original and cast_ray_ref then
            if restorefunction and typeof(restorefunction) == "function" then
                pcall(restorefunction, cast_ray_ref)
            elseif hookfunction and typeof(hookfunction) == "function" then
                hookfunction(cast_ray_ref, cast_ray_original)
            end
            cast_ray_original = nil
            cast_ray_ref = nil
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
            if v ~= LocalPlayer and g.get_char(v) and (g.get_char(v):FindFirstChild("Pal Hair") or g.get_char(v):FindFirstChild("Kate Hair")) then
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
                local vRootPart = g.get_root(v)
                local cmdlpRootPart = g.get_root(LocalPlayer)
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
                local cmdlpRootPart = g.get_root(LocalPlayer, Players.RespawnTime + 1)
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
			if v == LocalPlayer then return nil end
			return v
		end
	end

	return nil
end

local function apply_ammo_to_tool(tool)
    local mods = GUN_MODS[tool.Name]
    if not mods then return end
    for k, val in pairs(mods) do
        if AMMO_KEYS[k] and tool:GetAttribute(k) ~= val then
            tool:SetAttribute(k, val)
        end
    end
end

local function apply_stats_to_tool(tool)
    local mods = GUN_MODS[tool.Name]
    if not mods then return end
    for k, val in pairs(mods) do
        if not AMMO_KEYS[k] and tool:GetAttribute(k) ~= val then
            tool:SetAttribute(k, val)
        end
    end
end

local function apply_stats()
    local char = speaker.Character or g.get_char(speaker)
    if not char or not char:IsDescendantOf(game or Workspace) then return end
    for _, tool in ipairs(char:GetChildren()) do
        if tool:IsA("Tool") and GUN_MODS[tool.Name] then
            apply_stats_to_tool(tool)
        end
    end
end

g.gun_mods_reload_conns = {}
local function watch_tool_reload(tool)
    if g.gun_mods_reload_conns[tool.Name] then g.gun_mods_reload_conns[tool.Name]:Disconnect() end
    g.gun_mods_reload_conns[tool.Name] = tool:GetAttributeChangedSignal("isReloading"):Connect(function()
        if not g.gun_mods_on then return end
        if not tool:GetAttribute("isReloading") then return end
        repeat task.wait() until tool:GetAttribute("Local_ReloadSession") == 0 or not g.gun_mods_on or not tool.Parent
        if g.gun_mods_on and tool.Parent then apply_ammo_to_tool(tool) end
    end)
end

local function hook_equipped_guns()
    local char = speaker.Character or g.get_char(speaker)
    if not char or not char:IsDescendantOf(game or Workspace) then return end
    for _, tool in ipairs(char:GetChildren()) do
        if tool:IsA("Tool") and GUN_MODS[tool.Name] then
            apply_ammo_to_tool(tool)
            apply_stats_to_tool(tool)
            watch_tool_reload(tool)
        end
    end
end

g.gun_mods_toggle = function(state)
    g.gun_mods_on = state
    if state then
        hook_equipped_guns()
        g.prison_life_connections.gun_mods_heartbeat = RunService.Heartbeat:Connect(function() apply_stats() end)
        g.prison_life_connections.gun_mods_char_added = speaker.CharacterAdded:Connect(function(char)
            char.ChildAdded:Connect(function(child)
                if not g.gun_mods_on then return end
                if child:IsA("Tool") and GUN_MODS[child.Name] then
                    task.defer(function()
                        apply_ammo_to_tool(child)
                        apply_stats_to_tool(child)
                        watch_tool_reload(child)
                    end)
                end
            end)
        end)
        g.prison_life_connections.gun_mods_respawn = speaker.CharacterAdded:Connect(function()
            if not g.gun_mods_on then return end
            g.prison_life_threads.gun_mods_respawn_delay = task.delay(0, function()
                g.gun_mods_toggle(true)
            end)
        end)
    else
        if g.prison_life_connections.gun_mods_heartbeat then
            g.prison_life_connections.gun_mods_heartbeat:Disconnect()
            g.prison_life_connections.gun_mods_heartbeat = nil
        end
        if g.prison_life_connections.gun_mods_char_added then
            g.prison_life_connections.gun_mods_char_added:Disconnect()
            g.prison_life_connections.gun_mods_char_added = nil
        end
        if g.prison_life_connections.gun_mods_respawn then
            g.prison_life_connections.gun_mods_respawn:Disconnect()
            g.prison_life_connections.gun_mods_respawn = nil
        end
        if g.prison_life_threads.gun_mods_respawn_delay then
            task.cancel(g.prison_life_threads.gun_mods_respawn_delay)
            g.prison_life_threads.gun_mods_respawn_delay = nil
        end
        for name, conn in pairs(g.gun_mods_reload_conns) do
            conn:Disconnect()
            g.gun_mods_reload_conns[name] = nil
        end
    end
end

local vis_raycast_params = RaycastParams.new()
vis_raycast_params.FilterType = Enum.RaycastFilterType.Exclude
local function build_vis_filter()
    local char = speaker.Character or g.get_char(speaker)
    local list = {}
    if char then list[#list + 1] = char end
    if g.vehicle_wallbang_on then
        local cars = Workspace:FindFirstChild("CarContainer")
        if cars and cars:IsA("Folder") then list[#list + 1] = cars end
    end
    vis_raycast_params.FilterDescendantsInstances = list
end

g.vehicle_wallbang_toggle = function(state)
    g.vehicle_wallbang_on = state
    build_vis_filter()
    if state then
        g.prison_life_connections.vehicle_wallbang_respawn = speaker.CharacterAdded:Connect(function()
            build_vis_filter()
        end)
    else
        if g.prison_life_connections.vehicle_wallbang_respawn then
            g.prison_life_connections.vehicle_wallbang_respawn:Disconnect()
            g.prison_life_connections.vehicle_wallbang_respawn = nil
        end
    end
end
wait(0.1)
build_vis_filter()

g.killaura_on = false
g.killaura_range = 12
g.killaura_max_angle = 360
g.killaura_max_targets = 10
g.killaura_wall_check = false
g.killaura_require_mouse = false
g.killaura_face_target = false
g.killaura_ignore_friends = false
g.killaura_show_target = false
g.killaura_box_color = Color3.fromHSV(0, 1, 1)
g.killaura_box_transparency = 0.5
g.killaura_particles_on = false
g.killaura_particle_texture = "rbxassetid://14736249347"
g.killaura_particle_color_begin = Color3.fromRGB(255, 255, 255)
g.killaura_particle_color_end = Color3.fromRGB(255, 255, 255)
g.killaura_particle_size = 0.2
g.killaura_boxes = {}
g.killaura_particles = {}
local Wall_Raycast_Params = RaycastParams.new()
Wall_Raycast_Params.FilterType = Enum.RaycastFilterType.Exclude
Wall_Raycast_Params.RespectCanCollide = true
local function Get_Box_Parent()
    if gethui and typeof(gethui) == "function" then
        local hidden_gui = gethui()
        if typeof(hidden_gui) == "Instance" then return hidden_gui end
    end
    return g.roblox_hidden_gui_location or CoreGui
end

local function Find_Melee_Remote()
    local melee_remote = ReplicatedStorage:FindFirstChild("meleeEvent")
    if melee_remote and melee_remote:IsA("RemoteEvent") then return melee_remote end
    return nil
end

local function Clear_Boxes()
    for _, box in g.killaura_boxes do if box and box:IsA("BoxHandleAdornment") then box:Destroy() end end
    table.clear(g.killaura_boxes)
end

local function Clear_Particles()
    for _, particle_part in g.killaura_particles do if particle_part and particle_part:IsA("BasePart") then particle_part:Destroy() end end
    table.clear(g.killaura_particles)
end

local function Hide_Visuals()
    for _, box in g.killaura_boxes do if box and box:IsA("BoxHandleAdornment") then box.Adornee = nil end end
    for _, particle_part in g.killaura_particles do if particle_part and particle_part:IsA("BasePart") then particle_part.Parent = nil end end
end

local function Make_Boxes()
    Clear_Boxes()
    local box_parent = Get_Box_Parent()
    for i = 1, 10 do
        local box = Instance.new("BoxHandleAdornment")
        box.Adornee = nil
        box.AlwaysOnTop = true
        box.Size = Vector3.new(3, 5, 3)
        box.CFrame = CFrame.new(0, -0.5, 0)
        box.ZIndex = 0
        box.Color3 = g.killaura_box_color
        box.Transparency = g.killaura_box_transparency
        box.Parent = box_parent
        g.killaura_boxes[i] = box
    end
end

local function Make_Particles()
    Clear_Particles()
    for i = 1, 10 do
        local particle_part = Instance.new("Part")
        particle_part.Size = Vector3.new(2, 4, 2)
        particle_part.Anchored = true
        particle_part.CanCollide = false
        particle_part.CanTouch = false
        particle_part.CanQuery = false
        particle_part.Transparency = 1
        particle_part.Parent = nil

        local Emitter = Instance.new("ParticleEmitter")
        Emitter.Brightness = 1.5
        Emitter.Size = NumberSequence.new(g.killaura_particle_size)
        Emitter.Shape = Enum.ParticleEmitterShape.Sphere
        Emitter.Texture = g.killaura_particle_texture
        Emitter.Transparency = NumberSequence.new(0)
        Emitter.Lifetime = NumberRange.new(0.4)
        Emitter.Speed = NumberRange.new(16)
        Emitter.Rate = 128
        Emitter.Drag = 16
        Emitter.ShapePartial = 1
        Emitter.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, g.killaura_particle_color_begin),
            ColorSequenceKeypoint.new(1, g.killaura_particle_color_end),
        })
        Emitter.Parent = particle_part
        g.killaura_particles[i] = particle_part
    end
end

local function Update_Particle_Emitters(Apply_Func)
    for _, particle_part in g.killaura_particles do
        if particle_part and particle_part:IsA("BasePart") then
            local Emitter = particle_part:FindFirstChildWhichIsA("ParticleEmitter")
            if Emitter and Emitter:IsA("ParticleEmitter") then Apply_Func(Emitter) end
        end
    end
end

local function Is_Behind_Wall(origin, Target_Root, Target_Char)
    local hit_result = Workspace:Raycast(origin, Target_Root.Position - origin, Wall_Raycast_Params)
    return hit_result ~= nil and hit_result.Instance ~= nil and not hit_result.Instance:IsDescendantOf(Target_Char)
end

local function Get_Targets(Self_Root)
    local Candidates = {}
    local Guards_Team = Teams:FindFirstChild("Guards")
    local Inmates_Team = Teams:FindFirstChild("Inmates")
    local wall_filter = {Self_Root.Parent}

    for _, Target_Player in ipairs(Players:GetPlayers()) do
        if Target_Player == speaker then continue end
        local Target_Char = Target_Player.Character
        if not Target_Char or not Target_Char:IsDescendantOf(game or Workspace) then continue end
        local Target_Root = Target_Char:FindFirstChild("HumanoidRootPart")
        if not Target_Root or not Target_Root.Parent then continue end
        local Target_Human = Target_Char:FindFirstChildWhichIsA("Humanoid")
        if not Target_Human or not Target_Human.Parent or not Target_Human:IsDescendantOf(game or Workspace) then continue end
        table.insert(wall_filter, Target_Char)
        if Target_Human.Health <= 0 then continue end
        if Target_Char:FindFirstChildWhichIsA("ForceField") then continue end
        if Guards_Team and Inmates_Team and speaker.Team == Guards_Team and Target_Player.Team == Inmates_Team and Target_Char:GetAttribute("Hostile") ~= true then continue end
        local distance = (Target_Root.Position - Self_Root.Position).Magnitude
        if distance > g.killaura_range then continue end
        if g.killaura_ignore_friends and g.Killaura_Is_Friend(Target_Player) then continue end
        table.insert(Candidates, {player = Target_Player, root = Target_Root, char = Target_Char, distance = distance})
    end

    table.sort(Candidates, function(First_Candidate, Second_Candidate) return First_Candidate.distance < Second_Candidate.distance end)
    Wall_Raycast_Params.FilterDescendantsInstances = wall_filter
    local Picked = {}
    for _, Candidate in ipairs(Candidates) do
        if g.killaura_wall_check and Is_Behind_Wall(Self_Root.Position, Candidate.root, Candidate.char) then continue end
        table.insert(Picked, Candidate)
        if #Picked >= g.killaura_max_targets then break end
    end
    return Picked
end

local function Get_Flat_Angle(Self_Root, Target_Root)
    local Self_Flat = Self_Root.CFrame.LookVector * Vector3.new(1, 0, 1)
    local Target_Flat = (Target_Root.Position - Self_Root.Position) * Vector3.new(1, 0, 1)
    if Self_Flat.Magnitude < 0.001 or Target_Flat.Magnitude < 0.001 then return 0 end
    return math.acos(math.clamp(Self_Flat.Unit:Dot(Target_Flat.Unit), -1, 1))
end

local function Update_Visuals(Attacked)
    local Current_Camera = Workspace.CurrentCamera or Camera
    for index, box in g.killaura_boxes do
        if box and box:IsA("BoxHandleAdornment") then
            local Entry = Attacked[index]
            box.Adornee = Entry and Entry.root.Parent and Entry.root or nil
            if box.Adornee then
                box.Color3 = g.killaura_box_color
                box.Transparency = g.killaura_box_transparency
            end
        end
    end

    for index, particle_part in g.killaura_particles do
        if particle_part and particle_part:IsA("BasePart") then
            local Entry = Attacked[index]
            if Entry and Entry.root.Parent then
                particle_part.Position = Entry.root.Position
                particle_part.Parent = Current_Camera
            else
                particle_part.Parent = nil
            end
        end
    end
end

local function Attack_Step()
    local Attacked = {}
    local char = speaker.Character or g.get_char(speaker)
    if not char or not char:IsDescendantOf(game or Workspace) then return Attacked end
    local root = char and char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    if not root or not root.Parent then return Attacked end
    local human = char and char:FindFirstChildWhichIsA("Humanoid") or g.get_human(speaker)
    if not human or not human.Parent or not human:IsDescendantOf(game or Workspace) then return Attacked end
    if human.Health <= 0 then return Attacked end
    local mouse_held = not g.killaura_require_mouse or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
    if mouse_held then
        local melee_remote = Find_Melee_Remote()
        local Half_Angle = math.rad(g.killaura_max_angle) / 2
        for _, Candidate in ipairs(Get_Targets(root)) do
            if Get_Flat_Angle(root, Candidate.root) > Half_Angle then continue end
            table.insert(Attacked, Candidate)
            if melee_remote and melee_remote:IsA("RemoteEvent") then
                pcall(melee_remote.FireServer, melee_remote, Candidate.player, 1, 1)
            end
        end
    end

    if g.killaura_face_target and Attacked[1] then
        local Target_Position = Attacked[1].root.Position
        local Flat_Target = Vector3.new(Target_Position.X, root.Position.Y + 0.01, Target_Position.Z)
        if (Flat_Target - root.Position).Magnitude > 0.01 then
            root.CFrame = CFrame.lookAt(root.Position, Flat_Target)
        end
    end

    return Attacked
end

g.Killaura_Toggle = function(state)
    g.killaura_on = state and true or false
    if g.prison_life_threads.killaura_loop then
        pcall(task.cancel, g.prison_life_threads.killaura_loop)
        g.prison_life_threads.killaura_loop = nil
    end

    if not g.killaura_on then
        Hide_Visuals()
        return
    end

    g.prison_life_threads.killaura_loop = task.spawn(function()
        while g.killaura_on do
            local Step_Ok, Attacked = pcall(Attack_Step)
            if Step_Ok and Attacked and typeof(Attacked) == "table" then
                pcall(Update_Visuals, Attacked)
            elseif not Step_Ok then
                warn("[Killaura]", Attacked)
            end
            task.wait(0.05)
        end
    end)
end

g.Killaura_Show_Target = function(state)
    g.killaura_show_target = state and true or false
    if g.killaura_show_target then
        Make_Boxes()
    else
        Clear_Boxes()
    end
end

g.Killaura_Particles_Toggle = function(state)
    g.killaura_particles_on = state and true or false
    if g.killaura_particles_on then
        Make_Particles()
    else
        Clear_Particles()
    end
end

local Atlas = loadstring(game:HttpGet("https://gitlab.com/flames2431233/Starter/-/raw/main/UIs/Atlas.lua?ref_type=heads", true))()
local UI = Atlas.new({
    Name = "Flames Hub | Prison Life | "..tostring(g.Script_Version),
    ConfigFolder = "FlamesHub_Prison_Life_Menu_Configuration",
    Color = Color3.fromRGB(255, 255, 0),
    Credit = "Flames Hub",
    Bind = "RightShift",
})
wait(0.25)
g.notify = function(Title_Text, Content_Text, Show_Time)
    if not UI or not UI.Notify then return end
    pcall(UI.Notify, UI, {
        Title = tostring(Title_Text),
        Content = tostring(Content_Text),
        Duration = Show_Time or 3,
    })
end

g.create_ui_element = function(element_type, parent, config, global_name, flag)
    local creators = {
        Tab         = function() return parent:CreatePage(config) end,
        Section     = function() return parent:CreateSection(config) end,
        Toggle      = function() return parent:CreateToggle(config, flag) end,
        Slider      = function() return parent:CreateSlider(config, flag) end,
        Button      = function() return parent:CreateButton(config, flag) end,
        ColorPicker = function() return parent:CreateColorPicker(config, flag) end,
        Input       = function() return parent:CreateTextBox(config, flag) end,
        Dropdown    = function() return parent:CreateDropdown(config, flag) end,
        Label       = function() return parent:CreateLabel(config, flag) end,
    }

    local creator = creators[element_type]
    if not creator then return end
    local element
    local done = false
    task.defer(function()
        element = creator()
        done = true
    end)

    while not done do task.wait() end
    if global_name then g[global_name] = element end
    return element
end
wait(0.25)

g.Collection_Service = cloneref and cloneref(game:GetService("CollectionService")) or game:GetService("CollectionService")
g.Marketplace_Service = cloneref and cloneref(game:GetService("MarketplaceService")) or game:GetService("MarketplaceService")

g.anti_kick_method1_on = false
g.anti_kick_method1_reconnecting = false
g.anti_kick_method2_on = false

g.Get_Car_Container_Folder = function()
    for _, Child_Obj in ipairs(Workspace:GetChildren()) do
        if Child_Obj and Child_Obj:IsA("Folder") and Child_Obj.Name:lower():find("car") and Child_Obj.Name:lower():find("container") then
            return Child_Obj
        end
    end
    return nil
end

g.Anti_Kick_Method1_Disconnect = function()
    if g.prison_life_connections.anti_kick_car_added then
        g.prison_life_connections.anti_kick_car_added:Disconnect()
        g.prison_life_connections.anti_kick_car_added = nil
    end
    if g.prison_life_connections.anti_kick_car_ancestry then
        g.prison_life_connections.anti_kick_car_ancestry:Disconnect()
        g.prison_life_connections.anti_kick_car_ancestry = nil
    end
end

g.Anti_Kick_Method2_Toggle = function(state)
    if g.prison_life_connections.anti_kick_replication then
        g.prison_life_connections.anti_kick_replication:Disconnect()
        g.prison_life_connections.anti_kick_replication = nil
    end
    g.anti_kick_method2_on = state
    if state then
        if g.anti_kick_method1_on then
            g.Anti_Kick_Method1_Toggle(false)
            if g.Anti_Kick_Method1_UI and typeof(g.Anti_Kick_Method1_UI.Set) == "function" then
                g.Anti_Kick_Method1_UI:Set(false, false)
            end
        end
        if not (setsimulationradius and typeof(setsimulationradius) == "function" and getsimulationradius and typeof(getsimulationradius) == "function") then
            g.anti_kick_method2_on = false
            if g.Anti_Kick_Method2_UI and typeof(g.Anti_Kick_Method2_UI.Set) == "function" then
                g.Anti_Kick_Method2_UI:Set(false, false)
            end
            return
        end
        g.prison_life_connections.anti_kick_replication = RunService.Stepped:Connect(function()
            if not g.anti_kick_method2_on then return end
            pcall(setsimulationradius, 0)
            local Radius_Ok, Radius_Val = pcall(getsimulationradius)
            if Radius_Ok and Radius_Val == 0 then
                pcall(function() speaker.ReplicationFocus = nil end)
            end
        end)
    else
        if setsimulationradius and typeof(setsimulationradius) == "function" then
            pcall(setsimulationradius, 1000)
        end
        pcall(function() speaker.ReplicationFocus = Workspace end)
    end
end

g.Anti_Kick_Method1_Toggle = function(state)
    g.Anti_Kick_Method1_Disconnect()
    g.anti_kick_method1_on = state
    if not state then return end
    if g.anti_kick_method2_on then
        g.Anti_Kick_Method2_Toggle(false)
        if g.Anti_Kick_Method2_UI and typeof(g.Anti_Kick_Method2_UI.Set) == "function" then
            g.Anti_Kick_Method2_UI:Set(false, false)
        end
    end
    local Folder_Ok, Car_Folder = pcall(g.Get_Car_Container_Folder)
    if not Folder_Ok or not Car_Folder or not Car_Folder:IsA("Folder") then
        g.anti_kick_method1_on = false
        if g.Anti_Kick_Method1_UI and typeof(g.Anti_Kick_Method1_UI.Set) == "function" then
            g.Anti_Kick_Method1_UI:Set(false, false)
        end
        return
    end
    for _, Child_Item in ipairs(Car_Folder:GetChildren()) do
        task.defer(function() pcall(function() Child_Item:Destroy() end) end)
    end
    g.prison_life_connections.anti_kick_car_added = Car_Folder.ChildAdded:Connect(function(Child_Item)
        if not g.anti_kick_method1_on then return end
        task.defer(function() pcall(function() Child_Item:Destroy() end) end)
    end)
    g.prison_life_connections.anti_kick_car_ancestry = Car_Folder.AncestryChanged:Connect(function(_, New_Parent)
        if New_Parent == nil and not g.anti_kick_method1_reconnecting and g.anti_kick_method1_on then
            g.anti_kick_method1_reconnecting = true
            task.defer(function()
                g.anti_kick_method1_reconnecting = false
                if g.anti_kick_method1_on then
                    g.Anti_Kick_Method1_Toggle(true)
                end
            end)
        end
    end)
end

g.hvh_auto_on = false
g.hvh_jitter_on = false
g.hvh_auto_forcefield_on = false
g.hvh_target_name = nil
g.hvh_origin_cf = nil
g.hvh_moved = false
g.hvh_serial = 0
g.hvh_last_tp = 0
g.hvh_last_shot = 0
g.hvh_last_reload = 0
g.hvh_tp_index = 0
g.hvh_target_was_alive = false
g.hvh_reload_all_busy = false
g.hvh_roam_use_under = false
g.hvh_roam_index = math.random(0, 511)
g.hvh_under_index = math.random(0, 499)
g.hvh_roam_rng = Random.new()
g.hvh_last_ff_req = 0
g.hvh2_ff_busy_since = 0
g.hvh2_serial = 0

g.HVH_TP_Offsets = {
    Vector2.new(-1.00, 0.00),
    Vector2.new(1.00, 0.00),
    Vector2.new(0.00, -1.00),
    Vector2.new(0.00, 1.00),
    Vector2.new(-0.72, -0.72),
    Vector2.new(0.72, 0.72),
    Vector2.new(0.72, -0.72),
    Vector2.new(-0.72, 0.72),
}

g.HVH_Get_Player_Names = function()
    local player_list = {}
    for _, Plr_Obj in ipairs(Players:GetPlayers()) do
        if Plr_Obj ~= speaker then
            player_list[#player_list + 1] = Plr_Obj.Name
        end
    end
    table.sort(player_list)
    if #player_list == 0 then
        player_list[1] = "None"
    end
    return player_list
end

g.HVH_Refresh_Players = function()
    local player_list = g.HVH_Get_Player_Names()
    if g.HVH_Player_Dropdown_UI and typeof(g.HVH_Player_Dropdown_UI.Update) == "function" then
        pcall(g.HVH_Player_Dropdown_UI.Update, g.HVH_Player_Dropdown_UI, player_list)
    end
end

g.HVH_Is_Gun = function(Tool_Obj)
    if not Tool_Obj or not Tool_Obj:IsA("Tool") then return false end
    if Tool_Obj.Name == "Taser" then return false end
    return Tool_Obj:GetAttribute("FireRate") ~= nil
end

g.HVH_Find_Best_Gun = function()
    local char = speaker.Character or g.get_char(speaker)
    local backpack = speaker:FindFirstChildOfClass("Backpack")
    local Best_Tool = nil
    local Best_Score = -math.huge
    local Fallback_Gun = nil
    for _, Holder_Obj in ipairs({char, backpack}) do
        if Holder_Obj then
            for _, Item_Obj in ipairs(Holder_Obj:GetChildren()) do
                if g.HVH_Is_Gun(Item_Obj) then
                    if not Fallback_Gun then Fallback_Gun = Item_Obj end
                    local Ammo_Val = tonumber(Item_Obj:GetAttribute("Local_CurrentAmmo")) or tonumber(Item_Obj:GetAttribute("CurrentAmmo")) or 0
                    local Reload_Sess = tonumber(Item_Obj:GetAttribute("Local_ReloadSession")) or 0
                    local Damage_Val = tonumber(Item_Obj:GetAttribute("Damage")) or 10
                    if Ammo_Val > 0 and Reload_Sess <= 0 then
                        local Score_Val = Damage_Val * Ammo_Val
                        if Score_Val > Best_Score then
                            Best_Score = Score_Val
                            Best_Tool = Item_Obj
                        end
                    end
                end
            end
        end
    end
    return Best_Tool or Fallback_Gun
end

g.HVH_Muzzle_Position = function(Tool_Obj, Fallback_Pos)
    local Muzzle_Obj = Tool_Obj and Tool_Obj:FindFirstChild("Muzzle", true)
    if Muzzle_Obj and Muzzle_Obj:IsA("BasePart") then return Muzzle_Obj.Position end
    local Handle_Obj = Tool_Obj and Tool_Obj:FindFirstChild("Handle")
    if Handle_Obj and Handle_Obj:IsA("BasePart") then return Handle_Obj.Position end
    return Fallback_Pos
end

g.HVH_Roam_Forcefield = function(Root_Part)
    g.hvh_roam_use_under = not g.hvh_roam_use_under
    local Dest_Pos
    if g.hvh_roam_use_under then
        g.hvh_under_index = (g.hvh_under_index + 237) % 500
        local ix = g.hvh_under_index % 20
        local iz = math.floor(g.hvh_under_index / 20) % 25
        local Cell_X = (157 - (-471)) / 20
        local Cell_Z = (2483 - 1538) / 25
        Dest_Pos = Vector3.new(
            -471 + (ix + g.hvh_roam_rng:NextNumber()) * Cell_X,
            3 + g.hvh_roam_rng:NextNumber(-0.35, 0.35),
            1538 + (iz + g.hvh_roam_rng:NextNumber()) * Cell_Z
        )
    else
        g.hvh_roam_index = (g.hvh_roam_index + 251) % 512
        local ix = g.hvh_roam_index % 8
        local iy = math.floor(g.hvh_roam_index / 8) % 4
        local iz = math.floor(g.hvh_roam_index / 32) % 16
        local Min_Vec = Vector3.new(-640, 70, 1071)
        local Size_Vec = Vector3.new(54, 129, 2528) - Min_Vec
        Dest_Pos = Vector3.new(
            Min_Vec.X + (ix + g.hvh_roam_rng:NextNumber()) * (Size_Vec.X / 8),
            Min_Vec.Y + (iy + g.hvh_roam_rng:NextNumber()) * (Size_Vec.Y / 4),
            Min_Vec.Z + (iz + g.hvh_roam_rng:NextNumber()) * (Size_Vec.Z / 16)
        )
    end
    local Rot_Only = Root_Part.CFrame - Root_Part.CFrame.Position
    Root_Part.AssemblyLinearVelocity = Vector3.zero
    Root_Part.AssemblyAngularVelocity = Vector3.zero
    Root_Part.CFrame = CFrame.new(Dest_Pos) * Rot_Only
    Root_Part.AssemblyLinearVelocity = Vector3.zero
    Root_Part.AssemblyAngularVelocity = Vector3.zero
    g.hvh_moved = true
end

g.HVH_Teleport_Around = function(Root_Part, Target_Root, Target_Head)
    local Now_Time = os.clock()
    if Now_Time - g.hvh_last_tp < 0.025 then return false end
    g.hvh_last_tp = Now_Time
    local Point_Idx = (g.hvh_tp_index % 8) + 1
    local Offset_Vec = g.HVH_TP_Offsets[Point_Idx]
    g.hvh_tp_index = g.hvh_tp_index + 1
    local Right_Vec = Target_Root.CFrame.RightVector
    local Forward_Vec = Target_Root.CFrame.LookVector
    local Center_Pos = Target_Head.Position + Vector3.new(0, 0.15, 0)
    local Dest_Pos = Center_Pos + Right_Vec * (Offset_Vec.X * 2.85) + Forward_Vec * (-Offset_Vec.Y * 2.85)
    local Rot_Only = Root_Part.CFrame - Root_Part.CFrame.Position
    Root_Part.AssemblyLinearVelocity = Vector3.zero
    Root_Part.AssemblyAngularVelocity = Vector3.zero
    Root_Part.CFrame = CFrame.new(Dest_Pos) * Rot_Only
    Root_Part.AssemblyLinearVelocity = Vector3.zero
    Root_Part.AssemblyAngularVelocity = Vector3.zero
    g.hvh_moved = true
    return true
end

g.HVH_Request_Reload = function(Tool_Obj, Reload_Remote)
    if (tonumber(Tool_Obj:GetAttribute("Local_ReloadSession")) or 0) > 0 then return end
    local Run_Serial = g.hvh_serial
    local Session_Stamp = tick()
    local Reload_Time = math.max(0.15, tonumber(Tool_Obj:GetAttribute("ReloadTime")) or 2)
    local Fill_Ammo = Tool_Obj:GetAttribute("Behavior") == "Sniper" and 1 or tonumber(Tool_Obj:GetAttribute("MaxAmmo"))
    Tool_Obj:SetAttribute("Local_ReloadSession", Session_Stamp)
    task.spawn(function()
        local Start_Time = os.clock()
        local Reload_Ok = pcall(Reload_Remote.InvokeServer, Reload_Remote)
        local Time_Left = Reload_Time - (os.clock() - Start_Time)
        if Time_Left > 0 then task.wait(Time_Left) end
        if not Tool_Obj or not Tool_Obj.Parent then return end
        if Tool_Obj:GetAttribute("Local_ReloadSession") ~= Session_Stamp then return end
        if Reload_Ok and Fill_Ammo and Run_Serial == g.hvh_serial then
            Tool_Obj:SetAttribute("Local_CurrentAmmo", Fill_Ammo)
        end
        Tool_Obj:SetAttribute("Local_ReloadSession", 0)
    end)
end

g.HVH_Reload_Tool = function(Tool_Obj)
    local Ammo_Val = tonumber(Tool_Obj:GetAttribute("Local_CurrentAmmo")) or tonumber(Tool_Obj:GetAttribute("CurrentAmmo"))
    if Ammo_Val == nil or Ammo_Val > 0 then return false end
    local Now_Time = os.clock()
    if Now_Time - g.hvh_last_reload >= 2.5 then
        g.hvh_last_reload = Now_Time
        local Gun_Remotes = ReplicatedStorage:FindFirstChild("GunRemotes")
        local Reload_Remote = Gun_Remotes and Gun_Remotes:FindFirstChild("FuncReload")
        if Reload_Remote and Reload_Remote:IsA("RemoteFunction") then
            g.HVH_Request_Reload(Tool_Obj, Reload_Remote)
        end
    end
    return true
end

g.HVH_Reload_All_Weapons = function()
    if g.hvh_reload_all_busy or not g.hvh_auto_on then return end
    local char = speaker.Character or g.get_char(speaker)
    if not char or not char:IsDescendantOf(game or Workspace) then return end
    local human = char and char:FindFirstChildWhichIsA("Humanoid") or g.get_human(speaker)
    if not human or not human.Parent or human.Health <= 0 then return end
    local backpack = speaker:FindFirstChildOfClass("Backpack")
    local gun_list = {}
    local seen_map = {}
    for _, Holder_Obj in ipairs({char, backpack}) do
        if Holder_Obj then
            for _, Item_Obj in ipairs(Holder_Obj:GetChildren()) do
                if g.HVH_Is_Gun(Item_Obj) and not seen_map[Item_Obj] then
                    seen_map[Item_Obj] = true
                    gun_list[#gun_list + 1] = Item_Obj
                end
            end
        end
    end
    if #gun_list == 0 then return end
    g.hvh_reload_all_busy = true
    local Run_Serial = g.hvh_serial
    if g.prison_life_threads.hvh_reload_thread then
        pcall(task.cancel, g.prison_life_threads.hvh_reload_thread)
        g.prison_life_threads.hvh_reload_thread = nil
    end
    g.prison_life_threads.hvh_reload_thread = task.spawn(function()
        local Gun_Remotes = ReplicatedStorage:FindFirstChild("GunRemotes")
        local Reload_Remote = Gun_Remotes and Gun_Remotes:FindFirstChild("FuncReload")
        local Longest_Reload = 0
        local Requested_Count = 0
        for _, Gun_Tool in ipairs(gun_list) do
            if Run_Serial ~= g.hvh_serial or not g.hvh_auto_on then break end
            if Gun_Tool and Gun_Tool.Parent and g.HVH_Is_Gun(Gun_Tool) then
                local Cur_Ammo = tonumber(Gun_Tool:GetAttribute("Local_CurrentAmmo")) or tonumber(Gun_Tool:GetAttribute("CurrentAmmo")) or 0
                local Max_Ammo = tonumber(Gun_Tool:GetAttribute("MaxAmmo"))
                local Behavior_Val = Gun_Tool:GetAttribute("Behavior")
                local Target_Ammo = Behavior_Val == "Sniper" and 1 or Max_Ammo
                if Target_Ammo and Cur_Ammo < Target_Ammo then
                    pcall(human.EquipTool, human, Gun_Tool)
                    task.wait(0.05)
                    local Reload_Time = math.max(0.15, tonumber(Gun_Tool:GetAttribute("ReloadTime")) or 2)
                    if Reload_Time > Longest_Reload then Longest_Reload = Reload_Time end
                    Requested_Count = Requested_Count + 1
                    if Reload_Remote and Reload_Remote:IsA("RemoteFunction") then
                        g.HVH_Request_Reload(Gun_Tool, Reload_Remote)
                    end
                    task.wait(0.08)
                end
            end
        end
        if Requested_Count > 0 then
            task.wait(Longest_Reload + 0.1)
        end
        if Run_Serial == g.hvh_serial then
            g.hvh_reload_all_busy = false
        end
    end)
end

g.hvh2_rng = Random.new()
g.hvh2_cache_time = 0
g.hvh2_no_path_since = 0
g.hvh2_pickup_busy = false
g.hvh2_last_pickup = 0
g.hvh2_pickup_paused = false
g.hvh2_pickup_notified = false
g.hvh_arrest_on = true
g.hvh2_arrest_busy = false
g.hvh2_arrest_busy_since = 0
g.hvh2_arrest_cooldown_until = 0
g.hvh2_arrest_wait = 0.12
g.hvh_auto_team_on = false
g.hvh2_team_busy_since = 0
g.hvh2_last_team_try = 0
g.hvh2_neutral_since = 0
g.hvh2_neutral_tries = 0
g.hvh2_neutral_seen = false
g.hvh2_seen_target_team = nil
g.hvh2_seen_target_since = 0
g.hvh2_switch_target = nil
g.hvh2_switch_target_time = 0
g.hvh2_full_warned = nil
g.hvh2_track_player = nil
g.hvh2_track_char = nil
g.hvh2_track_conns = {}
g.hvh2_char_conns = {}
g.hvh2_ff_since = nil
g.hvh2_shield_lengths = {}
g.hvh2_protected_times = {}
g.hvh2_last_death = 0
g.hvh2_last_spawn_attr = nil
g.hvh2_cycling = false
g.hvh2_cycle_notified = false
g.hvh2_last_protected = 0
g.hvh2_cycle_seen_clear = false
g.hvh2_hum_wait_char = nil

g.HVH2_Team_Name = function(Player_Obj)
    if not Player_Obj or not Player_Obj:IsA("Player") then return nil end
    local Team_Obj = Player_Obj.Team
    if Team_Obj and Team_Obj:IsA("Team") then return Team_Obj.Name end
    return nil
end

g.HVH2_Team_Count = function(Team_Name)
    local Team_Obj = Teams:FindFirstChild(Team_Name)
    if not Team_Obj or not Team_Obj:IsA("Team") then return 0 end
    return #Team_Obj:GetPlayers()
end

g.HVH2_Team_Has_Room = function(Wanted_Name, My_Name)
    local Guard_Count = g.HVH2_Team_Count("Guards")
    local Inmate_Side = g.HVH2_Team_Count("Inmates") + g.HVH2_Team_Count("Criminals")
    if Wanted_Name == "Guards" then
        if Guard_Count >= 9 then return false end
        if Inmate_Side <= Guard_Count and Guard_Count >= 4 then return false end
        return true
    elseif Wanted_Name == "Inmates" then
        if Inmate_Side >= 16 then return false end
        if math.ceil(Guard_Count * 1.7) < Inmate_Side and Inmate_Side >= 4 then return false end
        return true
    end
    return false
end

g.HVH2_Choose_Team = function(Target_Name, My_Name)
    if Target_Name == "Inmates" then
        return "Inmates"
    elseif Target_Name == "Criminals" then
        return "Guards"
    elseif Target_Name == "Guards" then
        if My_Name == "Inmates" or My_Name == "Criminals" then return nil end
        return "Inmates"
    end
    return nil
end

g.HVH2_Cycling_Check = function(Protected_Times, Now_Time)
    local Recent_Count = 0
    for _, Time_Val in ipairs(Protected_Times) do
        if Now_Time - Time_Val <= 30 then
            Recent_Count = Recent_Count + 1
        end
    end
    return Recent_Count >= 3
end

g.HVH2_Median = function(Value_List)
    if #Value_List == 0 then return nil end
    local Sorted_List = table.clone(Value_List)
    table.sort(Sorted_List)
    local Middle_Idx = math.floor((#Sorted_List + 1) / 2)
    if #Sorted_List % 2 == 1 then
        return Sorted_List[Middle_Idx]
    end
    return (Sorted_List[#Sorted_List / 2] + Sorted_List[#Sorted_List / 2 + 1]) / 2
end

g.HVH2_Get_Target = function()
    if not g.hvh_target_name or g.hvh_target_name == "None" then return nil end
    local Target_Player = Players:FindFirstChild(g.hvh_target_name)
    if Target_Player and Target_Player:IsA("Player") and Target_Player ~= speaker then return Target_Player end
    return nil
end

g.HVH2_Any_Gun = function()
    local char = speaker.Character
    local backpack = speaker:FindFirstChildOfClass("Backpack")
    for _, Holder_Obj in ipairs({char, backpack}) do
        if Holder_Obj then
            for _, Item_Obj in ipairs(Holder_Obj:GetChildren()) do
                if g.HVH_Is_Gun(Item_Obj) then return Item_Obj end
            end
        end
    end
    return nil
end

g.HVH2_Clear_Scan_Cache = function(Force_Clear)
    local Now_Time = os.clock()
    if g.silent_aim_on and not Force_Clear then return end
    if not Force_Clear and Now_Time - g.hvh2_cache_time < 0.1 then return end
    g.hvh2_cache_time = Now_Time
    table.clear(g.Origin_Scanner.Cache)
end

g.HVH2_Find_Path = function(Head_Pos, Target_Head, Target_Root, Gun_Range)
    g.HVH2_Clear_Scan_Cache(false)
    g.Origin_Update_Ignore()
    local Target_Pos = Target_Head.Position
    local Ray_Back = Workspace:Raycast(Target_Pos, Head_Pos - Target_Pos, g.Origin_Scanner.ray_params)
    local Ray_Fwd = Ray_Back or Workspace:Raycast(Head_Pos, Target_Pos - Head_Pos, g.Origin_Scanner.ray_params)
    if not Ray_Fwd then
        if (Target_Pos - Head_Pos).Magnitude <= Gun_Range then
            return Head_Pos, Target_Pos
        end
        return nil, nil
    end
    local Saved_Entry = g.Origin_Scanner.Cache[Target_Head]
    g.Origin_Scanner.Cache[Target_Head] = nil
    local Extra_Pos = Ray_Back and (Ray_Back.Position + Ray_Back.Normal * 0.01) or nil
    local Scan_Ok, Scan_Origin, Scan_Hit = pcall(g.Origin_Scan, Head_Pos, Target_Pos, Extra_Pos, Target_Head, Target_Root)
    if g.silent_aim_on then
        g.Origin_Scanner.Cache[Target_Head] = Saved_Entry
    else
        g.Origin_Scanner.Cache[Target_Head] = nil
    end
    if not Scan_Ok or not Scan_Origin then return nil, nil end
    local Hit_Pos = Scan_Hit or Target_Pos
    if (Hit_Pos - Scan_Origin).Magnitude > Gun_Range + 7 then return nil, nil end
    return Scan_Origin, Hit_Pos
end

g.HVH2_Move_Root = function(Root_Part, Dest_Pos)
    local Rot_Only = Root_Part.CFrame - Root_Part.CFrame.Position
    Root_Part.AssemblyLinearVelocity = Vector3.zero
    Root_Part.AssemblyAngularVelocity = Vector3.zero
    Root_Part.CFrame = CFrame.new(Dest_Pos) * Rot_Only
    Root_Part.AssemblyLinearVelocity = Vector3.zero
    Root_Part.AssemblyAngularVelocity = Vector3.zero
    g.hvh_moved = true
end

g.HVH2_Jitter = function(Root_Part, Target_Root, Target_Head)
    local Angle_Val = g.hvh2_rng:NextNumber(0, math.pi * 2)
    local Radius_Val = g.hvh2_rng:NextNumber(2.2, 3.6)
    local Height_Val = g.hvh2_rng:NextNumber(-0.8, 1.6)
    local Center_Pos = Target_Head.Position
    local Dest_Pos = Center_Pos + Vector3.new(math.cos(Angle_Val) * Radius_Val, Height_Val, math.sin(Angle_Val) * Radius_Val)
    g.HVH2_Move_Root(Root_Part, Dest_Pos)
end

g.HVH2_Shoot = function(Gun_Tool, Origin_Pos, Hit_Pos, Hit_Part)
    local Gun_Remotes = ReplicatedStorage:FindFirstChild("GunRemotes")
    local Shoot_Event = Gun_Remotes and Gun_Remotes:FindFirstChild("ShootEvent")
    if not Shoot_Event or not Shoot_Event:IsA("RemoteEvent") then return false end
    local Pellet_Count = math.max(1, tonumber(Gun_Tool:GetAttribute("ProjectileCount")) or ((Gun_Tool.Name:find("870") or Gun_Tool:GetAttribute("Behavior") == "Shotgun") and 5 or 1))
    local Shot_Packet = {}
    for _ = 1, Pellet_Count do
        Shot_Packet[#Shot_Packet + 1] = {Origin_Pos, Hit_Pos, Hit_Part}
    end
    pcall(function() Gun_Tool:Activate() end)
    local Fire_Ok = pcall(Shoot_Event.FireServer, Shoot_Event, Shot_Packet)
    if not Fire_Ok then return false end
    local Cur_Ammo = tonumber(Gun_Tool:GetAttribute("Local_CurrentAmmo")) or tonumber(Gun_Tool:GetAttribute("CurrentAmmo")) or 0
    if Cur_Ammo > 0 then
        local Next_Ammo = math.max(0, Cur_Ammo - 1)
        pcall(function() Gun_Tool:SetAttribute("Local_CurrentAmmo", Next_Ammo) end)
        if Next_Ammo <= 0 then
            g.HVH_Reload_Tool(Gun_Tool)
        end
    end
    return true
end

g.HVH2_Start_Pickup = function()
    if g.hvh2_pickup_busy then return end
    local Now_Time = os.clock()
    if Now_Time - g.hvh2_last_pickup < 6 then return end
    if g.HVH2_Busy_By_Other("pickup") then return end
    g.HVH2_Busy_Set("pickup", 45)
    g.hvh2_last_pickup = Now_Time
    g.hvh2_pickup_busy = true
    g.hvh2_pickup_paused = true
    if not g.hvh2_pickup_notified and g.notify and typeof(g.notify) == "function" then
        g.hvh2_pickup_notified = true
        g.notify("Auto HVH", "No gun found, grabbing one from a gun giver.", 3)
    end
    local Run_Serial = g.hvh2_serial
    g.prison_life_threads.hvh2_pickup_thread = task.spawn(function()
        local My_Name = g.HVH2_Team_Name(speaker)
        local Gun_List = My_Name == "Guards" and {"Remington 870", "MP5"} or {"Remington 870", "AK-47", "MP5"}
        for _, Gun_Name in ipairs(Gun_List) do
            if Run_Serial ~= g.hvh2_serial or not g.hvh_auto_on then break end
            if g.HVH2_Any_Gun() then break end
            if g.get_weapons and typeof(g.get_weapons) == "function" then
                pcall(g.get_weapons, Gun_Name)
            end
        end
        if Run_Serial == g.hvh2_serial then
            g.hvh2_pickup_busy = false
            g.hvh2_pickup_paused = false
            g.HVH2_Busy_Clear("pickup")
        end
        g.prison_life_threads.hvh2_pickup_thread = nil
    end)
end

g.HVH2_Track_Disconnect = function(Conn_List)
    for _, Conn_Obj in ipairs(Conn_List) do
        pcall(function() Conn_Obj:Disconnect() end)
    end
    table.clear(Conn_List)
end

g.HVH2_Reset_Tracking = function()
    g.HVH2_Track_Disconnect(g.hvh2_track_conns)
    g.HVH2_Track_Disconnect(g.hvh2_char_conns)
    g.hvh2_track_player = nil
    g.hvh2_track_char = nil
    g.hvh2_ff_since = nil
    g.hvh2_last_death = 0
    g.hvh2_last_spawn_attr = nil
    g.hvh2_cycling = false
    g.hvh2_cycle_notified = false
    g.hvh2_last_protected = 0
    g.hvh2_protected_pending_char = nil
    g.hvh2_cycle_seen_clear = false
    table.clear(g.hvh2_shield_lengths)
    table.clear(g.hvh2_protected_times)
end

g.HVH2_Record_Shield = function()
    if not g.hvh2_ff_since then return end
    local Length_Val = os.clock() - g.hvh2_ff_since
    g.hvh2_ff_since = nil
    if Length_Val > 0.2 and Length_Val < 60 then
        table.insert(g.hvh2_shield_lengths, Length_Val)
        if #g.hvh2_shield_lengths > 9 then
            table.remove(g.hvh2_shield_lengths, 1)
        end
    end
end

g.HVH2_Record_Protected = function()
    local Now_Time = os.clock()
    if Now_Time - g.hvh2_last_protected < 0.75 then return end
    g.hvh2_last_protected = Now_Time
    table.insert(g.hvh2_protected_times, Now_Time)
    while #g.hvh2_protected_times > 0 and Now_Time - g.hvh2_protected_times[1] > 30 do
        table.remove(g.hvh2_protected_times, 1)
    end
end

g.HVH2_Bind_Char = function(Target_Char)
    g.HVH2_Track_Disconnect(g.hvh2_char_conns)
    g.hvh2_track_char = Target_Char
    if not Target_Char or not Target_Char:IsA("Model") then return end
    if Target_Char:FindFirstChildOfClass("ForceField") then
        g.hvh2_ff_since = os.clock()
    else
        g.hvh2_ff_since = nil
    end
    g.hvh2_last_spawn_attr = Target_Char:GetAttribute("SpawnTime")
    g.hvh2_char_conns[#g.hvh2_char_conns + 1] = Target_Char.ChildAdded:Connect(function(Child_Obj)
        if Child_Obj and Child_Obj:IsA("ForceField") then
            g.hvh2_ff_since = os.clock()
        end
    end)
    g.hvh2_char_conns[#g.hvh2_char_conns + 1] = Target_Char.ChildRemoved:Connect(function(Child_Obj)
        if Child_Obj and Child_Obj:IsA("ForceField") then
            g.HVH2_Record_Shield()
        end
    end)
    g.hvh2_char_conns[#g.hvh2_char_conns + 1] = Target_Char:GetAttributeChangedSignal("SpawnTime"):Connect(function()
        local New_Spawn = Target_Char:GetAttribute("SpawnTime")
        if New_Spawn ~= g.hvh2_last_spawn_attr and os.clock() - g.hvh2_last_death > 3 and Target_Char:FindFirstChildOfClass("ForceField") then
            g.HVH2_Record_Protected()
        end
        g.hvh2_last_spawn_attr = New_Spawn
    end)
    local Target_Hum = Target_Char:FindFirstChildWhichIsA("Humanoid")
    if Target_Hum and Target_Hum:IsA("Humanoid") then
        g.hvh2_char_conns[#g.hvh2_char_conns + 1] = Target_Hum.Died:Connect(function()
            g.hvh2_last_death = os.clock()
            g.HVH2_Record_Shield()
        end)
    else
        g.hvh2_hum_wait_char = Target_Char
        g.hvh2_char_conns[#g.hvh2_char_conns + 1] = Target_Char.ChildAdded:Connect(function(Child_Obj)
            if Child_Obj and Child_Obj:IsA("Humanoid") and g.hvh2_hum_wait_char == Target_Char then
                g.hvh2_hum_wait_char = nil
                g.hvh2_char_conns[#g.hvh2_char_conns + 1] = Child_Obj.Died:Connect(function()
                    g.hvh2_last_death = os.clock()
                    g.HVH2_Record_Shield()
                end)
            end
        end)
    end
end

g.HVH2_Update_Tracking = function(Target_Player)
    if g.hvh2_track_player ~= Target_Player then
        g.HVH2_Reset_Tracking()
        if not Target_Player then return end
        g.hvh2_track_player = Target_Player
        g.hvh2_track_conns[#g.hvh2_track_conns + 1] = Target_Player.CharacterAdded:Connect(function(New_Char)
            local Now_Time = os.clock()
            local Old_Char = g.hvh2_track_char
            local Old_Hum = Old_Char and Old_Char:FindFirstChildWhichIsA("Humanoid")
            local Died_Recently = Now_Time - g.hvh2_last_death < 15 or (Old_Hum and Old_Hum.Health <= 0) or false
            g.HVH2_Record_Shield()
            g.HVH2_Bind_Char(New_Char)
            if not Died_Recently then
                g.hvh2_protected_pending_char = New_Char
                g.hvh2_protected_pending_time = Now_Time
                if New_Char and New_Char:FindFirstChildOfClass("ForceField") then
                    g.hvh2_protected_pending_char = nil
                    g.HVH2_Record_Protected()
                end
            end
        end)
        local Current_Char = Target_Player.Character
        if Current_Char and Current_Char:IsA("Model") then
            g.HVH2_Bind_Char(Current_Char)
        end
    elseif Target_Player.Character and Target_Player.Character ~= g.hvh2_track_char and not g.hvh2_track_char then
        g.HVH2_Bind_Char(Target_Player.Character)
    end
    if g.hvh2_protected_pending_char then
        local Pending_Char = g.hvh2_protected_pending_char
        if Pending_Char:FindFirstChildOfClass("ForceField") then
            g.hvh2_protected_pending_char = nil
            g.HVH2_Record_Protected()
        elseif os.clock() - g.hvh2_protected_pending_time > 3 then
            g.hvh2_protected_pending_char = nil
        end
    end
    local Track_Char = g.hvh2_track_char
    if Track_Char and Track_Char:IsDescendantOf(game or Workspace) and not Track_Char:FindFirstChildOfClass("ForceField") then
        local Track_Hum = Track_Char:FindFirstChildWhichIsA("Humanoid")
        if Track_Hum and Track_Hum.Health > 0 then
            g.hvh2_cycle_seen_clear = true
        end
    end
    local Now_Time = os.clock()
    while #g.hvh2_protected_times > 0 and Now_Time - g.hvh2_protected_times[1] > 30 do
        table.remove(g.hvh2_protected_times, 1)
    end
    if not g.hvh2_cycling then
        if g.HVH2_Cycling_Check(g.hvh2_protected_times, Now_Time) then
            g.hvh2_cycling = true
            if not g.hvh2_cycle_notified and g.notify and typeof(g.notify) == "function" then
                g.hvh2_cycle_notified = true
                g.notify("Auto HVH", Target_Player.Name.." keeps respawning with a forcefield. Holding position and firing in the gaps.", 5)
            end
        end
    elseif #g.hvh2_protected_times == 0 or (g.hvh2_cycle_seen_clear and Now_Time - g.hvh2_last_protected > 30) then
        g.hvh2_cycling = false
        g.hvh2_cycle_notified = false
        g.hvh2_cycle_seen_clear = false
    end
end

g.HVH2_Predict_Prefire = function(char, human)
    local Median_Len = g.HVH2_Median(g.hvh2_shield_lengths)
    if not Median_Len or not g.hvh2_ff_since then return end
    local Left_Time = Median_Len - (os.clock() - g.hvh2_ff_since)
    if Left_Time > 0.35 then return end
    if g.hvh_reload_all_busy then return end
    local Gun_Tool = g.HVH_Find_Best_Gun()
    if not Gun_Tool then return end
    if Gun_Tool.Parent ~= char then
        pcall(human.EquipTool, human, Gun_Tool)
    end
end

g.HVH2_Auto_Step = function()
    if not g.hvh_auto_on then return end
    local Target_Player = g.HVH2_Get_Target()
    g.HVH2_Update_Tracking(Target_Player)
    if not Target_Player then return end

    local char = speaker.Character
    if not char or not char:IsDescendantOf(game or Workspace) then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root or not root:IsA("BasePart") then return end
    local human = char:FindFirstChildWhichIsA("Humanoid")
    if not human or not human.Parent or human.Health <= 0 then return end
    local head = char:FindFirstChild("Head")

    local Can_Move = not g.hvh2_pickup_paused and not g.hvh2_team_busy
    local Target_Char = Target_Player.Character
    local Target_Root = Target_Char and Target_Char:FindFirstChild("HumanoidRootPart")
    local Target_Hum = Target_Char and Target_Char:FindFirstChildWhichIsA("Humanoid")
    local Target_Head = Target_Char and Target_Char:FindFirstChild("Head")
    local Target_Alive = Target_Char and Target_Char:IsDescendantOf(game or Workspace)
        and Target_Root and Target_Root:IsA("BasePart")
        and Target_Head and Target_Head:IsA("BasePart")
        and Target_Hum and Target_Hum.Health > 0

    if not Target_Alive then
        if g.hvh_target_was_alive then
            g.hvh_target_was_alive = false
            g.HVH_Reload_All_Weapons()
        end
        if g.hvh_jitter_on and Can_Move and not g.hvh2_cycling then
            g.HVH_Roam_Forcefield(root)
        end
        return
    end

    if Target_Char:FindFirstChildOfClass("ForceField") then
        if g.hvh_jitter_on and Can_Move and not g.hvh2_cycling then
            g.HVH_Roam_Forcefield(root)
        end
        if g.hvh2_cycling and Can_Move then
            g.HVH2_Predict_Prefire(char, human)
        end
        return
    end

    g.hvh_target_was_alive = true
    if g.hvh_reload_all_busy then return end

    local Gun_Tool = g.HVH_Find_Best_Gun()
    if not Gun_Tool then
        if not g.HVH2_Any_Gun() then
            g.HVH2_Start_Pickup()
        end
        return
    end
    if Gun_Tool.Parent ~= char then
        pcall(human.EquipTool, human, Gun_Tool)
        if Gun_Tool.Parent ~= char then return end
    end
    if g.HVH_Reload_Tool(Gun_Tool) then return end

    if g.hvh_jitter_on and Can_Move and not g.hvh2_cycling then
        g.HVH2_Jitter(root, Target_Root, Target_Head)
    end

    local Seat_Part = human.SeatPart
    if Seat_Part and Seat_Part:IsDescendantOf(Workspace) then
        local Car_Folder = Workspace:FindFirstChild("CarContainer")
        if Car_Folder and Seat_Part:IsDescendantOf(Car_Folder) then return end
    end

    local Head_Pos = (head and head:IsA("BasePart")) and head.Position or root.Position
    local Gun_Range = tonumber(Gun_Tool:GetAttribute("Range")) or 1000
    local Shot_Origin, Shot_Hit = g.HVH2_Find_Path(Head_Pos, Target_Head, Target_Root, Gun_Range)
    if not Shot_Origin then
        local Now_Time = os.clock()
        if g.hvh2_no_path_since == 0 then g.hvh2_no_path_since = Now_Time end
        if Can_Move and (not g.hvh_jitter_on or g.hvh2_cycling or Now_Time - g.hvh2_no_path_since > 0.4) then
            g.HVH2_Jitter(root, Target_Root, Target_Head)
        end
        return
    end
    g.hvh2_no_path_since = 0

    local Now_Time = os.clock()
    local Fire_Delay = math.max(0.03, tonumber(Gun_Tool:GetAttribute("FireRate")) or 0.1)
    if Now_Time - g.hvh_last_shot < Fire_Delay then return end
    local Ammo_Val = tonumber(Gun_Tool:GetAttribute("Local_CurrentAmmo")) or tonumber(Gun_Tool:GetAttribute("CurrentAmmo"))
    if Ammo_Val ~= nil and Ammo_Val <= 0 then return end
    if (tonumber(Gun_Tool:GetAttribute("Local_ReloadSession")) or 0) > 0 then return end
    g.hvh_last_shot = Now_Time
    g.HVH2_Shoot(Gun_Tool, Shot_Origin, Shot_Hit, Target_Head)
end

g.HVH_Auto_Toggle = function(state)
    g.hvh_serial = g.hvh_serial + 1
    g.hvh2_serial = g.hvh2_serial + 1
    g.hvh_auto_on = state
    if g.prison_life_connections.hvh_heartbeat then
        g.prison_life_connections.hvh_heartbeat:Disconnect()
        g.prison_life_connections.hvh_heartbeat = nil
    end
    if g.prison_life_threads.hvh_reload_thread then
        pcall(task.cancel, g.prison_life_threads.hvh_reload_thread)
        g.prison_life_threads.hvh_reload_thread = nil
    end
    if g.prison_life_threads.hvh2_arrest_call then
        pcall(task.cancel, g.prison_life_threads.hvh2_arrest_call)
        g.prison_life_threads.hvh2_arrest_call = nil
    end
    g.hvh_reload_all_busy = false
    g.hvh_target_was_alive = false
    g.hvh2_arrest_busy = false
    g.hvh2_pickup_busy = false
    g.hvh2_pickup_paused = false
    g.hvh2_no_path_since = 0
    g.HVH2_Reset_Tracking()
    if not g.silent_aim_on then
        table.clear(g.Origin_Scanner.Cache)
    end
    if state then
        if (not g.hvh_target_name or g.hvh_target_name == "None") and g.notify and typeof(g.notify) == "function" then
            g.notify("Warning", "Pick a Target Player first, Auto HVH starts once one is selected.", 4)
        end
        local char = speaker.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        g.hvh_origin_cf = (root and root:IsA("BasePart")) and root.CFrame or nil
        g.hvh_moved = false
        g.prison_life_connections.hvh_heartbeat = RunService.Heartbeat:Connect(function()
            pcall(g.HVH2_Auto_Step)
        end)
    else
        if g.hvh_moved and g.hvh_origin_cf then
            local char = speaker.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root and root:IsA("BasePart") then
                pcall(function()
                    root.AssemblyLinearVelocity = Vector3.zero
                    root.AssemblyAngularVelocity = Vector3.zero
                    root.CFrame = g.hvh_origin_cf
                end)
            end
        end
        g.hvh_origin_cf = nil
        g.hvh_moved = false
    end
end

g.HVH2_Arrest_Step = function()
    if not g.hvh_auto_on or not g.hvh_arrest_on then return end
    local Now_Time = os.clock()
    if g.hvh2_arrest_busy then
        if Now_Time - g.hvh2_arrest_busy_since < 6 then return end
        g.hvh2_arrest_busy = false
        if g.prison_life_threads.hvh2_arrest_call then
            pcall(task.cancel, g.prison_life_threads.hvh2_arrest_call)
            g.prison_life_threads.hvh2_arrest_call = nil
        end
    end
    if Now_Time < g.hvh2_arrest_cooldown_until then return end
    if g.HVH2_Team_Name(speaker) ~= "Guards" then return end
    local Target_Player = g.HVH2_Get_Target()
    if not Target_Player or g.HVH2_Team_Name(Target_Player) ~= "Criminals" then return end
    local Target_Char = Target_Player.Character
    if not Target_Char or not Target_Char:IsDescendantOf(game or Workspace) then return end
    if Target_Char:FindFirstChildOfClass("ForceField") then return end
    local Target_Hum = Target_Char:FindFirstChildWhichIsA("Humanoid")
    if not Target_Hum or Target_Hum.Health <= 0 then return end
    local Target_Root = Target_Char:FindFirstChild("HumanoidRootPart")
    if not Target_Root or not Target_Root:IsA("BasePart") then return end
    local char = speaker.Character
    if not char or not char:IsDescendantOf(game or Workspace) then return end
    local human = char:FindFirstChildWhichIsA("Humanoid")
    if not human or human.Health <= 0 then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    if not root or not root:IsA("BasePart") then return end
    local backpack = speaker:FindFirstChildOfClass("Backpack")
    local Has_Cuffs = char:FindFirstChild("Handcuffs") ~= nil or (backpack ~= nil and backpack:FindFirstChild("Handcuffs") ~= nil)
    if not Has_Cuffs then return end
    if (Target_Root.Position - root.Position).Magnitude > 7.5 then return end
    local Remotes_Folder = ReplicatedStorage:FindFirstChild("Remotes")
    local Arrest_Remote = Remotes_Folder and Remotes_Folder:FindFirstChild("ArrestPlayer")
    if not Arrest_Remote or not Arrest_Remote:IsA("RemoteFunction") then return end
    g.hvh2_arrest_busy = true
    g.hvh2_arrest_busy_since = Now_Time
    local Run_Serial = g.hvh2_serial
    g.prison_life_threads.hvh2_arrest_call = task.spawn(function()
        local Call_Ok, Call_Result = pcall(Arrest_Remote.InvokeServer, Arrest_Remote, Target_Player, 1)
        if Run_Serial == g.hvh2_serial then
            if Call_Ok and Call_Result then
                g.hvh2_arrest_cooldown_until = os.clock() + 7.1
                g.hvh2_arrest_fails = 0
            else
                g.hvh2_arrest_fails = (g.hvh2_arrest_fails or 0) + 1
                if g.hvh2_arrest_fails >= 12 then
                    g.hvh2_arrest_cooldown_until = os.clock() + 1
                    g.hvh2_arrest_fails = 0
                end
            end
            g.hvh2_arrest_busy = false
        end
    end)
end

g.HVH2_Arrest_Toggle = function(state)
    g.hvh_arrest_on = state
    if g.prison_life_threads.hvh2_arrest_thread then
        pcall(task.cancel, g.prison_life_threads.hvh2_arrest_thread)
        g.prison_life_threads.hvh2_arrest_thread = nil
    end
    if g.prison_life_threads.hvh2_arrest_call then
        pcall(task.cancel, g.prison_life_threads.hvh2_arrest_call)
        g.prison_life_threads.hvh2_arrest_call = nil
    end
    g.hvh2_arrest_busy = false
    if not state then return end
    g.prison_life_threads.hvh2_arrest_thread = task.spawn(function()
        while g.hvh_arrest_on do
            pcall(g.HVH2_Arrest_Step)
            task.wait(g.hvh2_arrest_wait)
        end
    end)
end

g.HVH2_Request_Team = function(Team_Name)
    local Team_Obj = Teams:FindFirstChild(Team_Name)
    if not Team_Obj or not Team_Obj:IsA("Team") then return false end
    local Remotes_Folder = ReplicatedStorage:FindFirstChild("Remotes")
    local Team_Remote = Remotes_Folder and Remotes_Folder:FindFirstChild("RequestTeamChange")
    if not Team_Remote or not Team_Remote:IsA("RemoteFunction") then return false end
    local Call_Ok, Call_Result = pcall(Team_Remote.InvokeServer, Team_Remote, Team_Obj, 1)
    return Call_Ok and Call_Result and true or false
end

g.HVH2_Wait_Team = function(Team_Name, Time_Out)
    local Wait_Start = os.clock()
    while os.clock() - Wait_Start < Time_Out do
        if g.HVH2_Team_Name(speaker) == Team_Name then return true end
        task.wait(0.1)
    end
    return g.HVH2_Team_Name(speaker) == Team_Name
end

g.HVH2_Fix_Intro = function()
    if g.HVH2_Team_Name(speaker) == "Neutral" then return end
    local Intro_Stuck = speaker:GetAttribute("BackpackEnabled") == false
    local P_Gui = speaker:FindFirstChildOfClass("PlayerGui")
    local Home_Gui = P_Gui and P_Gui:FindFirstChild("Home")
    local Intro_Frame = Home_Gui and Home_Gui:FindFirstChild("IntroFrame")
    if Intro_Frame and Intro_Frame:IsA("GuiObject") and Intro_Frame.Visible then
        Intro_Stuck = true
    end
    local Cam_Obj = Workspace.CurrentCamera
    if Cam_Obj and Cam_Obj.CameraType == Enum.CameraType.Scriptable then
        Intro_Stuck = true
    end
    if not Intro_Stuck then return end
    pcall(function() speaker:SetAttribute("BackpackEnabled", true) end)
    if Intro_Frame and Intro_Frame:IsA("GuiObject") then
        pcall(function() Intro_Frame.Visible = false end)
    end
    if Cam_Obj then
        pcall(function()
            Cam_Obj.CameraType = Enum.CameraType.Custom
            Cam_Obj.FieldOfView = 70
            local char = speaker.Character
            local human = char and char:FindFirstChildWhichIsA("Humanoid")
            if human and human:IsA("Humanoid") then
                Cam_Obj.CameraSubject = human
            end
        end)
    end
end

g.HVH2_Recovery_Choice = function(My_Name)
    local Wanted_Name = nil
    local Target_Player = g.HVH2_Get_Target()
    if Target_Player then
        Wanted_Name = g.HVH2_Choose_Team(g.HVH2_Team_Name(Target_Player), My_Name)
    end
    if not Wanted_Name and g.hvh2_switch_target and os.clock() - g.hvh2_switch_target_time < 20 then
        Wanted_Name = g.hvh2_switch_target
    end
    if Wanted_Name and g.HVH2_Team_Has_Room(Wanted_Name, My_Name) then return Wanted_Name end
    if g.HVH2_Team_Has_Room("Inmates", My_Name) then return "Inmates" end
    if g.HVH2_Team_Has_Room("Guards", My_Name) then return "Guards" end
    return Wanted_Name or "Inmates"
end

g.HVH2_Neutral_Step = function()
    local My_Name = g.HVH2_Team_Name(speaker)
    local Now_Time = os.clock()
    if My_Name ~= "Neutral" then
        if g.hvh2_neutral_seen then
            g.hvh2_neutral_seen = false
            g.hvh2_neutral_tries = 0
            g.HVH2_Fix_Intro()
        end
        g.hvh2_neutral_since = 0
        return false
    end
    g.hvh2_neutral_seen = true
    if g.hvh2_neutral_since == 0 then g.hvh2_neutral_since = Now_Time end
    if not g.hvh_auto_team_on and not g.hvh2_switch_target then return true end
    if g.hvh_ff_busy or g.HVH2_Busy_By_Other("team") then return true end
    if Now_Time - g.hvh2_neutral_since < 1 then return true end
    local Backoff_Wait = math.min(6, 0.5 * (2 ^ math.min(g.hvh2_neutral_tries, 4)))
    if Now_Time - g.hvh2_last_team_try < Backoff_Wait then return true end
    g.hvh2_last_team_try = Now_Time
    g.hvh2_neutral_tries = g.hvh2_neutral_tries + 1
    g.HVH2_Busy_Set("team", 15)
    local Choice_Name = g.HVH2_Recovery_Choice(My_Name)
    g.HVH2_Request_Team(Choice_Name)
    g.HVH2_Wait_Team(Choice_Name, 2)
    g.HVH2_Busy_Clear("team")
    if g.HVH2_Team_Name(speaker) ~= "Neutral" then
        g.hvh2_neutral_seen = false
        g.hvh2_neutral_tries = 0
        g.hvh2_neutral_since = 0
        task.wait(0.3)
        g.HVH2_Fix_Intro()
    end
    return true
end

g.HVH2_Switch_To = function(Wanted_Name, My_Name)
    g.hvh2_switch_target = Wanted_Name
    g.hvh2_switch_target_time = os.clock()
    g.hvh2_last_team_try = os.clock()
    g.HVH2_Request_Team(Wanted_Name)
    if g.HVH2_Wait_Team(Wanted_Name, 2.5) then return true end
    local After_Name = g.HVH2_Team_Name(speaker)
    if After_Name == "Neutral" then return false end
    if After_Name == My_Name and g.hvh_auto_team_on and g.HVH2_Team_Has_Room(Wanted_Name, My_Name) then
        g.HVH2_Request_Team("Neutral")
        if g.HVH2_Wait_Team("Neutral", 2) then
            g.hvh2_neutral_seen = true
            g.hvh2_neutral_since = os.clock() - 1
            g.HVH2_Request_Team(Wanted_Name)
            g.HVH2_Wait_Team(Wanted_Name, 2.5)
        end
    end
    return g.HVH2_Team_Name(speaker) == Wanted_Name
end

g.HVH2_Team_Step = function()
    if g.HVH2_Neutral_Step() then return end
    if not g.hvh_auto_team_on then return end
    local My_Name = g.HVH2_Team_Name(speaker)
    if g.hvh2_switch_target and (My_Name == g.hvh2_switch_target or os.clock() - g.hvh2_switch_target_time > 20) then
        g.hvh2_switch_target = nil
    end
    local Target_Player = g.HVH2_Get_Target()
    if not Target_Player then return end
    local Target_Name = g.HVH2_Team_Name(Target_Player)
    local Now_Time = os.clock()
    if Target_Name ~= g.hvh2_seen_target_team then
        g.hvh2_seen_target_team = Target_Name
        g.hvh2_seen_target_since = Now_Time
        return
    end
    if Now_Time - g.hvh2_seen_target_since < 1.5 then return end
    local Wanted_Name = g.HVH2_Choose_Team(Target_Name, My_Name)
    if not Wanted_Name or Wanted_Name == My_Name then return end
    if Now_Time - g.hvh2_last_team_try < 6.5 then return end
    if g.hvh_ff_busy or g.hvh2_pickup_busy or g.HVH2_Busy_By_Other("team") then return end
    if not g.HVH2_Team_Has_Room(Wanted_Name, My_Name) then
        if g.hvh2_full_warned ~= Wanted_Name and g.notify and typeof(g.notify) == "function" then
            g.hvh2_full_warned = Wanted_Name
            g.notify("Auto Team Switch", Wanted_Name.." is full or unbalanced right now, waiting for room.", 4)
        end
        return
    end
    g.hvh2_full_warned = nil
    g.HVH2_Busy_Set("team", 15)
    g.HVH2_Switch_To(Wanted_Name, My_Name)
    g.HVH2_Busy_Clear("team")
end

g.HVH2_Team_Thread_Needed = function()
    if g.hvh_auto_team_on then return true end
    if g.hvh2_team_busy then return true end
    if g.HVH2_Team_Name(speaker) == "Neutral" and (g.hvh2_switch_target or g.hvh2_neutral_seen) then return true end
    if g.hvh2_neutral_seen and g.hvh2_switch_target then return true end
    return false
end

g.HVH2_Start_Team_Thread = function()
    if g.prison_life_threads.hvh2_team_thread then return end
    g.prison_life_threads.hvh2_team_thread = task.spawn(function()
        while g.HVH2_Team_Thread_Needed() do
            if not g.hvh2_team_busy then
                g.hvh2_team_busy = true
                g.hvh2_team_busy_since = os.clock()
                pcall(g.HVH2_Team_Step)
                g.hvh2_team_busy = false
            end
            task.wait(0.25)
        end
        g.prison_life_threads.hvh2_team_thread = nil
        if g.HVH2_Team_Name(speaker) ~= "Neutral" then
            g.hvh2_switch_target = nil
        end
    end)
end

g.HVH2_Auto_Team_Toggle = function(state)
    g.hvh_auto_team_on = state
    g.hvh2_seen_target_team = nil
    g.hvh2_full_warned = nil
    if state then
        g.HVH2_Start_Team_Thread()
    end
end

g.HVH_Auto_Forcefield_Toggle = function(state)
    g.hvh_auto_forcefield_on = state
    if g.prison_life_connections.hvh_auto_ff then
        g.prison_life_connections.hvh_auto_ff:Disconnect()
        g.prison_life_connections.hvh_auto_ff = nil
    end
    if g.prison_life_threads.hvh_auto_ff_thread then
        pcall(task.cancel, g.prison_life_threads.hvh_auto_ff_thread)
        g.prison_life_threads.hvh_auto_ff_thread = nil
    end
    g.hvh_ff_busy = false
    g.HVH2_Busy_Clear("forcefield")
    if not state then return end
    g.prison_life_connections.hvh_auto_ff = RunService.Heartbeat:Connect(function()
        if not g.hvh_auto_forcefield_on then return end
        if g.hvh_ff_busy then
            if os.clock() - g.hvh2_ff_busy_since < 8 then return end
            g.hvh_ff_busy = false
        end
        if g.hvh2_cycling and g.hvh_auto_on then return end
        if g.hvh2_team_busy or g.hvh2_pickup_busy or g.HVH2_Busy_By_Other("forcefield") then return end
        if g.HVH2_Team_Name(speaker) == "Neutral" then return end
        local char = speaker.Character
        if not char or not char:IsDescendantOf(game or Workspace) then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root or not root:IsA("BasePart") then return end
        local human = char:FindFirstChildWhichIsA("Humanoid")
        if not human or not human.Parent or human.Health <= 0 then return end
        if char:FindFirstChildOfClass("ForceField") then return end
        local Now_Time = os.clock()
        if Now_Time - g.hvh_last_ff_req < 1.2 then return end
        g.hvh_last_ff_req = Now_Time
        g.hvh_ff_busy = true
        g.hvh2_ff_busy_since = Now_Time
        g.HVH2_Busy_Set("forcefield", 8)
        local Saved_CF = root.CFrame
        g.prison_life_threads.hvh_auto_ff_thread = task.spawn(function()
            local Remotes_Folder = ReplicatedStorage:FindFirstChild("Remotes")
            local Team_Remote = Remotes_Folder and Remotes_Folder:FindFirstChild("RequestTeamChange")
            if Team_Remote and Team_Remote:IsA("RemoteFunction") then
                local Desired_Team = speaker.Team
                if not Desired_Team or Desired_Team.Name == "Criminals" or Desired_Team.Name == "Neutral" then
                    Desired_Team = Teams:FindFirstChild("Inmates") or Desired_Team
                end
                if g.hvh_auto_team_on and g.hvh2_switch_target and os.clock() - g.hvh2_switch_target_time < 20 then
                    local Wanted_Team = Teams:FindFirstChild(g.hvh2_switch_target)
                    if Wanted_Team and Wanted_Team:IsA("Team") then
                        Desired_Team = Wanted_Team
                    end
                end
                if Desired_Team then
                    pcall(Team_Remote.InvokeServer, Team_Remote, Desired_Team, 1)
                    local Wait_Start = os.clock()
                    while g.hvh_auto_forcefield_on and os.clock() - Wait_Start < 5 do
                        local New_Char = speaker.Character
                        if New_Char and New_Char ~= char and New_Char:IsDescendantOf(game or Workspace) then
                            local New_Root = New_Char:FindFirstChild("HumanoidRootPart")
                            if New_Root and New_Root:IsA("BasePart") then
                                pcall(function()
                                    New_Char:PivotTo(Saved_CF)
                                    New_Root.AssemblyLinearVelocity = Vector3.zero
                                    New_Root.AssemblyAngularVelocity = Vector3.zero
                                end)
                                break
                            end
                        end
                        task.wait(0.05)
                    end
                end
            end
            g.hvh_ff_busy = false
            g.HVH2_Busy_Clear("forcefield")
        end)
    end)
end

g.auto_swap_on = false
g.auto_reload_old_play_sound = nil
g.auto_reload_play_sound_ref = nil
g.auto_reload_priority = {
    M4A1 = 1,
    ["AK-47"] = 1,
    MP5 = 1,
    FAL = 1,
    ["Remington 870"] = 2,
    M9 = 3,
    Revolver = 4,
}

g.Find_Gun_Functions = function()
    local Shoot_Func = nil
    local Reload_Func = nil
    local Play_Sound_Func = nil
    local P_Gui = speaker:FindFirstChildOfClass("PlayerGui")
    local Home_Gui = P_Gui and P_Gui:FindFirstChild("Home")
    local Hud_Obj = Home_Gui and Home_Gui:FindFirstChild("hud")
    local Action_Area = Hud_Obj and Hud_Obj:FindFirstChild("ActionArea")
    if Action_Area and g_c and typeof(g_c) == "function" and debug and typeof(debug.getupvalue) == "function" then
        local Conns_Ok, Conn_List = pcall(g_c, Action_Area.InputBegan)
        if Conns_Ok and typeof(Conn_List) == "table" then
            for _, Conn_Obj in ipairs(Conn_List) do
                if Conn_Obj and Conn_Obj.Function and typeof(Conn_Obj.Function) == "function" then
                    local S_Ok, S_Fn = pcall(debug.getupvalue, Conn_Obj.Function, 2)
                    if S_Ok and typeof(S_Fn) == "function" then
                        Shoot_Func = S_Fn
                        local R_Ok, R_Fn = pcall(debug.getupvalue, Shoot_Func, 2)
                        if R_Ok and typeof(R_Fn) == "function" then
                            Reload_Func = R_Fn
                            local P_Ok, P_Fn = pcall(debug.getupvalue, Reload_Func, 3)
                            if P_Ok and typeof(P_Fn) == "function" then
                                Play_Sound_Func = P_Fn
                            end
                        end
                        break
                    end
                end
            end
        end
    end
    if not Shoot_Func and filtergc and typeof(filtergc) == "function" and debug and typeof(debug.getupvalue) == "function" then
        local Shoot_List = filtergc("function", {Name = "shoot"}, false)
        if Shoot_List and typeof(Shoot_List) == "table" and typeof(Shoot_List[1]) == "function" then
            Shoot_Func = Shoot_List[1]
            local R_Ok, R_Fn = pcall(debug.getupvalue, Shoot_Func, 2)
            if R_Ok and typeof(R_Fn) == "function" then
                Reload_Func = R_Fn
                local P_Ok, P_Fn = pcall(debug.getupvalue, Reload_Func, 3)
                if P_Ok and typeof(P_Fn) == "function" then
                    Play_Sound_Func = P_Fn
                end
            end
        end
    end
    return Shoot_Func, Reload_Func, Play_Sound_Func
end

g.Auto_Reload_Get_Weapon = function()
    local items_list = {}
    local backpack = speaker:FindFirstChildWhichIsA("Backpack")
    if backpack then
        for _, Tool_Obj in ipairs(backpack:GetChildren()) do
            if Tool_Obj and Tool_Obj:IsA("Tool") and Tool_Obj:GetAttribute("FireRate")
                and (Tool_Obj:GetAttribute("Local_ReloadSession") or 0) <= 0
                and Tool_Obj.Name ~= "Taser" and Tool_Obj.Name ~= "M700" then
                items_list[#items_list + 1] = Tool_Obj
            end
        end
        table.sort(items_list, function(Item_A, Item_B)
            return (g.auto_reload_priority[Item_A.Name] or 100) < (g.auto_reload_priority[Item_B.Name] or 100)
        end)
        return items_list[1]
    end
    return nil
end

g.Auto_Reload_Bind_Label = function(Shoot_Func, Reload_Func)
    if g.prison_life_connections.auto_reload_text then
        g.prison_life_connections.auto_reload_text:Disconnect()
        g.prison_life_connections.auto_reload_text = nil
    end
    local P_Gui = speaker:FindFirstChildOfClass("PlayerGui")
    local Home_Gui = P_Gui and P_Gui:FindFirstChild("Home")
    local Hud_Obj = Home_Gui and Home_Gui:FindFirstChild("hud")
    local Bottom_Frame = Hud_Obj and Hud_Obj:FindFirstChild("BottomRightFrame")
    local Gun_Frame = Bottom_Frame and Bottom_Frame:FindFirstChild("GunFrame")
    local Bullets_Label = Gun_Frame and Gun_Frame:FindFirstChild("BulletsLabel")
    if not Bullets_Label or not Bullets_Label:IsA("TextLabel") then return end

    g.prison_life_connections.auto_reload_text = Bullets_Label:GetPropertyChangedSignal("Text"):Connect(function()
        if not g.auto_reload_on then return end
        if Bullets_Label.Text == "..." then return end
        local char = speaker.Character or g.get_char(speaker)
        if not char or not char:IsDescendantOf(game or Workspace) then return end
        local human = char and char:FindFirstChildWhichIsA("Humanoid") or g.get_human(speaker)
        if not human or not human.Parent or not human:IsDescendantOf(game or Workspace) then return end
        local Tool_Obj = nil
        if Shoot_Func and debug and typeof(debug.getupvalue) == "function" then
            local Tool_Ok, Up_Tool = pcall(debug.getupvalue, Shoot_Func, 1)
            if Tool_Ok and Up_Tool and typeof(Up_Tool) == "Instance" and Up_Tool:IsA("Tool") then
                Tool_Obj = Up_Tool
            end
        end
        if not Tool_Obj then
            Tool_Obj = char:FindFirstChildWhichIsA("Tool")
        end
        if Tool_Obj and (Tool_Obj:GetAttribute("Local_CurrentAmmo") or 1) <= 0 then
            if Reload_Func and typeof(Reload_Func) == "function" then
                task.spawn(Reload_Func)
            else
                local Gun_Remotes = ReplicatedStorage:FindFirstChild("GunRemotes")
                local Reload_Remote = Gun_Remotes and Gun_Remotes:FindFirstChild("FuncReload")
                if Reload_Remote and Reload_Remote:IsA("RemoteFunction") then
                    task.spawn(function() pcall(Reload_Remote.InvokeServer, Reload_Remote) end)
                end
            end
            if g.auto_swap_on then
                local Next_Weapon = g.Auto_Reload_Get_Weapon()
                if Next_Weapon then
                    pcall(human.EquipTool, human, Next_Weapon)
                end
            end
        end
    end)
end

g.auto_reload_shoot_func = nil
g.Auto_Reload_Toggle = function(state)
    g.auto_reload_on = state
    if g.prison_life_connections.auto_reload_text then
        g.prison_life_connections.auto_reload_text:Disconnect()
        g.prison_life_connections.auto_reload_text = nil
    end
    if g.prison_life_connections.auto_reload_respawn then
        g.prison_life_connections.auto_reload_respawn:Disconnect()
        g.prison_life_connections.auto_reload_respawn = nil
    end
    if g.prison_life_threads.auto_reload_respawn_delay then
        pcall(task.cancel, g.prison_life_threads.auto_reload_respawn_delay)
        g.prison_life_threads.auto_reload_respawn_delay = nil
    end
    if state then
        local Shoot_Func, Reload_Func, Play_Sound_Func = g.Find_Gun_Functions()
        g.auto_reload_shoot_func = Shoot_Func
        g.Auto_Reload_Bind_Label(Shoot_Func, Reload_Func)
        g.prison_life_connections.auto_reload_respawn = speaker.CharacterAdded:Connect(function()
            if not g.auto_reload_on then return end
            if g.prison_life_threads.auto_reload_respawn_delay then
                pcall(task.cancel, g.prison_life_threads.auto_reload_respawn_delay)
                g.prison_life_threads.auto_reload_respawn_delay = nil
            end
            g.prison_life_threads.auto_reload_respawn_delay = task.delay(0.5, function()
                g.prison_life_threads.auto_reload_respawn_delay = nil
                if not g.auto_reload_on then return end
                local Fresh_Shoot, Fresh_Reload = g.Find_Gun_Functions()
                if Fresh_Shoot then g.auto_reload_shoot_func = Fresh_Shoot end
                g.Auto_Reload_Bind_Label(g.auto_reload_shoot_func, Fresh_Reload or Reload_Func)
            end)
        end)
        if Play_Sound_Func and not g.auto_reload_old_play_sound and hookfunction and typeof(hookfunction) == "function" then
            g.auto_reload_play_sound_ref = Play_Sound_Func
            g.auto_reload_old_play_sound = hookfunction(Play_Sound_Func, function(Sound_Name)
                local Tool_Obj = nil
                local Active_Shoot = g.auto_reload_shoot_func
                if Active_Shoot and debug and typeof(debug.getupvalue) == "function" then
                    local Tool_Ok, Up_Tool = pcall(debug.getupvalue, Active_Shoot, 1)
                    if Tool_Ok and Up_Tool and typeof(Up_Tool) == "Instance" then
                        Tool_Obj = Up_Tool
                    end
                end
                local Handle_Obj = Tool_Obj and Tool_Obj:FindFirstChild("Handle")
                local Sound_Obj = Handle_Obj and Handle_Obj:FindFirstChild(Sound_Name)
                if Sound_Obj and Sound_Obj:IsA("Sound") then
                    local Sound_Clone = Sound_Obj:Clone()
                    Sound_Clone.Parent = Sound_Obj.Parent
                    Sound_Clone:Play()
                    task.delay(5, function()
                        if Sound_Clone and Sound_Clone.Parent then
                            Sound_Clone:Destroy()
                        end
                    end)
                end
            end)
        end
    else
        if g.auto_reload_old_play_sound and g.auto_reload_play_sound_ref then
            if restorefunction and typeof(restorefunction) == "function" then
                pcall(restorefunction, g.auto_reload_play_sound_ref)
            elseif hookfunction and typeof(hookfunction) == "function" then
                pcall(hookfunction, g.auto_reload_play_sound_ref, g.auto_reload_old_play_sound)
            end
            g.auto_reload_old_play_sound = nil
            g.auto_reload_play_sound_ref = nil
        end
    end
end

g.vehicle_speed_on = false
g.vehicle_max_speed = 140
g.vehicle_torque = 4
g.vehicle_speed_current_seat = nil
g.vehicle_speed_originals = {}

g.Vehicle_Speed_Restore = function()
    for Seat_Obj, Orig_Data in pairs(g.vehicle_speed_originals) do
        if Seat_Obj and Seat_Obj:IsA("VehicleSeat") and Seat_Obj.Parent then
            Seat_Obj.MaxSpeed = Orig_Data.MaxSpeed
            Seat_Obj.Torque = Orig_Data.Torque
        end
    end
    table.clear(g.vehicle_speed_originals)
    g.vehicle_speed_current_seat = nil
end

g.Vehicle_Speed_Apply = function()
    local char = speaker.Character or g.get_char(speaker)
    if not char or not char:IsDescendantOf(game or Workspace) then
        if g.vehicle_speed_current_seat then g.Vehicle_Speed_Restore() end
        return
    end
    local human = char and char:FindFirstChildWhichIsA("Humanoid") or g.get_human(speaker)
    if not human or not human.Parent or not human:IsDescendantOf(game or Workspace) then
        if g.vehicle_speed_current_seat then g.Vehicle_Speed_Restore() end
        return
    end
    local Seat_Part = human.SeatPart
    local Car_Container = Workspace:FindFirstChild("CarContainer")
    if not Seat_Part or not Seat_Part:IsA("VehicleSeat") or not Car_Container or not Seat_Part:IsDescendantOf(Car_Container) then
        if g.vehicle_speed_current_seat then g.Vehicle_Speed_Restore() end
        return
    end
    if Seat_Part ~= g.vehicle_speed_current_seat then
        g.Vehicle_Speed_Restore()
        g.vehicle_speed_current_seat = Seat_Part
        local Car_Model = Seat_Part.Parent and Seat_Part.Parent.Parent or Seat_Part.Parent
        if Car_Model then
            for _, Desc_Obj in ipairs(Car_Model:GetDescendants()) do
                if Desc_Obj and Desc_Obj:IsA("VehicleSeat") then
                    g.vehicle_speed_originals[Desc_Obj] = {
                        MaxSpeed = Desc_Obj.MaxSpeed,
                        Torque = Desc_Obj.Torque,
                    }
                end
            end
        end
        if not g.vehicle_speed_originals[Seat_Part] then
            g.vehicle_speed_originals[Seat_Part] = {
                MaxSpeed = Seat_Part.MaxSpeed,
                Torque = Seat_Part.Torque,
            }
        end
    end
    for Seat_Obj in pairs(g.vehicle_speed_originals) do
        if Seat_Obj and Seat_Obj:IsA("VehicleSeat") and Seat_Obj.Parent then
            Seat_Obj.MaxSpeed = g.vehicle_max_speed
            Seat_Obj.Torque = g.vehicle_torque
        end
    end
end

g.Vehicle_Speed_Toggle = function(state)
    g.vehicle_speed_on = state
    if g.prison_life_connections.vehicle_speed_hb then
        g.prison_life_connections.vehicle_speed_hb:Disconnect()
        g.prison_life_connections.vehicle_speed_hb = nil
    end
    if state then
        g.Vehicle_Speed_Apply()
        g.prison_life_connections.vehicle_speed_hb = RunService.Heartbeat:Connect(function()
            if not g.vehicle_speed_on then return end
            g.Vehicle_Speed_Apply()
        end)
    else
        g.Vehicle_Speed_Restore()
    end
end

g.c4_esp_on = false
g.c4_esp_color = Color3.fromRGB(255, 60, 60)
g.c4_esp_highlights = {}
g.c4_esp_folder = nil

g.C4_ESP_Add = function(C4_Obj)
    if not g.c4_esp_on or not C4_Obj or not C4_Obj.Parent then return end
    if g.c4_esp_highlights[C4_Obj] then return end
    if not g.c4_esp_folder or not g.c4_esp_folder.Parent then
        local Folder_Obj = Instance.new("Folder")
        Folder_Obj.Name = "C4ESPFolder"
        Folder_Obj.Parent = CoreGui
        g.c4_esp_folder = Folder_Obj
    end
    local Cham_Obj = Instance.new("Highlight")
    Cham_Obj.Adornee = C4_Obj
    Cham_Obj.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    Cham_Obj.FillColor = g.c4_esp_color
    Cham_Obj.OutlineColor = Color3.fromRGB(255, 255, 255)
    Cham_Obj.FillTransparency = 0.5
    Cham_Obj.OutlineTransparency = 0.5
    Cham_Obj.Parent = g.c4_esp_folder
    g.c4_esp_highlights[C4_Obj] = Cham_Obj
end

g.C4_ESP_Remove = function(C4_Obj)
    local Cham_Obj = g.c4_esp_highlights[C4_Obj]
    if Cham_Obj then
        pcall(function() Cham_Obj:Destroy() end)
        g.c4_esp_highlights[C4_Obj] = nil
    end
end

g.C4_ESP_Toggle = function(state)
    g.c4_esp_on = state
    if g.prison_life_connections.c4_esp_added then
        g.prison_life_connections.c4_esp_added:Disconnect()
        g.prison_life_connections.c4_esp_added = nil
    end
    if g.prison_life_connections.c4_esp_removed then
        g.prison_life_connections.c4_esp_removed:Disconnect()
        g.prison_life_connections.c4_esp_removed = nil
    end
    if state then
        g.prison_life_connections.c4_esp_added = g.Collection_Service:GetInstanceAddedSignal("C4"):Connect(function(C4_Obj)
            g.C4_ESP_Add(C4_Obj)
        end)
        g.prison_life_connections.c4_esp_removed = g.Collection_Service:GetInstanceRemovedSignal("C4"):Connect(function(C4_Obj)
            g.C4_ESP_Remove(C4_Obj)
        end)
        for _, C4_Obj in ipairs(g.Collection_Service:GetTagged("C4")) do
            g.C4_ESP_Add(C4_Obj)
        end
    else
        for _, Cham_Obj in pairs(g.c4_esp_highlights) do
            pcall(function() Cham_Obj:Destroy() end)
        end
        table.clear(g.c4_esp_highlights)
        if g.c4_esp_folder and g.c4_esp_folder.Parent then
            pcall(function() g.c4_esp_folder:Destroy() end)
        end
        g.c4_esp_folder = nil
    end
end

g.auto_heal_on = false
g.auto_heal_items = {
    Breakfast = true,
    Lunch = true,
    Dinner = true,
}

g.Auto_Heal_Toggle = function(state)
    g.auto_heal_on = state
    if g.prison_life_threads.auto_heal_loop then
        pcall(task.cancel, g.prison_life_threads.auto_heal_loop)
        g.prison_life_threads.auto_heal_loop = nil
    end
    if not state then return end
    g.prison_life_threads.auto_heal_loop = task.spawn(function()
        while g.auto_heal_on do
            local char = speaker.Character or g.get_char(speaker)
            local human = char and char:FindFirstChildWhichIsA("Humanoid") or g.get_human(speaker)
            if char and char:IsDescendantOf(game or Workspace) and human and human.Parent and human.Health > 0 and human.Health <= 85 then
                local backpack = speaker:FindFirstChildWhichIsA("Backpack")
                if backpack then
                    local Heal_Tool = nil
                    for _, Tool_Obj in ipairs(backpack:GetChildren()) do
                        if Tool_Obj and Tool_Obj:IsA("Tool") and g.auto_heal_items[Tool_Obj.Name] then
                            Heal_Tool = Tool_Obj
                        end
                    end
                    if Heal_Tool and (os.clock() - (Heal_Tool:GetAttribute("Client_LastConsumedAt") or 0)) >= 3 then
                        local Remotes_Folder = ReplicatedStorage:FindFirstChild("Remotes")
                        local Eat_Remote = Remotes_Folder and Remotes_Folder:FindFirstChild("EatFood")
                        if Eat_Remote and Eat_Remote:IsA("RemoteEvent") then
                            local Last_Equip = char:FindFirstChildWhichIsA("Tool")
                            pcall(human.EquipTool, human, Heal_Tool)
                            local Cur_Qty = tonumber(Heal_Tool:GetAttribute("Quantity")) or 1
                            pcall(function()
                                Heal_Tool:SetAttribute("Quantity", math.max(0, Cur_Qty - 1))
                                Heal_Tool:SetAttribute("Client_LastConsumedAt", os.clock())
                            end)
                            pcall(Eat_Remote.FireServer, Eat_Remote)
                            if g.notify and typeof(g.notify) == "function" then
                                g.notify("Info", "AutoHeal Quantity: " .. tostring(math.max(0, Cur_Qty - 1)), 3)
                            end
                            if Last_Equip and Last_Equip.Parent then
                                pcall(human.EquipTool, human, Last_Equip)
                            else
                                pcall(human.UnequipTools, human)
                            end
                        end
                    end
                end
            end
            task.wait(0.05)
        end
    end)
end

g.auto_armor_on = false
g.auto_armor_pickups = {}
g.gamepasses_loaded = false
g.gamepass_cache = {}

g.Load_Gamepasses = function()
    if g.gamepasses_loaded then return end
    g.gamepasses_loaded = true
    task.spawn(function()
        local Riot_Ok, Has_Riot = pcall(g.Marketplace_Service.UserOwnsGamePassAsync, g.Marketplace_Service, speaker.UserId, 643697197)
        local Mafia_Ok, Has_Mafia = pcall(g.Marketplace_Service.UserOwnsGamePassAsync, g.Marketplace_Service, speaker.UserId, 1443271)
        local Sniper_Ok, Has_Sniper = pcall(g.Marketplace_Service.UserOwnsGamePassAsync, g.Marketplace_Service, speaker.UserId, 699360089)
        g.gamepass_cache["Riot Police"] = Riot_Ok and Has_Riot or false
        g.gamepass_cache["Mafia"] = Mafia_Ok and Has_Mafia or false
        g.gamepass_cache["Sniper"] = Sniper_Ok and Has_Sniper or false
    end)
end

g.Auto_Armor_Toggle = function(state)
    g.auto_armor_on = state
    if g.prison_life_connections.auto_armor_added then
        g.prison_life_connections.auto_armor_added:Disconnect()
        g.prison_life_connections.auto_armor_added = nil
    end
    if g.prison_life_connections.auto_armor_removed then
        g.prison_life_connections.auto_armor_removed:Disconnect()
        g.prison_life_connections.auto_armor_removed = nil
    end
    if g.prison_life_threads.auto_armor_loop then
        pcall(task.cancel, g.prison_life_threads.auto_armor_loop)
        g.prison_life_threads.auto_armor_loop = nil
    end
    table.clear(g.auto_armor_pickups)
    if not state then return end
    g.Load_Gamepasses()
    local Items_Folder = Workspace:FindFirstChild("Prison_ITEMS")
    local Clothes_Folder = Items_Folder and Items_Folder:FindFirstChild("clothes")
    if not Clothes_Folder then
        g.auto_armor_on = false
        if g.Auto_Armor_Toggle_UI and typeof(g.Auto_Armor_Toggle_UI.Set) == "function" then
            g.Auto_Armor_Toggle_UI:Set(false, false)
        end
        return
    end
    g.auto_armor_pickups = Clothes_Folder:GetChildren()
    g.prison_life_connections.auto_armor_added = Clothes_Folder.ChildAdded:Connect(function(Pickup_Obj)
        g.auto_armor_pickups[#g.auto_armor_pickups + 1] = Pickup_Obj
    end)
    g.prison_life_connections.auto_armor_removed = Clothes_Folder.ChildRemoved:Connect(function(Pickup_Obj)
        local Found_Idx = table.find(g.auto_armor_pickups, Pickup_Obj)
        if Found_Idx then
            table.remove(g.auto_armor_pickups, Found_Idx)
        end
    end)
    g.prison_life_threads.auto_armor_loop = task.spawn(function()
        while g.auto_armor_on do
            local char = speaker.Character or g.get_char(speaker)
            local root = char and char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
            local human = char and char:FindFirstChildWhichIsA("Humanoid") or g.get_human(speaker)
            if char and char:IsDescendantOf(game or Workspace) and root and root.Parent and human and human.Parent and human.Health > 0 and human.MaxHealth <= 100 then
                local Remotes_Folder = ReplicatedStorage:FindFirstChild("Remotes")
                local Interact_Remote = Remotes_Folder and Remotes_Folder:FindFirstChild("InteractWithItem")
                if Interact_Remote and Interact_Remote:IsA("RemoteFunction") then
                    local Local_Pos = root.Position
                    for _, Pickup_Obj in ipairs(g.auto_armor_pickups) do
                        if not g.auto_armor_on then break end
                        if Pickup_Obj and Pickup_Obj.Parent then
                            local Pivot_Ok, Pivot_CF = pcall(Pickup_Obj.GetPivot, Pickup_Obj)
                            if Pivot_Ok and Pivot_CF and (Pivot_CF.Position - Local_Pos).Magnitude < 10 then
                                local Req_Pass = Pickup_Obj:GetAttribute("RequiredGamepass")
                                local Has_Pass = (Req_Pass == nil) or (g.gamepass_cache[Req_Pass] == true)
                                if Has_Pass then
                                    local Is_Crim = speaker.Team and speaker.Team.Name == "Criminals"
                                    local Better_Pass = Is_Crim and "Mafia" or "Riot Police"
                                    if Pickup_Obj.Name == "Light Vest" and g.gamepass_cache[Better_Pass] then
                                        continue
                                    end
                                    local Base_Part = Pickup_Obj:FindFirstChildWhichIsA("BasePart")
                                    if Base_Part then
                                        pcall(Interact_Remote.InvokeServer, Interact_Remote, Base_Part)
                                    end
                                end
                            end
                        end
                    end
                end
            end
            task.wait(0.05)
        end
    end)
end

g.kill_notify_on = false
g.Kill_Notify_Toggle = function(state)
    g.kill_notify_on = state
    if g.prison_life_connections.kill_notify_conn then
        g.prison_life_connections.kill_notify_conn:Disconnect()
        g.prison_life_connections.kill_notify_conn = nil
    end
    if not state then return end
    local Killfeed_Folder = ReplicatedStorage:FindFirstChild("Killfeed")
    if not Killfeed_Folder then
        g.kill_notify_on = false
        if g.Kill_Notify_Toggle_UI and typeof(g.Kill_Notify_Toggle_UI.Set) == "function" then
            g.Kill_Notify_Toggle_UI:Set(false, false)
        end
        return
    end
    g.prison_life_connections.kill_notify_conn = Killfeed_Folder.ChildAdded:Connect(function(Entry_Obj)
        if not g.kill_notify_on or not Entry_Obj then return end
        local Entry_Text = Entry_Obj.Name
        local At_Idx = Entry_Text:find("@")
        local Close_Idx = At_Idx and Entry_Text:find(")", At_Idx)
        local Killed_Idx = Entry_Text:find("killed ")
        if not At_Idx or not Close_Idx or not Killed_Idx then return end
        local Killer_Name = Entry_Text:sub(At_Idx + 1, Close_Idx - 1)
        local Victim_Start = Killed_Idx + 7
        local Victim_End = Entry_Text:find(" ", Victim_Start)
        local Victim_Name = Victim_End and Entry_Text:sub(Victim_Start, Victim_End - 1) or Entry_Text:sub(Victim_Start)
        if Victim_Name == speaker.Name and Killer_Name ~= speaker.Name then
            if g.notify and typeof(g.notify) == "function" then
                g.notify("Warning", Killer_Name .. " killed you!", 5)
            end
        end
    end)
end

g.auto_detonate_on = false
g.auto_detonate_safe_on = false
g.auto_detonate_c4 = nil
g.auto_detonate_ray = RaycastParams.new()
g.auto_detonate_ray.CollisionGroup = "ClientBullet"
g.auto_detonate_ray.FilterType = Enum.RaycastFilterType.Exclude

g.Auto_Detonate_Toggle = function(state)
    g.auto_detonate_on = state
    if g.prison_life_connections.auto_detonate_added then
        g.prison_life_connections.auto_detonate_added:Disconnect()
        g.prison_life_connections.auto_detonate_added = nil
    end
    if g.prison_life_connections.auto_detonate_removed then
        g.prison_life_connections.auto_detonate_removed:Disconnect()
        g.prison_life_connections.auto_detonate_removed = nil
    end
    if g.prison_life_threads.auto_detonate_loop then
        pcall(task.cancel, g.prison_life_threads.auto_detonate_loop)
        g.prison_life_threads.auto_detonate_loop = nil
    end
    g.auto_detonate_c4 = nil
    if not state then return end
    g.prison_life_connections.auto_detonate_added = g.Collection_Service:GetInstanceAddedSignal("C4"):Connect(function(C4_Obj)
        if C4_Obj and C4_Obj:GetAttribute("UserId") == speaker.UserId then
            g.auto_detonate_c4 = C4_Obj
        end
    end)
    g.prison_life_connections.auto_detonate_removed = g.Collection_Service:GetInstanceRemovedSignal("C4"):Connect(function(C4_Obj)
        if g.auto_detonate_c4 == C4_Obj then
            g.auto_detonate_c4 = nil
        end
    end)
    for _, C4_Obj in ipairs(g.Collection_Service:GetTagged("C4")) do
        if C4_Obj and C4_Obj:GetAttribute("UserId") == speaker.UserId then
            g.auto_detonate_c4 = C4_Obj
        end
    end
    g.prison_life_threads.auto_detonate_loop = task.spawn(function()
        local Tick_Count = 0
        while g.auto_detonate_on do
            local C4_Obj = g.auto_detonate_c4
            local char = speaker.Character or g.get_char(speaker)
            local root = char and char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
            local human = char and char:FindFirstChildWhichIsA("Humanoid") or g.get_human(speaker)
            local backpack = speaker:FindFirstChildWhichIsA("Backpack")
            local Triggered_Flag = false
            local C4_Pos = nil
            if C4_Obj and C4_Obj.Parent then
                if C4_Obj:IsA("BasePart") then
                    C4_Pos = C4_Obj.Position
                elseif C4_Obj:IsA("Model") then
                    local Pivot_Ok, Pivot_CF = pcall(C4_Obj.GetPivot, C4_Obj)
                    if Pivot_Ok and Pivot_CF then C4_Pos = Pivot_CF.Position end
                end
            end
            if C4_Pos and char and char:IsDescendantOf(game or Workspace) and root and root.Parent and human and human.Parent and human.Health > 0 and backpack then
                local C4_Tool = backpack:FindFirstChild("C4 Explosive")
                if C4_Tool and C4_Tool:IsA("Tool") then
                    local Best_Target = nil
                    local Best_Dist = 25
                    for _, Plr_Obj in ipairs(Players:GetPlayers()) do
                        if Plr_Obj == speaker then continue end
                        if speaker.Team and Plr_Obj.Team and Plr_Obj.Team == speaker.Team then continue end
                        local T_Char = Plr_Obj.Character or g.get_char(Plr_Obj)
                        local T_Root = T_Char and T_Char:FindFirstChild("HumanoidRootPart") or g.get_root(Plr_Obj)
                        local T_Hum = T_Char and T_Char:FindFirstChildWhichIsA("Humanoid") or g.get_human(Plr_Obj)
                        if T_Char and T_Char:IsDescendantOf(game or Workspace) and T_Root and T_Root.Parent and T_Hum and T_Hum.Health > 0 and not T_Char:FindFirstChildOfClass("ForceField") then
                            local Dist_Val = (T_Root.Position - C4_Pos).Magnitude
                            if Dist_Val <= Best_Dist then
                                Best_Dist = Dist_Val
                                Best_Target = {Char = T_Char, Root = T_Root}
                            end
                        end
                    end
                    if Best_Target then
                        g.auto_detonate_ray.FilterDescendantsInstances = {Best_Target.Char, char, C4_Obj}
                        local Enemy_Ray = Workspace:Raycast(C4_Pos, Best_Target.Root.Position - C4_Pos, g.auto_detonate_ray)
                        local Blocked_Flag = Enemy_Ray ~= nil
                        if g.auto_detonate_safe_on and not Blocked_Flag then
                            local Root_Diff = root.Position - C4_Pos
                            local Self_Safe = Workspace:Raycast(C4_Pos, Root_Diff, g.auto_detonate_ray) ~= nil or Root_Diff.Magnitude > 40
                            if not Self_Safe then
                                Blocked_Flag = true
                            end
                        end
                        if not Blocked_Flag then
                            Triggered_Flag = true
                            Tick_Count = Tick_Count + 1
                            if Tick_Count > 3 then
                                local Remotes_Folder = ReplicatedStorage:FindFirstChild("Remotes")
                                local C4_Folder = Remotes_Folder and Remotes_Folder:FindFirstChild("C4")
                                local Activate_Remote = C4_Folder and C4_Folder:FindFirstChild("ActivateC4")
                                if Activate_Remote and Activate_Remote:IsA("RemoteFunction") then
                                    local Last_Equip = char:FindFirstChildWhichIsA("Tool")
                                    pcall(human.EquipTool, human, C4_Tool)
                                    task.spawn(function()
                                        pcall(Activate_Remote.InvokeServer, Activate_Remote)
                                    end)
                                    if Last_Equip and Last_Equip.Parent then
                                        pcall(human.EquipTool, human, Last_Equip)
                                    else
                                        pcall(human.UnequipTools, human)
                                    end
                                end
                                Tick_Count = 0
                            end
                        end
                    end
                end
            end
            if not Triggered_Flag then
                Tick_Count = 0
            end
            task.wait(0.05)
        end
    end)
end

local Home_Page = UI:CreatePage("Main")
local Home_Section = Home_Page:CreateSection("Main")
local Weapons_Section = Home_Page:CreateSection("Guns")
local LocalPlayer_Section = Home_Page:CreateSection("LocalPlayer")
local Lighting_Section = Home_Page:CreateSection("Lighting")
local Players_Section = Home_Page:CreateSection("Players")
local Melee_Section = Home_Page:CreateSection("Melee")
g.HVH_Section = Home_Page:CreateSection("HVH")
local UI_Section = Home_Page:CreateSection("UI")

g.create_ui_element("Toggle", Melee_Section, {
Name = "KillAura (FE)",
Default = false,
Flag = "Killaura_Toggle_UI",
Callback = function(state)
    g.Killaura_Toggle(state)
end,}, "Killaura_Toggle_UI")

g.create_ui_element("Slider", Melee_Section, {
Name = "Attack Range",
Min = 1,
Max = 12,
Default = g.killaura_range,
Flag = "Killaura_Range_Slider_UI",
Callback = function(val)
    g.killaura_range = val
end,}, "Killaura_Range_Slider_UI")

g.create_ui_element("Slider", Melee_Section, {
Name = "Max Angle",
Min = 1,
Max = 360,
Default = g.killaura_max_angle,
Flag = "Killaura_Max_Angle_Slider_UI",
Callback = function(val)
    g.killaura_max_angle = val
end,}, "Killaura_Max_Angle_Slider_UI")

g.create_ui_element("Slider", Melee_Section, {
Name = "Max Targets",
Min = 1,
Max = 10,
Default = g.killaura_max_targets,
Flag = "Killaura_Max_Targets_Slider_UI",
Callback = function(val)
    g.killaura_max_targets = val
end,}, "Killaura_Max_Targets_Slider_UI")

g.create_ui_element("Toggle", Melee_Section, {
Name = "Killaura Wall Check",
Default = g.killaura_wall_check,
Flag = "Killaura_Wall_Check_Toggle_UI",
Callback = function(state)
    g.killaura_wall_check = state
end,}, "Killaura_Wall_Check_Toggle_UI")

g.create_ui_element("Toggle", Melee_Section, {
Name = "Require Mouse Down",
Default = g.killaura_require_mouse,
Flag = "Killaura_Require_Mouse_Toggle_UI",
Callback = function(state)
    g.killaura_require_mouse = state
end,}, "Killaura_Require_Mouse_Toggle_UI")

g.create_ui_element("Toggle", Melee_Section, {
Name = "Face Target",
Default = g.killaura_face_target,
Flag = "Killaura_Face_Target_Toggle_UI",
Callback = function(state)
    g.killaura_face_target = state
end,}, "Killaura_Face_Target_Toggle_UI")

g.create_ui_element("Toggle", Melee_Section, {
Name = "Ignore Friends",
Default = g.killaura_ignore_friends,
Flag = "Killaura_Ignore_Friends_Toggle_UI",
Callback = function(state)
    table.clear(g.killaura_friend_cache)
    g.killaura_ignore_friends = state
end,}, "Killaura_Ignore_Friends_Toggle_UI")

g.create_ui_element("Toggle", Melee_Section, {
Name = "Show Target",
Default = g.killaura_show_target,
Flag = "Killaura_Show_Target_Toggle_UI",
Callback = function(state)
    g.Killaura_Show_Target(state)
end,}, "Killaura_Show_Target_Toggle_UI")

g.create_ui_element("ColorPicker", Melee_Section, {
Name = "Attack Color",
Default = g.killaura_box_color,
Flag = "Killaura_Box_Color_UI",
Callback = function(color)
    g.killaura_box_color = color
end,}, "Killaura_Box_Color_UI")

g.create_ui_element("Slider", Melee_Section, {
Name = "Attack Box Transparency",
Min = 0,
Max = 100,
Default = g.killaura_box_transparency * 100,
Flag = "Killaura_Box_Transparency_UI",
Callback = function(val)
    g.killaura_box_transparency = val / 100
end,}, "Killaura_Box_Transparency_UI")

g.create_ui_element("Toggle", Melee_Section, {
Name = "Target Particles",
Default = g.killaura_particles_on,
Flag = "Killaura_Particles_Toggle_UI",
Callback = function(state)
    g.Killaura_Particles_Toggle(state)
end,}, "Killaura_Particles_Toggle_UI")

g.create_ui_element("Input", Melee_Section, {
Name = "Particle Texture",
PlaceholderText = "rbxassetid://14736249347",
DefaultText = g.killaura_particle_texture,
Flag = "Killaura_Particle_Texture_UI",
Callback = function(text)
    if typeof(text) ~= "string" or text == "" then return end
    g.killaura_particle_texture = text
    Update_Particle_Emitters(function(Emitter)
        Emitter.Texture = text
    end)
end,}, "Killaura_Particle_Texture_UI")

g.create_ui_element("ColorPicker", Melee_Section, {
Name = "Particle Color Begin",
Default = g.killaura_particle_color_begin,
Flag = "Killaura_Particle_Color_Begin_UI",
Callback = function(color)
    g.killaura_particle_color_begin = color
    Update_Particle_Emitters(function(Emitter)
        Emitter.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, g.killaura_particle_color_begin),
            ColorSequenceKeypoint.new(1, g.killaura_particle_color_end),
        })
    end)
end,}, "Killaura_Particle_Color_Begin_UI")

g.create_ui_element("ColorPicker", Melee_Section, {
Name = "Particle Color End",
Default = g.killaura_particle_color_end,
Flag = "Killaura_Particle_Color_End_UI",
Callback = function(color)
    g.killaura_particle_color_end = color
    Update_Particle_Emitters(function(Emitter)
        Emitter.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, g.killaura_particle_color_begin),
            ColorSequenceKeypoint.new(1, g.killaura_particle_color_end),
        })
    end)
end,}, "Killaura_Particle_Color_End_UI")

g.create_ui_element("Slider", Melee_Section, {
Name = "Particle Size",
Min = 0,
Max = 1,
Default = g.killaura_particle_size,
Digits = 2,
Flag = "Killaura_Particle_Size_Slider_UI",
Callback = function(val)
    g.killaura_particle_size = val
    Update_Particle_Emitters(function(Emitter)
        Emitter.Size = NumberSequence.new(val)
    end)
end,}, "Killaura_Particle_Size_Slider_UI")

g.create_ui_element("Toggle", LocalPlayer_Section, {
Name = "Infinite Stamina (FE)",
Default = g.infinite_stamina_on or false,
Flag = "Infinite_Stamina_Toggle_UI",
Callback = function(state)
    g.infinite_stamina_toggle(state)
end,}, "Infinite_Stamina_Toggle_UI")

g.create_ui_element("Toggle", Lighting_Section, {
Name = "Fullbright",
Default = g.fullbright_enabled or false,
Flag = "Fullbright_Toggle_UI",
Callback = function(state)
    g.fullbright_toggle(state)
end,}, "Fullbright_Toggle_UI")

g.create_ui_element("Toggle", LocalPlayer_Section, {
Name = "Anti Taze (FE)",
Default = g.anti_taze_on or false,
Flag = "Anti_Taze_Toggle_UI",
Callback = function(state)
    g.anti_taze_toggle(state)
end,}, "Anti_Taze_Toggle_UI")

g.create_ui_element("Toggle", Weapons_Section, {
    Name = "AutoFire (FE)",
    Default = false,
    Flag = "AutoFire_Toggle_UI",
    Callback = function(state)
        g.set_autofire_all(state)
    end,
}, "AutoFire_Toggle_UI")

g.create_ui_element("Toggle", LocalPlayer_Section, {
Name = "Noclip (FE)",
Default = g.noclip_on or false,
Flag = "Noclip_Toggle_UI",
Callback = function(state)
    g.noclip_toggle(state)
end,}, "Noclip_Toggle_UI")

g.create_ui_element("Toggle", Weapons_Section, {
Name = "Vehicle Wallbang",
Default = g.vehicle_wallbang_on or false,
Flag = "Vehicle_Wallbang_Toggle_UI",
Callback = function(state)
    g.vehicle_wallbang_toggle(state)
end,}, "Vehicle_Wallbang_Toggle_UI")

g.create_ui_element("Toggle", LocalPlayer_Section, {
Name = "WalkSpeed (FE)",
Default = g.walkspeed_on or false,
Flag = "Walkspeed_Toggle_UI",
Callback = function(state)
    g.walkspeed_toggle(state, g.walkspeed_value or StarterPlayer.CharacterWalkSpeed or 16)
end,}, "Walkspeed_Toggle_UI")

g.create_ui_element("Slider", LocalPlayer_Section, {
Name = "WalkSpeed Value",
Min = StarterPlayer.CharacterWalkSpeed or 16,
Max = 500,
Default = g.walkspeed_value or StarterPlayer.CharacterWalkSpeed or 16,
Flag = "Walkspeed_Slider_UI",
Callback = function(val)
    g.walkspeed_value = val
end,}, "Walkspeed_Slider_UI")

g.create_ui_element("Toggle", LocalPlayer_Section, {
Name = "Infinite Jump (FE)",
Default = g.inf_jump_on or false,
Flag = "Inf_Jump_Toggle_UI",
Callback = function(state)
    g.inf_jump_toggle(state)
end,}, "Inf_Jump_Toggle_UI")

g.create_ui_element("Toggle", LocalPlayer_Section, {
Name = "Auto Reset On Criminal (FE)",
Default = g.auto_reset_team_on or false,
Flag = "Auto_Reset_Team_Toggle_UI",
Callback = function(state)
    g.auto_reset_team_toggle(state)
end,}, "Auto_Reset_Team_Toggle_UI")

g.create_ui_element("Toggle", Weapons_Section, {
Name = "Gun Mods (MP5 & Remington 870, broken)",
Default = g.gun_mods_on or false,
Flag = "Gun_Mods_Toggle_UI",
Callback = function(state)
    g.gun_mods_toggle(state)
end,}, "Gun_Mods_Toggle_UI")

g.create_ui_element("Toggle", Players_Section, {
Name = "ESP",
Default = g.esp_active or false,
Flag = "ESP_Toggle_UI",
Callback = function(state)
    g.toggle_esp(state)
end,}, "ESP_Toggle_UI")

g.create_ui_element("Toggle", Home_Section, {
Name = "Silent Aim",
Default = g.silent_aim_on or false,
Flag = "Silent_Aim_Toggle_UI",
Callback = function(state)
    g.silent_aim_toggle(state)
end,}, "Silent_Aim_Toggle_UI")

g.create_ui_element("Dropdown", Home_Section, {
Name = "Silent Aim Mode",
Options = {"Mouse", "Position"},
DefaultItemSelected = g.silent_aim_mode,
ItemSelecting = true,
Callback = function(selected)
    g.silent_aim_mode = selected
    local circle = g.silent_aim_fov_circle
    if circle then circle.Visible = g.silent_aim_on and g.silent_aim_fov_visible and selected == "Mouse" end
end,}, "Silent_Aim_Mode_Dropdown_UI")

g.create_ui_element("Slider", Home_Section, {
Name = "FOV Radius",
Min = 10,
Max = 500,
Default = g.silent_aim_fov,
Flag = "Silent_Aim_FOV_Slider_UI",
Callback = function(val)
    g.silent_aim_fov = val
    local circle = g.silent_aim_fov_circle
    if circle then circle.Radius = val end
end,}, "Silent_Aim_FOV_Slider_UI")

g.create_ui_element("Toggle", Home_Section, {
Name = "FOV Circle Visible",
Default = g.silent_aim_fov_visible,
Flag = "Silent_Aim_FOV_Visible_Toggle_UI",
Callback = function(state)
    g.silent_aim_fov_visible = state
    local circle = g.silent_aim_fov_circle
    if circle then circle.Visible = g.silent_aim_on and state and g.silent_aim_mode == "Mouse" end
end,}, "Silent_Aim_FOV_Visible_Toggle_UI")

g.create_ui_element("Toggle", Home_Section, {
Name = "Silent Aim Wallbang",
Default = g.silent_aim_wallbang_on,
Flag = "Silent_Aim_Wallbang_Toggle_UI",
Callback = function(state)
    g.silent_aim_wallbang_on = state
end,}, "Silent_Aim_Wallbang_Toggle_UI")

g.create_ui_element("Toggle", Home_Section, {
Name = "Silent Aim Team Blacklist",
Default = g.silent_aim_team_blacklist_on,
Flag = "Silent_Aim_Team_Blacklist_Toggle_UI",
Callback = function(state)
    g.silent_aim_team_blacklist_on = state
end,}, "Silent_Aim_Team_Blacklist_Toggle_UI")

for _, team in ipairs({"Inmates", "Criminals", "Guards"}) do
    g.create_ui_element("Toggle", Home_Section, {
    Name = "Ignore " .. team,
    Default = g.silent_aim_team_blacklist[team],
    Flag = "Silent_Aim_Blacklist_" .. team .. "_Toggle_UI",
    Callback = function(state)
        g.silent_aim_team_blacklist[team] = state
    end,}, "Silent_Aim_Blacklist_" .. team .. "_Toggle_UI")
end

g.create_ui_element("Toggle", Home_Section, {
Name = "Silent Aim Ignore Friends",
Default = g.silent_aim_ignore_friends,
Flag = "Silent_Aim_Ignore_Friends_Toggle_UI",
Callback = function(state)
    table.clear(g.killaura_friend_cache)
    g.silent_aim_ignore_friends = state
end,}, "Silent_Aim_Ignore_Friends_Toggle_UI")

g.create_ui_element("Toggle", Home_Section, {
Name = "Silent Aim AutoFire",
Default = g.silent_aim_autofire_on,
Flag = "Silent_Aim_AutoFire_Toggle_UI",
Callback = function(state)
    g.silent_aim_autofire_on = state
end,}, "Silent_Aim_AutoFire_Toggle_UI")

g.create_ui_element("Slider", Home_Section, {
Name = "AutoFire Rate",
Min = 1,
Max = 120,
Default = g.silent_aim_autofire_rate,
Flag = "Silent_Aim_AutoFire_Rate_Slider_UI",
Callback = function(val)
    g.silent_aim_autofire_rate = val
end,}, "Silent_Aim_AutoFire_Rate_Slider_UI")

g.create_ui_element("Toggle", Home_Section, {
Name = "AutoFire Ignore Tased",
Default = g.silent_aim_autofire_ignore_tased,
Flag = "Silent_Aim_AutoFire_Ignore_Tased_Toggle_UI",
Callback = function(state)
    g.silent_aim_autofire_ignore_tased = state
end,}, "Silent_Aim_AutoFire_Ignore_Tased_Toggle_UI")

g.create_ui_element("Toggle", Home_Section, {
Name = "AutoFire Auto Switch",
Default = g.silent_aim_autofire_autoswitch,
Flag = "Silent_Aim_AutoFire_AutoSwitch_Toggle_UI",
Callback = function(state)
    g.silent_aim_autofire_autoswitch = state
end,}, "Silent_Aim_AutoFire_AutoSwitch_Toggle_UI")

g.create_ui_element("ColorPicker", Home_Section, {
Name = "Circle Color",
Default = g.silent_aim_circle_color,
Flag = "Silent_Aim_Circle_Color_UI",
Callback = function(color)
    g.silent_aim_circle_color = color
    local circle = g.silent_aim_fov_circle
    if circle then circle.Color = color end
end,}, "Silent_Aim_Circle_Color_UI")

g.create_ui_element("Slider", Home_Section, {
Name = "Circle Transparency",
Min = 0,
Max = 100,
Default = g.silent_aim_circle_transparency * 100,
Flag = "Silent_Aim_Circle_Transparency_UI",
Callback = function(val)
    g.silent_aim_circle_transparency = val / 100
    local circle = g.silent_aim_fov_circle
    if circle then circle.Transparency = 1 - (val / 100) end
end,}, "Silent_Aim_Circle_Transparency_UI")

g.create_ui_element("Toggle", Home_Section, {
Name = "Circle Filled",
Default = g.silent_aim_circle_filled,
Flag = "Silent_Aim_Circle_Filled_Toggle_UI",
Callback = function(state)
    g.silent_aim_circle_filled = state
    local circle = g.silent_aim_fov_circle
    if circle then circle.Filled = state end
end,}, "Silent_Aim_Circle_Filled_Toggle_UI")

g.create_ui_element("Toggle", Home_Section, {
Name = "Fence Godmode (FE)",
Default = g.fence_godmode_on or false,
Flag = "Fence_Godmode_Toggle_UI",
Callback = function(state)
    g.fence_godmode_toggle(state)
end,}, "Fence_Godmode_Toggle_UI")

g.create_ui_element("Button", Weapons_Section, {
Name = "Get Remington 870 (FE)",
Callback = function()
    local char = speaker.Character or g.get_char(speaker)
    local backpack = speaker:FindFirstChildOfClass("Backpack")
    if (backpack and backpack:FindFirstChild("Remington 870")) or (char and char:FindFirstChild("Remington 870")) then
        g.notify("Warning", "You already have a Remington 870 in your backpack.", 3)
        return
    end
    g.get_weapons("Remington 870")
end,})

g.create_ui_element("Button", Weapons_Section, {
Name = "Get MP5 (FE)",
Callback = function()
    local char = speaker.Character or g.get_char(speaker)
    local backpack = speaker:FindFirstChildOfClass("Backpack")
    if (backpack and backpack:FindFirstChild("MP5")) or (char and char:FindFirstChild("MP5")) then
        g.notify("Warning", "You already have an MP5 in your backpack.", 3)
        return
    end
    g.get_weapons("MP5")
end,})

g.create_ui_element("Button", Home_Section, {
Name = "Get Soda (FE)",
Callback = function()
    local char = speaker.Character or g.get_char(speaker)
    local backpack = speaker:FindFirstChildOfClass("Backpack")
    if (backpack and backpack:FindFirstChild("Soda")) or (char and char:FindFirstChild("Soda")) then
        g.notify("Warning", "You already have a Soda in your backpack.", 3)
        return
    end
    g.get_snack("soda")
end,})

g.create_ui_element("Button", Home_Section, {
Name = "Get Chips (FE)",
Callback = function()
    local char = speaker.Character or g.get_char(speaker)
    local backpack = speaker:FindFirstChildOfClass("Backpack")
    if (backpack and backpack:FindFirstChild("Chips")) or (char and char:FindFirstChild("Chips")) then
        g.notify("Warning", "You already have Chips in your backpack.", 3)
        return
    end
    g.get_snack("chips")
end,})

g.create_ui_element("Button", Home_Section, {
Name = "Get Chocolate (FE)",
Callback = function()
    local char = speaker.Character or g.get_char(speaker)
    local backpack = speaker:FindFirstChildOfClass("Backpack")
    if (backpack and backpack:FindFirstChild("Chocolate")) or (char and char:FindFirstChild("Chocolate")) then
        g.notify("Warning", "You already have Chocolate in your backpack.", 3)
        return
    end
    g.get_snack("chocolate")
end,})

g.create_ui_element("Input", Players_Section, {
Name = "Arrest Player (FE)",
PlaceholderText = "Enter player name...",
Flag = "Arrest_Player_Input_UI",
Callback = function(input)
    local target = g.findplr(input)
    if target then
        g.arrest_player(target)
        g.notify("Success", "Arresting: " .. target.Name, 3)
    else
        g.notify("Error", "Player not found: " .. tostring(input), 3)
    end
end}, "Arrest_Player_Input_UI")

g.create_ui_element("Toggle", Weapons_Section, {
Name = "Auto Reload",
Default = g.auto_reload_on or false,
Flag = "Auto_Reload_Toggle_UI",
Callback = function(state)
    g.Auto_Reload_Toggle(state)
end,}, "Auto_Reload_Toggle_UI")

g.create_ui_element("Toggle", Weapons_Section, {
Name = "Auto Swap",
Default = g.auto_swap_on or false,
Flag = "Auto_Swap_Toggle_UI",
Callback = function(state)
    g.auto_swap_on = state
end,}, "Auto_Swap_Toggle_UI")

g.create_ui_element("Toggle", Weapons_Section, {
Name = "Auto Detonate C4",
Default = g.auto_detonate_on or false,
Flag = "Auto_Detonate_Toggle_UI",
Callback = function(state)
    g.Auto_Detonate_Toggle(state)
end,}, "Auto_Detonate_Toggle_UI")

g.create_ui_element("Toggle", Weapons_Section, {
Name = "Auto Detonate Safety Check",
Default = g.auto_detonate_safe_on or false,
Flag = "Auto_Detonate_Safe_Toggle_UI",
Callback = function(state)
    g.auto_detonate_safe_on = state
end,}, "Auto_Detonate_Safe_Toggle_UI")

g.create_ui_element("Toggle", LocalPlayer_Section, {
Name = "Vehicle Speed",
Default = g.vehicle_speed_on or false,
Flag = "Vehicle_Speed_Toggle_UI",
Callback = function(state)
    g.Vehicle_Speed_Toggle(state)
end,}, "Vehicle_Speed_Toggle_UI")

g.create_ui_element("Slider", LocalPlayer_Section, {
Name = "Vehicle Top Speed",
Min = 40,
Max = 250,
Default = g.vehicle_max_speed,
Flag = "Vehicle_Max_Speed_Slider_UI",
Callback = function(val)
    g.vehicle_max_speed = val
    if g.vehicle_speed_on then g.Vehicle_Speed_Apply() end
end,}, "Vehicle_Max_Speed_Slider_UI")

g.create_ui_element("Slider", LocalPlayer_Section, {
Name = "Vehicle Torque",
Min = 1,
Max = 30,
Digits = 1,
Default = g.vehicle_torque,
Flag = "Vehicle_Torque_Slider_UI",
Callback = function(val)
    g.vehicle_torque = val
    if g.vehicle_speed_on then g.Vehicle_Speed_Apply() end
end,}, "Vehicle_Torque_Slider_UI")

g.create_ui_element("Toggle", LocalPlayer_Section, {
Name = "Auto Heal",
Default = g.auto_heal_on or false,
Flag = "Auto_Heal_Toggle_UI",
Callback = function(state)
    g.Auto_Heal_Toggle(state)
end,}, "Auto_Heal_Toggle_UI")

g.create_ui_element("Toggle", LocalPlayer_Section, {
Name = "Auto Armor",
Default = g.auto_armor_on or false,
Flag = "Auto_Armor_Toggle_UI",
Callback = function(state)
    g.Auto_Armor_Toggle(state)
end,}, "Auto_Armor_Toggle_UI")

g.create_ui_element("Toggle", Players_Section, {
Name = "C4 ESP",
Default = g.c4_esp_on or false,
Flag = "C4_ESP_Toggle_UI",
Callback = function(state)
    g.C4_ESP_Toggle(state)
end,}, "C4_ESP_Toggle_UI")

g.create_ui_element("ColorPicker", Players_Section, {
Name = "C4 ESP Color",
Default = g.c4_esp_color,
Flag = "C4_ESP_Color_UI",
Callback = function(color)
    g.c4_esp_color = color
    for _, Cham_Obj in pairs(g.c4_esp_highlights) do
        if Cham_Obj and Cham_Obj.Parent then
            Cham_Obj.FillColor = color
        end
    end
end,}, "C4_ESP_Color_UI")

g.create_ui_element("Toggle", Players_Section, {
Name = "Kill Notifications",
Default = g.kill_notify_on or false,
Flag = "Kill_Notify_Toggle_UI",
Callback = function(state)
    g.Kill_Notify_Toggle(state)
end,}, "Kill_Notify_Toggle_UI")

g.create_ui_element("Dropdown", g.HVH_Section, {
Name = "Target Player",
Options = g.HVH_Get_Player_Names(),
ItemSelecting = true,
Callback = function(selected)
    if selected == "None" then
        g.hvh_target_name = nil
    else
        g.hvh_target_name = selected
    end
end,}, "HVH_Player_Dropdown_UI")

g.prison_life_connections.hvh_player_added = Players.PlayerAdded:Connect(function()
    g.HVH_Refresh_Players()
end)

g.prison_life_connections.hvh_player_removing = Players.PlayerRemoving:Connect(function(Leaving_Player)
    if Leaving_Player and g.hvh_target_name == Leaving_Player.Name then
        g.hvh_target_name = nil
        g.HVH2_Reset_Tracking()
        if g.hvh_auto_on then
            g.HVH_Auto_Toggle(false)
            if g.HVH_Auto_Toggle_UI and typeof(g.HVH_Auto_Toggle_UI.Set) == "function" then
                g.HVH_Auto_Toggle_UI:Set(false, false)
            end
            if g.notify and typeof(g.notify) == "function" then
                g.notify("Warning", "HVH target left the server. Auto HVH stopped.", 4)
            end
        end
    end
    task.defer(g.HVH_Refresh_Players)
end)

g.create_ui_element("Toggle", g.HVH_Section, {
Name = "Auto HVH",
Default = g.hvh_auto_on or false,
Flag = "HVH_Auto_Toggle_UI",
Callback = function(state)
    g.HVH_Auto_Toggle(state)
end,}, "HVH_Auto_Toggle_UI")

g.create_ui_element("Toggle", g.HVH_Section, {
Name = "HVH Jitter",
Default = g.hvh_jitter_on or false,
Flag = "HVH_Jitter_Toggle_UI",
Callback = function(state)
    g.hvh_jitter_on = state
end,}, "HVH_Jitter_Toggle_UI")

g.create_ui_element("Toggle", g.HVH_Section, {
Name = "Auto Forcefield",
Default = g.hvh_auto_forcefield_on or false,
Flag = "HVH_Auto_Forcefield_Toggle_UI",
Callback = function(state)
    g.HVH_Auto_Forcefield_Toggle(state)
end,}, "HVH_Auto_Forcefield_Toggle_UI")

g.create_ui_element("Toggle", g.HVH_Section, {
Name = "Auto Arrest Target",
Default = g.hvh_arrest_on or false,
Flag = "HVH_Arrest_Toggle_UI",
Callback = function(state)
    g.HVH2_Arrest_Toggle(state)
end,}, "HVH_Arrest_Toggle_UI")
g.HVH2_Arrest_Toggle(g.hvh_arrest_on)

g.create_ui_element("Toggle", g.HVH_Section, {
Name = "Auto Team Switch",
Default = g.hvh_auto_team_on or false,
Flag = "HVH_Auto_Team_Toggle_UI",
Callback = function(state)
    g.HVH2_Auto_Team_Toggle(state)
end,}, "HVH_Auto_Team_Toggle_UI")

g.create_ui_element("Toggle", g.HVH_Section, {
Name = "Anti Kick (Destroy Vehicles)",
Default = g.anti_kick_method1_on or false,
Flag = "Anti_Kick_Destroy_Vehicles_Toggle_UI",
Callback = function(state)
    g.Anti_Kick_Method1_Toggle(state)
end,}, "Anti_Kick_Method1_UI")

g.create_ui_element("Toggle", g.HVH_Section, {
Name = "Anti Kick (Disable Replication)",
Default = g.anti_kick_method2_on or false,
Flag = "Anti_Kick_Replication_Toggle_UI",
Callback = function(state)
    g.Anti_Kick_Method2_Toggle(state)
end,}, "Anti_Kick_Method2_UI")

g.Destroy_UI = function()
    getgenv().Prison_Life_Script_Hub_Executed_Main = false
    if g.infinite_stamina_on then g.infinite_stamina_toggle(false) end
    if g.fullbright_enabled then g.fullbright_toggle(false) end
    if g.anti_taze_on then g.anti_taze_toggle(false) end
    if g.noclip_on then g.noclip_toggle(false) end
    if g.walkspeed_on then g.walkspeed_toggle(false) end
    if g.inf_jump_on then g.inf_jump_toggle(false) end
    if g.auto_reset_team_on then g.auto_reset_team_toggle(false) end
    if g.gun_mods_on then g.gun_mods_toggle(false) end
    if g.esp_active then g.toggle_esp(false) end
    if g.silent_aim_on then g.silent_aim_toggle(false) end
    if g.vehicle_wallbang_on then g.vehicle_wallbang_toggle(false) end
    if g.fence_godmode_on then g.fence_godmode_toggle(false) end
    if g.killaura_on then g.Killaura_Toggle(false) end
    if g.anti_kick_method1_on then g.Anti_Kick_Method1_Toggle(false) end
    if g.anti_kick_method2_on then g.Anti_Kick_Method2_Toggle(false) end
    if g.hvh_auto_on then g.HVH_Auto_Toggle(false) end
    if g.hvh_auto_forcefield_on then g.HVH_Auto_Forcefield_Toggle(false) end
    if g.hvh_arrest_on then g.HVH2_Arrest_Toggle(false) end
    g.hvh_auto_team_on = false
    if g.prison_life_threads.hvh2_team_thread and not g.HVH2_Team_Thread_Needed() then
        pcall(task.cancel, g.prison_life_threads.hvh2_team_thread)
        g.prison_life_threads.hvh2_team_thread = nil
    end
    g.HVH2_Reset_Tracking()
    if g.auto_reload_on then g.Auto_Reload_Toggle(false) end
    if g.vehicle_speed_on then g.Vehicle_Speed_Toggle(false) end
    if g.c4_esp_on then g.C4_ESP_Toggle(false) end
    if g.auto_heal_on then g.Auto_Heal_Toggle(false) end
    if g.auto_armor_on then g.Auto_Armor_Toggle(false) end
    if g.kill_notify_on then g.Kill_Notify_Toggle(false) end
    if g.auto_detonate_on then g.Auto_Detonate_Toggle(false) end
    for name, conn in pairs(g.gun_mods_reload_conns) do
        conn:Disconnect()
        g.gun_mods_reload_conns[name] = nil
    end
    for _, conn in pairs(g.prison_life_connections) do if conn and conn.Connected then conn:Disconnect() end end
    table.clear(g.prison_life_connections)
    local Keep_Team_Thread = nil
    if g.HVH2_Team_Thread_Needed() then
        Keep_Team_Thread = g.prison_life_threads.hvh2_team_thread
    end
    for _, thread in pairs(g.prison_life_threads) do
        if thread ~= Keep_Team_Thread then
            pcall(task.cancel, thread)
        end
    end
    table.clear(g.prison_life_threads)
    if Keep_Team_Thread then
        g.prison_life_threads.hvh2_team_thread = Keep_Team_Thread
    end
    local esp_folder_live = CoreGui:FindFirstChild("AccessoryESP")
    if esp_folder_live then esp_folder_live:Destroy() end
    local c4_folder_live = CoreGui:FindFirstChild("C4ESPFolder")
    if c4_folder_live then c4_folder_live:Destroy() end
    Clear_Boxes()
    Clear_Particles()
    if UI and UI.Destroy then UI:Destroy() end
end

g.create_ui_element("Button", UI_Section, {
Name = "Destroy UI",
Callback = function()
    pcall(function() Atlas:Destroy() end)
    wait(0.1)
    g.Destroy_UI()
end,})