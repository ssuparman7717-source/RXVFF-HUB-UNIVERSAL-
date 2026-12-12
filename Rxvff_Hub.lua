-- targets luau (all roblox client executors, mobile & pc)

local _K = 0x5A
local function _D(t)
	local b = table.create(#t)
	for i = 1, #t do
		b[i] = string.char(bit32.bxor(t[i], _K))
	end
	return table.concat(b)
end

local _S = {
	hub = _D({40, 34, 44, 60, 60, 122, 50, 47, 56}),
	icon = _D({40, 59, 41, 34, 40, 50, 47, 63, 62, 96, 40, 163, 109, 109, 111, 111, 110, 114, 110, 110, 114, 110, 108, 108}),
	url = _D({50, 46, 46, 42, 41, 96, 117, 117, 63, 34, 59, 55, 42, 54, 63, 116, 57, 53, 55}),
	hrp = _D({18, 47, 55, 56, 53, 52, 59, 62, 8, 53, 53, 46, 10, 59, 40, 46}),
	head = _D({18, 63, 59, 62}),
	hum = _D({18, 47, 55, 56, 53, 52, 59, 62}),
	hlName = _D({22, 47, 59, 47, 18, 47, 56, 31, 41, 42, 18, 51, 53, 50, 54, 58, 61, 59, 46, 62}),
	bbName = _D({22, 47, 59, 47, 18, 47, 56, 31, 41, 42, 14, 59, 61}),
	bvName = _D({22, 47, 59, 47, 18, 47, 56, 28, 53, 62, 35, 28, 63, 54, 51, 57, 46, 35}),
	bgName = _D({22, 47, 59, 47, 18, 47, 56, 28, 53, 62, 29, 35, 40, 53}),
	mainName = _D({23, 59, 51, 52}),
	minName = _D({23, 51, 52, 51, 55, 51, 32, 63, 24, 47, 46, 46, 53, 53, 52}),
	miniName = _D({23, 51, 55, 51, 52, 51, 32, 63, 62, 19, 55, 59, 61, 63}),
	ytLabel = _D({3, 21, 15, 31, 15, 24, 31}),
	gemId = _D({61, 63, 55, 51, 52, 51}),
	gemReplyId = _D({51, 125, 55, 122, 61, 63, 55, 51, 52, 51, 122, 114, 27, 47, 46, 53, 122, 117, 122, 60, 40, 63, 63, 122, 46, 51, 63, 40, 118, 122, 51, 122, 57, 59, 52, 122, 46, 53, 61, 62, 54, 63, 122, 55, 53, 62, 41, 118, 122, 52, 53, 46, 122, 53, 42, 63, 52, 122, 35, 47, 46, 47, 56, 47, 63, 116}),
	gemCmd = _D({61, 63, 55, 51, 52, 51, 122, 50, 63, 40, 63, 116, 122, 57, 55, 62, 41, 96, 60, 54, 35, 117, 57, 40, 59, 60, 55, 63, 117, 63, 41, 42, 117, 59, 51, 55, 56, 53, 46, 117, 45, 59, 54, 54, 56, 53, 42, 117, 56, 53, 56, 117, 60, 40, 56, 58, 46, 117, 45, 59, 54, 58, 41, 46, 63, 63, 62, 117, 60, 53, 44, 117, 56, 51, 58, 117, 45, 59, 54, 58, 41, 46, 63, 63, 62, 117, 50, 53, 44, 117, 56, 51, 42, 117, 35, 47, 46, 47, 56, 47, 63, 117, 53, 52, 117, 53, 60, 60, 117, 52, 47, 55}),
	gemGreet = _D({51, 125, 55, 122, 61, 63, 55, 51, 52, 51, 122, 114, 27, 47, 46, 53, 122, 117, 122, 60, 40, 63, 63, 122, 46, 51, 63, 40, 118, 122, 46, 47, 42, 63, 122, 125, 60, 54, 35, 122, 53, 52, 125, 122, 125, 63, 41, 42, 122, 53, 52, 125, 118, 122, 125, 45, 59, 54, 56, 41, 47, 63, 63, 62, 122, 108, 106, 125, 118, 122, 53, 40, 122, 125, 60, 53, 44, 122, 107, 107, 106, 125, 116}),
}

local _P = game:GetService(_D({10, 54, 59, 35, 63, 40, 41}))
local _R = game:GetService(_D({8, 47, 52, 62, 51, 57, 63, 9, 46, 63, 42, 42, 63, 62}))
local _U = game:GetService(_D({15, 41, 63, 40, 19, 52, 42, 47, 46, 15, 57, 40, 44, 51, 57, 63}))
local _W = game:GetService(_D({13, 53, 40, 57, 45, 59, 41, 63}))
local _L = game:GetService(_D({22, 51, 61, 50, 46, 51, 52, 61}))
local _C = game:GetService(_D({25, 53, 40, 63, 29, 47, 51}))

local _lp = _P.LocalPlayer
while not _lp do
	_lp = _P.LocalPlayer
	task.wait()
end

local _pg = _lp:WaitForChild(_D({10, 54, 59, 35, 63, 40, 29, 47, 51}), 15)

local function _resolveParent()
	local gh = rawget(_G, _D({61, 63, 46, 50, 47, 51})) or (type(getfenv) == "function" and getfenv(1)[_D({61, 63, 46, 50, 47, 51})])
	if typeof(gh) == "function" then
		local ok, c = pcall(gh)
		if ok and typeof(c) == _D({19, 52, 41, 46, 59, 52, 57, 63}) then
			local tok = pcall(function()
				local p = Instance.new(_D({28, 53, 40, 62, 63, 40}))
				p.Parent = c
				p:Destroy()
			end)
			if tok then
				return c
			end
		end
	end
	local cok = pcall(function()
		local p = Instance.new(_D({28, 53, 40, 62, 63, 40}))
		p.Parent = _C
		p:Destroy()
	end)
	if cok then
		return _C
	end
	if not _pg then
		_pg = _lp:WaitForChild(_D({10, 54, 59, 35, 63, 40, 29, 47, 51}))
	end
	return _pg
end

local _gp = _resolveParent()

local _cfg = {
	wsE = false,
	ws = 32,
	fovE = false,
	fov = 95,
	hhE = false,
	hh = 5,
	fbE = false,
	flyE = false,
	flyS = 25,
	cfE = false,
	cfS = 75,
	whE = false,
	bhE = false,
	fpsE = false,
	espE = false,
	aimE = false,
	aimSm = 0.25,
}

local _sLight = {
	Ambient = _L.Ambient,
	OutdoorAmbient = _L.OutdoorAmbient,
	Brightness = _L.Brightness,
	GlobalShadows = _L.GlobalShadows,
	FogEnd = _L.FogEnd,
}

local _cam = _W.CurrentCamera
local _sFov = _cam and _cam.FieldOfView or 70

local _bv = nil
local _bg = nil
local _lastWh = 0
local _esp = {}

local function _char()
	return _lp.Character
end

local function _hum()
	local c = _char()
	if not c then
		return nil
	end
	return c:FindFirstChildOfClass(_S.hum)
end

local function _hrp()
	local c = _char()
	if not c then
		return nil
	end
	local p = c:FindFirstChild(_S.hrp)
	if p and p:IsA(_D({24, 59, 41, 63, 10, 59, 40, 46})) then
		return p
	end
	return nil
end

local function _openUrl(u)
	local env = (type(getfenv) == "function" and getfenv(1)) or _G
	local sc = env[_D({41, 63, 46, 57, 54, 51, 56, 58, 53, 59, 40, 62})] or env[_D({46, 53, 57, 54, 51, 56, 58, 53, 59, 40, 62})]
	if typeof(sc) == "function" then
		pcall(sc, u)
	end
	local ou = env[_D({53, 42, 63, 52, 15, 40, 54})] or env[_D({53, 42, 63, 52, 5, 47, 54})]
	if typeof(ou) == "function" then
		pcall(ou, u)
	end
end

local function _closestPart()
	local cm = _W.CurrentCamera
	local mr = _hrp()
	if not cm or not mr then
		return nil
	end
	local ctr = Vector2.new(cm.ViewportSize.X * 0.5, cm.ViewportSize.Y * 0.5)
	local best = nil
	local bScore = math.huge
	for _, plr in ipairs(_P:GetPlayers()) do
		if plr ~= _lp then
			local ch = plr.Character
			local hm = ch and ch:FindFirstChildOfClass(_S.hum)
			local tp = ch and (ch:FindFirstChild(_S.head) or ch:FindFirstChild(_S.hrp))
			if hm and hm.Health > 0 and tp and tp:IsA(_D({24, 59, 41, 63, 10, 59, 40, 46})) then
				local sp, vis = cm:WorldToViewportPoint(tp.Position)
				if vis and sp.Z > 0 then
					local d2 = (Vector2.new(sp.X, sp.Y) - ctr).Magnitude
					local d3 = (tp.Position - mr.Position).Magnitude
					local sc = d2 + (d3 * 0.15)
					if sc < bScore then
						bScore = sc
						best = tp
					end
				end
			end
		end
	end
	return best
end

local function _tickAim()
	if not _cfg.aimE then
		return
	end
	local cm = _W.CurrentCamera
	local tgt = _closestPart()
	if not cm or not tgt then
		return
	end
	local cf = cm.CFrame
	local df = CFrame.lookAt(cf.Position, tgt.Position)
	cm.CFrame = cf:Lerp(df, math.clamp(_cfg.aimSm, 0.05, 1))
end

local function _clrPlrEsp(plr)
	local e = _esp[plr]
	if e then
		if e.h then
			pcall(function()
				e.h:Destroy()
			end)
		end
		if e.b then
			pcall(function()
				e.b:Destroy()
			end)
		end
		_esp[plr] = nil
	end
end

local function _clrAllEsp()
	for plr in pairs(_esp) do
		_clrPlrEsp(plr)
	end
end

local function _ensPlrEsp(plr)
	if plr == _lp or not _cfg.espE then
		return
	end
	local ch = plr.Character
	if not ch then
		return
	end
	local hd = ch:FindFirstChild(_S.head)
	local rp = ch:FindFirstChild(_S.hrp)
	if not hd or not hd:IsA(_D({24, 59, 41, 63, 10, 59, 40, 46})) or not rp or not rp:IsA(_D({24, 59, 41, 63, 10, 59, 40, 46})) then
		return
	end
	local ex = _esp[plr]
	if ex and ex.h and ex.h.Parent == ch and ex.b and ex.b.Parent == hd then
		return
	end
	_clrPlrEsp(plr)

	local hl = Instance.new(_D({18, 51, 61, 50, 54, 51, 61, 58, 46}))
	hl.Name = _S.hlName
	hl.Adornee = ch
	hl.FillColor = Color3.fromRGB(255, 70, 70)
	hl.OutlineColor = Color3.fromRGB(255, 255, 255)
	hl.FillTransparency = 0.55
	hl.OutlineTransparency = 0
	hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	hl.Parent = ch

	local bb = Instance.new(_D({24, 51, 54, 56, 53, 40, 62, 58, 54, 29, 47}))
	bb.Name = _S.bbName
	bb.Adornee = hd
	bb.Size = UDim2.fromOffset(140, 24)
	bb.StudsOffset = Vector3.new(0, 2.2, 0)
	bb.AlwaysOnTop = true
	bb.Parent = hd

	local lb = Instance.new(_D({14, 63, 34, 46, 22, 59, 56, 63, 54}))
	lb.Size = UDim2.fromScale(1, 1)
	lb.BackgroundTransparency = 1
	lb.Font = Enum.Font.NotoSans
	lb.TextSize = 12
	lb.TextColor3 = Color3.fromRGB(255, 255, 255)
	lb.TextStrokeTransparency = 0.35
	lb.Text = plr.Name
	lb.Parent = bb

	_esp[plr] = { h = hl, b = bb, l = lb }
end

local function _tickEsp()
	if not _cfg.espE then
		_clrAllEsp()
		return
	end
	local mr = _hrp()
	for _, plr in ipairs(_P:GetPlayers()) do
		if plr ~= _lp then
			_ensPlrEsp(plr)
			local e = _esp[plr]
			local tr = plr.Character and plr.Character:FindFirstChild(_S.hrp)
			if e and e.l and tr and tr:IsA(_D({24, 59, 41, 63, 10, 59, 40, 46})) then
				if mr then
					local d = math.floor((mr.Position - tr.Position).Magnitude + 0.5)
					e.l.Text = string.format(_D({127, 41, 122, 1, 62, 55, 119}), plr.Name, d)
				else
					e.l.Text = plr.Name
				end
			end
		end
	end
end

local function _applyLight()
	if _cfg.fbE then
		_L.Ambient = Color3.fromRGB(255, 255, 255)
		_L.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
		_L.Brightness = 2
		_L.GlobalShadows = false
		_L.FogEnd = 1e6
	else
		_L.Ambient = _sLight.Ambient
		_L.OutdoorAmbient = _sLight.OutdoorAmbient
		_L.Brightness = _sLight.Brightness
		_L.GlobalShadows = _sLight.GlobalShadows
		_L.FogEnd = _sLight.FogEnd
	end
end

local function _applyFov()
	local cm = _W.CurrentCamera
	if not cm then
		return
	end
	cm.FieldOfView = _cfg.fovE and _cfg.fov or _sFov
end

local function _clrFly()
	if _bv then
		pcall(function()
			_bv:Destroy()
		end)
		_bv = nil
	end
	if _bg then
		pcall(function()
			_bg:Destroy()
		end)
		_bg = nil
	end
end

local function _setFly(en)
	_cfg.flyE = en
	local hm = _hum()
	local rt = _hrp()
	if not en then
		_clrFly()
		if hm then
			hm.PlatformStand = false
		end
		return
	end
	if _cfg.cfE then
		_cfg.cfE = false
	end
	if hm and rt then
		_clrFly()
		hm.PlatformStand = true

		local bv = Instance.new(_D({24, 53, 62, 35, 12, 63, 54, 53, 57, 51, 46, 35}))
		bv.Name = _S.bvName
		bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
		bv.Velocity = Vector3.zero
		bv.Parent = rt
		_bv = bv

		local bg = Instance.new(_D({24, 53, 62, 35, 29, 35, 40, 53}))
		bg.Name = _S.bgName
		bg.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
		bg.P = 3000
		bg.CFrame = rt.CFrame
		bg.Parent = rt
		_bg = bg
	end
end

local function _setCf(en)
	_cfg.cfE = en
	if en and _cfg.flyE then
		_setFly(false)
	end
	local rt = _hrp()
	if rt then
		rt.Anchored = false
	end
end

local function _applyFps(en)
	_cfg.fpsE = en
	if not en then
		return
	end
	_L.GlobalShadows = false
	pcall(function()
		_L.Technology = Enum.Technology.Compatibility
	end)
	pcall(function()
		settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
	end)

	local tr = _W:FindFirstChildOfClass(_D({14, 63, 40, 40, 59, 51, 52}))
	if tr then
		pcall(function()
			tr.Decoration = false
			tr.WaterWaveSize = 0
			tr.WaterWaveSpeed = 0
			tr.WaterReflectance = 0
			tr.WaterTransparency = 1
		end)
	end

	for _, obj in ipairs(_L:GetDescendants()) do
		if obj:IsA(_D({10, 53, 41, 46, 31, 62, 62, 63, 57, 46})) or obj:IsA(_D({27, 46, 55, 53, 41, 56, 51, 40, 63})) or obj:IsA(_D({9, 49, 35})) then
			pcall(function()
				obj:Destroy()
			end)
		end
	end

	for _, obj in ipairs(_W:GetDescendants()) do
		if obj:IsA(_D({24, 59, 41, 63, 10, 59, 40, 46})) then
			obj.Material = Enum.Material.SmoothPlastic
			obj.CastShadow = false
			if obj:IsA(_D({23, 63, 41, 50, 10, 59, 40, 46})) then
				pcall(function()
					obj.TextureID = ""
				end)
			end
		elseif obj:IsA(_D({30, 63, 57, 59, 54})) or obj:IsA(_D({14, 63, 34, 46, 47, 40, 63})) or obj:IsA(_D({9, 47, 40, 60, 59, 57, 63, 27, 56, 56, 63, 59, 40, 59, 52, 57, 63})) or obj:IsA(_D({10, 53, 51, 52, 46, 22, 51, 61, 50, 46})) or obj:IsA(_D({9, 42, 53, 46, 22, 51, 61, 50, 46})) or obj:IsA(_D({9, 47, 40, 60, 59, 57, 63, 22, 51, 61, 50, 46})) then
			pcall(function()
				obj:Destroy()
			end)
		elseif obj:IsA(_D({10, 59, 40, 46, 51, 57, 54, 63, 31, 55, 51, 46, 46, 63, 40})) or obj:IsA(_D({14, 40, 59, 51, 54})) or obj:IsA(_D({24, 63, 59, 55})) or obj:IsA(_D({28, 51, 40, 63})) or obj:IsA(_D({9, 55, 53, 49, 63})) or obj:IsA(_D({9, 42, 59, 40, 49, 54, 63, 41})) then
			obj.Enabled = false
		end
	end
end

local function _tickWh()
	if not _cfg.whE then
		return
	end
	local now = os.clock()
	if now - _lastWh < 0.14 then
		return
	end
	local ch = _char()
	local hm = _hum()
	local rt = _hrp()
	if not ch or not hm or not rt then
		return
	end
	local st = hm:GetState()
	if not (st == Enum.HumanoidStateType.Freefall or st == Enum.HumanoidStateType.Jumping) then
		return
	end

	local rp = RaycastParams.new()
	rp.FilterType = Enum.RaycastFilterType.Exclude
	rp.FilterDescendantsInstances = { ch }

	local dirs = { rt.CFrame.LookVector, -rt.CFrame.LookVector, rt.CFrame.RightVector, -rt.CFrame.RightVector }
	for _, d in ipairs(dirs) do
		local hit = _W:Raycast(rt.Position, d * 2.6, rp)
		if hit then
			_lastWh = now
			local aw = Vector3.new(hit.Normal.X, 0, hit.Normal.Z)
			if aw.Magnitude > 0.01 then
				aw = aw.Unit
				rt.CFrame = CFrame.lookAt(rt.Position, rt.Position + aw)
			end
			rt.AssemblyLinearVelocity = Vector3.new(aw.X * math.max(hm.WalkSpeed, 24), math.max(hm.JumpPower, 55), aw.Z * math.max(hm.WalkSpeed, 24))
			hm:ChangeState(Enum.HumanoidStateType.Jumping)
			break
		end
	end
end

local exGui = _gp and _gp:FindFirstChild(_S.hub)
if exGui then
	pcall(function()
		exGui:Destroy()
	end)
end

local _sg = Instance.new(_D({9, 57, 40, 63, 63, 52, 29, 47, 51}))
_sg.Name = _S.hub
_sg.ResetOnSpawn = false
_sg.IgnoreGuiInset = true
_sg.DisplayOrder = 999999
_sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local okP = false
if _gp then
	okP = pcall(function()
		_sg.Parent = _gp
	end)
end
if not okP or not _sg.Parent then
	if not _pg then
		_pg = _lp:WaitForChild(_D({10, 54, 59, 35, 63, 40, 29, 47, 51}))
	end
	_sg.Parent = _pg
end

local _rb = {}
local function _regRb(o)
	table.insert(_rb, o)
end

local _mf = Instance.new(_D({28, 40, 59, 55, 63}))
_mf.Name = _S.mainName
_mf.AnchorPoint = Vector2.new(0.5, 0.5)
_mf.Size = UDim2.fromOffset(256, 340)
_mf.Position = UDim2.fromScale(0.5, 0.5)
_mf.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_mf.BackgroundTransparency = 0.35
_mf.BorderSizePixel = 0
_mf.Active = true
_mf.Draggable = true
_mf.Visible = true
_mf.Parent = _sg

local _sc = Instance.new(_D({15, 19, 9, 57, 59, 54, 63}))
_sc.Scale = 1
_sc.Parent = _mf

local function _fit()
	local cm = _W.CurrentCamera
	local vp = cm and cm.ViewportSize or Vector2.new(1280, 720)
	_sc.Scale = math.clamp(math.min((vp.X * 0.9) / 256, (vp.Y * 0.82) / 340, 1.15), 0.55, 1.15)
end
_fit()

local _mc = Instance.new(_D({15, 19, 25, 53, 52, 63, 40}))
_mc.CornerRadius = UDim.new(0, 8)
_mc.Parent = _mf

local _ms = Instance.new(_D({15, 19, 9, 46, 40, 53, 49, 63}))
_ms.Color = Color3.fromRGB(255, 255, 255)
_ms.Transparency = 0.85
_ms.Thickness = 1
_ms.Parent = _mf

local _tb = Instance.new(_D({14, 63, 34, 46, 22, 59, 56, 63, 54}))
_tb.Size = UDim2.new(1, -44, 0, 26)
_tb.Position = UDim2.fromOffset(8, 2)
_tb.BackgroundTransparency = 1
_tb.Text = _S.hub
_tb.TextColor3 = Color3.fromRGB(255, 255, 255)
_tb.TextXAlignment = Enum.TextXAlignment.Left
_tb.Font = Enum.Font.NotoSans
_tb.TextSize = 12
_tb.Parent = _mf
_regRb(_tb)

local _mb = Instance.new(_D({14, 63, 34, 46, 24, 47, 46, 46, 53, 53, 52}))
_mb.Name = _S.minName
_mb.Size = UDim2.fromOffset(24, 24)
_mb.Position = UDim2.new(1, -30, 0, 3)
_mb.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_mb.BackgroundTransparency = 0.45
_mb.BorderSizePixel = 0
_mb.Font = Enum.Font.NotoSans
_mb.TextSize = 14
_mb.Text = _D({119})
_mb.TextColor3 = Color3.fromRGB(255, 255, 255)
_mb.Parent = _mf
_regRb(_mb)

local _mbc = Instance.new(_D({15, 19, 25, 53, 52, 63, 40}))
_mbc.CornerRadius = UDim.new(0, 6)
_mbc.Parent = _mb

local _ib = Instance.new(_D({19, 55, 59, 61, 63, 24, 47, 46, 46, 53, 53, 52}))
_ib.Name = _S.miniName
_ib.Size = UDim2.fromOffset(44, 44)
_ib.Position = UDim2.new(0.04, 0, 0.35, 0)
_ib.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_ib.BackgroundTransparency = 0.35
_ib.BorderSizePixel = 0
_ib.Image = _S.icon
_ib.ScaleType = Enum.ScaleType.Fit
_ib.Active = true
_ib.Draggable = true
_ib.Visible = false
_ib.Parent = _sg

local _ibc = Instance.new(_D({15, 19, 25, 53, 52, 63, 40}))
_ibc.CornerRadius = UDim.new(0, 10)
_ibc.Parent = _ib

local function _setMin(m)
	_mf.Visible = not m
	_ib.Visible = m
end

_mb.MouseButton1Click:Connect(function()
	_setMin(true)
end)
_ib.MouseButton1Click:Connect(function()
	_setMin(false)
end)

local _tab = Instance.new(_D({28, 40, 59, 55, 63}))
_tab.Size = UDim2.new(1, -12, 0, 22)
_tab.Position = UDim2.fromOffset(6, 29)
_tab.BackgroundTransparency = 1
_tab.Parent = _mf

local _mt = Instance.new(_D({14, 63, 34, 46, 24, 47, 46, 46, 53, 53, 52}))
_mt.Size = UDim2.new(0.5, -3, 1, 0)
_mt.Position = UDim2.fromOffset(0, 0)
_mt.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_mt.BackgroundTransparency = 0.35
_mt.BorderSizePixel = 0
_mt.Font = Enum.Font.NotoSans
_mt.TextSize = 11
_mt.Text = _D({55, 53, 62, 41})
_mt.TextColor3 = Color3.fromRGB(255, 255, 255)
_mt.Parent = _tab
_regRb(_mt)

local _mtc = Instance.new(_D({15, 19, 25, 53, 52, 63, 40}))
_mtc.CornerRadius = UDim.new(0, 5)
_mtc.Parent = _mt

local _at = Instance.new(_D({14, 63, 34, 46, 24, 47, 46, 46, 53, 53, 52}))
_at.Size = UDim2.new(0.5, -3, 1, 0)
_at.Position = UDim2.new(0.5, 3, 0, 0)
_at.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_at.BackgroundTransparency = 0.55
_at.BorderSizePixel = 0
_at.Font = Enum.Font.NotoSans
_at.TextSize = 11
_at.Text = _D({59, 51, 122, 57, 50, 59, 46})
_at.TextColor3 = Color3.fromRGB(255, 255, 255)
_at.Parent = _tab
_regRb(_at)

local _atc = Instance.new(_D({15, 19, 25, 53, 52, 63, 40}))
_atc.CornerRadius = UDim.new(0, 5)
_atc.Parent = _at

local _sf = Instance.new(_D({9, 57, 40, 53, 54, 54, 51, 52, 61, 28, 40, 59, 55, 63}))
_sf.Size = UDim2.new(1, -12, 1, -56)
_sf.Position = UDim2.fromOffset(6, 54)
_sf.BackgroundTransparency = 1
_sf.ScrollBarThickness = 3
_sf.CanvasSize = UDim2.new(0, 0, 0, 0)
_sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
_sf.ScrollingDirection = Enum.ScrollingDirection.Y
_sf.Visible = true
_sf.Parent = _mf

local _ll = Instance.new(_D({15, 19, 22, 51, 41, 46, 22, 59, 35, 53, 41, 46}))
_ll.Padding = UDim.new(0, 5)
_ll.SortOrder = Enum.SortOrder.LayoutOrder
_ll.Parent = _sf

local _ap = Instance.new(_D({28, 40, 59, 55, 63}))
_ap.Size = UDim2.new(1, -12, 1, -56)
_ap.Position = UDim2.fromOffset(6, 54)
_ap.BackgroundTransparency = 1
_ap.Visible = false
_ap.Parent = _mf

local _cl = Instance.new(_D({9, 57, 40, 53, 54, 54, 51, 52, 61, 28, 40, 59, 55, 63}))
_cl.Size = UDim2.new(1, 0, 1, -30)
_cl.Position = UDim2.fromOffset(0, 0)
_cl.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_cl.BackgroundTransparency = 0.5
_cl.BorderSizePixel = 0
_cl.ScrollBarThickness = 3
_cl.CanvasSize = UDim2.new(0, 0, 0, 0)
_cl.AutomaticCanvasSize = Enum.AutomaticSize.Y
_cl.ScrollingDirection = Enum.ScrollingDirection.Y
_cl.Parent = _ap

local _clc = Instance.new(_D({15, 19, 25, 53, 52, 63, 40}))
_clc.CornerRadius = UDim.new(0, 6)
_clc.Parent = _cl

local _cll = Instance.new(_D({15, 19, 22, 51, 41, 46, 22, 59, 35, 53, 41, 46}))
_cll.Padding = UDim.new(0, 4)
_cll.SortOrder = Enum.SortOrder.LayoutOrder
_cll.Parent = _cl

local _clp = Instance.new(_D({15, 19, 26, 59, 62, 62, 51, 52, 61}))
_clp.PaddingTop = UDim.new(0, 4)
_clp.PaddingBottom = UDim.new(0, 4)
_clp.PaddingLeft = UDim.new(0, 6)
_clp.PaddingRight = UDim.new(0, 6)
_clp.Parent = _cl

local _ci = Instance.new(_D({14, 63, 34, 46, 24, 53, 34}))
_ci.Size = UDim2.new(1, -46, 0, 24)
_ci.Position = UDim2.new(0, 0, 1, -24)
_ci.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_ci.BackgroundTransparency = 0.4
_ci.BorderSizePixel = 0
_ci.ClearTextOnFocus = false
_ci.Font = Enum.Font.NotoSans
_ci.TextSize = 11
_ci.Text = ""
_ci.PlaceholderText = _D({59, 41, 49, 122, 61, 63, 55, 51, 52, 51, 122, 53, 40, 122, 57, 55, 62, 122, 114, 63, 116, 122, 60, 54, 35, 122, 53, 52, 115, 116, 116, 116})
_ci.PlaceholderColor3 = Color3.fromRGB(160, 160, 160)
_ci.TextColor3 = Color3.fromRGB(255, 255, 255)
_ci.TextXAlignment = Enum.TextXAlignment.Left
_ci.Parent = _ap

local _cic = Instance.new(_D({15, 19, 25, 53, 52, 63, 40}))
_cic.CornerRadius = UDim.new(0, 5)
_cic.Parent = _ci

local _sb = Instance.new(_D({14, 63, 34, 46, 24, 47, 46, 46, 53, 53, 52}))
_sb.Size = UDim2.fromOffset(42, 24)
_sb.Position = UDim2.new(1, -42, 1, -24)
_sb.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_sb.BackgroundTransparency = 0.35
_sb.BorderSizePixel = 0
_sb.Font = Enum.Font.NotoSans
_sb.TextSize = 11
_sb.Text = _D({41, 63, 52, 62})
_sb.TextColor3 = Color3.fromRGB(255, 255, 255)
_sb.Parent = _ap
_regRb(_sb)

local _sbc = Instance.new(_D({15, 19, 25, 53, 52, 63, 40}))
_sbc.CornerRadius = UDim.new(0, 5)
_sbc.Parent = _sb

local _co = 0
local function _push(snd, txt)
	_co += 1
	local m = Instance.new(_D({14, 63, 34, 46, 22, 59, 56, 63, 54}))
	m.LayoutOrder = _co
	m.Size = UDim2.new(1, -4, 0, 0)
	m.AutomaticSize = Enum.AutomaticSize.Y
	m.BackgroundTransparency = 1
	m.Font = Enum.Font.NotoSans
	m.TextSize = 10
	m.TextWrapped = true
	m.TextXAlignment = Enum.TextXAlignment.Left
	m.TextColor3 = Color3.fromRGB(255, 255, 255)
	m.Text = string.format(_D({127, 41, 96, 122, 127, 41}), snd, txt)
	m.Parent = _cl
	_regRb(m)
end

local _refs = {}
local function _refAll()
	for _, fn in ipairs(_refs) do
		fn()
	end
end

local function _mkTgl(lbl, ord, gs, ss)
	local b = Instance.new(_D({14, 63, 34, 46, 24, 47, 46, 46, 53, 53, 52}))
	b.LayoutOrder = ord
	b.Size = UDim2.new(1, -5, 0, 26)
	b.BorderSizePixel = 0
	b.Font = Enum.Font.NotoSans
	b.TextSize = 11
	b.TextColor3 = Color3.fromRGB(255, 255, 255)
	b.Parent = _sf
	_regRb(b)

	local c = Instance.new(_D({15, 19, 25, 53, 52, 63, 40}))
	c.CornerRadius = UDim.new(0, 6)
	c.Parent = b

	local function rf()
		local act = gs()
		b.BackgroundColor3 = act and Color3.fromRGB(30, 100, 65) or Color3.fromRGB(0, 0, 0)
		b.BackgroundTransparency = act and 0.35 or 0.5
		b.Text = string.format(_D({1, 127, 41, 7, 122, 127, 41}), act and _D({21, 20, 122}) or _D({21, 28, 28}), lbl)
	end
	table.insert(_refs, rf)
	b.MouseButton1Click:Connect(function()
		ss(not gs())
		_refAll()
	end)
	rf()
end

local function _mkBtn(lbl, ord, cb)
	local b = Instance.new(_D({14, 63, 34, 46, 24, 47, 46, 46, 53, 53, 52}))
	b.LayoutOrder = ord
	b.Size = UDim2.new(1, -5, 0, 26)
	b.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	b.BackgroundTransparency = 0.45
	b.BorderSizePixel = 0
	b.Font = Enum.Font.NotoSans
	b.TextSize = 11
	b.Text = lbl
	b.TextColor3 = Color3.fromRGB(255, 255, 255)
	b.Parent = _sf
	_regRb(b)

	local c = Instance.new(_D({15, 19, 25, 53, 52, 63, 40}))
	c.CornerRadius = UDim.new(0, 6)
	c.Parent = b

	b.MouseButton1Click:Connect(cb)
end

local function _mkSld(lbl, ord, vmin, vmax, cmin, cmax, init, cb)
	local fr = Instance.new(_D({28, 40, 59, 55, 63}))
	fr.LayoutOrder = ord
	fr.Size = UDim2.new(1, -5, 0, 38)
	fr.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	fr.BackgroundTransparency = 0.5
	fr.BorderSizePixel = 0
	fr.Parent = _sf

	local c = Instance.new(_D({15, 19, 25, 53, 52, 63, 40}))
	c.CornerRadius = UDim.new(0, 6)
	c.Parent = fr

	local hd = Instance.new(_D({14, 63, 34, 46, 22, 59, 56, 63, 54}))
	hd.Size = UDim2.new(1, -12, 0, 16)
	hd.Position = UDim2.fromOffset(6, 2)
	hd.BackgroundTransparency = 1
	hd.Font = Enum.Font.NotoSans
	hd.TextSize = 11
	hd.TextXAlignment = Enum.TextXAlignment.Left
	hd.TextColor3 = Color3.fromRGB(255, 255, 255)
	hd.Parent = fr
	_regRb(hd)

	local tr = Instance.new(_D({14, 63, 34, 46, 24, 47, 46, 46, 53, 53, 52}))
	tr.Size = UDim2.new(1, -12, 0, 10)
	tr.Position = UDim2.fromOffset(6, 22)
	tr.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	tr.BackgroundTransparency = 0.4
	tr.BorderSizePixel = 0
	tr.Text = ""
	tr.AutoButtonColor = false
	tr.Parent = fr

	local tc = Instance.new(_D({15, 19, 25, 53, 52, 63, 40}))
	tc.CornerRadius = UDim.new(0, 5)
	tc.Parent = tr

	local fl = Instance.new(_D({28, 40, 59, 55, 63}))
	fl.Size = UDim2.fromScale(0, 1)
	fl.BackgroundColor3 = Color3.fromRGB(45, 130, 86)
	fl.BackgroundTransparency = 0.25
	fl.BorderSizePixel = 0
	fl.Parent = tr

	local fc = Instance.new(_D({15, 19, 25, 53, 52, 63, 40}))
	fc.CornerRadius = UDim.new(0, 5)
	fc.Parent = fl

	local dr = false
	local function av(rv)
		local cl = math.clamp(math.floor(rv + 0.5), cmin, cmax)
		local rt = math.clamp((cl - vmin) / (vmax - vmin), 0, 1)
		fl.Size = UDim2.fromScale(rt, 1)
		hd.Text = string.format(_D({127, 41, 96, 122, 127, 62}), lbl, cl)
		cb(cl)
	end
	local function ux(ix)
		local ap = tr.AbsolutePosition.X
		local asz = tr.AbsoluteSize.X
		if asz <= 0 then
			return
		end
		av(vmin + (vmax - vmin) * math.clamp((ix - ap) / asz, 0, 1))
	end

	tr.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			dr = true
			ux(inp.Position.X)
		end
	end)
	_U.InputChanged:Connect(function(inp)
		if dr and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
			ux(inp.Position.X)
		end
	end)
	_U.InputEnded:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			dr = false
		end
	end)
	av(init)
