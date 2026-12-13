if not game:IsLoaded() then game.Loaded:Wait() end
local g = {}
local LIB_URL = "https://raw.githubusercontent.com/EnterpriseExperience/Flames_Hub_Games/refs/heads/main/UIs/Midnight.lua"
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
local Lighting = cloneref and cloneref(game:GetService("Lighting")) or game:GetService("Lighting")
local VRService = cloneref and cloneref(game:GetService("VRService")) or game:GetService("VRService")
local AssetService = cloneref and cloneref(game:GetService("AssetService")) or game:GetService("AssetService")
local ReplicatedFirst = cloneref and cloneref(game:GetService("ReplicatedFirst")) or game:GetService("ReplicatedFirst")
local Teams = cloneref and cloneref(game:GetService("Teams")) or game:GetService("Teams")
local VoiceChatService = cloneref and cloneref(game:GetService("VoiceChatService")) or game:GetService("VoiceChatService")
local SoundService = cloneref and cloneref(game:GetService("SoundService")) or game:GetService("SoundService")
local AdService = cloneref and cloneref(game:GetService("AdService")) or game:GetService("AdService")
local speaker = Players.LocalPlayer
local PlayerGui = speaker:FindFirstChildOfClass("PlayerGui") or speaker:FindFirstChildWhichIsA("PlayerGui") or speaker:WaitForChild("PlayerGui")
local PlayerScripts = speaker:FindFirstChildOfClass("PlayerScripts") or speaker:FindFirstChildWhichIsA("PlayerScripts") or speaker:WaitForChild("PlayerScripts")
local Is_Mobile = UserInputService.TouchEnabled and not UserInputService.MouseEnabled
local Raw_Version = "V1.3.7"
local Script_Version = tostring(Raw_Version).."-MFO"
if getgenv().MegaFunObby_Script_Hub_Executed then return end
getgenv().MegaFunObby_Script_Hub_Executed = true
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
	Name = "Flames Hub | Mega Fun Obby | "..tostring(Script_Version),
})
local function hb(t)
    if not t or t <= 0 then RunService.Heartbeat:Wait(); return end
    local ok = pcall(task.wait, t)
    if not ok then RunService.Heartbeat:Wait() end
end
wait(0.1)
local loading_gui = PlayerGui:FindFirstChild("LoadingScreen")
if loading_gui and loading_gui:IsA("ScreenGui") then
    if g.notify and typeof(g.notify) == "function" then g.notify("Info", "Waiting for game to fully load before continuing...", 5) end
    repeat
        task.wait()
        loading_gui = PlayerGui:FindFirstChild("LoadingScreen")
    until not loading_gui or not loading_gui.Parent or loading_gui.Enabled == false
    if g.notify and typeof(g.notify) == "function" then g.notify("Success", "Game loaded, continuing.", 3) end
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

