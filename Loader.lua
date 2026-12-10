if not game:IsLoaded() then game.Loaded:Wait() end
local g = {}
g.MidnightSources = {
    "https://gitlab.com/flames2431233/Starter/-/raw/main/UIs/Midnight.lua",
    "https://codeberg.org/talkinboutlol/FlamesHub/raw/branch/main/UIs/Midnight.lua",
    "https://raw.githubusercontent.com/EnterpriseExperience/Flames_Hub_Games/refs/heads/main/UIs/Midnight.lua",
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
local blank_F = function(...) return ... end
local cloneref = typeof(cloneref) == "function" and cloneref or function(instance) return instance end
local Players = cloneref and cloneref(game:GetService("Players")) or game:GetService("Players")
local speaker = Players.LocalPlayer or Players:GetAttributeChangedSignal("LocalPlayer"):Wait()
local Workspace = cloneref and cloneref(game:GetService("Workspace")) or game:GetService("Workspace")
local RunService = cloneref and cloneref(game:GetService("RunService")) or game:GetService("RunService")
local UserInputService = cloneref and cloneref(game:GetService("UserInputService")) or game:GetService("UserInputService")
local StarterPlayer = cloneref and cloneref(game:GetService("StarterPlayer")) or game:GetService("StarterPlayer")
local TweenService = cloneref and cloneref(game:GetService("TweenService")) or game:GetService("TweenService")
local Lighting = cloneref and cloneref(game:GetService("Lighting")) or game:GetService("Lighting")
local HttpService = cloneref and cloneref(game:GetService("HttpService")) or game:GetService("HttpService")
local CoreGui = cloneref and cloneref(game:GetService("CoreGui")) or game:GetService("CoreGui")
local MarketplaceService = cloneref and cloneref(game:GetService("MarketplaceService")) or game:GetService("MarketplaceService")
local PlayerGui = speaker:FindFirstChildWhichIsA("PlayerGui") or speaker:FindFirstChildOfClass("PlayerGui") or speaker:WaitForChild("PlayerGui")
local parent_gui = get_hidden_gui and get_hidden_gui() or gethui and gethui() or get_hui and get_hui() or CoreGui or PlayerGui
local ClipboardF = setclipboard or toclipboard or set_clipboard or (Clipboard and Clipboard.set) or blank_F
local Place_ID = game.PlaceId
local Job_ID = game.JobId
local Raw_Version = "V2.5.4"
local Script_Version = tostring(Raw_Version).."-FlamesHub"
if getgenv().Flames_Hub_Base_Loader_Currently_Shown then return end
getgenv().Flames_Hub_Base_Loader_Currently_Shown = true
local Midnight = loadstring(game:HttpGet(LIB_URL))()
local Window = Midnight:Window({
	Name = "Flames Hub | Main Menu | "..tostring(Script_Version),
})
local signal_connections = getconnections or get_signal_cons or get_signal_conns
local function new_wait(t)
    if not t or t <= 0 then RunService.Heartbeat:Wait(); return end
    local ok = pcall(task.wait, t)
    if not ok then RunService.Heartbeat:Wait() end
end

local function hb() new_wait() end
local function wait_for_datamodel(inst)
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

local function wait_for_child_safe(parent, name, timeout)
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

local function get_char(player, time_out)
    time_out = tonumber(time_out) or Players.RespawnTime + 1
    if not player or not player:IsA("Player") then return nil end
    local char = player.Character
    if char and char:IsDescendantOf(Workspace) and char:IsDescendantOf(game) then return char end
    local start = os.clock()
    while os.clock() - start < time_out do
        char = player.Character
        if char and wait_for_datamodel(char) then return char end
        hb()
    end
    return nil
end

local function get_human(player, time_out)
    time_out = tonumber(time_out) or Players.RespawnTime + 1
    local char = get_char(player, time_out)
    if not char or not char:IsDescendantOf(game or Workspace) then return nil end
    local existing = char:FindFirstChildOfClass("Humanoid")
    if existing then return existing end
    return wait_for_child_safe(char, "Humanoid", time_out)
end

local function get_root(player, time_out)
    time_out = tonumber(time_out) or Players.RespawnTime + 1
    local char = get_char(player, time_out)
    if not char then return nil end
    local existing = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
    if existing then return existing end
    return wait_for_child_safe(char, "HumanoidRootPart", time_out)
        or wait_for_child_safe(char, "UpperTorso", time_out)
        or wait_for_child_safe(char, "Torso", time_out)
end

local function get_http()
	local candidates = {
		request,
		http_request,
		syn and syn.request,
		http and http.request,
		fluxus and fluxus.request,
	}
	for _, fn in ipairs(candidates) do
		if fn and typeof(fn) == "function" then
			return fn
		end
	end
	return nil
end

local http_requesting = get_http()
local gitlab_base   = "https://gitlab.com/flames2431233/Starter/-/raw/main/"
local codeberg_base = "https://codeberg.org/talkinboutlol/FlamesHub/raw/branch/main/"
local github_base   = "https://raw.githubusercontent.com/EnterpriseExperience/Flames_Hub_Games/main/"
local function fetch_raw(url)
	if not http_requesting then return nil end
	if not url or typeof(url) ~= "string" or url == "" then return nil end
	local ok, res = pcall(http_requesting, { Url = url, Method = "GET" })
	if not ok or type(res) ~= "table" then return nil end
	local status = res.StatusCode or res.statusCode or res.status or res.Status
	local body = res.Body or res.body or res.Response or res.response
	if type(status) ~= "number" or status ~= 200 then return nil end
	if type(body) ~= "string" or body == "" then return nil end
	return body
end

local function try_chain(urls)
	for _, url in ipairs(urls) do
		local body = fetch_raw(url)
		if body then return body, url end
	end
	return nil, nil
end

local function build_chain(relative_path, extras)
	local chain = {
		gitlab_base   .. relative_path,
		codeberg_base .. relative_path,
		github_base   .. relative_path,
	}
	if type(extras) == "table" then
		for _, v in ipairs(extras) do
			chain[#chain + 1] = v
		end
	end
	return chain
end

local function load_str_chain(chain, label)
	local tag = type(label) == "string" and label or "load_str_chain"
	if not http_requesting then
		local src, _ = try_chain(chain)
		if not src then
			for _, url in ipairs(chain) do
				local fn, compile_err = loadstring(url)
				if not fn then
					warn(tag .. ": loadstring failed — " .. tostring(compile_err))
					continue
				end
				local run_ok, run_err = pcall(fn)
				if not run_ok then
					warn(tag .. ": runtime error -> " .. tostring(run_err))
				else
					return
				end
			end
			warn(tag .. ": all sources exhausted")
			return
		end
		local fn, compile_err = loadstring(src)
		if not fn then
			warn(tag .. ": compile error -> " .. tostring(compile_err))
			return
		end
		local run_ok, run_err = pcall(fn)
		if not run_ok then warn(tag .. ": runtime error -> " .. tostring(run_err)) end
		return
	end
	local src, hit_url = try_chain(chain)
	if not src then
		warn(tag .. ": all sources exhausted")
		return
	end
	local fn, compile_err = loadstring(src)
	if not fn then
		warn(tag .. ": compile error from " .. tostring(hit_url) .. " -> " .. tostring(compile_err))
		return
	end
	local run_ok, run_err = pcall(fn)
	if not run_ok then
		warn(tag .. ": runtime error -> " .. tostring(run_err))
	end
end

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

local fullbright_enabled = false
local graphics_enhancer_active = false
local graphics_enhancer_original = nil
local _graphics_enhancer_instances = nil
local night_enhancer_active = false
local night_enhancer_original = nil
local _night_enhancer_instances = nil
local lighting_connections = {}
local Toggle_Night_Enhancer
local Toggle_Graphics_Enhancer
local function lconnect(tag, conn)
	if lighting_connections[tag] then
		pcall(function() lighting_connections[tag]:Disconnect() end)
	end
	lighting_connections[tag] = conn
end

local function ldisconnect(tag)
	if lighting_connections[tag] then
		pcall(function() lighting_connections[tag]:Disconnect() end)
		lighting_connections[tag] = nil
	end
end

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

local function fullbright_toggle(state)
	fullbright_enabled = state
	if state then
		Lighting.ClockTime = 14
		Lighting.Brightness = 3
		Lighting.Ambient = Color3.fromRGB(255, 255, 255)
		lconnect("day_time_cap", Lighting:GetPropertyChangedSignal("ClockTime"):Connect(function()
			if fullbright_enabled and Lighting.ClockTime ~= 14 then Lighting.ClockTime = 14 end
		end))
		lconnect("full_bright_cap", Lighting:GetPropertyChangedSignal("Brightness"):Connect(function()
			if fullbright_enabled and Lighting.Brightness ~= 3 then Lighting.Brightness = 3 end
		end))
		lconnect("full_bright_ambient", Lighting:GetPropertyChangedSignal("Ambient"):Connect(function()
			if fullbright_enabled and Lighting.Ambient ~= Color3.fromRGB(255, 255, 255) then Lighting.Ambient = Color3.fromRGB(255, 255, 255) end
		end))
	else
		ldisconnect("day_time_cap")
		ldisconnect("full_bright_cap")
		ldisconnect("full_bright_ambient")
		Lighting.Brightness = 1
		Lighting.Ambient = Color3.fromRGB(70, 70, 70)
	end
end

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
	sky.Name                 = "GFX_Sky"
	sky.SunAngularSize       = preset.sky_sun_angular_size
	sky.MoonAngularSize      = preset.sky_moon_angular_size
	sky.StarCount            = preset.sky_star_count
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
	lconnect("gfx_clock", Lighting:GetPropertyChangedSignal("ClockTime"):Connect(function()
		if graphics_enhancer_active and Lighting.ClockTime ~= preset.ClockTime then
			Lighting.ClockTime = preset.ClockTime
		end
	end))
	lconnect("gfx_bright", Lighting:GetPropertyChangedSignal("Brightness"):Connect(function()
		if graphics_enhancer_active and Lighting.Brightness ~= preset.Brightness then
			Lighting.Brightness = preset.Brightness
		end
	end))
	lconnect("gfx_ambient", Lighting:GetPropertyChangedSignal("Ambient"):Connect(function()
		if graphics_enhancer_active and Lighting.Ambient ~= preset.Ambient then
			Lighting.Ambient = preset.Ambient
		end
	end))
	lconnect("gfx_outdooramb", Lighting:GetPropertyChangedSignal("OutdoorAmbient"):Connect(function()
		if graphics_enhancer_active and Lighting.OutdoorAmbient ~= preset.OutdoorAmbient then
			Lighting.OutdoorAmbient = preset.OutdoorAmbient
		end
	end))
	lconnect("gfx_fogend", Lighting:GetPropertyChangedSignal("FogEnd"):Connect(function()
		if graphics_enhancer_active and Lighting.FogEnd ~= preset.FogEnd then
			Lighting.FogEnd = preset.FogEnd
		end
	end))
end

local function Unlock_Properties()
	ldisconnect("gfx_clock")
	ldisconnect("gfx_bright")
	ldisconnect("gfx_ambient")
	ldisconnect("gfx_outdooramb")
	ldisconnect("gfx_fogend")
end

local function Restore_Original()
	local orig = graphics_enhancer_original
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

Toggle_Graphics_Enhancer = function(state)
	if fullbright_enabled then fullbright_toggle(false) end
	if night_enhancer_active then Toggle_Night_Enhancer(false) end
	if state == graphics_enhancer_active then return false, "already_in_requested_state" end
	if state then
		graphics_enhancer_original  = Capture_Original()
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
		_graphics_enhancer_instances = Build_Effects()
		Lock_Properties()
		graphics_enhancer_active = true
	else
		Unlock_Properties()
		Kill_Existing_Effects()
		Restore_Original()
		_graphics_enhancer_instances = nil
		graphics_enhancer_original  = nil
		graphics_enhancer_active    = false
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
	return { bloom = bloom, sun = sun, blur = blur, atmo = atmo, sky = sky }
end

local function Night_Lock_Properties()
	lconnect("night_clock", Lighting:GetPropertyChangedSignal("ClockTime"):Connect(function()
		if night_enhancer_active and Lighting.ClockTime ~= night_preset.ClockTime then
			Lighting.ClockTime = night_preset.ClockTime
		end
	end))
	lconnect("night_bright", Lighting:GetPropertyChangedSignal("Brightness"):Connect(function()
		if night_enhancer_active and Lighting.Brightness ~= night_preset.Brightness then
			Lighting.Brightness = night_preset.Brightness
		end
	end))
	lconnect("night_ambient", Lighting:GetPropertyChangedSignal("Ambient"):Connect(function()
		if night_enhancer_active and Lighting.Ambient ~= night_preset.Ambient then
			Lighting.Ambient = night_preset.Ambient
		end
	end))
	lconnect("night_outdooramb", Lighting:GetPropertyChangedSignal("OutdoorAmbient"):Connect(function()
		if night_enhancer_active and Lighting.OutdoorAmbient ~= night_preset.OutdoorAmbient then
			Lighting.OutdoorAmbient = night_preset.OutdoorAmbient
		end
	end))
	lconnect("night_fogend", Lighting:GetPropertyChangedSignal("FogEnd"):Connect(function()
		if night_enhancer_active and Lighting.FogEnd ~= night_preset.FogEnd then
			Lighting.FogEnd = night_preset.FogEnd
		end
	end))
end

local function Night_Unlock_Properties()
	ldisconnect("night_clock")
	ldisconnect("night_bright")
	ldisconnect("night_ambient")
	ldisconnect("night_outdooramb")
	ldisconnect("night_fogend")
end

local function Night_Restore_Original()
	local orig = night_enhancer_original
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

Toggle_Night_Enhancer = function(state)
	if fullbright_enabled then
		fullbright_toggle(false)
	end
	if graphics_enhancer_active then
		Toggle_Graphics_Enhancer(false)
	end
	if state == night_enhancer_active then return false, "already_in_requested_state" end
	if state then
		night_enhancer_original       = Night_Capture_Original()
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
		_night_enhancer_instances = Night_Build_Effects()
		Night_Lock_Properties()
		night_enhancer_active = true
	else
		Night_Unlock_Properties()
		Night_Kill_Effects()
		Night_Restore_Original()
		_night_enhancer_instances = nil
		night_enhancer_original  = nil
		night_enhancer_active    = false
	end
	return true
end

local noclip_connection = nil
local noclip_parts = {}
local function Noclip(state)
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

local manifest_chain = build_chain("Assets/manifest.json")
local function load_manifest()
	local src, hit_url = try_chain(manifest_chain)
	if not src then
		warn("load_manifest: all sources exhausted")
		return {}
	end
	local ok, decoded = pcall(function() return HttpService:JSONDecode(src) end)
	if not ok or type(decoded) ~= "table" then
		warn("load_manifest: JSON decode failed from " .. tostring(hit_url))
		return {}
	end
	return decoded
end

local function Notify(type, text, duration) Notification_Library.send(tostring(type), tostring(text), tonumber(duration) or 5) end
local GamesPage = Window:Page({
	Name = "Games",
	Icon = "rbxassetid://7368471234",
	Columns = 2,
})

local InformationPage = Window:Page({
	Name = "Information",
	Icon = "rbxassetid://7368471234",
	Columns = 2,
})

local Extras = Window:Page({
	Name = "Extra",
	Icon = "rbxassetid://7368471234",
	Columns = 2,
})

local UI = Window:Page({
	Name = "UI",
	Icon = "rbxassetid://7368471234",
	Columns = 2,
})

local SupportedExperiencesSection = GamesPage:Section({
	Name = "Supported Experiences",
	Side = 1,
})

local InformationSection = InformationPage:Section({
	Name = "Information",
	Side = 1,
})

local ExtrasSection = Extras:Section({
	Name = "Universal",
	Side = 1,
})

local UISection = UI:Section({
	Name = "UI",
	Side = 1,
})

function Destroy_UI()
	getgenv().Flames_Hub_Base_Loader_Currently_Shown = false
	pcall(function() Midnight:Unload() end)
	pcall(function() Window:Destroy() end)
end

ExtrasSection:Button():Add("Infinite Premium", function()
    if getgenv().IY_LOADED then return end
    if getgenv().GET_LOADED_IY then return end
	loadstring(game:HttpGet("https://gitlab.com/flames2431233/Starter/-/raw/main/Extra/Infinite_Premium.lua?ref_type=heads"))()
end)

ExtrasSection:Button():Add("Infinite Yield", function()
    if getgenv().IY_LOADED then return end
    if getgenv().GET_LOADED_IY then return end
	loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
end)

ExtrasSection:Button():Add("System Broken", function()
    if getgenv().GUI_Loaded then return end
    wait(0.1)
    loadstring(game:HttpGet("https://pastefy.app/ZgwI6EWA/raw"))()
end)

ExtrasSection:Button():Add("Statistics GUI", function()
	if getgenv().performance_stats then return end
	loadstring(game:HttpGet("https://pastefy.app/nq0BT17K/raw"))()
end)

ExtrasSection:Button():Add("Emotes Menu", function()
	if not UserInputService.TouchEnabled then
		Notify("Success", "Press F to toggle.", 3)
	else
		Notify("Success", "Toggle with the 'F' button on the left side of your screen.", 3)
	end
	loadstring(game:HttpGet("https://pastefy.app/9DOf2pjW/raw"))()
end)

local manifest = load_manifest()
for name, data in pairs(manifest) do
	SupportedExperiencesSection:Button({
	Name = name,
	}):Add(name, function()
		local current = game.PlaceId
		local match = false
		if type(data.id) == "table" then
			for _, id in ipairs(data.id) do if id == current then match = true; break end end
		else
			match = data.id == current
		end
		if not match then
			Notify("Error", "You are not in " .. name .. ".", 5)
			return
		end
		load_str_chain(build_chain(data.path), name)
		Destroy_UI()
	end)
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
    new_wait(0.1)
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

ExtrasSection:Toggle({
Name = "Noclip",
Flag = "Noclip_Toggle_UI",
Default = false,
Callback = function(Value)
    Noclip(Value)
end,})

local fly_bypass_connections = {}
local function disable_signal_conns(instance, signal_string)
	local signal = instance[signal_string]
	if typeof(signal) == "RBXScriptSignal" then
		for _, conn in ipairs(signal_connections(signal)) do
			pcall(function() conn:Disable() end)
		end
	end
end

local function patch_char(char)
	disable_signal_conns(char, "DescendantAdded")
	local c = char or speaker.Character or get_char(speaker)
	if not c or not c:IsDescendantOf(game or Workspace) then return end
	local root = c and c:FindFirstChild("HumanoidRootPart") or get_root(speaker)
	if root and root.Parent then disable_signal_conns(root, "DescendantAdded") end
	for _, v in ipairs(char:GetDescendants()) do disable_signal_conns(v, "ChildAdded") end
end

local function apply_patch(character) patch_char(character) end
local function stop_fly_bypass()
	for _, conn in fly_bypass_connections do
		pcall(function() conn:Disconnect() end)
	end
	table.clear(fly_bypass_connections)
end

local function start_fly_bypass()
	stop_fly_bypass()
	local c = speaker.Character or get_char(speaker)
	if c and c:IsDescendantOf(game or Workspace) then
		task.spawn(apply_patch, c)
	else
		repeat task.wait() until speaker.Character and speaker.Character:FindFirstChild("HumanoidRootPart")
		apply_patch(c)
	end
	local char_connection = speaker.CharacterAdded:Connect(apply_patch)
	table.insert(fly_bypass_connections, char_connection)
end

if hookmetamethod and typeof(hookmetamethod) == "function" then
    ExtrasSection:Button():Add("WalkSpeed Bypass (Metatables)", function()
        local hooks = {
            walkspeed = StarterPlayer.CharacterWalkSpeed or 16,
            jumppower = StarterPlayer.CharacterJumpPower or 50,
            jumpheight = StarterPlayer.CharacterJumpHeight or 7
        }
        local index
        local newindex
        index = hookmetamethod(game,"__index",function(self,property)
            if not checkcaller() and self:IsA("Humanoid") and self:IsDescendantOf(speaker.Character) and hooks[property:lower()] then return hooks[property:lower()] end
            return index(self,property)
        end)

        newindex = hookmetamethod(game,"__newindex",function(self,property,value)
            if not checkcaller() and self:IsA("Humanoid") and self:IsDescendantOf(speaker.Character) and hooks[property:lower()] then return value end
            return newindex(self,property,value)
        end)
    end)
end

if signal_connections and typeof(signal_connections) == "function" then
    ExtrasSection:Button():Add("WalkSpeed Bypass (GetConnections)", function()
        local c = speaker.Character or get_char(speaker)
        if not c or not c:IsDescendantOf(game or Workspace) then return end
        local h = c and c:FindFirstChildOfClass("Humanoid") or c and c:FindFirstChildWhichIsA("Humanoid") or get_human(c)
        for _, v in pairs(getconnections(h:GetPropertyChangedSignal("WalkSpeed"))) do v:Disable() end
    end)

    ExtrasSection:Toggle({
    Name = "Fly Bypass (GetConnections)",
    Flag = "Fly_Bypass_Toggle_UI",
    Default = false,
    Callback = function(Value)
        if Value then start_fly_bypass() else stop_fly_bypass() end
    end,})
end

ExtrasSection:Button():Add("DayTime", function()
    Lighting.ClockTime = 14
end)

ExtrasSection:Button():Add("NightTime", function()
    Lighting.ClockTime = 1
end)

ExtrasSection:Slider({
Name = "ClockTime",
Flag = "ClockTimeSliderUI",
Min = 0,
Max = 24,
Default = Lighting.ClockTime or 14,
Decimals = 1,
Suffix = "%",
Callback = function(t)
    Lighting.ClockTime = t
end,})

ExtrasSection:Slider({
Name = "Brightness",
Flag = "BrightnessSliderUI",
Min = 0,
Max = 50,
Default = Lighting.Brightness or 14,
Decimals = 1,
Suffix = "%",
Callback = function(t)
    Lighting.Brightness = t
end,})

local Ambient_Label = ExtrasSection:Label("Ambient ColorPicker")
Ambient_Label:Colorpicker({
Flag = "Ambient",
Default = Lighting.Ambient or Color3.fromRGB(0, 0, 0),
Callback = function(Color)
    Lighting.Ambient = Color
end,})

ExtrasSection:Toggle({
Name = "Fullbright",
Flag = "Fullbright_Toggle_UI",
Default = false,
Callback = function(Value)
	fullbright_toggle(Value)
end,})

ExtrasSection:Toggle({
Name = "Graphics Enhancer",
Flag = "Graphics_Enhancer_Toggle_UI",
Default = false,
Callback = function(Value)
	Toggle_Graphics_Enhancer(Value)
end,})

ExtrasSection:Toggle({
Name = "Night Enhancer",
Flag = "Night_Enhancer_Toggle_UI",
Default = false,
Callback = function(Value)
	Toggle_Night_Enhancer(Value)
end,})

UISection:Button():Add("Destroy UI", function()
	getgenv().Flames_Hub_Base_Loader_Currently_Shown = false
	pcall(function() Midnight:Unload() end)
	pcall(function() Window:Destroy() end)
end)

local Main_Color_Label = UISection:Label("Main UI Color")
Main_Color_Label:Colorpicker({
Flag = "MainUIColor",
Default = Color3.fromRGB(30, 30, 30),
Callback = function(Color)
	Window:SetMainColor(Color)
end,})

UISection:Label("Menu Keybind"):Keybind({
Flag = "MenuKeybindUI",
Default = Enum.KeyCode.RightShift,
Mode = "Toggle",
Callback = function()
	Midnight:SetMenuKeybind(Midnight.Flags["MenuKeybindUI"].Key)
end,})

local Theme_Names = {}
for Name in Midnight.Themes do table.insert(Theme_Names, Name) end
table.sort(Theme_Names)
UISection:Dropdown({
Name = "Theme",
Flag = "ThemeDropdownUI",
Items = Theme_Names,
Default = "Default",
Callback = function(Value)
	local Theme = Midnight.Themes[Value]
	if not Theme then return end
	for Key, Color in Theme do
		Midnight:ChangeTheme(Key, Color)
	end
end,})