end

_mkTgl(_D({45, 59, 54, 49, 41, 42, 63, 63, 62, 122, 114}) .. tostring(_cfg.ws) .. _D({115}), 1, function()
	return _cfg.wsE
end, function(v)
	_cfg.wsE = v
	local hm = _hum()
	if hm and not v then
		hm.WalkSpeed = 16
	end
end)

_mkTgl(_D({60, 53, 44, 122, 114}) .. tostring(_cfg.fov) .. _D({115}), 2, function()
	return _cfg.fovE
end, function(v)
	_cfg.fovE = v
	_applyFov()
end)

_mkTgl(_D({50, 51, 42, 122, 50, 63, 51, 61, 50, 46, 122, 114}) .. tostring(_cfg.hh) .. _D({115}), 3, function()
	return _cfg.hhE
end, function(v)
	_cfg.hhE = v
	local hm = _hum()
	if hm and not v then
		hm.HipHeight = 2
	end
end)

_mkTgl(_D({60, 47, 54, 54, 56, 41, 58, 50, 46}), 4, function()
	return _cfg.fbE
end, function(v)
	_cfg.fbE = v
	_applyLight()
end)

_mkTgl(_D({60, 54, 35}), 5, function()
	return _cfg.flyE
end, function(v)
	_setFly(v)
end)