g.Get_LeaderStats_Folder_Main = function(Player)
    if not Player or not Player:IsA("Player") then Player = speaker end
    for _, v in ipairs(Player:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("leaderstat") then
            return v
        end
    end
    return nil
end

g.Get_Stage_Int_Value = function(Player)
    if not Player or not Player:IsA("Player") then Player = speaker end
    local f = g.Get_LeaderStats_Folder_Main(Player)
    for _, v in ipairs(f:GetChildren()) do
        if v:IsA("IntValue") and v.Name:lower():find("stage") then
            return v
        end
    end
    return nil
end

g.Get_Stage_Current_Value = function(Player)
    if not Player or not Player:IsA("Player") then Player = speaker end
    local StageValue = g.Get_Stage_Int_Value(Player)
    if StageValue and StageValue.Parent and StageValue:IsA("IntValue") then return StageValue.Value end
    return nil
end

g.Get_Stages_Folder_WS = function()
    for _, v in ipairs(Workspace:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("stages") then
            return v
        end
    end
    return nil
end

g.Find_HUD_ScreenGui_In_PlayerGui = function()
    for _, v in ipairs(PlayerGui:GetChildren()) do
        if v:IsA("ScreenGui") and v.Name:lower():find("hud") then
            return v
        end
    end
    return nil
end

g.Go_To_Next_Stage = function(method)
    local Current_Stage = g.Get_Stage_Current_Value(speaker)
    if not Current_Stage then return end
    local Next_Stage = Current_Stage + 1
    local Stages_Folder = g.Get_Stages_Folder_WS()
    if not Stages_Folder then return end
    local Next_Stage_Model = Stages_Folder:FindFirstChild(tostring(Next_Stage))
    if not Next_Stage_Model or not Next_Stage_Model:IsA("Model") then return end
    local use_touch = method == "touch" or (not method and firetouchinterest and typeof(firetouchinterest) == "function")
    if use_touch then
        if not firetouchinterest or typeof(firetouchinterest) ~= "function" then return end
        for _, d in ipairs(Next_Stage_Model:GetDescendants()) do
            if d:IsA("TouchTransmitter") then
                local char = speaker.Character or g.get_char(speaker)
                if not char or not char:IsDescendantOf(game or Workspace) then return end
                local root = char and char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
                if root and root.Parent then
                    firetouchinterest(root, d.Parent, 0)
                    task.wait(0.1)
                    firetouchinterest(root, d.Parent, 1)
                end
            end
        end
    else
        local char = speaker.Character or g.get_char(speaker)
        if char and char:IsDescendantOf(game or Workspace) then pcall(function() char:PivotTo(Next_Stage_Model:GetPivot() + Vector3.new(0, 2, 0)) end) end
    end
end

local Kill_Part_Services = {
    VRService, AssetService, ReplicatedStorage, ReplicatedFirst,
    Teams, VoiceChatService, Lighting, SoundService, AdService,
}
g.Kill_Parts_Toggled = false
g.Kill_Parts_Hidden_In = nil
g.Find_Kill_Parts_Folder_In_WS = function()
    for _, v in ipairs(Workspace:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("kill") then
            return v
        end
    end
    return nil
end

g.Toggle_Kill_Parts = function(state)
    if state == g.Kill_Parts_Toggled then return end
    if state then
        local Kill_Folder = g.Find_Kill_Parts_Folder_In_WS()
        if not Kill_Folder or not Kill_Folder:IsA("Folder") then return end
        local Target = Kill_Part_Services[math.random(1, #Kill_Part_Services)]
        Kill_Folder.Parent = Target
        g.Kill_Parts_Hidden_In = Target
        g.Kill_Parts_Toggled = true
    else
        if g.Kill_Parts_Hidden_In then
            local Kill_Folder = nil
            for _, v in ipairs(g.Kill_Parts_Hidden_In:GetChildren()) do
                if v:IsA("Folder") and v.Name:lower():find("kill") then
                    Kill_Folder = v
                    break
                end
            end
            if Kill_Folder and Kill_Folder:IsA("Folder") then Kill_Folder.Parent = Workspace end
        end
        g.Kill_Parts_Hidden_In = nil
        g.Kill_Parts_Toggled = false
    end
end

g.Auto_Skip_Stage_Toggled = false
g.Auto_Skip_Stage_Thread = nil
g.Toggle_Auto_Skip_Stage = function(state, method)
    if state then
        g.Auto_Skip_Stage_Toggled = true
        g.Auto_Skip_Stage_Thread = task.spawn(function()
            while g.Auto_Skip_Stage_Toggled do
                pcall(g.Go_To_Next_Stage, method)
                task.wait(0.1)
            end
        end)
    else
        g.Auto_Skip_Stage_Toggled = false
        if g.Auto_Skip_Stage_Thread then
            pcall(function() task.cancel(g.Auto_Skip_Stage_Thread) end)
            g.Auto_Skip_Stage_Thread = nil
        end
    end
end

g.Toggle_HUD = function(state)
    local HUD = g.Find_HUD_ScreenGui_In_PlayerGui()
    if HUD and HUD:IsA("ScreenGui") then HUD.Enabled = state end
end

g.Find_Daily_Challenges_Folder_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetChildren()) do
        if v:IsA("Folder") and v.Name:lower():find("daily") and v.Name:lower():find("challenges") then
            return v
        end
    end
    return nil
end

g.Find_Jump_Daily_Challenge_Complete_RemoteEvent_RS = function()
    local Folder = g.Find_Daily_Challenges_Folder_RS()
    if not Folder or not Folder:IsA("Folder") then return nil end
    for _, v in ipairs(Folder:GetChildren()) do
        if v:IsA("RemoteEvent") and v.Name:lower():find("jump") and v.Name:lower():find("progress") then
            return v
        end
    end
    return nil
end

g.Skip_Stages = function(count, method)
    count = tonumber(count)
    if not count or count <= 0 then return end
    for i = 1, count do
        local Current_Stage = g.Get_Stage_Current_Value(speaker)
        if not Current_Stage then break end
        local Stages_Folder = g.Get_Stages_Folder_WS()
        if not Stages_Folder then break end
        local Target_Stage = Current_Stage + 1
        local Next_Stage_Model = Stages_Folder:FindFirstChild(tostring(Target_Stage))
        if not Next_Stage_Model or not Next_Stage_Model:IsA("Model") then break end
        g.Go_To_Next_Stage(method)
        local start_time = os.clock()
        local advanced = false
        while os.clock() - start_time < 5 do
            local Now_Stage = g.Get_Stage_Current_Value(speaker)
            if Now_Stage and Now_Stage >= Target_Stage then
                advanced = true
                break
            end
            task.wait(0.1)
        end
        if not advanced then break end
    end
end

g.Jump_Daily_Challenge_Complete = function()
    local Event = g.Find_Jump_Daily_Challenge_Complete_RemoteEvent_RS()
    if not Event or not Event:IsA("RemoteEvent") then return end
    for i = 1, 100 do pcall(function() Event:FireServer(5) end) end
end

g.Shake_Tbl = {}
g.Shake_Connections = {}
g.Start_Shake = function(obj)
    if g.Shake_Tbl[obj] then return end
    g.Shake_Tbl[obj] = true
    g.Shake_Connections[obj] = task.spawn(function()
        while g.Shake_Tbl[obj] and (obj.Parent and obj.Visible) do
            local v1 = TweenService:Create(obj, TweenInfo.new(0.1, Enum.EasingStyle.Sine), { Rotation = 15 })
            local v2 = TweenService:Create(obj, TweenInfo.new(0.1, Enum.EasingStyle.Sine), { Rotation = -15 })
            local v3 = TweenService:Create(obj, TweenInfo.new(0.1, Enum.EasingStyle.Sine), { Rotation = 0 })
            v1:Play()
            v1.Completed:Wait()
            v2:Play()
            v2.Completed:Wait()
            v3:Play()
            v3.Completed:Wait()
            task.wait(0.35)
        end
        obj.Rotation = 0
    end)
end

g.Stop_Shake = function(obj)
    g.Shake_Tbl[obj] = false
    if g.Shake_Connections[obj] then
        pcall(function() task.cancel(g.Shake_Connections[obj]) end)
        g.Shake_Connections[obj] = nil
    end
    obj.Rotation = 0
end

g.Find_Skip_Frame_PG = function()
    for _, v in ipairs(PlayerGui:GetDescendants()) do
        if v:IsA("Frame") and v.Name:lower():find("prompt") and v.Name:lower():find("skip") and v.Parent.Name:lower():find("hud") then
            return v 
        end
    end
    return nil
end

g.Skip_Frame_Hidden_Toggled = false
g.Skip_Frame_Hidden_Connection = nil
g.Toggle_Skip_Frame_Hidden = function(state)
    if state == g.Skip_Frame_Hidden_Toggled then return end
    g.Skip_Frame_Hidden_Toggled = state
    if state then
        local Skip_Frame = g.Find_Skip_Frame_PG()
        if not Skip_Frame then return end
        Skip_Frame.Visible = false
        g.Skip_Frame_Hidden_Connection = Skip_Frame:GetPropertyChangedSignal("Visible"):Connect(function()
            if Skip_Frame.Parent and Skip_Frame.Visible then
                Skip_Frame.Visible = false
            end
        end)
    else
        if g.Skip_Frame_Hidden_Connection then
            g.Skip_Frame_Hidden_Connection:Disconnect()
            g.Skip_Frame_Hidden_Connection = nil
        end
    end
end

g.Find_RE_Remote_Event_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("RemoteEvent") and v.Name:lower():find("re") and v.Parent.Name:lower():find("ntw") then
            return v
        end
    end
    return nil
end

g.Fall_Reset_Block_Toggled = false
g.Fall_Timer_Script = nil
g.Faster_Fall_Reset = function(state)
    if state == g.Fall_Reset_Block_Toggled then return end
    g.Fall_Reset_Block_Toggled = state
    local char = speaker.Character or g.get_char(speaker)
    if not char or not char:IsDescendantOf(game or Workspace) then return end
    local Fall_Timer_Script = char and char:FindFirstChild("FallTimer")
    if Fall_Timer_Script and Fall_Timer_Script:IsA("LocalScript") then
        Fall_Timer_Script.Disabled = state
        g.Fall_Timer_Script = state and Fall_Timer_Script or nil
    end

    if state then
        task.spawn(function()
            while g.Fall_Reset_Block_Toggled do

                task.wait(0)
            end
        end)
    end
end

g.Reset_Keybind_Toggled = false
g.Reset_Keybind_Connection = nil
g.Reset_Keybind_Thread = nil
g.Reset_Keybind_Key = Enum.KeyCode.R
g.Toggle_Reset_Keybind = function(state)
    if state == g.Reset_Keybind_Toggled then return end
    g.Reset_Keybind_Toggled = state
    local RE = g.Find_RE_Remote_Event_RS()
    if not RE or not RE:IsA("RemoteEvent") then return end
    if state then
        g.Reset_Keybind_Thread = task.spawn(function()
            while g.Reset_Keybind_Toggled == true do
                local Starter_Script = StarterPlayer:FindFirstChild("StarterPlayerScripts") and StarterPlayer.StarterPlayerScripts:FindFirstChild("R_Reset")
                if Starter_Script and Starter_Script:IsA("LocalScript") then Starter_Script.Disabled = true end
                local Live_Script = PlayerScripts:FindFirstChild("R_Reset")
                if Live_Script and Live_Script:IsA("LocalScript") then Live_Script.Disabled = true end
                task.wait(0.1)
            end
        end)

        g.Reset_Keybind_Connection = UserInputService.InputBegan:Connect(function(input, processed)
            if processed then return end
            if input.KeyCode ~= g.Reset_Keybind_Key then return end
            if not RE or not RE:IsA("RemoteEvent") then return end
            RE:FireServer("reset")
        end)
    else
        if g.Reset_Keybind_Connection then
            g.Reset_Keybind_Connection:Disconnect()
            g.Reset_Keybind_Connection = nil
        end
        if g.Reset_Keybind_Thread then
            pcall(function() task.cancel(g.Reset_Keybind_Thread) end)
            g.Reset_Keybind_Thread = nil
        end
        local Starter_Script = StarterPlayer:FindFirstChild("StarterPlayerScripts") and StarterPlayer.StarterPlayerScripts:FindFirstChild("R_Reset")
        if Starter_Script and Starter_Script:IsA("LocalScript") then Starter_Script.Disabled = false end
        local Live_Script = PlayerScripts:FindFirstChild("R_Reset")
        if Live_Script and Live_Script:IsA("LocalScript") then Live_Script.Disabled = false end
    end
end

g.Find_Teleport_To_Hangout_Remote_Event_RS = function()
    for _, v in ipairs(ReplicatedStorage:GetDescendants()) do
        if v:IsA("RemoteEvent") and v.Name:lower():find("teleport") and v.Name:lower():find("hangout") then
            return v
        end
    end
    return nil
end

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
            g.FlySpeed = speed
            g.notify("Success", "Fly speed updated to: " .. tostring(g.FlySpeed), 1)
            return
        end
        g.notify("Warning", "Fly is already enabled. Provide a speed to update it.", 5)
        return
    end

    local char = speaker.Character or g.get_char(speaker)
    local hrp = char and char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    local hum = char:FindFirstChildOfClass("Humanoid") or g.get_human(speaker)
    local cam = Workspace.CurrentCamera
    if not char or not hrp or not hum or not hum.Parent or not hrp.Parent or not hum:IsDescendantOf(game) then
        g.notify("Error", "Character is not ready or Humanoid does not exist.", 3)
        return
    end

    if not state then g.DisableFly(); return end
    if speed and tonumber(speed) then g.FlySpeed = speed end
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

    if not Is_Mobile then
        local control = { F = 0, B = 0, L = 0, R = 0, Q = 0, E = 0 }
        local last_tick = tick()
        g.PCFlyConn = RunService.RenderStepped:Connect(function()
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

        g.FlyKeyDown = UserInputService.InputBegan:Connect(function(input, gp)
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

        g.FlyKeyUp = UserInputService.InputEnded:Connect(function(input)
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
    g.MobileFlyConn = RunService.RenderStepped:Connect(function()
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
    if not g.FlyEnabled then return end
    g.FlyEnabled = false
    if g.FlyKeyDown then g.FlyKeyDown:Disconnect(); g.FlyKeyDown = nil end
    if g.FlyKeyUp then g.FlyKeyUp:Disconnect(); g.FlyKeyUp = nil end
    if g.PCFlyConn then g.PCFlyConn:Disconnect(); g.PCFlyConn = nil end
    if g.MobileFlyConn then g.MobileFlyConn:Disconnect(); g.MobileFlyConn = nil end
    local char = speaker.Character or g.get_char(speaker)
    local hrp = char and char:FindFirstChild("HumanoidRootPart") or g.get_root(speaker)
    local hum = char and char:FindFirstChildOfClass("Humanoid") or g.get_human(speaker)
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

local MainPage = Window:Page({
	Name = "Main",
	Icon = "rbxassetid://7368471234",
	Columns = 2,
})

local LPPage = Window:Page({
	Name = "LocalPlayer",
	Icon = "rbxassetid://7368471234",
	Columns = 2,
})

local MiscPage = Window:Page({
	Name = "Misc",
	Icon = "rbxassetid://7368471234",
	Columns = 1,
})

local UIPage = Window:Page({
	Name = "UI",
	Icon = "rbxassetid://7368471234",
	Columns = 1,
})

local Stage_Section = MainPage:Section({
	Name = "Progress",
	Side = 1,
})

local Hide_Section = MainPage:Section({
	Name = "Hide",
	Side = 2,
})

local LP_Section = LPPage:Section({
	Name = "LocalPlayer",
	Side = 1,
})

local Misc_Section = MiscPage:Section({
	Name = "Daily Challenges",
	Side = 1,
})

local Reset_Section = MiscPage:Section({
	Name = "Reset",
	Side = 1,
})

local UI_Section = UIPage:Section({
	Name = "UI",
	Side = 1,
})

g.Skip_Stages_Amount = 1
g.Skip_Stages_Method = nil
Stage_Section:Toggle({
Name = "Auto Skip Stage",
Flag = "AutoSkipStage",
Default = false,
Callback = function(value)
    g.Toggle_Auto_Skip_Stage(value, g.Skip_Stages_Method)
end,})

Stage_Section:Dropdown({
Name = "Skip Method",
Flag = "SkipStageMethod",
Items = { "Auto", "Touch", "Teleport" },
Default = "Auto",
Callback = function(value)
    if value == "Touch" then g.Skip_Stages_Method = "touch"
    elseif value == "Teleport" then g.Skip_Stages_Method = "teleport"
    else g.Skip_Stages_Method = nil end
end,})

Stage_Section:Button():Add("Skip Stage", function()
	g.Skip_Stages(1, g.Skip_Stages_Method)
end)

Stage_Section:Slider({
Name = "Skip Stages",
Flag = "SkipStagesAmount",
Min = 1,
Max = 50,
Default = 1,
Decimals = 0,
Suffix = "",
Callback = function(value)
    g.Skip_Stages_Amount = value
end,})

Stage_Section:Button():Add("Teleport to Hangout", function()
	local RemoteEvent = g.Find_Teleport_To_Hangout_Remote_Event_RS()
    if not RemoteEvent or not RemoteEvent:IsA("RemoteEvent") then return end
	RemoteEvent:FireServer()
end)

Stage_Section:Button():Add("Run Skip", function()
	g.Skip_Stages(g.Skip_Stages_Amount, g.Skip_Stages_Method)
end)

LP_Section:Toggle({
Name = "Fly",
Flag = "FlyEnabledToggleUI",
Default = false,
Callback = function(value)
    g.EnableFly(value)
end,})

LP_Section:Slider({
Name = "Fly Speed",
Flag = "FlySpeedSliderUI",
Min = 1,
Max = 50,
Default = 1,
Decimals = 1,
Suffix = "",
Callback = function(value)
    g.EnableFly(g.FlyEnabled, value)
end,})

Hide_Section:Toggle({
Name = "Hide Kill Parts",
Flag = "KillParts",
Default = false,
Callback = function(value)
    g.Toggle_Kill_Parts(value)
end,})

Hide_Section:Toggle({
Name = "Hide HUD",
Flag = "HideHUD",
Default = false,
Callback = function(value)
    g.Toggle_HUD(not value)
end,})

Hide_Section:Toggle({
Name = "Hide Skip Prompt",
Flag = "HideSkipPrompt",
Default = true,
Callback = function(value)
    g.Toggle_Skip_Frame_Hidden(value)
end,})

Misc_Section:Button():Add("Complete Jump Challenge", function()
	g.Jump_Daily_Challenge_Complete()
end)

Reset_Section:Toggle({
Name = "Faster Fall Reset",
Flag = "FallResetBlockFaster",
Default = false,
Callback = function(value)
    g.Faster_Fall_Reset(value)
end,})

Reset_Section:Button():Add("Reset", function()
    local RE = g.Find_RE_Remote_Event_RS()
    if not RE or not RE:IsA("RemoteEvent") then return end
    RE:FireServer("reset")
end)

-- [[ Fixing Later. ]] --
--[[local reset_toggle = Reset_Section:Toggle({
Name = "Custom Reset Keybind",
Flag = "ResetKeybind",
Default = false,
Callback = function(value)
    g.Toggle_Reset_Keybind(value)
end,})

reset_toggle:Keybind({
Flag = "ResetKeybindKey",
Default = Enum.KeyCode.R,
Mode = "Press",
Callback = function(value)
    g.Reset_Keybind_Key = value
end,})--]]

UI_Section:Button():Add("Destroy UI", function()
    getgenv().MegaFunObby_Script_Hub_Executed = false
	g.Toggle_Reset_Keybind(false)
	g.Faster_Fall_Reset(false)
	g.Toggle_Skip_Frame_Hidden(false)
	g.Toggle_HUD(true)
	g.Toggle_Kill_Parts(false)
	g.Toggle_Auto_Skip_Stage(false)
	Midnight:Unload()
end)