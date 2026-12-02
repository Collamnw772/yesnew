local ESP_VERSION = "6.0.0"

do
	local cloneref = (typeof(cloneref) == "function" and cloneref) or function(obj) return obj end
	local PlayersSvc = cloneref(game:GetService("Players"))
	local RunService = cloneref(game:GetService("RunService"))
	local Workspace = cloneref(game:GetService("Workspace"))
	local UserInputService = cloneref(game:GetService("UserInputService"))
	local GuiService = cloneref(game:GetService("GuiService"))
	local CoreGui = nil
	pcall(function() CoreGui = cloneref(game:GetService("CoreGui")) end)

	local genv = (typeof(getgenv) == "function" and getgenv()) or _G
	local LocalPlayer = PlayersSvc.LocalPlayer
	if not LocalPlayer then
		local t0 = os.clock()
		while not PlayersSvc.LocalPlayer and (os.clock() - t0) < 10 do
			task.wait(0.1)
		end
		LocalPlayer = PlayersSvc.LocalPlayer
	end

	local prevDestroy = rawget(genv, "ESP_Destroy")
	genv.ESP_Destroy = nil
	if type(prevDestroy) == "function" then
		pcall(prevDestroy)
	end
	local prevBind = rawget(genv, "ESP_RenderBindName")
	if type(prevBind) == "string" and prevBind ~= "" then
		pcall(function() RunService:UnbindFromRenderStep(prevBind) end)
	end
	genv.ESP_RenderBindName = nil
	genv.__ExternalESPStandalone = true

	local function getSafeRoot()
		if typeof(gethui) == "function" then
			local ok, res = pcall(gethui)
			if ok and typeof(res) == "Instance" then return res end
		end
		if typeof(CoreGui) == "Instance" then
			local ok = pcall(function()
				local f = Instance.new("Folder")
				f.Parent = CoreGui
				f:Destroy()
			end)
			if ok then return CoreGui end
		end
		if LocalPlayer then
			return LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 10)
		end
		return nil
	end

	local SafeRoot = getSafeRoot()
	pcall(function()
		local roots = { SafeRoot, CoreGui, LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui"), Workspace }
		for _, r in ipairs(roots) do
			if typeof(r) == "Instance" then
				for _, child in ipairs(r:GetChildren()) do
					local n = child.Name
					if string.sub(n, 1, 8) == "EXT_ESP_" or string.sub(n, 1, 10) == "EXT_Chams_" or string.sub(n, 1, 7) == "ESP_HL_" then
						pcall(function() child:Destroy() end)
					end
				end
			end
		end
	end)

	local function deepCopy(tbl)
		if type(tbl) ~= "table" then return tbl end
		local out = {}
		for k, v in pairs(tbl) do
			out[k] = type(v) == "table" and deepCopy(v) or v
		end
		return out
	end

	local function fillDefaults(target, defaults)
		if type(target) ~= "table" or type(defaults) ~= "table" then return end
		for k, v in pairs(defaults) do
			if target[k] == nil then
				target[k] = type(v) == "table" and deepCopy(v) or v
			elseif type(v) == "table" and type(target[k]) == "table" then
				fillDefaults(target[k], v)
			end
		end
	end

	local DEFAULT_CONFIG = {
		Enabled = true,
		TeamCheck = false,
		MaxDistance = 1500,
		RefreshRate = 60,
		FontSize = 13,
		FadeOut = {
			OnDistance = false,
			OnDeath = true,
			OnLeave = false,
		},
		Options = {
			Teamcheck = true,
			TeamcheckRGB = Color3.fromRGB(90, 235, 165),
			Friendcheck = true,
			FriendcheckRGB = Color3.fromRGB(100, 195, 255),
			Highlight = false,
			HighlightRGB = Color3.fromRGB(255, 65, 85),
			VisibleCheck = false,
			VisibleRGB = Color3.fromRGB(70, 245, 150),
			HiddenRGB = Color3.fromRGB(255, 80, 100),
			UseTeamColor = false,
		},
		Drawing = {
			Chams = {
				Enabled = true,
				Mode = "Highlight",
				Thermal = false,
				VisibleCheck = false,
				FillRGB = Color3.fromRGB(115, 130, 255),
				VisibleRGB = Color3.fromRGB(120, 230, 160),
				OutlineRGB = Color3.fromRGB(205, 215, 255),
				Fill_Transparency = 78,
				Outline_Transparency = 45,
				PulseSpeed = 2.5,
			},
			Boxes = {
				Thickness = 1,
				Animate = false,
				Smooth = true,
				RotationSpeed = 180,
				Gradient = false,
				GradientRGB1 = Color3.fromRGB(125, 135, 255),
				GradientRGB2 = Color3.fromRGB(70, 225, 210),
				GradientFill = true,
				GradientFillRGB1 = Color3.fromRGB(115, 130, 255),
				GradientFillRGB2 = Color3.fromRGB(14, 16, 26),
				Filled = { Enabled = true, Transparency = 0.65, RGB = Color3.fromRGB(115, 130, 255) },
				Full = { Enabled = true, Transparency = 0, RGB = Color3.fromRGB(240, 244, 255) },
				Bounding = { Enabled = true, Transparency = 0, RGB = Color3.fromRGB(240, 244, 255) },
				Box3D = { Enabled = false, Transparency = 0, RGB = Color3.fromRGB(240, 244, 255) },
			},
			Healthbar = {
				Enabled = true,
				HealthText = true,
				Lerp = true,
				Width = 3,
				Transparency = 0,
				HealthTextTransparency = 0,
				HealthTextRGB = Color3.fromRGB(240, 244, 255),
				Gradient = true,
				GradientRGB1 = Color3.fromRGB(255, 65, 85),
				GradientRGB2 = Color3.fromRGB(70, 245, 145),
			},
			Names = {
				Enabled = true,
				UseDisplayName = false,
				Transparency = 0,
				RGB = Color3.fromRGB(245, 247, 255),
			},
			Distances = {
				Enabled = true,
				Position = "Bottom",
				Transparency = 0,
				RGB = Color3.fromRGB(186, 196, 216),
			},
			Weapons = {
				Enabled = true,
				WeaponTextRGB = Color3.fromRGB(170, 175, 255),
				RGB = Color3.fromRGB(170, 175, 255),
				Transparency = 0,
			},
			Flags = { Enabled = false, RGB = Color3.fromRGB(224, 228, 242) },
			HeadDot = {
				Enabled = false,
				RGB = Color3.fromRGB(255, 90, 110),
				Radius = 3,
				Transparency = 0,
			},
			LookLine = {
				Enabled = false,
				RGB = Color3.fromRGB(255, 220, 90),
				Length = 8,
				Thickness = 1.4,
				Transparency = 0,
			},
			Tracers = {
				Enabled = false,
				RGB = Color3.fromRGB(255, 255, 255),
				Thickness = 1.5,
				Transparency = 0,
				Origin = "Bottom",
			},
			Skeleton = {
				Enabled = false,
				RGB = Color3.fromRGB(255, 255, 255),
				Thickness = 1,
				Transparency = 0,
			},
			Arrows = {
				Enabled = false,
				RGB = Color3.fromRGB(255, 75, 95),
				Size = 16,
				Distance = 140,
				Transparency = 0,
				Outlined = true,
			},
		},
	}

	local LocalConfig = deepCopy(DEFAULT_CONFIG)
	local lastFilled, nextFill = nil, 0

	local function resolveHubConfig()
		local tbl
		local getter = rawget(genv, "ESP_ConfigGetter")
		if type(getter) == "function" then
			local ok, res = pcall(getter)
			if ok and type(res) == "table" then tbl = res end
		end
		if not tbl then
			local c = rawget(genv, "Config")
			if type(c) == "table" and type(c.ESP) == "table" then tbl = c.ESP end
		end
		if tbl then
			local t = os.clock()
			if tbl ~= lastFilled or t >= nextFill then
				fillDefaults(tbl, DEFAULT_CONFIG)
				lastFilled = tbl
				nextFill = t + 1
			end
		end
		return tbl
	end

	local ActiveConfig = resolveHubConfig() or LocalConfig
	local function getCfg()
		return resolveHubConfig() or ActiveConfig
	end

	local ConfigProxy = setmetatable({}, {
		__index = function(_, k)
			return getCfg()[k]
		end,
		__newindex = function(_, k, v)
			getCfg()[k] = v
		end,
	})

	local Connections = {}
	local Destroyed = false
	local Registry = {}

	local function track(conn)
		if typeof(conn) == "RBXScriptConnection" then
			Connections[#Connections + 1] = conn
		end
		return conn
	end

	local function clamp01(v)
		v = tonumber(v) or 0
		if v < 0 then return 0 end
		if v > 1 then return 1 end
		return v
	end

	local function toTransparency(val)
		local n = tonumber(val) or 0
		if n > 1 then n /= 100 end
		return clamp01(n)
	end

	local function v2(x, y)
		return Vector2.new(math.floor(x + 0.5), math.floor(y + 0.5))
	end

	local PropCache = setmetatable({}, { __mode = "k" })
	local function setProp(obj, key, value)
		if not obj then return end
		local c = PropCache[obj]
		if not c then
			c = {}
			PropCache[obj] = c
		end
		if c[key] == value then return end
		c[key] = value
		obj[key] = value
	end

	local GREEN = Color3.fromRGB(52, 255, 140)
	local RED = Color3.fromRGB(255, 70, 90)
	local WHITE = Color3.new(1, 1, 1)
	local BLACK = Color3.new(0, 0, 0)

	local OffX, OffY = 0, 0
	local function refreshOffset()
		local ox, oy = 0, 0
		local off = rawget(genv, "ESP_Offset")
		if typeof(off) == "Vector2" then
			ox, oy = off.X, off.Y
		end
		if rawget(genv, "ESP_UseGuiInset") == true then
			local ok, inset = pcall(function() return GuiService:GetGuiInset() end)
			if ok and typeof(inset) == "Vector2" then
				ox += inset.X
				oy += inset.Y
			end
		end
		OffX, OffY = ox, oy
	end

	local function w2v(cam, pos)
		local v = cam:WorldToViewportPoint(pos)
		if OffX == 0 and OffY == 0 then return v end
		return Vector3.new(v.X + OffX, v.Y + OffY, v.Z)
	end

	local function resolveHealth(player, char, hum)
		local r = rawget(genv, "ESP_HealthResolver")
		if type(r) == "function" then
			local ok, cur, max = pcall(r, player, char, hum)
			if ok and type(cur) == "number" and type(max) == "number" and max > 0 and cur == cur then
				return cur, max
			end
		end
		if hum then
			return hum.Health, math.max(1, hum.MaxHealth)
		end
		return 100, 100
	end

	local function getTeamKey(player)
		local r = rawget(genv, "ESP_TeamResolver")
		if type(r) == "function" then
			local ok, key = pcall(r, player)
			if ok then return key end
		end
		return player.Team
	end

	local function resolveWeaponName(player, char)
		local r = rawget(genv, "ESP_WeaponResolver")
		if type(r) == "function" then
			local ok, name = pcall(r, player, char)
			if ok and type(name) == "string" and name ~= "" then return name end
		end
		local tool = char and char:FindFirstChildOfClass("Tool")
		return tool and tool.Name or "None"
	end

	local ChamsFolder = Instance.new("Folder")
	ChamsFolder.Name = "EXT_Chams_" .. tostring(math.random(100000, 999999))
	if not pcall(function() ChamsFolder.Parent = CoreGui or SafeRoot end) or not ChamsFolder.Parent then
		pcall(function() ChamsFolder.Parent = Workspace end)
	end

	local isTouchOnly = false
	pcall(function()
		isTouchOnly = UserInputService.TouchEnabled == true and UserInputService.KeyboardEnabled ~= true
	end)

	local function probeDrawing()
		if isTouchOnly then return false end
		if type(Drawing) ~= "table" or type(Drawing.new) ~= "function" then return false end
		local ok, probe = pcall(Drawing.new, "Square")
		if not ok or not probe then return false end
		local okProp = pcall(function() probe.Visible = false end)
		pcall(function()
			if probe.Remove then probe:Remove() elseif probe.Destroy then probe:Destroy() end
		end)
		return okProp
	end

	local HasDrawing = probeDrawing()
	local DrawingFont = (typeof(Drawing) == "table" and Drawing.Fonts and (Drawing.Fonts.Plex or Drawing.Fonts.UI or Drawing.Fonts.System)) or 0
	local FallbackGui

	if not HasDrawing then
		FallbackGui = Instance.new("ScreenGui")
		FallbackGui.Name = "EXT_ESP_2D"
		FallbackGui.IgnoreGuiInset = true
		FallbackGui.ResetOnSpawn = false
		FallbackGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
		local parent = SafeRoot
		if typeof(gethui) == "function" then
			local ok, hui = pcall(gethui)
			if ok and typeof(hui) == "Instance" then parent = hui end
		end
		if not parent and LocalPlayer then parent = LocalPlayer:FindFirstChildOfClass("PlayerGui") end
		if not parent then parent = Workspace end
		pcall(function() FallbackGui.Parent = parent end)
	end

	local FrameDrawing = {}
	function FrameDrawing.__index(self, key)
		if key == "TextBounds" then
			local root = rawget(self, "_root")
			return root and root.TextBounds or Vector2.zero
		end
		local method = rawget(FrameDrawing, key)
		if method ~= nil then return method end
		local p = rawget(self, "_props")
		return p and p[key] or nil
	end

	local function syncLine(obj)
		local root = obj._root
		if not root then return end
		local p = obj._props
		local from, to = p.From or Vector2.zero, p.To or Vector2.zero
		local dx, dy = to.X - from.X, to.Y - from.Y
		local len = math.sqrt(dx * dx + dy * dy)
		root.AnchorPoint = Vector2.new(0.5, 0.5)
		root.Position = UDim2.fromOffset((from.X + to.X) * 0.5, (from.Y + to.Y) * 0.5)
		root.Size = UDim2.fromOffset(math.max(len, 0.1), math.max(tonumber(p.Thickness) or 1, 1))
		root.Rotation = math.deg(math.atan2(dy, dx))
	end

	local function syncTriangle(obj)
		local root = obj._root
		if not root then return end
		local p = obj._props
		local a, b, c = p.PointA, p.PointB, p.PointC
		if not (a and b and c) then return end
		local minX, maxX = math.min(a.X, b.X, c.X), math.max(a.X, b.X, c.X)
		local minY, maxY = math.min(a.Y, b.Y, c.Y), math.max(a.Y, b.Y, c.Y)
		local pad = p.Filled == false and 4 or 0
		root.Position = UDim2.fromOffset((minX + maxX) * 0.5, (minY + maxY) * 0.5)
		root.Size = UDim2.fromOffset(math.max(maxX - minX + pad, 1), math.max(maxY - minY + pad, 1))
		local bx, by = (b.X + c.X) * 0.5, (b.Y + c.Y) * 0.5
		root.Rotation = math.deg(math.atan2(a.Y - by, a.X - bx)) + 90
	end

	function FrameDrawing:_apply(key, value)
		local root, stroke, p = self._root, self._stroke, self._props
		if not root then return end
		if key == "Visible" then
			root.Visible = value == true
			return
		end
		if key == "ZIndex" then
			root.ZIndex = tonumber(value) or 1
			return
		end

		local alpha = clamp01(p.Transparency == nil and 1 or p.Transparency)
		local kind = self._kind

		if kind == "Line" then
			if key == "From" or key == "To" or key == "Thickness" then
				syncLine(self)
			elseif key == "Color" then
				root.BackgroundColor3 = value
			elseif key == "Transparency" then
				root.BackgroundTransparency = 1 - alpha
			end
		elseif kind == "Triangle" then
			if key == "PointA" or key == "PointB" or key == "PointC" then
				syncTriangle(self)
			elseif key == "Color" then
				root.TextColor3 = value
			elseif key == "Transparency" then
				root.TextTransparency = 1 - alpha
			end
		elseif kind == "Text" then
			if key == "Text" then
				root.Text = tostring(value)
			elseif key == "Size" then
				root.TextSize = math.max(1, math.floor(tonumber(value) or 13))
			elseif key == "Color" then
				root.TextColor3 = value
			elseif key == "Transparency" then
				root.TextTransparency = 1 - alpha
				if stroke and stroke.Enabled then stroke.Transparency = 1 - alpha end
			elseif key == "Center" then
				root.AnchorPoint = value and Vector2.new(0.5, 0) or Vector2.new(0, 0)
				root.TextXAlignment = value and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
			elseif key == "Outline" then
				if stroke then stroke.Enabled = value == true end
			elseif key == "OutlineColor" then
				if stroke then stroke.Color = value end
			elseif key == "Position" then
				root.Position = UDim2.fromOffset(value.X, value.Y)
			end
		else
			local filled = p.Filled == true
			if key == "Position" then
				root.Position = UDim2.fromOffset(value.X, value.Y)
			elseif key == "Size" then
				root.Size = UDim2.fromOffset(math.max(value.X, 0.1), math.max(value.Y, 0.1))
			elseif key == "Radius" then
				local r = math.max(tonumber(value) or 1, 0.5)
				root.Size = UDim2.fromOffset(r * 2, r * 2)
			elseif key == "Color" then
				root.BackgroundColor3 = value
				if stroke then stroke.Color = value end
			elseif key == "Transparency" or key == "Filled" then
				root.BackgroundTransparency = filled and (1 - alpha) or 1
				if stroke then
					stroke.Enabled = not filled
					stroke.Transparency = filled and 1 or (1 - alpha)
				end
			elseif key == "Thickness" then
				if stroke then stroke.Thickness = math.max(tonumber(value) or 1, 1) end
			end
		end
	end

	function FrameDrawing.__newindex(self, key, value)
		local p = rawget(self, "_props")
		if not p then return end
		p[key] = value
		self:_apply(key, value)
	end

	function FrameDrawing:Remove()
		if self._root then self._root:Destroy() end
		self._root = nil
		self._stroke = nil
	end

	local function newFrameDrawing(kind)
		local obj = { _kind = kind, _props = {} }
		local root, stroke

		if kind == "Text" or kind == "Triangle" then
			root = Instance.new("TextLabel")
			root.BackgroundTransparency = 1
			root.BorderSizePixel = 0
			root.Font = Enum.Font.GothamBold
			root.TextColor3 = WHITE
			root.TextSize = 13
			root.TextYAlignment = Enum.TextYAlignment.Top
			if kind == "Triangle" then
				root.Text = utf8.char(0x25B2)
				root.TextScaled = true
				root.TextXAlignment = Enum.TextXAlignment.Center
				root.TextYAlignment = Enum.TextYAlignment.Center
				root.AnchorPoint = Vector2.new(0.5, 0.5)
			else
				root.Text = ""
				root.TextXAlignment = Enum.TextXAlignment.Left
				root.AutomaticSize = Enum.AutomaticSize.XY
				root.AnchorPoint = Vector2.new(0, 0)
				stroke = Instance.new("UIStroke")
				stroke.Color = BLACK
				stroke.Thickness = 1
				stroke.Enabled = false
				stroke.Parent = root
			end
		else
			root = Instance.new("Frame")
			root.BorderSizePixel = 0
			if kind == "Line" then
				root.BackgroundTransparency = 0
			else
				root.BackgroundTransparency = 1
				if kind == "Circle" then
					root.AnchorPoint = Vector2.new(0.5, 0.5)
					local corner = Instance.new("UICorner")
					corner.CornerRadius = UDim.new(1, 0)
					corner.Parent = root
				end
				stroke = Instance.new("UIStroke")
				stroke.Color = BLACK
				stroke.Thickness = 1
				stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				stroke.Parent = root
			end
		end

		root.Visible = false
		root.ZIndex = 1
		if FallbackGui then root.Parent = FallbackGui end
		obj._root = root
		obj._stroke = stroke
		return setmetatable(obj, FrameDrawing)
	end

	local function newDrawing(kind, props)
		if HasDrawing then
			local ok, obj = pcall(Drawing.new, kind)
			if not ok or not obj then return nil end
			if props then
				for k, v in pairs(props) do
					pcall(function() obj[k] = v end)
				end
			end
			return obj
		end
		local obj = newFrameDrawing(kind)
		if props then
			for k, v in pairs(props) do obj[k] = v end
		end
		return obj
	end

	local function removeDrawing(obj)
		if not obj then return end
		pcall(function() obj.Visible = false end)
		pcall(function()
			if obj.Remove then obj:Remove() elseif obj.Destroy then obj:Destroy() end
		end)
	end

	local LosParams = RaycastParams.new()
	LosParams.FilterType = Enum.RaycastFilterType.Exclude
	LosParams.IgnoreWater = true
	LosParams.RespectCanCollide = false
	local losFilter = {}

	local function rayClear(camPos, part)
		local delta = part.Position - camPos
		if delta.Magnitude < 0.1 then return true end
		return Workspace:Raycast(camPos, delta, LosParams) == nil
	end

	local function computeVisibility(camPos, entity)
		losFilter[1] = entity.Char
		losFilter[2] = LocalPlayer and LocalPlayer.Character or nil
		LosParams.FilterDescendantsInstances = losFilter
		local head, root = entity.Head, entity.Root
		if head and head.Parent and rayClear(camPos, head) then return true end
		if root and root.Parent and rayClear(camPos, root) then return true end
		return false
	end

	local MAX_HIGHLIGHTS = 28
	local R15_CHAM_PARTS = {
		"Head", "UpperTorso", "LowerTorso",
		"LeftUpperArm", "LeftLowerArm", "LeftHand",
		"RightUpperArm", "RightLowerArm", "RightHand",
		"LeftUpperLeg", "LeftLowerLeg", "LeftFoot",
		"RightUpperLeg", "RightLowerLeg", "RightFoot",
	}
	local R6_CHAM_PARTS = { "Head", "Torso", "Left Arm", "Right Arm", "Left Leg", "Right Leg" }

	local THERMAL_COLD = Color3.fromRGB(48, 65, 245)
	local THERMAL_COOL = Color3.fromRGB(195, 45, 225)
	local THERMAL_WARM = Color3.fromRGB(255, 55, 85)
	local THERMAL_HOT = Color3.fromRGB(255, 225, 75)
	local HEALTH_LOW = Color3.fromRGB(255, 55, 75)
	local HEALTH_HIGH = Color3.fromRGB(55, 245, 135)

	local function thermalColor(healthFrac, now)
		local wave = 0.5 + 0.5 * math.sin(now * 2.6)
		local t = clamp01((1 - healthFrac) * 0.62 + wave * 0.38)
		if t < 0.33 then
			return THERMAL_COLD:Lerp(THERMAL_COOL, t / 0.33)
		elseif t < 0.66 then
			return THERMAL_COOL:Lerp(THERMAL_WARM, (t - 0.33) / 0.33)
		end
		return THERMAL_WARM:Lerp(THERMAL_HOT, (t - 0.66) / 0.34)
	end

	local function newChamState(player)
		return {
			Player = player,
			Highlight = nil,
			Highlight2 = nil,
			AdornFolder = nil,
			AdornMap = {},
		}
	end

	local function clearAdorns(state)
		if state.AdornFolder then
			pcall(function() state.AdornFolder:Destroy() end)
			state.AdornFolder = nil
		end
		table.clear(state.AdornMap)
	end

	local function releaseHL(state, key)
		local hl = state[key]
		if hl then
			pcall(function()
				setProp(hl, "Enabled", false)
				setProp(hl, "Adornee", nil)
			end)
		end
	end

	local function hideAdorns(state)
		for _, adorn in pairs(state.AdornMap) do
			if adorn and adorn.Parent then setProp(adorn, "Visible", false) end
		end
	end

	local function hideChams(state)
		releaseHL(state, "Highlight")
		releaseHL(state, "Highlight2")
		hideAdorns(state)
	end

	local function destroyChams(state)
		for _, key in ipairs({ "Highlight", "Highlight2" }) do
			local hl = state[key]
			if hl then
				pcall(function()
					hl.Adornee = nil
					hl:Destroy()
				end)
				state[key] = nil
			end
		end
		clearAdorns(state)
	end

	local function applyAdorns(state, char, fillColor, fillTr, alwaysOnTop)
		if not state.AdornFolder or not state.AdornFolder.Parent then
			state.AdornFolder = Instance.new("Folder")
			state.AdornFolder.Name = "Adorn_" .. state.Player.Name
			state.AdornFolder.Parent = ChamsFolder
			table.clear(state.AdornMap)
		end

		local partNames = char:FindFirstChild("UpperTorso") and R15_CHAM_PARTS or R6_CHAM_PARTS
		local active = {}
		for _, name in ipairs(partNames) do
			local part = char:FindFirstChild(name)
			if part and part:IsA("BasePart") then
				active[part] = true
				local adorn = state.AdornMap[part]
				if not adorn or not adorn.Parent then
					adorn = Instance.new("BoxHandleAdornment")
					adorn.Name = name
					adorn.Adornee = part
					adorn.Size = part.Size + Vector3.new(0.05, 0.05, 0.05)
					adorn.ZIndex = 5
					adorn.AlwaysOnTop = alwaysOnTop
					adorn.Color3 = fillColor
					adorn.Transparency = fillTr
					adorn.Visible = true
					adorn.Parent = state.AdornFolder
					state.AdornMap[part] = adorn
				else
					setProp(adorn, "Size", part.Size + Vector3.new(0.05, 0.05, 0.05))
					setProp(adorn, "AlwaysOnTop", alwaysOnTop)
					setProp(adorn, "Color3", fillColor)
					setProp(adorn, "Transparency", fillTr)
					setProp(adorn, "Visible", true)
				end
			end
		end

		for part, adorn in pairs(state.AdornMap) do
			if not active[part] or not part.Parent then
				pcall(function() adorn:Destroy() end)
				state.AdornMap[part] = nil
			end
		end
	end

	local function applyHL(state, key, char, fill, outline, fillTr, outTr, depth)
		local hl = state[key]
		if not hl or not hl.Parent then
			hl = Instance.new("Highlight")
			hl.Name = key .. "_" .. state.Player.Name
			hl.Enabled = false
			hl.FillTransparency = 1
			hl.OutlineTransparency = 1
			hl.DepthMode = depth
			hl.Parent = ChamsFolder
			state[key] = hl
		end
		setProp(hl, "Adornee", char)
		setProp(hl, "DepthMode", depth)
		setProp(hl, "FillColor", fill)
		setProp(hl, "OutlineColor", outline)
		setProp(hl, "FillTransparency", fillTr)
		setProp(hl, "OutlineTransparency", outTr)
		setProp(hl, "Enabled", true)
	end

	local function updateChams(state, entity, cfg, now, healthFrac, slotsFree)
		if not cfg or not cfg.Enabled or not entity.Char then
			hideChams(state)
			return 0
		end

		local char = entity.Char
		local mode = cfg.Mode or "Highlight"
		if cfg.Thermal == true and mode == "Highlight" then
			mode = "Thermal"
		end

		local fill = cfg.FillRGB or Color3.fromRGB(139, 92, 246)
		local outline = cfg.OutlineRGB or WHITE
		local fillTr = toTransparency(cfg.Fill_Transparency)
		local outTr = toTransparency(cfg.Outline_Transparency)
		local depth = cfg.VisibleCheck and Enum.HighlightDepthMode.Occluded or Enum.HighlightDepthMode.AlwaysOnTop
		local dual, hiddenFill = false, nil

		if mode == "Thermal" then
			fill = thermalColor(healthFrac, now)
			outline = Color3.fromRGB(255, 244, 195)
			fillTr = math.min(fillTr, 0.34)
			outTr = math.min(outTr, 0.12)
		elseif mode == "Pulse" then
			local spd = tonumber(cfg.PulseSpeed) or 2.5
			local wave = 0.5 + 0.5 * math.sin(now * spd * math.pi)
			local smooth = wave * wave * (3 - 2 * wave)
			fillTr = clamp01(fillTr + (1 - fillTr) * smooth * 0.52)
			outTr = clamp01(outTr * (0.35 + 0.65 * smooth))
		elseif mode == "Health" then
			fill = HEALTH_LOW:Lerp(HEALTH_HIGH, healthFrac)
			outline = fill:Lerp(WHITE, 0.55)
		elseif mode == "Rainbow" then
			local hue = (now * 0.2 + (state.Player.UserId % 97) / 97) % 1
			fill = Color3.fromHSV(hue, 0.8, 1)
			outline = Color3.fromHSV(hue, 0.4, 1)
		elseif mode == "Team" then
			local team = state.Player.Team
			if team then
				fill = team.TeamColor.Color
				outline = fill:Lerp(WHITE, 0.5)
			end
		elseif mode == "Dual" then
			depth = Enum.HighlightDepthMode.AlwaysOnTop
			local visColor = cfg.VisibleRGB or GREEN
			if slotsFree >= 2 then
				dual = true
				hiddenFill = fill
				fill = visColor
			elseif entity.Visible then
				fill = visColor
			end
		end

		if mode == "Adornment" or slotsFree < 1 then
			releaseHL(state, "Highlight")
			releaseHL(state, "Highlight2")
			applyAdorns(state, char, fill, fillTr, not cfg.VisibleCheck)
			return 0
		end

		hideAdorns(state)
		if dual then
			applyHL(state, "Highlight", char, hiddenFill, outline, fillTr, outTr, Enum.HighlightDepthMode.AlwaysOnTop)
			applyHL(state, "Highlight2", char, fill, outline, math.min(fillTr, 0.3), 1, Enum.HighlightDepthMode.Occluded)
			return 2
		end

		applyHL(state, "Highlight", char, fill, outline, fillTr, outTr, depth)
		releaseHL(state, "Highlight2")
		return 1
	end

	local R15_BONES = {
		{ "Head", "UpperTorso" },
		{ "UpperTorso", "LowerTorso" },
		{ "UpperTorso", "LeftUpperArm" }, { "LeftUpperArm", "LeftLowerArm" }, { "LeftLowerArm", "LeftHand" },
		{ "UpperTorso", "RightUpperArm" }, { "RightUpperArm", "RightLowerArm" }, { "RightLowerArm", "RightHand" },
		{ "LowerTorso", "LeftUpperLeg" }, { "LeftUpperLeg", "LeftLowerLeg" }, { "LeftLowerLeg", "LeftFoot" },
		{ "LowerTorso", "RightUpperLeg" }, { "RightUpperLeg", "RightLowerLeg" }, { "RightLowerLeg", "RightFoot" },
	}
	local R6_BONES = {
		{ "Head", "Torso" },
		{ "Torso", "Left Arm" }, { "Torso", "Right Arm" },
		{ "Torso", "Left Leg" }, { "Torso", "Right Leg" },
	}

	local FILL_STRIPS = 8
	local HEALTH_MID = Color3.fromRGB(255, 205, 65)

	local function verticalExtents(root, head, hum)
		local rootPos = root.Position
		local headY = head and (head.Position.Y + head.Size.Y * 0.55) or (rootPos.Y + 2.55)
		local topY = math.max(headY, rootPos.Y + 0.9)
		local hip = (hum and hum.HipHeight > 0 and (hum.HipHeight + root.Size.Y * 0.5)) or 2.95
		local botY = rootPos.Y - hip - 0.1
		if hum and hum.Sit then
			botY = rootPos.Y - 1.5
		elseif head and head.Position.Y < rootPos.Y + 0.6 then
			topY = math.max(head.Position.Y, rootPos.Y) + 1.1
			botY = math.min(head.Position.Y, rootPos.Y) - 1.1
		end
		return topY, botY
	end

	local function projectBounds(cam, root, head, hum)
		local rootPos = root.Position
		local centerVP = w2v(cam, rootPos)
		if centerVP.Z <= 0.5 then return nil, false end

		local topYWorld, botYWorld = verticalExtents(root, head, hum)
		local vp = cam.ViewportSize

		local look = root.CFrame.LookVector
		local yaw = math.atan2(-look.X, -look.Z)
		local base = CFrame.new(rootPos.X, 0, rootPos.Z) * CFrame.Angles(0, yaw, 0)
		local hx, hz = 1.62, 0.98

		local minX, maxX = math.huge, -math.huge
		local minY, maxY = math.huge, -math.huge
		local full3D = true
		for yi = 0, 1 do
			local y = yi == 0 and botYWorld or topYWorld
			for zi = 0, 1 do
				for xi = 0, 1 do
					local wp = base * Vector3.new(xi == 0 and -hx or hx, y, zi == 0 and -hz or hz)
					local cornerVP = w2v(cam, wp)
					if cornerVP.Z <= 0.25 then
						full3D = false
						break
					end
					if cornerVP.X < minX then minX = cornerVP.X end
					if cornerVP.X > maxX then maxX = cornerVP.X end
					if cornerVP.Y < minY then minY = cornerVP.Y end
					if cornerVP.Y > maxY then maxY = cornerVP.Y end
				end
				if not full3D then break end
			end
			if not full3D then break end
		end

		local cx, top, bot, width, height
		if full3D then
			height = math.clamp(maxY - minY, 6, vp.Y * 1.35)
			width = math.clamp(maxX - minX, height * 0.48, math.max(height * 0.85, 16))
			width = math.clamp(width, 4, vp.X * 0.85)
			cx = (minX + maxX) * 0.5
			local cy = (minY + maxY) * 0.5
			top = cy - height * 0.5
			bot = cy + height * 0.5
		else
			local topVP = w2v(cam, Vector3.new(rootPos.X, topYWorld, rootPos.Z))
			local botVP = w2v(cam, Vector3.new(rootPos.X, botYWorld, rootPos.Z))
			if topVP.Z <= 0.25 or botVP.Z <= 0.25 then return nil, false end
			local fovScale = vp.Y / (2 * centerVP.Z * math.tan(math.rad(cam.FieldOfView * 0.5)))
			local rawTopY = math.min(topVP.Y, botVP.Y)
			local rawBotY = math.max(topVP.Y, botVP.Y)
			local projH = rawBotY - rawTopY
			local midY = (rawTopY + rawBotY) * 0.5
			height = math.clamp(projH > 1 and projH or (5.4 * fovScale), 6, vp.Y * 1.35)
			width = math.clamp(height * 0.62, 4, vp.X * 0.85)
			cx = centerVP.X
			top = midY - height * 0.5
			bot = midY + height * 0.5
		end

		local visible = (cx + width * 0.5) >= 0 and (cx - width * 0.5) <= vp.X and bot >= 0 and top <= vp.Y
		return { CenterX = cx, Top = top, Bottom = bot, Width = width, Height = height }, visible
	end

	local BOX3D_EDGES = {
		{ 1, 2 }, { 2, 4 }, { 4, 3 }, { 3, 1 },
		{ 5, 6 }, { 6, 8 }, { 8, 7 }, { 7, 5 },
		{ 1, 5 }, { 2, 6 }, { 3, 7 }, { 4, 8 },
	}
	local box3dPoints = table.create(8)

	local function project3DBox(cam, root, head, hum)
		local topY, botY = verticalExtents(root, head, hum)
		local look = root.CFrame.LookVector
		local yaw = math.atan2(-look.X, -look.Z)
		local pos = root.Position
		local base = CFrame.new(pos.X, 0, pos.Z) * CFrame.Angles(0, yaw, 0)
		local hx, hz = 1.6, 1.1

		for yi = 0, 1 do
			local y = yi == 0 and botY or topY
			for zi = 0, 1 do
				for xi = 0, 1 do
					local wp = base * Vector3.new(xi == 0 and -hx or hx, y, zi == 0 and -hz or hz)
					local vp = w2v(cam, wp)
					if vp.Z <= 0.1 then return nil end
					box3dPoints[yi * 4 + zi * 2 + xi + 1] = Vector2.new(vp.X, vp.Y)
				end
			end
		end
		return box3dPoints
	end

	local function createDrawings(entity)
		if entity.Drawings then return entity.Drawings end
		local d = { _all = {} }
		local all = d._all

		local function add(kind, props)
			local obj = newDrawing(kind, props)
			if obj then all[#all + 1] = obj end
			return obj
		end
		d._add = add

		d.BoxFillStrips = {}
		d.BoxOuter = add("Square", { Filled = false, Color = BLACK, Thickness = 1, ZIndex = 2, Visible = false })
		d.Box = add("Square", { Filled = false, Thickness = 1, ZIndex = 3, Visible = false })
		d.BoxInner = add("Square", { Filled = false, Color = BLACK, Thickness = 1, ZIndex = 4, Visible = false })

		d.Box3D, d.Skel = {}, {}

		d.HealthOutline = add("Square", { Filled = true, Color = BLACK, Thickness = 1, ZIndex = 2, Visible = false })
		d.HealthBg = add("Square", { Filled = true, Color = Color3.fromRGB(18, 18, 24), Thickness = 1, ZIndex = 3, Visible = false })
		d.HealthTrail = add("Square", { Filled = true, Color = Color3.fromRGB(255, 245, 225), Thickness = 1, ZIndex = 4, Visible = false })
		d.HealthFill = add("Square", { Filled = true, Thickness = 1, ZIndex = 5, Visible = false })
		d.HealthText = add("Text", { Center = false, Outline = true, OutlineColor = BLACK, Font = DrawingFont, ZIndex = 6, Visible = false })

		d.Name = add("Text", { Center = true, Outline = true, OutlineColor = BLACK, Font = DrawingFont, ZIndex = 6, Visible = false })
		d.Dist = add("Text", { Center = true, Outline = true, OutlineColor = BLACK, Font = DrawingFont, ZIndex = 6, Visible = false })
		d.Weapon = add("Text", { Center = true, Outline = true, OutlineColor = BLACK, Font = DrawingFont, ZIndex = 6, Visible = false })
		d.Flags = add("Text", { Center = false, Outline = true, OutlineColor = BLACK, Font = DrawingFont, ZIndex = 6, Visible = false })

		d.HeadDotOutline = add("Circle", { Filled = true, NumSides = 20, Thickness = 1, Color = BLACK, ZIndex = 4, Visible = false })
		d.HeadDot = add("Circle", { Filled = true, NumSides = 20, Thickness = 1, ZIndex = 5, Visible = false })

		d.LookOutline = add("Line", { Color = BLACK, ZIndex = 3, Visible = false })
		d.Look = add("Line", { ZIndex = 4, Visible = false })

		d.TracerOutline = add("Line", { Color = BLACK, ZIndex = 1, Visible = false })
		d.Tracer = add("Line", { ZIndex = 2, Visible = false })

		d.ArrowOutline = add("Triangle", { Filled = false, Color = BLACK, Thickness = 1.8, ZIndex = 4, Visible = false })
		d.Arrow = add("Triangle", { Filled = true, Thickness = 1, ZIndex = 5, Visible = false })

		if #all == 0 then return nil end
		entity.Drawings = d
		return d
	end

	local function hide2D(d, keepArrow)
		if not d then return end
		for _, obj in ipairs(d._all) do
			if not (keepArrow and (obj == d.Arrow or obj == d.ArrowOutline)) then
				setProp(obj, "Visible", false)
			end
		end
	end

	local function hideEntity(entity, keepArrow)
		hide2D(entity.Drawings, keepArrow)
		hideChams(entity.Chams)
		entity.BoxValid = false
	end

	local function destroyDrawings(entity)
		local d = entity.Drawings
		if not d then return end
		for _, obj in ipairs(d._all) do
			removeDrawing(obj)
		end
		entity.Drawings = nil
	end

	local function rebuildBoneCache(entity, char)
		table.clear(entity.BonePairs)
		if not char then return end
		local tmpl = char:FindFirstChild("UpperTorso") and R15_BONES or R6_BONES
		for _, pair in ipairs(tmpl) do
			local p1 = char:FindFirstChild(pair[1])
			local p2 = char:FindFirstChild(pair[2])
			if p1 and p2 and p1:IsA("BasePart") and p2:IsA("BasePart") then
				entity.BonePairs[#entity.BonePairs + 1] = { p1, p2 }
			end
		end
	end

	local function findRoot(char)
		return char:FindFirstChild("HumanoidRootPart")
			or char:FindFirstChild("UpperTorso")
			or char:FindFirstChild("Torso")
			or char.PrimaryPart
			or char:FindFirstChild("Head")
	end

	local function bindCharacter(entity, char)
		for _, c in ipairs(entity.Conns) do
			pcall(function() c:Disconnect() end)
		end
		table.clear(entity.Conns)
		hideChams(entity.Chams)
		clearAdorns(entity.Chams)

		entity.Char = char
		entity.Humanoid = nil
		entity.Root = nil
		entity.Head = nil
		entity.WeaponName = "None"
		entity.BoxValid = false
		entity.Visible = true
		table.clear(entity.BonePairs)
		if not char then return end

		local function sync()
			if entity.Char ~= char then return end
			entity.Humanoid = char:FindFirstChildOfClass("Humanoid")
			entity.Root = findRoot(char)
			entity.Head = char:FindFirstChild("Head")
			local hum = entity.Humanoid
			if hum and hum.MaxHealth > 0 then
				local f = clamp01(hum.Health / hum.MaxHealth)
				entity.DisplayHealthFrac = f
				entity.TrailHealthFrac = f
			end
			rebuildBoneCache(entity, char)
			entity.WeaponName = resolveWeaponName(entity.Player, char)
		end

		sync()
		task.delay(0.25, sync)

		entity.Conns[#entity.Conns + 1] = char.ChildAdded:Connect(function(obj)
			if obj:IsA("Tool") then
				entity.WeaponName = resolveWeaponName(entity.Player, char)
			elseif obj:IsA("Humanoid") then
				entity.Humanoid = obj
			elseif obj:IsA("BasePart") then
				if obj.Name == "HumanoidRootPart" then
					entity.Root = obj
				elseif obj.Name == "Head" then
					entity.Head = obj
				end
				rebuildBoneCache(entity, char)
			end
		end)

		entity.Conns[#entity.Conns + 1] = char.ChildRemoved:Connect(function(obj)
			if obj:IsA("Tool") then
				entity.WeaponName = resolveWeaponName(entity.Player, char)
			elseif obj:IsA("BasePart") then
				rebuildBoneCache(entity, char)
			end
		end)
	end

	local function createEntity(player)
		if Registry[player] then return Registry[player] end

		local entity = {
			Player = player,
			Char = nil,
			Humanoid = nil,
			Root = nil,
			Head = nil,
			BonePairs = {},
			WeaponName = "None",
			Conns = {},
			Drawings = nil,
			Chams = newChamState(player),
			IsFriend = false,
			IsWL = false,
			DisplayHealthFrac = 1,
			TrailHealthFrac = 1,
			Visible = true,
			NextLos = 0,
			LosJitter = math.random() * 0.05,
			BoxValid = false,
			Smooth = {},
			ActiveItem = nil,
		}
		entity.BindCharacter = function(c) bindCharacter(entity, c) end

		task.spawn(function()
			if Destroyed then return end
			local ok, res = pcall(function()
				return LocalPlayer and LocalPlayer:IsFriendsWith(player.UserId)
			end)
			if ok and res == true then
				entity.IsFriend = true
			end
		end)

		if player.Character then
			bindCharacter(entity, player.Character)
		end

		entity.CharAddedConn = track(player.CharacterAdded:Connect(function(c)
			bindCharacter(entity, c)
		end))
		entity.CharRemovingConn = track(player.CharacterRemoving:Connect(function(oldChar)
			if oldChar == entity.Char then
				bindCharacter(entity, nil)
			end
		end))

		Registry[player] = entity
		return entity
	end

	local function removeEntity(player)
		local entity = Registry[player]
		if not entity then return end
		Registry[player] = nil

		if entity.CharAddedConn then pcall(function() entity.CharAddedConn:Disconnect() end) end
		if entity.CharRemovingConn then pcall(function() entity.CharRemovingConn:Disconnect() end) end
		for _, c in ipairs(entity.Conns) do pcall(function() c:Disconnect() end) end
		table.clear(entity.Conns)
		destroyChams(entity.Chams)
		destroyDrawings(entity)
	end

	local function syncAllPlayers()
		local lp = PlayersSvc.LocalPlayer
		if not lp then return end
		LocalPlayer = lp
		for _, plr in ipairs(PlayersSvc:GetPlayers()) do
			if plr ~= lp and not Registry[plr] then
				pcall(createEntity, plr)
			end
		end
	end

	track(PlayersSvc.PlayerAdded:Connect(function(plr)
		if plr ~= PlayersSvc.LocalPlayer then pcall(createEntity, plr) end
	end))
	track(PlayersSvc.PlayerRemoving:Connect(removeEntity))
	syncAllPlayers()

	local function isWhitelistedFriend(player, entity)
		if entity.IsFriend then return true end
		local fr = rawget(genv, "ESP_Friends")
		if type(fr) == "table" and fr[player.Name] then return true end
		local lib = rawget(genv, "library")
		if type(lib) == "table" and type(lib.whitelist) == "table" then
			for _, v in ipairs(lib.whitelist) do
				if v == player.Name then return true end
			end
		end
		return false
	end

	local function resolveColor(base, entity, opt)
		if opt.VisibleCheck then
			return entity.Visible and (opt.VisibleRGB or GREEN) or (opt.HiddenRGB or RED)
		end
		if opt.UseTeamColor then
			local team = entity.Player.Team
			if team then return team.TeamColor.Color end
		end
		return base
	end

	local function gradientColor(boxesCfg, now)
		local t = boxesCfg.Animate and (0.5 + 0.5 * math.sin(now * 2.5)) or 0.5
		local c1 = boxesCfg.GradientRGB1 or Color3.fromRGB(139, 92, 246)
		local c2 = boxesCfg.GradientRGB2 or Color3.fromRGB(45, 212, 191)
		return c1:Lerp(c2, t)
	end

	local function textWidth(text, size)
		text = tostring(text)
		local w = 0
		for i = 1, #text do
			local b = string.byte(text, i)
			if b == 32 then
				w += 0.32
			elseif b >= 48 and b <= 57 then
				w += 0.56
			elseif b >= 65 and b <= 90 then
				w += 0.62
			else
				w += 0.52
			end
		end
		return w * size
	end

	local function getTextWidth(obj, text, size)
		if obj then
			local ok, tb = pcall(function() return obj.TextBounds end)
			if ok and typeof(tb) == "Vector2" and tb.X > 1 then
				return tb.X
			end
		end
		return textWidth(text, size)
	end

	local function placeText(obj, text, size, cx, y, color, alpha)
		text = tostring(text)
		setProp(obj, "Text", text)
		setProp(obj, "Font", DrawingFont)
		setProp(obj, "Size", size)
		setProp(obj, "Center", true)
		if color then setProp(obj, "Color", color) end
		setProp(obj, "Transparency", alpha)
		setProp(obj, "Position", v2(cx, y))
		setProp(obj, "Visible", true)
	end

	local function healthColor(lowCol, highCol, frac)
		if lowCol.R > 0.7 and lowCol.G < 0.4 and highCol.G > 0.7 and highCol.R < 0.4 then
			if frac < 0.5 then
				return lowCol:Lerp(HEALTH_MID, frac * 2)
			end
			return HEALTH_MID:Lerp(highCol, (frac - 0.5) * 2)
		end
		return lowCol:Lerp(highCol, frac)
	end

	local function setLine(line, from, to, color, thick, alpha)
		setProp(line, "From", from)
		setProp(line, "To", to)
		if color then setProp(line, "Color", color) end
		setProp(line, "Thickness", thick)
		setProp(line, "Transparency", alpha)
		setProp(line, "Visible", true)
	end

	local function drawArrow(d, arrowCfg, cam, rootPos, viewport, center, dist, now)
		if not d or not d.Arrow then return end

		local vp = w2v(cam, rootPos)
		local dx, dy = vp.X - center.X, vp.Y - center.Y
		if vp.Z < 0 then dx, dy = -dx, -dy end
		local mag = math.sqrt(dx * dx + dy * dy)
		if mag < 1 then dx, dy, mag = 0, -1, 1 end
		local ux, uy = dx / mag, dy / mag

		local maxRad = math.min(viewport.X, viewport.Y) * 0.5 - 32
		local radius = math.clamp(tonumber(arrowCfg.Distance) or 140, 40, math.max(40, maxRad))
		local tipX = center.X + ux * radius
		local tipY = center.Y + uy * radius
		local size = tonumber(arrowCfg.Size) or 16
		local angle = math.atan2(uy, ux)
		local spread = math.rad(148)

		local pA = Vector2.new(tipX + math.cos(angle) * size * 0.65, tipY + math.sin(angle) * size * 0.65)
		local pB = Vector2.new(tipX + math.cos(angle + spread) * size, tipY + math.sin(angle + spread) * size)
		local pC = Vector2.new(tipX + math.cos(angle - spread) * size, tipY + math.sin(angle - spread) * size)

		local baseAlpha = 1 - toTransparency(arrowCfg.Transparency or 0)
		local pulse = (dist < 100) and (0.72 + 0.28 * (0.5 + 0.5 * math.sin(now * 6))) or 1
		local alpha = clamp01(baseAlpha * pulse)
		local col = arrowCfg.RGB or Color3.fromRGB(255, 75, 95)

		setProp(d.Arrow, "PointA", pA)
		setProp(d.Arrow, "PointB", pB)
		setProp(d.Arrow, "PointC", pC)
		setProp(d.Arrow, "Color", col)
		setProp(d.Arrow, "Transparency", alpha)
		setProp(d.Arrow, "Visible", true)

		if arrowCfg.Outlined ~= false then
			setProp(d.ArrowOutline, "PointA", pA)
			setProp(d.ArrowOutline, "PointB", pB)
			setProp(d.ArrowOutline, "PointC", pC)
			setProp(d.ArrowOutline, "Transparency", alpha * 0.9)
			setProp(d.ArrowOutline, "Visible", true)
		else
			setProp(d.ArrowOutline, "Visible", false)
		end
	end

	local function drawEntity(item, c)
		local entity, player, dist = item.Entity, item.Player, item.Dist
		local hum, root, char = entity.Humanoid, entity.Root, entity.Char
		local cam, now = c.cam, c.now
		local curHP, rawFrac = item.Cur, item.Frac
		local opt = c.optCfg
		local boxesCfg, healthCfg = c.boxesCfg, c.healthCfg
		local namesCfg, distCfg = c.namesCfg, c.distCfg
		local isTeam = item.IsTeam

		if healthCfg.Lerp then
			entity.DisplayHealthFrac += (rawFrac - entity.DisplayHealthFrac) * c.healthLerpAlpha
			if rawFrac > entity.TrailHealthFrac then
				entity.TrailHealthFrac = entity.DisplayHealthFrac
			else
				entity.TrailHealthFrac += (rawFrac - entity.TrailHealthFrac) * c.trailLerpAlpha
			end
		else
			entity.DisplayHealthFrac = rawFrac
			entity.TrailHealthFrac = rawFrac
		end

		if c.needLos and now >= entity.NextLos then
			entity.NextLos = now + 0.1 + entity.LosJitter
			entity.Visible = computeVisibility(c.camPos, entity)
		end

		if c.heavy then
			entity.IsWL = isWhitelistedFriend(player, entity)
			local used = updateChams(entity.Chams, entity, c.chamsCfg, now, rawFrac, MAX_HIGHLIGHTS - c.highlightsUsed)
			c.highlightsUsed += used
		end

		local d = createDrawings(entity)
		if not d then return end

		local bounds, onScreen = projectBounds(cam, root, entity.Head, hum)
		if not bounds or not onScreen then
			hide2D(d, c.arrowCfg.Enabled)
			entity.BoxValid = false
			if c.arrowCfg.Enabled then
				drawArrow(d, c.arrowCfg, cam, root.Position, c.viewport, c.center, dist, now)
			end
			return
		end

		setProp(d.Arrow, "Visible", false)
		setProp(d.ArrowOutline, "Visible", false)

		local cx, topY, botY, rawW = bounds.CenterX, bounds.Top, bounds.Bottom, bounds.Width
		if boxesCfg.Smooth == true then
			local sm = entity.Smooth
			if not entity.BoxValid then
				sm.cx, sm.top, sm.bot, sm.w = cx, topY, botY, rawW
				entity.BoxValid = true
			else
				local a = c.boxAlpha
				sm.cx += (cx - sm.cx) * a
				sm.top += (topY - sm.top) * a
				sm.bot += (botY - sm.bot) * a
				sm.w += (rawW - sm.w) * a
			end
			cx, topY, botY, rawW = sm.cx, sm.top, sm.bot, sm.w
		else
			entity.BoxValid = false
		end

		local bh = math.max(8, botY - topY)
		local bw = math.clamp(rawW, 6, c.viewport.X * 0.85)
		local lx = math.floor(cx - bw * 0.5 + 0.5)
		local ty = math.floor(topY + 0.5)
		local rx = math.floor(lx + bw + 0.5)
		local by = math.floor(ty + bh + 0.5)
		bw, bh = rx - lx, by - ty
		cx = (lx + rx) * 0.5

		local isFriend = entity.IsWL
		local distTop = distCfg.Enabled and distCfg.Position == "Top"

		local nameColor = namesCfg.RGB or WHITE
		local namePrefix = ""
		if opt.Friendcheck and isFriend then
			namePrefix = "[F] "
			nameColor = opt.FriendcheckRGB or nameColor
		elseif opt.Teamcheck and isTeam then
			namePrefix = "[T] "
			nameColor = opt.TeamcheckRGB or nameColor
		end

		local nameSize = math.clamp(math.floor(c.fontSize + 0.5), 10, 24)
		local fadeAlpha = c.fadeDist and clamp01(math.clamp(1 - (dist / c.maxDist), 0.18, 1)) or 1

		local function tint(base)
			if boxesCfg.Gradient then return gradientColor(boxesCfg, now) end
			return resolveColor(base, entity, opt)
		end

		local fullOn = (boxesCfg.Full and boxesCfg.Full.Enabled) or (boxesCfg.Bounding and boxesCfg.Bounding.Enabled)
		local thick = math.clamp(tonumber(boxesCfg.Thickness) or 1, 1, 3)
		local pad = fullOn and math.max(1, math.ceil(thick * 0.5)) or 0

		local filledCfg = boxesCfg.Filled
		if filledCfg and filledCfg.Enabled then
			local fx, fy = lx + pad, ty + pad
			local fw, fh = math.max(1, bw - pad * 2), math.max(1, bh - pad * 2)
			local fillAlpha = clamp01((1 - toTransparency(filledCfg.Transparency)) * fadeAlpha)
			local gradFill = boxesCfg.GradientFill == true and fh >= 16
			local strips = d.BoxFillStrips

			if gradFill then
				local cTop = resolveColor(boxesCfg.GradientFillRGB1 or filledCfg.RGB or Color3.fromRGB(115, 130, 255), entity, opt)
				local cBot = boxesCfg.GradientFillRGB2 or Color3.fromRGB(14, 16, 26)
				for i = 1, FILL_STRIPS do
					local strip = strips[i]
					if not strip then
						strip = d._add("Square", { Filled = true, Thickness = 1, ZIndex = 1, Visible = false })
						strips[i] = strip
					end
					local y0 = fy + math.floor(fh * (i - 1) / FILL_STRIPS + 0.5)
					local y1 = fy + math.floor(fh * i / FILL_STRIPS + 0.5)
					local sh = y1 - y0
					if sh >= 1 then
						local t = (i - 0.5) / FILL_STRIPS
						setProp(strip, "Position", v2(fx, y0))
						setProp(strip, "Size", v2(fw, sh))
						setProp(strip, "Color", cTop:Lerp(cBot, t))
						setProp(strip, "Transparency", clamp01(fillAlpha * (0.55 + 0.45 * t)))
						setProp(strip, "Visible", true)
					else
						setProp(strip, "Visible", false)
					end
				end
			else
				local strip = strips[1]
				if not strip then
					strip = d._add("Square", { Filled = true, Thickness = 1, ZIndex = 1, Visible = false })
					strips[1] = strip
				end
				setProp(strip, "Position", v2(fx, fy))
				setProp(strip, "Size", v2(fw, fh))
				setProp(strip, "Color", resolveColor(filledCfg.RGB or Color3.fromRGB(14, 16, 26), entity, opt))
				setProp(strip, "Transparency", fillAlpha)
				setProp(strip, "Visible", true)
				for i = 2, #strips do
					setProp(strips[i], "Visible", false)
				end
			end
		else
			for i = 1, #d.BoxFillStrips do
				setProp(d.BoxFillStrips[i], "Visible", false)
			end
		end

		if fullOn then
			local activeBox = (boxesCfg.Full and boxesCfg.Full.Enabled and boxesCfg.Full)
				or (boxesCfg.Bounding and boxesCfg.Bounding.Enabled and boxesCfg.Bounding)
			local base = (activeBox and activeBox.RGB) or WHITE
			local boxColor = tint(base)
			local boxAlpha = clamp01((1 - toTransparency((activeBox and activeBox.Transparency) or 0)) * fadeAlpha)

			setProp(d.BoxOuter, "Position", v2(lx - pad, ty - pad))
			setProp(d.BoxOuter, "Size", v2(bw + pad * 2, bh + pad * 2))
			setProp(d.BoxOuter, "Thickness", 1)
			setProp(d.BoxOuter, "Transparency", boxAlpha * 0.9)
			setProp(d.BoxOuter, "Visible", true)

			setProp(d.Box, "Position", v2(lx, ty))
			setProp(d.Box, "Size", v2(bw, bh))
			setProp(d.Box, "Color", boxColor)
			setProp(d.Box, "Thickness", thick)
			setProp(d.Box, "Transparency", boxAlpha)
			setProp(d.Box, "Visible", true)

			if bw >= pad * 2 + 4 and bh >= pad * 2 + 4 then
				setProp(d.BoxInner, "Position", v2(lx + pad, ty + pad))
				setProp(d.BoxInner, "Size", v2(bw - pad * 2, bh - pad * 2))
				setProp(d.BoxInner, "Thickness", 1)
				setProp(d.BoxInner, "Transparency", boxAlpha * 0.85)
				setProp(d.BoxInner, "Visible", true)
			else
				setProp(d.BoxInner, "Visible", false)
			end
		else
			setProp(d.BoxOuter, "Visible", false)
			setProp(d.Box, "Visible", false)
			setProp(d.BoxInner, "Visible", false)
		end

		local b3 = boxesCfg.Box3D
		local drewBox3D = false
		if b3 and b3.Enabled then
			local pts = project3DBox(cam, root, entity.Head, hum)
			if pts then
				local col = tint(b3.RGB or WHITE)
				local alpha = clamp01((1 - toTransparency(b3.Transparency)) * fadeAlpha)
				for i, e in ipairs(BOX3D_EDGES) do
					if not d.Box3D[i] then
						d.Box3D[i] = d._add("Line", { ZIndex = 3, Visible = false })
					end
					setLine(d.Box3D[i], pts[e[1]], pts[e[2]], col, thick, alpha)
				end
				drewBox3D = true
			end
		end
		if not drewBox3D then
			for i = 1, 12 do setProp(d.Box3D[i], "Visible", false) end
		end

		local hpFrac = clamp01(entity.DisplayHealthFrac)
		local trailFrac = clamp01(math.max(hpFrac, entity.TrailHealthFrac))
		if healthCfg.Enabled then
			local barW = math.clamp(math.floor((tonumber(healthCfg.Width) or 3) + 0.5), 2, 5)
			local barX = lx - pad - barW - 3
			local barY = ty
			local barH = math.max(6, bh)
			local fillH = math.max(1, math.floor(barH * hpFrac + 0.5))
			local trailH = math.max(fillH, math.floor(barH * trailFrac + 0.5))

			local lowCol = healthCfg.GradientRGB1 or HEALTH_LOW
			local highCol = healthCfg.GradientRGB2 or HEALTH_HIGH
			local hpCol = healthCfg.Gradient and healthColor(lowCol, highCol, hpFrac) or highCol
			local hpAlpha = clamp01((1 - toTransparency(healthCfg.Transparency)) * fadeAlpha)

			setProp(d.HealthOutline, "Position", v2(barX - 1, barY - 1))
			setProp(d.HealthOutline, "Size", v2(barW + 2, barH + 2))
			setProp(d.HealthOutline, "Transparency", hpAlpha * 0.92)
			setProp(d.HealthOutline, "Visible", true)

			setProp(d.HealthBg, "Position", v2(barX, barY))
			setProp(d.HealthBg, "Size", v2(barW, barH))
			setProp(d.HealthBg, "Transparency", hpAlpha * 0.85)
			setProp(d.HealthBg, "Visible", true)

			if trailH > fillH + 1 then
				setProp(d.HealthTrail, "Position", v2(barX, barY + (barH - trailH)))
				setProp(d.HealthTrail, "Size", v2(barW, trailH))
				setProp(d.HealthTrail, "Transparency", hpAlpha * 0.65)
				setProp(d.HealthTrail, "Visible", true)
			else
				setProp(d.HealthTrail, "Visible", false)
			end

			setProp(d.HealthFill, "Position", v2(barX, barY + (barH - fillH)))
			setProp(d.HealthFill, "Size", v2(barW, fillH))
			setProp(d.HealthFill, "Color", hpCol)
			setProp(d.HealthFill, "Transparency", hpAlpha)
			setProp(d.HealthFill, "Visible", true)

			if healthCfg.HealthText and bh >= 12 then
				local hpStr = tostring(math.floor(curHP + 0.5))
				local txtSize = math.max(9, nameSize - 2)
				local textY = math.clamp(barY + (barH - fillH) - txtSize * 0.5, barY - 2, barY + barH - txtSize + 2)
				setProp(d.HealthText, "Text", hpStr)
				setProp(d.HealthText, "Font", DrawingFont)
				setProp(d.HealthText, "Size", txtSize)
				setProp(d.HealthText, "Center", false)
				setProp(d.HealthText, "Color", healthCfg.Gradient and hpCol or (healthCfg.HealthTextRGB or hpCol))
				setProp(d.HealthText, "Position", v2(barX - getTextWidth(d.HealthText, hpStr, txtSize) - 4, textY))
				setProp(d.HealthText, "Transparency", clamp01((1 - toTransparency(healthCfg.HealthTextTransparency)) * fadeAlpha))
				setProp(d.HealthText, "Visible", true)
			else
				setProp(d.HealthText, "Visible", false)
			end
		else
			setProp(d.HealthOutline, "Visible", false)
			setProp(d.HealthBg, "Visible", false)
			setProp(d.HealthTrail, "Visible", false)
			setProp(d.HealthFill, "Visible", false)
			setProp(d.HealthText, "Visible", false)
		end

		local subSize = math.max(10, nameSize - 1)
		local lineStep = subSize + 2

		if namesCfg.Enabled then
			local txt = namePrefix .. (namesCfg.UseDisplayName and player.DisplayName or player.Name)
			if distTop then
				txt ..= string.format(" [%dm]", math.floor(dist + 0.5))
			end
			local nameAlpha = clamp01((1 - toTransparency(namesCfg.Transparency or 0)) * fadeAlpha)
			placeText(d.Name, txt, nameSize, cx, ty - pad - nameSize - 3, nameColor, nameAlpha)
		else
			setProp(d.Name, "Visible", false)
		end

		local bottomY = by + pad + 2

		if distCfg.Enabled and not distTop then
			local distAlpha = clamp01((1 - toTransparency(distCfg.Transparency or 0)) * fadeAlpha)
			placeText(d.Dist, string.format("%dm", math.floor(dist + 0.5)), subSize, cx, bottomY, distCfg.RGB or Color3.fromRGB(186, 196, 216), distAlpha)
			bottomY += lineStep
		else
			setProp(d.Dist, "Visible", false)
		end

		local weapCfg = c.weapCfg
		if weapCfg.Enabled then
			local wName = entity.WeaponName
			local armed = wName ~= nil and wName ~= "" and wName ~= "None"
			local weapAlpha = clamp01((1 - toTransparency(weapCfg.Transparency or 0)) * fadeAlpha)
			local weapCol = armed and (weapCfg.WeaponTextRGB or weapCfg.RGB or Color3.fromRGB(170, 175, 255)) or Color3.fromRGB(135, 142, 158)
			placeText(d.Weapon, armed and wName or "Unarmed", subSize, cx, bottomY, weapCol, armed and weapAlpha or weapAlpha * 0.78)
		else
			setProp(d.Weapon, "Visible", false)
		end

		local flagsCfg = c.flagsCfg
		if flagsCfg.Enabled then
			local lines = {}
			if isFriend then lines[#lines + 1] = "FRIEND" end
			if isTeam then lines[#lines + 1] = "TEAM" end
			if rawFrac <= 0.3 then lines[#lines + 1] = "LOW HP" end
			if entity.WeaponName and entity.WeaponName ~= "None" then lines[#lines + 1] = "ARMED" end
			if hum and hum.Sit then
				lines[#lines + 1] = "SIT"
			elseif hum and hum.FloorMaterial == Enum.Material.Air then
				lines[#lines + 1] = "AIR"
			end

			if #lines > 0 then
				setProp(d.Flags, "Text", table.concat(lines, "\n"))
				setProp(d.Flags, "Font", DrawingFont)
				setProp(d.Flags, "Size", math.max(9, nameSize - 2))
				setProp(d.Flags, "Color", flagsCfg.RGB or Color3.fromRGB(224, 228, 242))
				setProp(d.Flags, "Transparency", fadeAlpha)
				setProp(d.Flags, "Position", v2(rx + pad + 4, ty))
				setProp(d.Flags, "Visible", true)
			else
				setProp(d.Flags, "Visible", false)
			end
		else
			setProp(d.Flags, "Visible", false)
		end

		local headDotCfg = c.headDotCfg
		local lookCfg = c.lookCfg
		local head = entity.Head
		local headVP
		if (headDotCfg.Enabled or lookCfg.Enabled) and head and head.Parent then
			headVP = w2v(cam, head.Position)
		end

		if headDotCfg.Enabled and headVP and headVP.Z > 0.1 then
			local rad = math.clamp(tonumber(headDotCfg.Radius) or 3, 2, 10)
			local alpha = clamp01((1 - toTransparency(headDotCfg.Transparency)) * fadeAlpha)
			local pos = Vector2.new(headVP.X, headVP.Y)
			setProp(d.HeadDotOutline, "Position", pos)
			setProp(d.HeadDotOutline, "Radius", rad + 1.2)
			setProp(d.HeadDotOutline, "Transparency", alpha * 0.85)
			setProp(d.HeadDotOutline, "Visible", true)
			setProp(d.HeadDot, "Position", pos)
			setProp(d.HeadDot, "Radius", rad)
			setProp(d.HeadDot, "Color", resolveColor(headDotCfg.RGB or Color3.fromRGB(255, 90, 110), entity, opt))
			setProp(d.HeadDot, "Transparency", alpha)
			setProp(d.HeadDot, "Visible", true)
		else
			setProp(d.HeadDot, "Visible", false)
			setProp(d.HeadDotOutline, "Visible", false)
		end

		local drewLook = false
		if lookCfg.Enabled and headVP and headVP.Z > 0.1 then
			local len = math.clamp(tonumber(lookCfg.Length) or 8, 2, 40)
			local tipVP = w2v(cam, head.Position + head.CFrame.LookVector * len)
			if tipVP.Z > 0.1 then
				local a = Vector2.new(headVP.X, headVP.Y)
				local b = Vector2.new(tipVP.X, tipVP.Y)
				local lookThick = tonumber(lookCfg.Thickness) or 1.4
				local alpha = clamp01((1 - toTransparency(lookCfg.Transparency)) * fadeAlpha)
				setLine(d.LookOutline, a, b, nil, lookThick + 1.8, alpha * 0.55)
				setLine(d.Look, a, b, lookCfg.RGB or Color3.fromRGB(255, 220, 90), lookThick, alpha)
				drewLook = true
			end
		end
		if not drewLook then
			setProp(d.Look, "Visible", false)
			setProp(d.LookOutline, "Visible", false)
		end

		local tracerCfg = c.tracerCfg
		if tracerCfg.Enabled then
			local origin = tracerCfg.Origin or "Bottom"
			local fromVec
			if origin == "Center" then
				fromVec = c.center
			elseif origin == "Top" then
				fromVec = Vector2.new(c.viewport.X * 0.5 + OffX, 2 + OffY)
			elseif origin == "Mouse" then
				fromVec = UserInputService:GetMouseLocation() + Vector2.new(OffX, OffY)
			else
				fromVec = Vector2.new(c.viewport.X * 0.5 + OffX, c.viewport.Y - 2 + OffY)
			end
			local toVec = Vector2.new(cx, by)
			local trThick = tonumber(tracerCfg.Thickness) or 1.5
			local alpha = clamp01((1 - toTransparency(tracerCfg.Transparency)) * fadeAlpha)
			setLine(d.TracerOutline, fromVec, toVec, nil, trThick + 1.8, alpha * 0.55)
			setLine(d.Tracer, fromVec, toVec, resolveColor(tracerCfg.RGB or WHITE, entity, opt), trThick, alpha)
		else
			setProp(d.Tracer, "Visible", false)
			setProp(d.TracerOutline, "Visible", false)
		end

		local skelCfg = c.skelCfg
		if skelCfg.Enabled and bh >= 14 then
			local sAlpha = clamp01((1 - toTransparency(skelCfg.Transparency)) * fadeAlpha)
			local sThick = tonumber(skelCfg.Thickness) or 1.4
			local sCol = resolveColor(skelCfg.RGB or WHITE, entity, opt)
			local lines = d.Skel
			local idx = 1
			for _, pair in ipairs(entity.BonePairs) do
				local p1, p2 = pair[1], pair[2]
				if p1.Parent and p2.Parent then
					local a = w2v(cam, p1.Position)
					local b = w2v(cam, p2.Position)
					if a.Z > 0.5 and b.Z > 0.5 then
						local line = lines[idx]
						if not line then
							line = d._add("Line", { ZIndex = 2, Visible = false })
							lines[idx] = line
						end
						setLine(line, Vector2.new(a.X, a.Y), Vector2.new(b.X, b.Y), sCol, math.clamp(sThick, 1, 4), sAlpha)
						idx += 1
					end
				end
			end
			for i = idx, #lines do
				setProp(lines[i], "Visible", false)
			end
		else
			for _, line in ipairs(d.Skel) do
				setProp(line, "Visible", false)
			end
		end
	end

	local nextSyncClock = 0
	local heavyAcc = 0
	local activeList = table.create(32)
	local ctx = {}

	local function sortByDist(a, b)
		return a.Dist < b.Dist
	end

	local function stepESP(dt)
		if Destroyed then return end

		local cfg = getCfg()
		local cam = Workspace.CurrentCamera
		local enabled = cfg and cfg.Enabled == true
		if not enabled or not cam then
			for _, entity in pairs(Registry) do
				hideEntity(entity, false)
			end
			return
		end

		local now = os.clock()
		if now >= nextSyncClock then
			nextSyncClock = now + 0.25
			syncAllPlayers()
		end

		heavyAcc += dt
		local heavyInterval = 0.05
		local perf = rawget(genv, "EXT_PERF")
		if type(perf) == "table" and type(perf.ESPInterval) == "number" then
			heavyInterval = math.max(0.05, perf.ESPInterval)
		end
		local heavy = heavyAcc >= heavyInterval
		if heavy then heavyAcc = 0 end

		local drawCfg = cfg.Drawing or DEFAULT_CONFIG.Drawing
		local D = DEFAULT_CONFIG.Drawing

		ctx.cam = cam
		ctx.now = now
		ctx.heavy = heavy
		ctx.camPos = cam.CFrame.Position
		ctx.viewport = cam.ViewportSize
		refreshOffset()
		ctx.center = Vector2.new(ctx.viewport.X * 0.5 + OffX, ctx.viewport.Y * 0.5 + OffY)
		ctx.maxDist = tonumber(cfg.MaxDistance) or 600
		ctx.fontSize = math.clamp(tonumber(cfg.FontSize) or 13, 10, 24)
		ctx.fadeDist = cfg.FadeOut and cfg.FadeOut.OnDistance == true
		ctx.optCfg = cfg.Options or DEFAULT_CONFIG.Options
		ctx.boxesCfg = drawCfg.Boxes or D.Boxes
		ctx.chamsCfg = drawCfg.Chams or D.Chams
		ctx.healthCfg = drawCfg.Healthbar or D.Healthbar
		ctx.namesCfg = drawCfg.Names or D.Names
		ctx.distCfg = drawCfg.Distances or D.Distances
		ctx.weapCfg = drawCfg.Weapons or D.Weapons
		ctx.flagsCfg = drawCfg.Flags or D.Flags
		ctx.headDotCfg = drawCfg.HeadDot or D.HeadDot
		ctx.lookCfg = drawCfg.LookLine or D.LookLine
		ctx.tracerCfg = drawCfg.Tracers or D.Tracers
		ctx.skelCfg = drawCfg.Skeleton or D.Skeleton
		ctx.arrowCfg = drawCfg.Arrows or D.Arrows
		ctx.healthLerpAlpha = 1 - math.exp(-dt * 16)
		ctx.trailLerpAlpha = 1 - math.exp(-dt * 4.5)
		ctx.boxAlpha = 1 - math.exp(-dt * 35)
		ctx.highlightsUsed = 0
		ctx.needLos = ctx.optCfg.VisibleCheck == true
			or (ctx.chamsCfg.Enabled == true and ctx.chamsCfg.Mode == "Dual")

		local localKey = LocalPlayer and getTeamKey(LocalPlayer) or nil

		table.clear(activeList)
		for player, entity in pairs(Registry) do
			if not player or not player.Parent then
				removeEntity(player)
				continue
			end

			local char = player.Character
			if not char or not char:IsDescendantOf(Workspace) then
				hideEntity(entity, false)
				continue
			end

			if entity.Char ~= char then
				entity.BindCharacter(char)
			end

			local hum = entity.Humanoid
			if not hum or hum.Parent ~= char then
				hum = char:FindFirstChildOfClass("Humanoid")
				entity.Humanoid = hum
			end

			local root = entity.Root
			if not root or root.Parent ~= char then
				root = findRoot(char)
				entity.Root = root
			end

			if not entity.Head or entity.Head.Parent ~= char then
				entity.Head = char:FindFirstChild("Head")
			end

			if #entity.BonePairs == 0 then
				rebuildBoneCache(entity, char)
			end

			if not root then
				hideEntity(entity, false)
				continue
			end

			local curHP, maxHP = resolveHealth(player, char, hum)
			if curHP <= 0 then
				hideEntity(entity, false)
				continue
			end

			local isTeam = localKey ~= nil and getTeamKey(player) == localKey
			if cfg.TeamCheck and isTeam then
				hideEntity(entity, false)
				continue
			end

			local dist = (ctx.camPos - root.Position).Magnitude
			if dist > ctx.maxDist then
				hideEntity(entity, false)
				continue
			end

			local item = entity.ActiveItem
			if not item then
				item = {}
				entity.ActiveItem = item
			end
			item.Entity = entity
			item.Player = player
			item.Dist = dist
			item.Cur = curHP
			item.Frac = clamp01(curHP / maxHP)
			item.IsTeam = isTeam
			activeList[#activeList + 1] = item
		end

		if heavy and ctx.chamsCfg.Enabled and #activeList > 1 then
			table.sort(activeList, sortByDist)
		end

		for _, item in ipairs(activeList) do
			local ok = pcall(drawEntity, item, ctx)
			if not ok then
				hideEntity(item.Entity, false)
			end
		end
	end

	local RenderBindName = "EXT_ESP_Step_" .. tostring(math.random(100000, 999999))
	genv.ESP_RenderBindName = RenderBindName
	RunService:BindToRenderStep(RenderBindName, Enum.RenderPriority.Last.Value + 100, function(dt)
		stepESP(dt or 0.016)
	end)

	local function refreshESP()
		if Destroyed then return end
		local cfg = getCfg()
		if cfg and cfg.Enabled then
			syncAllPlayers()
		else
			for _, entity in pairs(Registry) do
				hideEntity(entity, false)
			end
		end
	end

	local function destroyESP()
		if Destroyed then return end
		Destroyed = true
		pcall(function() RunService:UnbindFromRenderStep(RenderBindName) end)
		for _, conn in ipairs(Connections) do
			pcall(function() conn:Disconnect() end)
		end
		table.clear(Connections)

		for player in pairs(Registry) do
			removeEntity(player)
		end

		pcall(function() ChamsFolder:Destroy() end)
		if FallbackGui then pcall(function() FallbackGui:Destroy() end) end

		genv.ESP_Config = nil
		genv.ESP_Refresh = nil
		genv.RefreshESP = nil
		genv.ESP_Set = nil
		genv.ESP_Destroy = nil
		genv.ESP_Registry = nil
		genv.ESP_BuildUI = nil
		genv.ESP_BuildTab = nil
		genv.ESP_VERSION = nil
		genv.ESP_RenderBindName = nil
		genv.__ExternalESPStandalone = nil
	end

	local function buildControls(secMain, secPlayers, secBoxes, secLabels, secHealth, secChams, secExtras)
		local E = getCfg()
		local D = E.Drawing

		local function addToggle(sec, name, flag, tbl, key, def)
			local cur = tbl[key]
			if cur == nil then cur = def == true end
			return sec:Toggle({
				Name = name,
				Flag = "ESP_" .. flag,
				Default = cur,
				Value = cur,
				Callback = function(v)
					tbl[key] = v
					refreshESP()
				end,
			})
		end

		local function addColor(anchor, sec, name, flag, tbl, key, def)
			local colDef = tbl[key] or def
			local target = (anchor and type(anchor.Colorpicker) == "function" and anchor)
				or (sec and type(sec.Colorpicker) == "function" and sec)
			if target then
				return target:Colorpicker({
					Name = name,
					Flag = "ESP_" .. flag,
					Default = colDef,
					Callback = function(v)
						tbl[key] = v
						refreshESP()
					end,
				})
			end
			return nil
		end

		local function addSlider(sec, name, flag, tbl, key, minV, maxV, defV, dec, suffix)
			local cur = tbl[key]
			if cur == nil then cur = defV end
			return sec:Slider({
				Name = name,
				Flag = "ESP_" .. flag,
				Min = minV,
				Max = maxV,
				Default = cur,
				Value = cur,
				Decimals = dec or 1,
				Suffix = suffix or "",
				Callback = function(v)
					tbl[key] = v
					refreshESP()
				end,
			})
		end

		local function addDropdown(sec, name, flag, tbl, key, items, def)
			local cur = tbl[key] or def
			return sec:Dropdown({
				Name = name,
				Flag = "ESP_" .. flag,
				Items = items,
				Options = items,
				Default = cur,
				Value = cur,
				Callback = function(v)
					tbl[key] = v
					refreshESP()
				end,
			})
		end

		-- Main
		addToggle(secMain, "Enable ESP", "Enabled", E, "Enabled", false)
		addToggle(secMain, "Team Check (Hide Team)", "TeamCheck", E, "TeamCheck", false)
		addToggle(secMain, "Fade By Distance", "FadeDist", E.FadeOut, "OnDistance", false)
		addSlider(secMain, "Max Distance", "MaxDist", E, "MaxDistance", 50, 5000, 600, 1, "m")
		addSlider(secMain, "Font Size", "FontSize", E, "FontSize", 9, 26, 13, 1, "px")

		-- Players & Colors
		local fFlag = addToggle(secPlayers, "Friend Tag [F]", "FriendFlag", E.Options, "Friendcheck", true)
		addColor(fFlag, secPlayers, "Friend Color", "FriendCol", E.Options, "FriendcheckRGB", Color3.fromRGB(95, 190, 255))
		local tFlag = addToggle(secPlayers, "Team Tag [T]", "TeamFlag", E.Options, "Teamcheck", true)
		addColor(tFlag, secPlayers, "Team Color", "TeamCol", E.Options, "TeamcheckRGB", Color3.fromRGB(70, 225, 145))
		local visCol = addToggle(secPlayers, "Visibility Colors", "VisColors", E.Options, "VisibleCheck", false)
		addColor(visCol, secPlayers, "Visible Color", "VisColVisible", E.Options, "VisibleRGB", Color3.fromRGB(52, 255, 140))
		addColor(visCol, secPlayers, "Hidden Color", "VisColHidden", E.Options, "HiddenRGB", Color3.fromRGB(255, 70, 90))
		addToggle(secPlayers, "Use Team Color", "UseTeamColor", E.Options, "UseTeamColor", false)

		-- Boxes
		local fullBox = secBoxes:Toggle({
			Name = "Bounding Box",
			Flag = "ESP_BoxFull",
			Default = (D.Boxes.Full.Enabled == true) or (D.Boxes.Bounding and D.Boxes.Bounding.Enabled == true),
			Value = (D.Boxes.Full.Enabled == true) or (D.Boxes.Bounding and D.Boxes.Bounding.Enabled == true),
			Callback = function(v)
				D.Boxes.Full.Enabled = v
				if D.Boxes.Bounding then D.Boxes.Bounding.Enabled = v end
				refreshESP()
			end,
		})
		addColor(fullBox, secBoxes, "Box Color", "BoxFullCol", D.Boxes.Full, "RGB", Color3.fromRGB(240, 244, 255))
		local filledBox = addToggle(secBoxes, "Filled Box", "BoxFilled", D.Boxes.Filled, "Enabled", true)
		addColor(filledBox, secBoxes, "Fill Color", "BoxFilledCol", D.Boxes.Filled, "RGB", Color3.fromRGB(115, 130, 255))
		addSlider(secBoxes, "Fill Transparency", "BoxFillTr", D.Boxes.Filled, "Transparency", 0, 0.95, 0.65, 0.05, "")
		local gradFill = addToggle(secBoxes, "Gradient Fill", "BoxGradFill", D.Boxes, "GradientFill", true)
		addColor(gradFill, secBoxes, "Fill Top Color", "BoxGradFill1", D.Boxes, "GradientFillRGB1", Color3.fromRGB(115, 130, 255))
		addColor(gradFill, secBoxes, "Fill Bottom Color", "BoxGradFill2", D.Boxes, "GradientFillRGB2", Color3.fromRGB(14, 16, 26))
		local box3d = addToggle(secBoxes, "3D Box", "Box3D", D.Boxes.Box3D, "Enabled", false)
		addColor(box3d, secBoxes, "3D Box Color", "Box3DCol", D.Boxes.Box3D, "RGB", Color3.fromRGB(240, 244, 255))
		addToggle(secBoxes, "Smooth Boxes", "BoxSmooth", D.Boxes, "Smooth", true)
		addSlider(secBoxes, "Box Thickness", "BoxThick", D.Boxes, "Thickness", 1, 3, 1, 1, "px")
		local gradBox = addToggle(secBoxes, "Box Gradient", "BoxGrad", D.Boxes, "Gradient", false)
		addColor(gradBox, secBoxes, "Gradient Start", "BoxGrad1", D.Boxes, "GradientRGB1", Color3.fromRGB(125, 135, 255))
		addColor(gradBox, secBoxes, "Gradient End", "BoxGrad2", D.Boxes, "GradientRGB2", Color3.fromRGB(70, 225, 210))
		addToggle(secBoxes, "Animate Box Gradient", "BoxAnim", D.Boxes, "Animate", false)

		-- Labels
		local nameTog = addToggle(secLabels, "Player Names", "Names", D.Names, "Enabled", true)
		addColor(nameTog, secLabels, "Name Color", "NameCol", D.Names, "RGB", Color3.fromRGB(245, 247, 255))
		addToggle(secLabels, "Use Display Names", "DisplayNames", D.Names, "UseDisplayName", false)
		local distTog = addToggle(secLabels, "Distances", "Distances", D.Distances, "Enabled", true)
		addColor(distTog, secLabels, "Distance Color", "DistCol", D.Distances, "RGB", Color3.fromRGB(186, 196, 216))
		addDropdown(secLabels, "Distance Position", "DistPos", D.Distances, "Position", { "Bottom", "Top" }, "Bottom")
		local weapTog = addToggle(secLabels, "Equipped Weapon", "Weapons", D.Weapons, "Enabled", true)
		addColor(weapTog, secLabels, "Weapon Color", "WeapCol", D.Weapons, "WeaponTextRGB", Color3.fromRGB(170, 175, 255))
		addToggle(secLabels, "Status Flags", "Flags", D.Flags, "Enabled", false)

		-- Health
		addToggle(secHealth, "Health Bar", "HealthBar", D.Healthbar, "Enabled", true)
		addToggle(secHealth, "Health Text", "HealthText", D.Healthbar, "HealthText", true)
		addToggle(secHealth, "Smooth Health Lerp", "HealthLerp", D.Healthbar, "Lerp", true)
		local hpGrad = addToggle(secHealth, "Gradient Health", "HealthGrad", D.Healthbar, "Gradient", true)
		addColor(hpGrad, secHealth, "Low HP Color", "HPLow", D.Healthbar, "GradientRGB1", Color3.fromRGB(255, 65, 85))
		addColor(hpGrad, secHealth, "Full HP Color", "HPHigh", D.Healthbar, "GradientRGB2", Color3.fromRGB(70, 245, 145))

		-- Chams
		local chamTog = addToggle(secChams, "Enable Chams", "ChamsEnabled", D.Chams, "Enabled", true)
		addColor(chamTog, secChams, "Fill Color", "ChamsFill", D.Chams, "FillRGB", Color3.fromRGB(115, 130, 255))
		addColor(chamTog, secChams, "Outline Color", "ChamsOutline", D.Chams, "OutlineRGB", Color3.fromRGB(205, 215, 255))
		local chamModes = { "Highlight", "Thermal", "Pulse", "Dual", "Health", "Rainbow", "Team", "Adornment" }
		secChams:Dropdown({
			Name = "Chams Mode",
			Flag = "ESP_ChamsMode",
			Items = chamModes,
			Options = chamModes,
			Default = D.Chams.Mode or "Highlight",
			Value = D.Chams.Mode or "Highlight",
			Callback = function(v)
				D.Chams.Mode = v
				D.Chams.Thermal = (v == "Thermal")
				refreshESP()
			end,
		})
		local visTog = addToggle(secChams, "Visible Only (Occluded)", "ChamsVisOnly", D.Chams, "VisibleCheck", false)
		addColor(visTog, secChams, "Dual Visible Color", "ChamsVisCol", D.Chams, "VisibleRGB", Color3.fromRGB(52, 255, 140))
		addSlider(secChams, "Fill Transparency", "ChamsFillTr", D.Chams, "Fill_Transparency", 0, 100, 78, 1, "%")
		addSlider(secChams, "Outline Transparency", "ChamsOutTr", D.Chams, "Outline_Transparency", 0, 100, 45, 1, "%")
		addSlider(secChams, "Pulse Speed", "ChamsPulse", D.Chams, "PulseSpeed", 0.5, 8, 2.5, 0.1, "x")

		-- Extras
		local trTog = addToggle(secExtras, "Tracers", "Tracers", D.Tracers, "Enabled", false)
		addColor(trTog, secExtras, "Tracer Color", "TracerCol", D.Tracers, "RGB", Color3.fromRGB(255, 255, 255))
		addDropdown(secExtras, "Tracer Origin", "TracerOrigin", D.Tracers, "Origin", { "Bottom", "Center", "Top", "Mouse" }, "Bottom")
		addSlider(secExtras, "Tracer Thickness", "TracerThick", D.Tracers, "Thickness", 1, 5, 1.5, 0.1, "px")
		local skTog = addToggle(secExtras, "Skeleton", "Skeleton", D.Skeleton, "Enabled", false)
		addColor(skTog, secExtras, "Skeleton Color", "SkelCol", D.Skeleton, "RGB", Color3.fromRGB(255, 255, 255))
		addSlider(secExtras, "Skeleton Thickness", "SkelThick", D.Skeleton, "Thickness", 1, 5, 1.4, 0.1, "px")
		local hdTog = addToggle(secExtras, "Head Dot", "HeadDot", D.HeadDot, "Enabled", false)
		addColor(hdTog, secExtras, "Head Dot Color", "HeadDotCol", D.HeadDot, "RGB", Color3.fromRGB(255, 90, 110))
		local lkTog = addToggle(secExtras, "Look Direction", "LookLine", D.LookLine, "Enabled", false)
		addColor(lkTog, secExtras, "Look Color", "LookCol", D.LookLine, "RGB", Color3.fromRGB(255, 220, 90))
		addSlider(secExtras, "Look Length", "LookLen", D.LookLine, "Length", 2, 40, 8, 1, "st")
		local arTog = addToggle(secExtras, "Offscreen Arrows", "Arrows", D.Arrows, "Enabled", false)
		addColor(arTog, secExtras, "Arrow Color", "ArrowCol", D.Arrows, "RGB", Color3.fromRGB(255, 75, 95))
		addSlider(secExtras, "Arrow Size", "ArrowSize", D.Arrows, "Size", 8, 36, 16, 1, "px")
		addSlider(secExtras, "Arrow Radius", "ArrowDist", D.Arrows, "Distance", 50, 320, 140, 1, "px")
		addToggle(secExtras, "Arrow Outline", "ArrowOutline", D.Arrows, "Outlined", true)
	end

	local function buildESPTab(target)
		if type(target) ~= "table" and type(target) ~= "userdata" then return false end
		local ok = pcall(function()
			local page = target
			if type(target.Page) == "function" and type(target.Section) ~= "function" then
				page = target:Page({ Name = "ESP", Icon = "rbxthumb://type=Asset&id=104303136903310&w=150&h=150" })
			elseif type(target.Tab) == "function" and type(target.Section) ~= "function" then
				page = target:Tab({ Name = "ESP", Icon = "rbxthumb://type=Asset&id=104303136903310&w=150&h=150" })
			end

			if type(page.Section) == "function" then
				local function mkSec(name, sideIdx)
					local sideVal = (type(page.ColumnsData) == "table") and sideIdx or (sideIdx == 2 and "Right" or "Left")
					return page:Section({ Name = name, Side = sideVal })
				end
				buildControls(
					mkSec("Main", 1),
					mkSec("Players & Colors", 1),
					mkSec("Boxes", 1),
					mkSec("Labels", 2),
					mkSec("Health", 2),
					mkSec("Chams", 2),
					mkSec("Extras", 2)
				)
			else
				buildControls(target, target, target, target, target, target, target)
			end
		end)
		return ok
	end

	genv.ESP_VERSION = ESP_VERSION
	genv.ESP_Config = ConfigProxy
	genv.ESP_Registry = Registry
	genv.RefreshESP = refreshESP
	genv.ESP_Refresh = refreshESP
	genv.ESP_Destroy = destroyESP
	genv.ESP_BuildTab = buildESPTab
	genv.ESP_BuildUI = buildESPTab
	genv.ESP_Set = function(path, value)
		local node = getCfg()
		local parts = {}
		for chunk in string.gmatch(tostring(path), "[^%.]+") do
			parts[#parts + 1] = chunk
		end
		for i = 1, #parts - 1 do
			local k = parts[i]
			if type(node[k]) ~= "table" then node[k] = {} end
			node = node[k]
		end
		if #parts > 0 then
			node[parts[#parts]] = value
		end
		refreshESP()
	end
end