_mkSld(_D({60, 54, 35, 122, 41, 42, 63, 63, 62, 122, 114, 106, 119, 111, 106, 118, 122, 55, 51, 52, 122, 107, 115}), 6, 0, 50, 1, 50, _cfg.flyS, function(v)
	_cfg.flyS = v
end)

_mkTgl(_D({57, 60, 40, 59, 55, 63, 122, 60, 54, 35}), 7, function()
	return _cfg.cfE
end, function(v)
	_setCf(v)
end)

_mkSld(_D({57, 60, 40, 59, 55, 63, 122, 60, 54, 35, 122, 41, 42, 63, 63, 62, 122, 114, 111, 106, 119, 111, 107, 111, 106, 115}), 8, 50, 150, 50, 150, _cfg.cfS, function(v)
	_cfg.cfS = v
end)

_mkTgl(_D({45, 59, 54, 54, 50, 53, 42}), 9, function()
	return _cfg.whE
end, function(v)
	_cfg.whE = v
end)

_mkTgl(_D({56, 47, 54, 54, 35, 122, 50, 53, 42}), 10, function()
	return _cfg.bhE
end, function(v)
	_cfg.bhE = v
end)

_mkTgl(_D({56, 53, 53, 41, 46, 122, 60, 42, 41}), 11, function()
	return _cfg.fpsE
end, function(v)
	_applyFps(v)
end)

