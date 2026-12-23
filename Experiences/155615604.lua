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
local Raw_Version = "V2.0.0"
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
        local criminal = Teams:FindFirstChild("Criminal")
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

g.auto_reset_team_toggle = function(state)
    g.auto_reset_team_on = state
    if state then
        local prev_team = speaker.Team
        g.prison_life_connections.auto_reset_team = speaker:GetPropertyChangedSignal("Team"):Connect(function()
            local curr_team = speaker.Team
            if prev_team == Teams:FindFirstChild("Inmates") and curr_team == Teams:FindFirstChild("Criminal") then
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
    local is_criminal = target_player.Team == Teams:FindFirstChild("Criminal")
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

g.noclip_toggle = function(state)
    g.noclip_on = state
    local collision_script = find_character_collision_script()
    if state then
        if collision_script and (collision_script:IsA("Script") or collision_script:IsA("LocalScript")) then collision_script.Disabled = true end
        g.prison_life_connections.noclip_heartbeat = RunService.Heartbeat:Connect(function()
            local char = speaker.Character or g.get_char(speaker)
            if not char or not char:IsDescendantOf(workspace or game) then return end
            for _, part_name in ipairs(R6_PARTS) do
                local part = char:FindFirstChild(part_name)
                if part and part:IsA("BasePart") and part.CanCollide then
                    part.CanCollide = false
                end
            end
        end)
        g.prison_life_connections.noclip_respawn = speaker.CharacterAdded:Connect(function()
            if not g.noclip_on then return end
            g.prison_life_threads.noclip_respawn_delay = task.delay(0, function() g.noclip_toggle(true) end)
        end)
    else
        if collision_script and (collision_script:IsA("Script") or collision_script:IsA("LocalScript")) then collision_script.Disabled = false end
        if g.prison_life_connections.noclip_heartbeat then
            g.prison_life_connections.noclip_heartbeat:Disconnect()
            g.prison_life_connections.noclip_heartbeat = nil
        end
        if g.prison_life_connections.noclip_respawn then
            g.prison_life_connections.noclip_respawn:Disconnect()
            g.prison_life_connections.noclip_respawn = nil
        end
        if g.prison_life_threads.noclip_respawn_delay then
            task.cancel(g.prison_life_threads.noclip_respawn_delay)
            g.prison_life_threads.noclip_respawn_delay = nil
        end
        local char = speaker.Character or g.get_char(speaker)
        if not char or not char:IsDescendantOf(workspace or game) then return end
        for _, part_name in ipairs(R6_PARTS) do
            local part = char:FindFirstChild(part_name)
            if part and part:IsA("BasePart") then
                part.CanCollide = true
            end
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
            local alive = Char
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
g.silent_aim_team_blacklist = {Inmates = false, Criminal = false, Guards = false}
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

local function is_valid_target(Player)
    if g.silent_aim_team_check and Player.Team and speaker.Team and Player.Team == speaker.Team then return false end
    if g.silent_aim_team_blacklist_on and Player.Team and g.silent_aim_team_blacklist[Player.Team.Name] then return false end
    local char = Player.Character
    if char and char:FindFirstChildWhichIsA("ForceField") then return false end
    if g.is_hostile and g.is_hostile(Player) then return true end
    if Player.Team and Player.Team.Name == "Criminal" then return true end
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

local function get_target(origin, limit)
    if rand:NextNumber(0, 100) > (g.silent_aim_autofire_on and 100 or g.silent_aim_hit_chance) then return nil end
    local prefer_head = rand:NextNumber(0, 100) < (g.silent_aim_autofire_on and 100 or g.silent_aim_headshot_chance)
    local hitpart_name = prefer_head and "Head" or g.silent_aim_hitpart
    local range = g.silent_aim_mode == "Position" and math.min(g.silent_aim_fov, limit) or g.silent_aim_fov
    local local_root = g.get_root(speaker)
    if not local_root then return nil end
    local best_dist, best_part, best_hrp, best_player, best_wallhit = math.huge, nil, nil, nil, nil
    for _, p in ipairs(Players:GetPlayers()) do
        if p == speaker then continue end
        if not is_valid_target(p) then continue end
        local target_char = p.Character or g.get_char(p)
        if not target_char or not target_char:IsDescendantOf(workspace) then continue end
        local target_part = target_char:FindFirstChild(hitpart_name) or target_char:FindFirstChild("Head") or g.get_head(p)
        local target_hrp = target_char:FindFirstChild("HumanoidRootPart") or g.get_root(p)
        local target_hum = target_char:FindFirstChildWhichIsA("Humanoid") or g.get_human(p)
        if not (target_part and target_hrp and target_hum and target_hum.Health > 0) then continue end

        local vis_ray = workspace:Raycast(local_root.Position, (target_part.Position - local_root.Position))
        local blocked = vis_ray and vis_ray.Instance and not vis_ray.Instance:IsDescendantOf(target_char)
        local wall_origin = nil
        if blocked then
            if not g.silent_aim_wallbang_on then continue end
            wall_origin = vis_ray.Position + vis_ray.Normal * 0.05
        end

        if g.silent_aim_mode == "Mouse" then
            local screen_pos, on_screen = Camera:WorldToViewportPoint(target_part.Position)
            if not on_screen then continue end
            local mouse_pos = get_mouse_position()
            local dist = (Vector2.new(screen_pos.X, screen_pos.Y) - Vector2.new(mouse_pos.X, mouse_pos.Y)).Magnitude
            if dist <= range and dist < best_dist then
                best_dist, best_part, best_hrp, best_player, best_wallhit = dist, target_part, target_hrp, p, wall_origin
            end
        else
            local world_dist = (target_hrp.Position - local_root.Position).Magnitude
            if world_dist <= range and world_dist < best_dist then
                best_dist, best_part, best_hrp, best_player, best_wallhit = world_dist, target_part, target_hrp, p, wall_origin
            end
        end
    end

    if not best_part then return nil end
    return best_part, best_hrp, best_player, best_wallhit
end

local function update_fov_and_target()
    local circle = g.silent_aim_fov_circle
    local mouse_pos = get_mouse_position()
    local center = Vector2.new(mouse_pos.X, mouse_pos.Y)
    if circle then
        circle.Position = center
        circle.Radius = g.silent_aim_fov
        circle.Visible = g.silent_aim_on and g.silent_aim_fov_visible and g.silent_aim_mode == "Mouse"
    end

    local best_part, best_hrp = get_target(center, g.silent_aim_fov)
    g.silent_aim_cached_part = best_part
    g.silent_aim_cached_hrp = best_hrp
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
    local part, target_player, wall_origin = get_target(local_head.Position, limit)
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
        pcall(shoot_event.FireServer, shoot_event, {{fire_origin, part.Position, part}})
    end
end

local cast_ray_ref = nil
local cast_ray_original = nil
local function find_cast_ray()
    if not filtergc or typeof(filtergc) ~= "function" then return nil end
    local results = filtergc("function", {Name = "castRay"}, false)
    return results and results[1] or nil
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
                if part and hrp and part.Parent then return part, part.Position end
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
        if cast_ray_original and cast_ray_ref then
            if hookfunction and typeof(hookfunction) == "function" then hookfunction(cast_ray_ref, cast_ray_original) end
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

g.vehicle_wallbang_on = false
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

local Atlas = loadstring(game:HttpGet("https://gitlab.com/flames2431233/Starter/-/raw/main/UIs/Atlas.lua?ref_type=heads", true))()
local UI = Atlas.new({
    Name = "Flames Hub | Prison Life | "..tostring(g.Script_Version),
    ConfigFolder = "FlamesHub_Prison_Life_Menu_Configuration",
    Color = Color3.fromRGB(255, 255, 0),
    Credit = "Flames Hub",
    Bind = "RightShift",
})
wait(0.25)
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
local Home_Page = UI:CreatePage("Main")
local Home_Section = Home_Page:CreateSection("Main")
local Weapons_Section = Home_Page:CreateSection("Guns")
local LocalPlayer_Section = Home_Page:CreateSection("LocalPlayer")
local Lighting_Section = Home_Page:CreateSection("Lighting")
local Players_Section = Home_Page:CreateSection("Players")
local UI_Section = Home_Page:CreateSection("UI")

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

for _, team in ipairs({"Inmates", "Criminal", "Guards"}) do
    g.create_ui_element("Toggle", Home_Section, {
    Name = "Ignore " .. team,
    Default = g.silent_aim_team_blacklist[team],
    Flag = "Silent_Aim_Blacklist_" .. team .. "_Toggle_UI",
    Callback = function(state)
        g.silent_aim_team_blacklist[team] = state
    end,}, "Silent_Aim_Blacklist_" .. team .. "_Toggle_UI")
end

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
    local backpack = g.Backpack or speaker:FindFirstChildOfClass("Backpack")
    if backpack and backpack:FindFirstChild("Remington 870") then
        g.notify("Warning", "You already have a Remington 870 in your backpack.", 3)
        return
    end
    g.get_weapons("Remington 870")
end,})