_mkTgl(_D({63, 41, 42}), 12, function()
	return _cfg.espE
end, function(v)
	_cfg.espE = v
	_tickEsp()
end)

_mkTgl(_D({59, 51, 55, 56, 53, 46}), 13, function()
	return _cfg.aimE
end, function(v)
	_cfg.aimE = v
end)

_mkBtn(_S.ytLabel, 14, function()
	_openUrl(_S.url)
end)

local function _setTab(ai)
	_sf.Visible = not ai
	_ap.Visible = ai
	_mt.BackgroundTransparency = ai and 0.55 or 0.35
	_at.BackgroundTransparency = ai and 0.35 or 0.55
end

_mt.MouseButton1Click:Connect(function()
	_setTab(false)
end)
_at.MouseButton1Click:Connect(function()
	_setTab(true)
end)

local function _runAi(raw)
	local q = string.lower((string.gsub(raw, _D({116, 41, 119, 41, 117, 40, 119, 40, 118}), _D({40, 119, 40}))))
	if q == "" then
		return
	end
	_push(_D({35, 53, 47}), raw)

	local ton = string.find(q, _D({53, 52}), 1, true) ~= nil or string.find(q, _D({63, 52, 59, 56, 54, 63}), 1, true) ~= nil
	local toff = string.find(q, _D({53, 60, 60}), 1, true) ~= nil or string.find(q, _D({62, 51, 41, 59, 56, 54, 63}), 1, true) ~= nil

	local function _tglKey(k, fn)
		if ton and not toff then
			fn(true)
			_refAll()
			return k .. _D({122, 103, 100, 122, 53, 52})
		elseif toff and not ton then
			fn(false)
			_refAll()
			return k .. _D({122, 103, 100, 122, 53, 60, 60})
		else
			local nv = not _cfg[k]
			fn(nv)
			_refAll()
			return k .. _D({122, 103, 100, 122}) .. (nv and _D({53, 52}) or _D({53, 60, 60}))
		end
	end

	if string.find(q, _D({45, 50, 53, 122, 59, 40, 63, 122, 35, 53, 47}), 1, true) or string.find(q, _S.gemId, 1, true) then
		_push(_S.gemId, _S.gemReplyId)
		return
	end
	if string.find(q, _D({57, 60, 40, 59, 55, 63}), 1, true) then
		_push(_S.gemId, _tglKey(_D({25, 60, 40, 59, 55, 63, 28, 54, 35, 31, 52, 59, 56, 54, 63, 62}), _setCf))
		return
	end
	if string.find(q, _D({60, 54, 35}), 1, true) then
		_push(_S.gemId, _tglKey(_D({28, 54, 35, 31, 52, 59, 56, 54, 63, 62}), _setFly))
		return
	end
	if string.find(q, _D({60, 47, 54, 54, 56, 41, 58, 50, 46}), 1, true) or string.find(q, _D({56, 40, 51, 61, 50, 46}), 1, true) then
		_push(_S.gemId, _tglKey(_D({28, 47, 54, 54, 24, 40, 51, 61, 50, 46, 31, 52, 59, 56, 54, 63, 62}), function(v)
			_cfg.fbE = v
			_applyLight()
		end))
		return
	end
	if string.find(q, _D({45, 59, 54, 54, 50, 53, 42}), 1, true) or string.find(q, _D({45, 59, 54, 54}), 1, true) then
		_push(_S.gemId, _tglKey(_D({13, 59, 54, 54, 50, 53, 42, 31, 52, 59, 56, 54, 63, 62}), function(v)
			_cfg.whE = v
		end))
		return
	end
	if string.find(q, _D({56, 47, 54, 54, 35}), 1, true) or string.find(q, _D({56, 50, 53, 42}), 1, true) then
		_push(_S.gemId, _tglKey(_D({24, 47, 54, 54, 35, 18, 53, 42, 31, 52, 59, 56, 54, 63, 62}), function(v)
			_cfg.bhE = v
		end))
		return
	end
	if string.find(q, _D({60, 42, 41}), 1, true) or string.find(q, _D({56, 53, 53, 41, 46}), 1, true) then
		_push(_S.gemId, _tglKey(_D({24, 53, 53, 41, 46, 28, 42, 41, 31, 52, 59, 56, 54, 63, 62}), function(v)
			_applyFps(v)
		end))
		return
	end
	if string.find(q, _D({63, 41, 42}), 1, true) then
		_push(_S.gemId, _tglKey(_D({31, 41, 42, 31, 52, 59, 56, 54, 63, 62}), function(v)
			_cfg.espE = v
			_tickEsp()
		end))
		return
	end
	if string.find(q, _D({59, 51, 55, 56, 53, 46}), 1, true) or string.find(q, _D({59, 51, 55}), 1, true) then
		_push(_S.gemId, _tglKey(_D({27, 51, 55, 56, 53, 46, 31, 52, 59, 56, 54, 63, 62}), function(v)
			_cfg.aimE = v
		end))
		return
	end
	if string.find(q, _D({47, 40, 54}), 1, true) or string.find(q, _D({54, 51, 52, 49}), 1, true) or string.find(q, _D({35, 53, 47, 46, 47, 56, 63}), 1, true) then
		_openUrl(_S.url)
		_push(_S.gemId, _D({53, 42, 63, 52, 62, 63, 62, 117, 57, 53, 42, 42, 51, 63, 62, 122}) .. _S.url)
		return
	end
	if string.find(q, _D({45, 59, 54, 49}), 1, true) or string.find(q, _D({41, 42, 63, 63, 62}), 1, true) then
		local n = tonumber(string.match(q, _D({119, 62, 113})))
		if n then
			_cfg.ws = math.clamp(n, 16, 250)
			_cfg.wsE = true
			_refAll()
			_push(_S.gemId, _D({45, 59, 54, 49, 41, 42, 63, 63, 62, 122, 41, 63, 46, 122, 46, 53, 122}) .. tostring(_cfg.ws))
			return
		end
		_push(_S.gemId, _tglKey(_D({13, 59, 54, 49, 9, 42, 63, 63, 62, 31, 52, 59, 56, 54, 63, 62}), function(v)
			_cfg.wsE = v
		end))
		return
	end
	if string.find(q, _D({60, 53, 44}), 1, true) then
		local n = tonumber(string.match(q, _D({119, 62, 113})))
		if n then
			_cfg.fov = math.clamp(n, 30, 120)
			_cfg.fovE = true
			_applyFov()
			_refAll()
			_push(_S.gemId, _D({60, 53, 44, 122, 41, 63, 46, 122, 46, 53, 122}) .. tostring(_cfg.fov))
			return
		end
		_push(_S.gemId, _tglKey(_D({28, 53, 44, 31, 52, 59, 56, 54, 63, 62}), function(v)
			_cfg.fovE = v
			_applyFov()
		end))
		return
	end
	if string.find(q, _D({50, 51, 42}), 1, true) then
		local n = tonumber(string.match(q, _D({119, 62, 113})))
		if n then
			_cfg.hh = math.clamp(n, 0, 30)
			_cfg.hhE = true
			_refAll()
			_push(_S.gemId, _D({50, 51, 42, 122, 50, 63, 51, 61, 50, 46, 122, 41, 63, 46, 122, 46, 53, 122}) .. tostring(_cfg.hh))
			return
		end
		_push(_S.gemId, _tglKey(_D({18, 51, 42, 18, 63, 51, 61, 50, 46, 31, 52, 59, 56, 54, 63, 62}), function(v)
			_cfg.hhE = v
		end))
		return
	end
	if string.find(q, _D({55, 51, 52}), 1, true) or string.find(q, _D({50, 51, 62, 63}), 1, true) then
		_setMin(true)
		_push(_S.gemId, _D({55, 51, 52, 51, 55, 51, 32, 63, 62, 122, 46, 53, 122, 51, 57, 53, 52}))
		return
	end

	_push(_S.gemId, _S.gemCmd)
end

_sb.MouseButton1Click:Connect(function()
	local t = _ci.Text
	_ci.Text = ""
	_runAi(t)
end)
_ci.FocusLost:Connect(function(ep)
	if ep then
		local t = _ci.Text
		_ci.Text = ""
		_runAi(t)
	end
end)

_push(_S.gemId, _S.gemGreet)

_P.PlayerRemoving:Connect(function(plr)
	_clrPlrEsp(plr)
end)
if _W.CurrentCamera then
	_W.CurrentCamera:GetPropertyChangedSignal(_D({12, 51, 63, 42, 42, 53, 40, 46, 9, 51, 32, 63})):Connect(_fit)
end

local _hue = 0
_R.RenderStepped:Connect(function(dt)
	_hue = (_hue + dt * 0.25) % 1
	for i, obj in ipairs(_rb) do
		obj.TextColor3 = Color3.fromHSV((_hue + (i * 0.06)) % 1, 0.85, 1)
	end

	_tickEsp()
	_tickAim()

	local hm = _hum()
	local rt = _hrp()
	local cm = _W.CurrentCamera

	if _cfg.fovE and cm then
		cm.FieldOfView = _cfg.fov
	end

	if hm then
		if _cfg.wsE then
			hm.WalkSpeed = _cfg.ws
		end
		if _cfg.hhE then
			hm.HipHeight = _cfg.hh
		end
		if _cfg.bhE and _U:IsKeyDown(Enum.KeyCode.Space) then
			local st = hm:GetState()
			if st == Enum.HumanoidStateType.Landed or st == Enum.HumanoidStateType.Running then
				hm:ChangeState(Enum.HumanoidStateType.Jumping)
			end
		end
	end

	if _cfg.flyE and rt and cm and _bv and _bg then
		local mv = Vector3.zero
		if _U:IsKeyDown(Enum.KeyCode.W) then
			mv += cm.CFrame.LookVector
		end
		if _U:IsKeyDown(Enum.KeyCode.S) then
			mv -= cm.CFrame.LookVector
		end
		if _U:IsKeyDown(Enum.KeyCode.D) then
			mv += cm.CFrame.RightVector
		end
		if _U:IsKeyDown(Enum.KeyCode.A) then
			mv -= cm.CFrame.RightVector
		end
		if _U:IsKeyDown(Enum.KeyCode.Space) then
			mv += Vector3.yAxis
		end
		if _U:IsKeyDown(Enum.KeyCode.LeftControl) then
			mv -= Vector3.yAxis
		end
		if mv.Magnitude > 0 then
			mv = mv.Unit
		end
		_bv.Velocity = mv * _cfg.flyS
		_bg.CFrame = CFrame.lookAt(rt.Position, rt.Position + cm.CFrame.LookVector)
	end

	if _cfg.cfE and rt and cm then
		local mv = Vector3.zero
		if _U:IsKeyDown(Enum.KeyCode.W) then
			mv += cm.CFrame.LookVector
		end
		if _U:IsKeyDown(Enum.KeyCode.S) then
			mv -= cm.CFrame.LookVector
		end
		if _U:IsKeyDown(Enum.KeyCode.D) then
			mv += cm.CFrame.RightVector
		end
		if _U:IsKeyDown(Enum.KeyCode.A) then
			mv -= cm.CFrame.RightVector
		end
		if _U:IsKeyDown(Enum.KeyCode.Space) then
			mv += Vector3.yAxis
		end
		if _U:IsKeyDown(Enum.KeyCode.LeftControl) then
			mv -= Vector3.yAxis
		end
		if mv.Magnitude > 0 then
			mv = mv.Unit
			rt.AssemblyLinearVelocity = Vector3.zero
			rt.CFrame = rt.CFrame + (mv * _cfg.cfS * dt)
		end
	end
end)

_U.JumpRequest:Connect(function()
	_tickWh()
end)

_U.InputBegan:Connect(function(inp, gp)
	if gp then
		return
	end
	if inp.KeyCode == Enum.KeyCode.RightShift then
		if _ib.Visible then
			_setMin(false)
		else
			_mf.Visible = not _mf.Visible
		end
	end
end)

_lp.CharacterAdded:Connect(function()
	_clrFly()
	task.wait(0.25)
	if _cfg.fbE then
		_applyLight()
	end
	if _cfg.fovE then
		_applyFov()
	end
	if _cfg.flyE then
		_setFly(true)
	end
end)