g.create_ui_element("Button", Weapons_Section, {
Name = "Get MP5 (FE)",
Callback = function()
    local backpack = g.Backpack or speaker:FindFirstChildOfClass("Backpack")
    if backpack and backpack:FindFirstChild("MP5") then
        g.notify("Warning", "You already have an MP5 in your backpack.", 3)
        return
    end
    g.get_weapons("MP5")
end,})

g.create_ui_element("Button", Home_Section, {
Name = "Get Soda (FE)",
Callback = function()
    local backpack = g.Backpack or speaker:FindFirstChildOfClass("Backpack")
    if backpack and backpack:FindFirstChild("Soda") then
        g.notify("Warning", "You already have a Soda in your backpack.", 3)
        return
    end
    g.get_snack("soda")
end,})

g.create_ui_element("Button", Home_Section, {
Name = "Get Chips (FE)",
Callback = function()
    local backpack = g.Backpack or speaker:FindFirstChildOfClass("Backpack")
    if backpack and backpack:FindFirstChild("Chips") then
        g.notify("Warning", "You already have Chips in your backpack.", 3)
        return
    end
    g.get_snack("chips")
end,})

g.create_ui_element("Button", Home_Section, {
Name = "Get Chocolate (FE)",
Callback = function()
    local backpack = g.Backpack or speaker:FindFirstChildOfClass("Backpack")
    if backpack and backpack:FindFirstChild("Chocolate") then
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
    for name, conn in pairs(g.gun_mods_reload_conns) do
        conn:Disconnect()
        g.gun_mods_reload_conns[name] = nil
    end
    for _, conn in pairs(g.prison_life_connections) do if conn and conn.Connected then conn:Disconnect() end end
    table.clear(g.prison_life_connections)
    for _, thread in pairs(g.prison_life_threads) do pcall(task.cancel, thread) end
    table.clear(g.prison_life_threads)
    local esp_folder_live = CoreGui:FindFirstChild("AccessoryESP")
    if esp_folder_live then esp_folder_live:Destroy() end
    if UI and UI.Destroy then UI:Destroy() end
end

g.create_ui_element("Button", UI_Section, {
Name = "Destroy UI",
Callback = function()
    pcall(function() Atlas:Destroy() end)
    wait(0.1)
    g.Destroy_UI()
end,})