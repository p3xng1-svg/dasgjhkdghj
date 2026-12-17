--// MEL'S HC - Dark Solid Purple GUI (FULLY WORKING WITH SILENT AIM)
--// Paste into executor and run

local APPROVED_USERS = {
	3634382316, 3714909849, 1741417460, 11594521867, 10500327205, 3275440598,
	11087539964, 9808272599, 11819698559, 6088220232, 11453886264, 2813381808,
	4445311461, 2561380744, 11895115452, 10693768197
}

local services = {
    Players = game:GetService("Players"),
    TweenService = game:GetService("TweenService"),
    UIS = game:GetService("UserInputService"),
    RunService = game:GetService("RunService"),
    Lighting = game:GetService("Lighting"),
    CoreGui = game:GetService("CoreGui"),
    StarterGui = game:GetService("StarterGui"),
    ReplicatedStorage = game:GetService("ReplicatedStorage"),
    SoundService = game:GetService("SoundService"),
    ContentProvider = game:GetService("ContentProvider"),
    Debris = game:GetService("Debris"),
    HttpService = game:GetService("HttpService"),
    MarketplaceService = game:GetService("MarketplaceService"),
    Stats = game:GetService("Stats"),
}

local LocalPlayer = services.Players.LocalPlayer

local function IsApproved(userId)
    for _, id in ipairs(APPROVED_USERS) do
        if id == userId then return true end
    end
    return false
end

if not IsApproved(LocalPlayer.UserId) then
    local inviteLink = "https://discord.gg/hB7Uz6xyX"
    if setclipboard then
        pcall(setclipboard, inviteLink)
    elseif toclipboard then
        pcall(toclipboard, inviteLink)
    elseif set_clipboard then
        pcall(set_clipboard, inviteLink)
    end
    LocalPlayer:Kick("tried stealing my script https://discord.gg/hB7Uz6xyX XO.")
    return
end
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local lp = Players.LocalPlayer
local cam = workspace.CurrentCamera
local mouse = lp:GetMouse()

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local lp = Players.LocalPlayer
local cam = workspace.CurrentCamera
local mouse = lp:GetMouse()
local pg = lp:WaitForChild("PlayerGui")

do
	local old1 = pg:FindFirstChild("MelsHC")
	if old1 then old1:Destroy() end
	local old2 = pg:FindFirstChild("MelsHC_Status")
	if old2 then old2:Destroy() end
end

--==================================================
-- ORIGINAL FOG SNAPSHOT
--==================================================

local originalFogColor = Lighting.FogColor
local originalFogStart = Lighting.FogStart
local originalFogEnd = Lighting.FogEnd
local originalAtmosphere = Lighting:FindFirstChildOfClass("Atmosphere")
local originalAtmosphereFogColor = originalAtmosphere and originalAtmosphere.Color or nil
local originalAtmosphereDensity = originalAtmosphere and originalAtmosphere.Density or nil
local originalAtmosphereHaze = originalAtmosphere and originalAtmosphere.Haze or nil
local originalAtmosphereGlare = originalAtmosphere and originalAtmosphere.Glare or nil

local originalAtmosphereState = nil
if originalAtmosphere then
	originalAtmosphereState = {
		Color = originalAtmosphere.Color,
		Decay = originalAtmosphere.Decay,
		Density = originalAtmosphere.Density,
		Glare = originalAtmosphere.Glare,
		Haze = originalAtmosphere.Haze,
	}
end

--==================================================
-- CONFIG
--==================================================

local cfg = {
	silentAim = true,
	uiToggleKey = Enum.KeyCode.F6,
	silentAimHitChance = 100,
	silentAimFOV = 100,
	silentAimFOVShow = false,
	silentAimFOVColor = Color3.fromRGB(160, 210, 235),
	silentAimPart = "UpperTorso",
	silentAimClosestPart = false,
	silentAimTeamCheck = false,
	silentAimWallCheck = false,
	silentAimKnockCheck = false,
	silentAimMaxDist = 1000,
	bypassRevolver = false,
}

local whitelist = {}

local bodyPartsList = {
	"Head", "UpperTorso", "HumanoidRootPart", "LowerTorso",
	"LeftUpperArm", "RightUpperArm", "LeftLowerArm", "RightLowerArm",
	"LeftHand", "RightHand", "LeftUpperLeg", "RightUpperLeg",
	"LeftLowerLeg", "RightLowerLeg", "LeftFoot", "RightFoot", "Closest Part"
}

local colorPresets = {
	{Name = "Purple", Color = Color3.fromRGB(120, 50, 160)},
	{Name = "Pink", Color = Color3.fromRGB(220, 70, 150)},
	{Name = "Blue", Color = Color3.fromRGB(60, 110, 220)},
	{Name = "Green", Color = Color3.fromRGB(70, 180, 100)},
	{Name = "Red", Color = Color3.fromRGB(210, 60, 65)},
	{Name = "Yellow", Color = Color3.fromRGB(220, 190, 60)},
	{Name = "Orange", Color = Color3.fromRGB(220, 120, 50)},
	{Name = "Magenta", Color = Color3.fromRGB(255, 0, 255)},
	{Name = "White", Color = Color3.fromRGB(255, 255, 255)},
}

local function hexToColor3(value)
	value = tostring(value or ""):gsub("%s+", ""):gsub("^#", "")
	if #value == 3 then value = value:gsub("(.)", "%1%1") end
	if #value ~= 6 or not value:match("^%x%x%x%x%x%x$") then return nil end
	return Color3.fromRGB(
		tonumber(value:sub(1,2), 16),
		tonumber(value:sub(3,4), 16),
		tonumber(value:sub(5,6), 16)
	)
end

--==================================================
-- COLORS
--==================================================

local PURPLE = Color3.fromRGB(20, 10, 27)
local PURPLE_LIGHT = Color3.fromRGB(27, 14, 36)
local PURPLE_SELECTED = Color3.fromRGB(55, 25, 70)
local PURPLE_BORDER = Color3.fromRGB(70, 32, 88)
local PURPLE_HOVER = Color3.fromRGB(38, 19, 48)
local WHITE = Color3.fromRGB(239, 230, 245)
local TEXT = Color3.fromRGB(205, 191, 213)

--==================================================
-- SCREEN GUI
--==================================================

local gui = Instance.new("ScreenGui")
gui.Name = "MelsHC"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = pg

local main = Instance.new("Frame")
main.Name = "Main"
main.Parent = gui
main.Size = UDim2.fromOffset(450, 315)
main.Position = UDim2.new(0.5, -225, 0.5, -157)
main.BackgroundColor3 = PURPLE
main.BorderSizePixel = 0
main.ClipsDescendants = true

local mc = Instance.new("UICorner")
mc.CornerRadius = UDim.new(0, 17)
mc.Parent = main

local ms = Instance.new("UIStroke")
ms.Color = PURPLE_BORDER
ms.Thickness = 1.4
ms.Transparency = 0.18
ms.Parent = main

local topGloss = Instance.new("Frame")
topGloss.Parent = main
topGloss.Size = UDim2.new(1, -30, 0, 2)
topGloss.Position = UDim2.fromOffset(15, 8)
topGloss.BackgroundColor3 = Color3.fromRGB(105, 55, 125)
topGloss.BackgroundTransparency = 0.55
topGloss.BorderSizePixel = 0
topGloss.ZIndex = 10

local tgc = Instance.new("UICorner")
tgc.CornerRadius = UDim.new(1, 0)
tgc.Parent = topGloss

local title = Instance.new("TextLabel")
title.Parent = main
title.Size = UDim2.fromOffset(250, 30)
title.Position = UDim2.fromOffset(18, 12)
title.BackgroundTransparency = 1
title.Text = "MEL'S HC"
title.TextColor3 = WHITE
title.TextSize = 19
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.ZIndex = 5

local divider = Instance.new("Frame")
divider.Parent = main
divider.Size = UDim2.new(1, -32, 0, 1)
divider.Position = UDim2.fromOffset(16, 52)
divider.BackgroundColor3 = Color3.fromRGB(52, 26, 65)
divider.BorderSizePixel = 0
divider.ZIndex = 5

local sidebar = Instance.new("ScrollingFrame")
sidebar.Name = "Sidebar"
sidebar.Parent = main
sidebar.Size = UDim2.fromOffset(120, 196)
sidebar.Position = UDim2.fromOffset(12, 64)
sidebar.BackgroundColor3 = PURPLE
sidebar.BorderSizePixel = 0
sidebar.ScrollBarThickness = 2
sidebar.ScrollingDirection = Enum.ScrollingDirection.Y
sidebar.ScrollBarImageColor3 = PURPLE_BORDER
sidebar.ScrollBarImageTransparency = 0.35
sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
sidebar.ClipsDescendants = true

local tabLay = Instance.new("UIListLayout")
tabLay.Parent = sidebar
tabLay.Padding = UDim.new(0, 7)
tabLay.HorizontalAlignment = Enum.HorizontalAlignment.Center
tabLay.SortOrder = Enum.SortOrder.LayoutOrder

local tabPad = Instance.new("UIPadding")
tabPad.Parent = sidebar
tabPad.PaddingTop = UDim.new(0, 4)
tabPad.PaddingBottom = UDim.new(0, 4)

local content = Instance.new("Frame")
content.Name = "Content"
content.Parent = main
content.Size = UDim2.new(1, -145, 0, 238)
content.Position = UDim2.fromOffset(137, 64)
content.BackgroundColor3 = PURPLE
content.BorderSizePixel = 0
content.ClipsDescendants = true

local cc = Instance.new("UICorner")
cc.CornerRadius = UDim.new(0, 12)
cc.Parent = content

local cStroke = Instance.new("UIStroke")
cStroke.Color = Color3.fromRGB(55, 27, 68)
cStroke.Thickness = 1
cStroke.Transparency = 0.45
cStroke.Parent = content

local dragArea = Instance.new("Frame")
dragArea.Name = "DragArea"
dragArea.Parent = main
dragArea.Size = UDim2.new(1, -150, 0, 52)
dragArea.Position = UDim2.fromOffset(0, 0)
dragArea.BackgroundTransparency = 1
dragArea.ZIndex = 30
dragArea.Active = true

local dragging = false
local dragStart, startPos
dragArea.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
		dragStart = input.Position
		startPos = main.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)
UIS.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - dragStart
		main.Position = UDim2.new(
			startPos.X.Scale, startPos.X.Offset + delta.X,
			startPos.Y.Scale, startPos.Y.Offset + delta.Y
		)
	end
end)

-- Profile with avatar
local profileBg = Instance.new("Frame")
profileBg.Parent = main
profileBg.Size = UDim2.fromOffset(120, 56)
profileBg.Position = UDim2.fromOffset(12, 256)
profileBg.BackgroundColor3 = PURPLE
profileBg.BorderSizePixel = 0
profileBg.ZIndex = 24

local profileAvatar = Instance.new("ImageLabel")
profileAvatar.Parent = main
profileAvatar.Size = UDim2.fromOffset(36, 36)
profileAvatar.Position = UDim2.fromOffset(17, 266)
profileAvatar.BackgroundColor3 = PURPLE_LIGHT
profileAvatar.BorderSizePixel = 0
profileAvatar.ZIndex = 25

local pAc = Instance.new("UICorner")
pAc.CornerRadius = UDim.new(1, 0)
pAc.Parent = profileAvatar

local pAs = Instance.new("UIStroke")
pAs.Color = PURPLE_BORDER
pAs.Thickness = 1
pAs.Transparency = 0.4
pAs.Parent = profileAvatar

local profileName = Instance.new("TextLabel")
profileName.Parent = main
profileName.Size = UDim2.fromOffset(68, 16)
profileName.Position = UDim2.fromOffset(60, 268)
profileName.BackgroundTransparency = 1
profileName.Text = lp.DisplayName
profileName.TextColor3 = WHITE
profileName.TextSize = 11
profileName.Font = Enum.Font.GothamBold
profileName.TextXAlignment = Enum.TextXAlignment.Left
profileName.TextTruncate = Enum.TextTruncate.AtEnd
profileName.ZIndex = 25

local profileUsername = Instance.new("TextLabel")
profileUsername.Parent = main
profileUsername.Size = UDim2.fromOffset(68, 14)
profileUsername.Position = UDim2.fromOffset(60, 284)
profileUsername.BackgroundTransparency = 1
profileUsername.Text = "@" .. lp.Name
profileUsername.TextColor3 = TEXT
profileUsername.TextTransparency = 0.35
profileUsername.TextSize = 9
profileUsername.Font = Enum.Font.GothamMedium
profileUsername.TextXAlignment = Enum.TextXAlignment.Left
profileUsername.TextTruncate = Enum.TextTruncate.AtEnd
profileUsername.ZIndex = 25

task.defer(function()
	local s, image = pcall(function()
		return Players:GetUserThumbnailAsync(lp.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
	end)
	if s and profileAvatar.Parent then profileAvatar.Image = image end
end)

-- Pages
local tabNames = {"silent", "bloom", "sunray", "gloss", "fog", "whitelist", "avatar", "settings"}
local pages = {}
local buttons = {}
local currentPage = nil

for i, name in ipairs(tabNames) do
	local page = Instance.new("ScrollingFrame")
	page.Name = name .. "Page"
	page.Parent = content
	page.LayoutOrder = i
	page.Size = UDim2.new(1, -18, 1, -18)
	page.Position = UDim2.fromOffset(9, 9)
	page.BackgroundTransparency = 1
	page.BorderSizePixel = 0
	page.ScrollBarThickness = 2
	page.ScrollingDirection = Enum.ScrollingDirection.Y
	page.ScrollBarImageColor3 = PURPLE_BORDER
	page.ScrollBarImageTransparency = 0.3
	page.CanvasSize = UDim2.new(0, 0, 0, 0)
	page.Visible = (i == 1)
	page.ZIndex = 3
	pages[name] = page
	if i == 1 then currentPage = page end

	local lay = Instance.new("UIListLayout")
	lay.Parent = page
	lay.Padding = UDim.new(0, 7)
	lay.SortOrder = Enum.SortOrder.LayoutOrder

	local pad = Instance.new("UIPadding")
	pad.Parent = page
	pad.PaddingLeft = UDim.new(0, 10)
	pad.PaddingRight = UDim.new(0, 10)
	pad.PaddingTop = UDim.new(0, 8)
	pad.PaddingBottom = UDim.new(0, 10)

	lay:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		page.CanvasSize = UDim2.new(0, 0, 0, lay.AbsoluteContentSize.Y + 20)
	end)

	local btn = Instance.new("TextButton")
	btn.Parent = sidebar
	btn.Name = name
	btn.Size = UDim2.fromOffset(120, 42)
	btn.BackgroundColor3 = (i == 1) and PURPLE_SELECTED or PURPLE_LIGHT
	btn.BorderSizePixel = 0
	btn.Text = ""
	btn.AutoButtonColor = false
	btn.LayoutOrder = i
	btn.ZIndex = 4

	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 9)
	corner.Parent = btn

	local stroke = Instance.new("UIStroke")
	stroke.Color = PURPLE_BORDER
	stroke.Thickness = 1
	stroke.Transparency = 0.58
	stroke.Parent = btn

	local text = Instance.new("TextLabel")
	text.Parent = btn
	text.Size = UDim2.new(1, -20, 1, 0)
	text.Position = UDim2.fromOffset(11, 0)
	text.BackgroundTransparency = 1
	text.Text = name
	text.TextColor3 = TEXT
	text.TextSize = 12
	text.Font = Enum.Font.GothamMedium
	text.TextXAlignment = Enum.TextXAlignment.Left
	text.ZIndex = 5

	local ind = Instance.new("Frame")
	ind.Name = "Indicator"
	ind.Parent = btn
	ind.Size = UDim2.fromOffset(2, 22)
	ind.Position = UDim2.new(0, 0, 0.5, -11)
	ind.BackgroundColor3 = Color3.fromRGB(145, 75, 175)
	ind.BorderSizePixel = 0
	ind.Visible = (i == 1)
	ind.ZIndex = 6

	local indc = Instance.new("UICorner")
	indc.CornerRadius = UDim.new(1, 0)
	indc.Parent = ind

	btn.MouseEnter:Connect(function()
		if not btn:GetAttribute("Selected") then
			TweenService:Create(btn, TweenInfo.new(0.11), {BackgroundColor3 = PURPLE_HOVER}):Play()
		end
	end)
	btn.MouseLeave:Connect(function()
		if not btn:GetAttribute("Selected") then
			TweenService:Create(btn, TweenInfo.new(0.11), {BackgroundColor3 = PURPLE_LIGHT}):Play()
		end
	end)
	btn.MouseButton1Click:Connect(function()
		if currentPage then currentPage.Visible = false end
		for pn, pg2 in pairs(pages) do
			if pn == name then pg2.Visible = true end
		end
		currentPage = pages[name]
		for _, b in pairs(buttons) do
			b:SetAttribute("Selected", false)
			TweenService:Create(b, TweenInfo.new(0.12), {BackgroundColor3 = PURPLE_LIGHT}):Play()
			local oi = b:FindFirstChild("Indicator")
			if oi then oi.Visible = false end
		end
		btn:SetAttribute("Selected", true)
		TweenService:Create(btn, TweenInfo.new(0.12), {BackgroundColor3 = PURPLE_SELECTED}):Play()
		ind.Visible = true
	end)
	btn:SetAttribute("Selected", i == 1)
	buttons[name] = btn
end

task.wait(0.1)
sidebar.CanvasSize = UDim2.new(0, 0, 0, tabLay.AbsoluteContentSize.Y + 8)
tabLay:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
	sidebar.CanvasSize = UDim2.new(0, 0, 0, tabLay.AbsoluteContentSize.Y + 8)
end)

local dragSliderFn = nil
UIS.InputChanged:Connect(function(input)
	if dragSliderFn and input.UserInputType == Enum.UserInputType.MouseMovement then
		dragSliderFn(input.Position.X)
	end
end)
UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragSliderFn = nil
	end
end)

--==================================================
-- FACTORIES
--==================================================

local function makeToggle(page, name, def, ord, cb)
	local holder = Instance.new("Frame")
	holder.Parent = page
	holder.Size = UDim2.new(1, 0, 0, 31)
	holder.BackgroundTransparency = 1
	holder.LayoutOrder = ord

	local label = Instance.new("TextLabel")
	label.Parent = holder
	label.Size = UDim2.new(1, -55, 1, 0)
	label.BackgroundTransparency = 1
	label.Text = name
	label.TextColor3 = TEXT
	label.TextSize = 12
	label.Font = Enum.Font.GothamMedium
	label.TextXAlignment = Enum.TextXAlignment.Left

	local sw = Instance.new("TextButton")
	sw.Parent = holder
	sw.Size = UDim2.fromOffset(38, 22)
	sw.Position = UDim2.new(1, -38, 0.5, -11)
	sw.BackgroundColor3 = def and PURPLE_SELECTED or PURPLE_LIGHT
	sw.BorderSizePixel = 0
	sw.Text = ""
	sw.AutoButtonColor = false

	local sc1 = Instance.new("UICorner")
	sc1.CornerRadius = UDim.new(1, 0)
	sc1.Parent = sw

	local ss = Instance.new("UIStroke")
	ss.Color = PURPLE_BORDER
	ss.Thickness = 1
	ss.Transparency = 0.4
	ss.Parent = sw

	local knob = Instance.new("Frame")
	knob.Parent = sw
	knob.Size = UDim2.fromOffset(16, 16)
	knob.Position = def and UDim2.new(1, -19, 0, 3) or UDim2.fromOffset(3, 3)
	knob.BackgroundColor3 = def and WHITE or Color3.fromRGB(170, 160, 175)
	knob.BorderSizePixel = 0

	local kc = Instance.new("UICorner")
	kc.CornerRadius = UDim.new(1, 0)
	kc.Parent = knob

	local en = def
	sw.MouseButton1Click:Connect(function()
		en = not en
		TweenService:Create(sw, TweenInfo.new(0.15), {
			BackgroundColor3 = en and PURPLE_SELECTED or PURPLE_LIGHT
		}):Play()
		TweenService:Create(knob, TweenInfo.new(0.15), {
			Position = en and UDim2.new(1, -19, 0, 3) or UDim2.fromOffset(3, 3),
			BackgroundColor3 = en and WHITE or Color3.fromRGB(170, 160, 175)
		}):Play()
		if cb then cb(en) end
	end)
end

local function makeSlider(page, name, mn, mx, def, ord, cb, isFloat)
	def = math.clamp(def, mn, mx)
	local label = Instance.new("TextLabel")
	label.Parent = page
	label.Size = UDim2.new(1, 0, 0, 18)
	label.BackgroundTransparency = 1
	label.Text = name .. "     " .. (isFloat and string.format("%.2f", def) or tostring(def))
	label.TextColor3 = TEXT
	label.TextSize = 12
	label.Font = Enum.Font.GothamMedium
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.LayoutOrder = ord

	local bar = Instance.new("TextButton")
	bar.Parent = page
	bar.Size = UDim2.new(1, 0, 0, 10)
	bar.BackgroundColor3 = PURPLE_LIGHT
	bar.BorderSizePixel = 0
	bar.Text = ""
	bar.AutoButtonColor = false
	bar.LayoutOrder = ord + 1

	local bc1 = Instance.new("UICorner")
	bc1.CornerRadius = UDim.new(1, 0)
	bc1.Parent = bar

	local pct = math.clamp((def - mn) / (mx - mn), 0, 1)
	local fill = Instance.new("Frame")
	fill.Parent = bar
	fill.Size = UDim2.new(pct, 0, 1, 0)
	fill.BackgroundColor3 = PURPLE_SELECTED
	fill.BorderSizePixel = 0

	local fc = Instance.new("UICorner")
	fc.CornerRadius = UDim.new(1, 0)
	fc.Parent = fill

	local knob = Instance.new("Frame")
	knob.Parent = bar
	knob.Size = UDim2.fromOffset(14, 14)
	knob.Position = UDim2.new(pct, -7, 0.5, -7)
	knob.BackgroundColor3 = WHITE
	knob.BorderSizePixel = 0
	knob.ZIndex = 5

	local kc = Instance.new("UICorner")
	kc.CornerRadius = UDim.new(1, 0)
	kc.Parent = knob

	local function update(x)
		local p = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
		local v = mn + (mx - mn) * p
		if isFloat then v = math.floor(v * 100 + 0.5) / 100 else v = math.floor(v + 0.5) end
		v = math.clamp(v, mn, mx)
		local vp = (v - mn) / (mx - mn)
		label.Text = name .. "     " .. (isFloat and string.format("%.2f", v) or tostring(v))
		fill.Size = UDim2.new(vp, 0, 1, 0)
		knob.Position = UDim2.new(vp, -7, 0.5, -7)
		if cb then cb(v) end
	end

	bar.MouseButton1Down:Connect(function()
		dragSliderFn = update
		update(UIS:GetMouseLocation().X)
	end)
end

local function makeResetButton(page, ord, label, cb)
	local holder = Instance.new("Frame")
	holder.Parent = page
	holder.Size = UDim2.new(1, 0, 0, 40)
	holder.BackgroundTransparency = 1
	holder.LayoutOrder = ord

	local btn = Instance.new("TextButton")
	btn.Parent = holder
	btn.Size = UDim2.new(0.6, 0, 0, 30)
	btn.Position = UDim2.new(0.2, 0, 0.5, -15)
	btn.BackgroundColor3 = PURPLE_LIGHT
	btn.BorderSizePixel = 0
	btn.Text = label
	btn.TextColor3 = WHITE
	btn.TextSize = 12
	btn.Font = Enum.Font.GothamMedium
	btn.AutoButtonColor = false

	local rc = Instance.new("UICorner")
	rc.CornerRadius = UDim.new(0, 8)
	rc.Parent = btn

	local rs = Instance.new("UIStroke")
	rs.Color = PURPLE_BORDER
	rs.Thickness = 1
	rs.Transparency = 0.5
	rs.Parent = btn

	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.11), {BackgroundColor3 = PURPLE_HOVER}):Play()
	end)
	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.11), {BackgroundColor3 = PURPLE_LIGHT}):Play()
	end)
	btn.MouseButton1Click:Connect(cb)
end

local function makeDropdown(page, name, options, defaultOption, ord, cb)
	local label = Instance.new("TextLabel")
	label.Parent = page
	label.Size = UDim2.new(1, 0, 0, 18)
	label.BackgroundTransparency = 1
	label.Text = name
	label.TextColor3 = TEXT
	label.TextSize = 12
	label.Font = Enum.Font.GothamMedium
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.LayoutOrder = ord

	local dropdown = Instance.new("TextButton")
	dropdown.Parent = page
	dropdown.Size = UDim2.new(1, 0, 0, 34)
	dropdown.BackgroundColor3 = PURPLE_LIGHT
	dropdown.BorderSizePixel = 0
	dropdown.Text = ""
	dropdown.AutoButtonColor = false
	dropdown.LayoutOrder = ord + 1
	dropdown.ZIndex = 10

	local dc = Instance.new("UICorner")
	dc.CornerRadius = UDim.new(0, 8)
	dc.Parent = dropdown

	local ds = Instance.new("UIStroke")
	ds.Color = PURPLE_BORDER
	ds.Thickness = 1
	ds.Transparency = 0.45
	ds.Parent = dropdown

	local selectedText = Instance.new("TextLabel")
	selectedText.Parent = dropdown
	selectedText.Size = UDim2.new(1, -35, 1, 0)
	selectedText.Position = UDim2.fromOffset(12, 0)
	selectedText.BackgroundTransparency = 1
	selectedText.Text = defaultOption
	selectedText.TextColor3 = TEXT
	selectedText.TextSize = 12
	selectedText.Font = Enum.Font.GothamMedium
	selectedText.TextXAlignment = Enum.TextXAlignment.Left
	selectedText.ZIndex = 11

	local arrow = Instance.new("TextLabel")
	arrow.Parent = dropdown
	arrow.Size = UDim2.fromOffset(25, 34)
	arrow.Position = UDim2.new(1, -30, 0, 0)
	arrow.BackgroundTransparency = 1
	arrow.Text = "v"
	arrow.TextColor3 = TEXT
	arrow.TextSize = 16
	arrow.Font = Enum.Font.GothamBold
	arrow.ZIndex = 11

	local dropdownOpen = false
	local optionHolder = Instance.new("ScrollingFrame")
	optionHolder.Parent = dropdown
	optionHolder.Size = UDim2.new(1, 0, 0, 0)
	optionHolder.Position = UDim2.fromOffset(0, 37)
	optionHolder.BackgroundColor3 = PURPLE_LIGHT
	optionHolder.BorderSizePixel = 0
	optionHolder.ClipsDescendants = true
	optionHolder.ScrollingDirection = Enum.ScrollingDirection.Y
	optionHolder.ScrollBarThickness = 2
	optionHolder.ScrollBarImageColor3 = PURPLE_BORDER
	optionHolder.ScrollBarImageTransparency = 0.25
	optionHolder.CanvasSize = UDim2.new(0, 0, 0, #options * 29)
	optionHolder.ZIndex = 20

	local oc = Instance.new("UICorner")
	oc.CornerRadius = UDim.new(0, 8)
	oc.Parent = optionHolder

	local ol = Instance.new("UIListLayout")
	ol.SortOrder = Enum.SortOrder.LayoutOrder
	ol.Parent = optionHolder

	for i, option in ipairs(options) do
		local ob = Instance.new("TextButton")
		ob.Parent = optionHolder
		ob.Size = UDim2.new(1, 0, 0, 29)
		ob.BackgroundColor3 = PURPLE_LIGHT
		ob.BorderSizePixel = 0
		ob.Text = option
		ob.TextColor3 = TEXT
		ob.TextSize = 11
		ob.Font = Enum.Font.GothamMedium
		ob.TextXAlignment = Enum.TextXAlignment.Left
		ob.AutoButtonColor = false
		ob.LayoutOrder = i
		ob.ZIndex = 21

		local pad = Instance.new("UIPadding")
		pad.PaddingLeft = UDim.new(0, 12)
		pad.Parent = ob

		ob.MouseEnter:Connect(function()
			TweenService:Create(ob, TweenInfo.new(0.1), {BackgroundColor3 = PURPLE_HOVER}):Play()
		end)
		ob.MouseLeave:Connect(function()
			TweenService:Create(ob, TweenInfo.new(0.1), {BackgroundColor3 = PURPLE_LIGHT}):Play()
		end)
		ob.MouseButton1Click:Connect(function()
			selectedText.Text = option
			dropdownOpen = false
			arrow.Text = "v"
			TweenService:Create(optionHolder, TweenInfo.new(0.14, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Size = UDim2.new(1, 0, 0, 0)}):Play()
			if cb then cb(option) end
		end)
	end

	dropdown.MouseButton1Click:Connect(function()
		dropdownOpen = not dropdownOpen
		local visibleHeight = math.min(#options * 29, 130)
		if dropdownOpen then
			optionHolder.CanvasPosition = Vector2.new(0, 0)
		end
		TweenService:Create(optionHolder, TweenInfo.new(0.14, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
			Size = dropdownOpen and UDim2.new(1, 0, 0, visibleHeight) or UDim2.new(1, 0, 0, 0)
		}):Play()
		arrow.Text = dropdownOpen and "^" or "v"
	end)
end

local function makeColorSection(page, ord, cb)
	local label = Instance.new("TextLabel")
	label.Parent = page
	label.Size = UDim2.new(1, 0, 0, 18)
	label.BackgroundTransparency = 1
	label.Text = "Color"
	label.TextColor3 = TEXT
	label.TextSize = 12
	label.Font = Enum.Font.GothamMedium
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.LayoutOrder = ord

	local holder = Instance.new("Frame")
	holder.Parent = page
	holder.Size = UDim2.new(1, 0, 0, 90)
	holder.BackgroundTransparency = 1
	holder.LayoutOrder = ord + 1

	local grid = Instance.new("UIGridLayout")
	grid.Parent = holder
	grid.CellSize = UDim2.fromOffset(65, 28)
	grid.CellPadding = UDim2.fromOffset(4, 5)
	grid.SortOrder = Enum.SortOrder.LayoutOrder

	for i, cData in ipairs(colorPresets) do
		local cb2 = Instance.new("TextButton")
		cb2.Parent = holder
		cb2.Size = UDim2.fromOffset(65, 28)
		cb2.BackgroundColor3 = cData.Color
		cb2.BorderSizePixel = 0
		cb2.Text = cData.Name
		cb2.TextColor3 = (cData.Name == "Purple") and Color3.fromRGB(255,255,255) or Color3.fromRGB(20,20,30)
		cb2.TextSize = 9
		cb2.Font = Enum.Font.GothamMedium
		cb2.AutoButtonColor = false
		cb2.LayoutOrder = i

		local c = Instance.new("UICorner")
		c.CornerRadius = UDim.new(0, 7)
		c.Parent = cb2

		cb2.MouseButton1Click:Connect(function()
			cb(cData.Color)
		end)
	end

	local hexLabel = Instance.new("TextLabel")
	hexLabel.Parent = page
	hexLabel.Size = UDim2.new(1, 0, 0, 18)
	hexLabel.BackgroundTransparency = 1
	hexLabel.Text = "Custom Hex Color"
	hexLabel.TextColor3 = TEXT
	hexLabel.TextSize = 12
	hexLabel.Font = Enum.Font.GothamMedium
	hexLabel.TextXAlignment = Enum.TextXAlignment.Left
	hexLabel.LayoutOrder = ord + 2

	local hexHolder = Instance.new("Frame")
	hexHolder.Parent = page
	hexHolder.Size = UDim2.new(1, 0, 0, 34)
	hexHolder.BackgroundTransparency = 1
	hexHolder.LayoutOrder = ord + 3

	local hexBox = Instance.new("TextBox")
	hexBox.Parent = hexHolder
	hexBox.Size = UDim2.new(1, -72, 0, 34)
	hexBox.BackgroundColor3 = PURPLE_LIGHT
	hexBox.BorderSizePixel = 0
	hexBox.ClearTextOnFocus = false
	hexBox.PlaceholderText = "#A855F7"
	hexBox.PlaceholderColor3 = Color3.fromRGB(125, 110, 135)
	hexBox.Text = ""
	hexBox.TextColor3 = TEXT
	hexBox.TextSize = 11
	hexBox.Font = Enum.Font.GothamMedium
	hexBox.TextXAlignment = Enum.TextXAlignment.Left

	local hbc = Instance.new("UICorner")
	hbc.CornerRadius = UDim.new(0, 8)
	hbc.Parent = hexBox

	local hp = Instance.new("UIPadding")
	hp.PaddingLeft = UDim.new(0, 12)
	hp.Parent = hexBox

	local hexApply = Instance.new("TextButton")
	hexApply.Parent = hexHolder
	hexApply.Size = UDim2.fromOffset(64, 34)
	hexApply.Position = UDim2.new(1, -64, 0, 0)
	hexApply.BackgroundColor3 = PURPLE_LIGHT
	hexApply.BorderSizePixel = 0
	hexApply.Text = "Apply"
	hexApply.TextColor3 = WHITE
	hexApply.TextSize = 11
	hexApply.Font = Enum.Font.GothamMedium
	hexApply.AutoButtonColor = false

	local hac = Instance.new("UICorner")
	hac.CornerRadius = UDim.new(0, 8)
	hac.Parent = hexApply

	local hexStatus = Instance.new("TextLabel")
	hexStatus.Parent = page
	hexStatus.Size = UDim2.new(1, 0, 0, 14)
	hexStatus.BackgroundTransparency = 1
	hexStatus.Text = ""
	hexStatus.TextColor3 = TEXT
	hexStatus.TextSize = 9
	hexStatus.Font = Enum.Font.GothamMedium
	hexStatus.TextXAlignment = Enum.TextXAlignment.Left
	hexStatus.LayoutOrder = ord + 4

	local function applyHex()
		local color = hexToColor3(hexBox.Text)
		if not color then
			hexStatus.Text = "Invalid hex color"
			return
		end
		hexStatus.Text = "Applied #" .. hexBox.Text:gsub("^#", ""):upper()
		cb(color)
	end
	hexBox.FocusLost:Connect(function(enterPressed)
		if enterPressed then applyHex() end
	end)
	hexApply.MouseButton1Click:Connect(applyHex)

	return ord + 5
end

--==================================================
-- BLOOM PAGE
--==================================================

local bP = pages["bloom"]

local bloom = Lighting:FindFirstChildOfClass("BloomEffect")
if not bloom then
	bloom = Instance.new("BloomEffect")
	bloom.Parent = Lighting
end
local origBloom = {en=bloom.Enabled, int=bloom.Intensity, sz=bloom.Size, thr=bloom.Threshold}
local bloomCfg = {en=bloom.Enabled, int=bloom.Intensity, sz=bloom.Size, thr=bloom.Threshold}

makeToggle(bP, "Bloom Enabled", bloomCfg.en, 1, function(v)
	bloom.Enabled = v
	bloomCfg.en = v
end)
makeSlider(bP, "Intensity", 0, 10, bloomCfg.int, 2, function(v)
	bloom.Intensity = v
	bloomCfg.int = v
end, true)
makeSlider(bP, "Size", 0, 60, bloomCfg.sz, 4, function(v)
	bloom.Size = v
	bloomCfg.sz = v
end, false)
makeSlider(bP, "Threshold", 0, 2, bloomCfg.thr, 6, function(v)
	bloom.Threshold = v
	bloomCfg.thr = v
end, true)
makeResetButton(bP, 8, "Reset Bloom", function()
	bloom.Enabled = origBloom.en
	bloom.Intensity = origBloom.int
	bloom.Size = origBloom.sz
	bloom.Threshold = origBloom.thr
end)

--==================================================
-- SUNRAY PAGE
--==================================================

local sP = pages["sunray"]

local sunray = Lighting:FindFirstChildOfClass("SunRaysEffect")
if not sunray then
	sunray = Instance.new("SunRaysEffect")
	sunray.Parent = Lighting
end
local origSun = {en=sunray.Enabled, int=sunray.Intensity, spr=sunray.Spread}
local sunCfg = {en=sunray.Enabled, int=sunray.Intensity, spr=sunray.Spread}

makeToggle(sP, "Sun Rays Enabled", sunCfg.en, 1, function(v)
	sunray.Enabled = v
	sunCfg.en = v
end)
makeSlider(sP, "Intensity", 0, 5, sunCfg.int, 2, function(v)
	sunray.Intensity = v
	sunCfg.int = v
end, true)
makeSlider(sP, "Spread", 0, 3, sunCfg.spr, 4, function(v)
	sunray.Spread = v
	sunCfg.spr = v
end, true)
makeResetButton(sP, 6, "Reset Sun Rays", function()
	sunray.Enabled = origSun.en
	sunray.Intensity = origSun.int
	sunray.Spread = origSun.spr
end)

--==================================================
-- GLOSS PAGE
--==================================================

local gP = pages["gloss"]

local origGloss = {
	diff=Lighting.EnvironmentDiffuseScale,
	spec=Lighting.EnvironmentSpecularScale,
	amb=Lighting.Ambient,
	br=Lighting.Brightness,
	exp=Lighting.ExposureCompensation
}
local glossCfg = {diff=origGloss.diff, spec=origGloss.spec, amb=0.5, br=origGloss.br, exp=origGloss.exp}

makeSlider(gP, "Env Diffuse", 0, 5, glossCfg.diff, 1, function(v)
	Lighting.EnvironmentDiffuseScale = v
	glossCfg.diff = v
end, true)
makeSlider(gP, "Env Specular", 0, 5, glossCfg.spec, 3, function(v)
	Lighting.EnvironmentSpecularScale = v
	glossCfg.spec = v
end, true)
makeSlider(gP, "Ambient", 0, 1, glossCfg.amb, 5, function(v)
	Lighting.Ambient = Color3.new(v, v, v)
	glossCfg.amb = v
end, true)
makeSlider(gP, "Brightness", 0, 10, glossCfg.br, 7, function(v)
	Lighting.Brightness = v
	glossCfg.br = v
end, false)
makeSlider(gP, "Exposure", -2, 2, glossCfg.exp, 9, function(v)
	Lighting.ExposureCompensation = v
	glossCfg.exp = v
end, true)
makeResetButton(gP, 11, "Reset Gloss", function()
	Lighting.EnvironmentDiffuseScale = origGloss.diff
	Lighting.EnvironmentSpecularScale = origGloss.spec
	Lighting.Ambient = origGloss.amb
	Lighting.Brightness = origGloss.br
	Lighting.ExposureCompensation = origGloss.exp
end)

--==================================================
-- FOG PAGE (smooth / throttled)
--==================================================

local fP = pages["fog"]

local fogCfg = {
	start = originalFogStart,
	["end"] = (originalFogEnd > 2000 and 2000 or originalFogEnd),
	intensity = 50,
	color = originalFogColor,
}

local fogDirty = false
local fogAtmosphere = Lighting:FindFirstChildOfClass("Atmosphere")

local function applyFogNow()
	Lighting.FogColor = fogCfg.color

	local fe = fogCfg["end"]
	if fe == math.huge or fe > 100000 then fe = 2000 end
	fe = math.clamp(fe, 0, 2000)
	Lighting.FogEnd = fe

	local i = math.clamp(fogCfg.intensity, 0, 100) / 100
	Lighting.FogStart = fe * (i * 0.95)

	if fogAtmosphere then
		fogAtmosphere.Color = fogCfg.color
	end
end

local function markFogDirty()
	fogDirty = true
end

task.spawn(function()
	while task.wait() do
		if fogDirty then
			fogDirty = false
			applyFogNow()
		end
	end
end)

local fO = 1

makeColorSection(fP, fO, function(c)
	fogCfg.color = c
	markFogDirty()
end)
fO = fO + 6

makeSlider(fP, "Fog End", 0, 2000, fogCfg["end"], fO, function(v)
	fogCfg["end"] = v
	markFogDirty()
end, false)
fO = fO + 2

makeSlider(fP, "Fog Intensity", 0, 100, fogCfg.intensity, fO, function(v)
	fogCfg.intensity = v
	markFogDirty()
end, false)
fO = fO + 2

makeResetButton(fP, fO, "Reset Fog (Hood Customs)", function()
	Lighting.FogColor = originalFogColor
	Lighting.FogStart = originalFogStart
	Lighting.FogEnd = originalFogEnd

	if fogAtmosphere and originalAtmosphereState then
		fogAtmosphere.Color = originalAtmosphereState.Color
		fogAtmosphere.Decay = originalAtmosphereState.Decay
		fogAtmosphere.Density = originalAtmosphereState.Density
		fogAtmosphere.Glare = originalAtmosphereState.Glare
		fogAtmosphere.Haze = originalAtmosphereState.Haze
	end

	fogCfg.start = originalFogStart
	fogCfg["end"] = (originalFogEnd > 2000 and 2000 or originalFogEnd)
	fogCfg.intensity = 50
	fogCfg.color = originalFogColor
end)

--==================================================
-- AVATAR PAGE
--==================================================

local aP = pages["avatar"]
local avState = {hEn=false, kEn=false, hParts=nil, kParts=nil}

local function applyHeadless()
	local char = lp.Character
	if not char then return end
	avState.hParts = {}
	local h = char:FindFirstChild("Head")
	if h then
		table.insert(avState.hParts, {inst=h, orig=h.Transparency})
		h.Transparency = 1
	end
end
local function restoreHeadless()
	if avState.hParts then
		for _, e in ipairs(avState.hParts) do
			if e.inst and e.inst.Parent then e.inst.Transparency = e.orig end
		end
		avState.hParts = nil
	end
end
local function applyKorblox()
	local char = lp.Character
	if not char then return end
	avState.kParts = {}
	for _, n in ipairs({"LeftUpperLeg", "LeftLowerLeg", "LeftFoot"}) do
		local p = char:FindFirstChild(n)
		if p then
			table.insert(avState.kParts, {inst=p, orig=p.Transparency})
			p.Transparency = 1
		end
	end
end
local function restoreKorblox()
	if avState.kParts then
		for _, e in ipairs(avState.kParts) do
			if e.inst and e.inst.Parent then e.inst.Transparency = e.orig end
		end
		avState.kParts = nil
	end
end

makeToggle(aP, "Headless", false, 1, function(v)
	avState.hEn = v
	if v then applyHeadless() else restoreHeadless() end
end)
makeToggle(aP, "Korblox", false, 2, function(v)
	avState.kEn = v
	if v then applyKorblox() else restoreKorblox() end
end)

lp.CharacterAdded:Connect(function()
	task.wait(0.5)
	if avState.hEn then restoreHeadless(); applyHeadless() end
	if avState.kEn then restoreKorblox(); applyKorblox() end
end)

--==================================================
-- WHITELIST PAGE
--==================================================

local wP = pages["whitelist"]

local wlTitle = Instance.new("TextLabel")
wlTitle.Parent = wP
wlTitle.Size = UDim2.new(1, 0, 0, 20)
wlTitle.BackgroundTransparency = 1
wlTitle.Text = "Players"
wlTitle.TextColor3 = WHITE
wlTitle.TextSize = 13
wlTitle.Font = Enum.Font.GothamBold
wlTitle.TextXAlignment = Enum.TextXAlignment.Left
wlTitle.LayoutOrder = 1

local wlStatus = Instance.new("TextLabel")
wlStatus.Parent = wP
wlStatus.Size = UDim2.new(1, 0, 0, 16)
wlStatus.BackgroundTransparency = 1
wlStatus.Text = "Click a player to whitelist"
wlStatus.TextColor3 = TEXT
wlStatus.TextSize = 10
wlStatus.Font = Enum.Font.GothamMedium
wlStatus.TextXAlignment = Enum.TextXAlignment.Left
wlStatus.LayoutOrder = 2

local playerRows = {}
local rowOrder = 3

local function createPlayerRow(targetPlayer)
	if playerRows[targetPlayer.UserId] then return end

	local row = Instance.new("TextButton")
	row.Name = "Player_" .. targetPlayer.UserId
	row.Parent = wP
	row.Size = UDim2.new(1, 0, 0, 40)
	row.BackgroundColor3 = whitelist[targetPlayer.UserId] and PURPLE_SELECTED or PURPLE_LIGHT
	row.BorderSizePixel = 0
	row.Text = ""
	row.AutoButtonColor = false
	row.LayoutOrder = rowOrder
	rowOrder = rowOrder + 1

	local rc = Instance.new("UICorner")
	rc.CornerRadius = UDim.new(0, 8)
	rc.Parent = row

	local avatar = Instance.new("ImageLabel")
	avatar.Parent = row
	avatar.Size = UDim2.fromOffset(28, 28)
	avatar.Position = UDim2.fromOffset(6, 6)
	avatar.BackgroundColor3 = PURPLE_LIGHT
	avatar.BorderSizePixel = 0

	local ac = Instance.new("UICorner")
	ac.CornerRadius = UDim.new(1, 0)
	ac.Parent = avatar

	local nameLabel = Instance.new("TextLabel")
	nameLabel.Parent = row
	nameLabel.Size = UDim2.new(1, -95, 1, 0)
	nameLabel.Position = UDim2.fromOffset(42, 0)
	nameLabel.BackgroundTransparency = 1
	nameLabel.Text = targetPlayer.DisplayName
	nameLabel.TextColor3 = TEXT
	nameLabel.TextSize = 11
	nameLabel.Font = Enum.Font.GothamMedium
	nameLabel.TextXAlignment = Enum.TextXAlignment.Left

	local status = Instance.new("TextLabel")
	status.Parent = row
	status.Size = UDim2.fromOffset(45, 40)
	status.Position = UDim2.new(1, -50, 0, 0)
	status.BackgroundTransparency = 1
	status.Text = whitelist[targetPlayer.UserId] and "ON" or "OFF"
	status.TextColor3 = whitelist[targetPlayer.UserId] and WHITE or TEXT
	status.TextSize = 9
	status.Font = Enum.Font.GothamBold
	status.TextXAlignment = Enum.TextXAlignment.Center

	local function updateRow()
		local w = whitelist[targetPlayer.UserId] == true
		row.BackgroundColor3 = w and PURPLE_SELECTED or PURPLE_LIGHT
		status.Text = w and "ON" or "OFF"
		status.TextColor3 = w and WHITE or TEXT
	end

	task.defer(function()
		if not targetPlayer.Parent then return end
		local s, image = pcall(function()
			return Players:GetUserThumbnailAsync(targetPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
		end)
		if s and avatar.Parent then avatar.Image = image end
	end)

	row.MouseButton1Click:Connect(function()
		whitelist[targetPlayer.UserId] = not whitelist[targetPlayer.UserId]
		updateRow()
		wlStatus.Text = whitelist[targetPlayer.UserId] and (targetPlayer.Name .. " whitelisted") or (targetPlayer.Name .. " removed")
	end)

	playerRows[targetPlayer.UserId] = row
end

for _, p in ipairs(Players:GetPlayers()) do
	if p ~= lp then createPlayerRow(p) end
end
Players.PlayerAdded:Connect(function(p) if p ~= lp then createPlayerRow(p) end end)
Players.PlayerRemoving:Connect(function(p)
	local row = playerRows[p.UserId]
	if row then row:Destroy() end
	playerRows[p.UserId] = nil
	whitelist[p.UserId] = nil
end)

--==================================================
-- SETTINGS PAGE
--==================================================

local stP = pages["settings"]

local mkLabel = Instance.new("TextLabel")
mkLabel.Parent = stP
mkLabel.Size = UDim2.new(1, 0, 0, 18)
mkLabel.BackgroundTransparency = 1
mkLabel.Text = "Menu Key"
mkLabel.TextColor3 = TEXT
mkLabel.TextSize = 12
mkLabel.Font = Enum.Font.GothamMedium
mkLabel.TextXAlignment = Enum.TextXAlignment.Left
mkLabel.LayoutOrder = 1

local mkBtn = Instance.new("TextButton")
mkBtn.Parent = stP
mkBtn.Size = UDim2.new(1, 0, 0, 34)
mkBtn.BackgroundColor3 = PURPLE_LIGHT
mkBtn.BorderSizePixel = 0
mkBtn.Text = ""
mkBtn.AutoButtonColor = false
mkBtn.LayoutOrder = 2

local mkc = Instance.new("UICorner")
mkc.CornerRadius = UDim.new(0, 8)
mkc.Parent = mkBtn

local mks = Instance.new("UIStroke")
mks.Color = PURPLE_BORDER
mks.Thickness = 1
mks.Transparency = 0.45
mks.Parent = mkBtn

local mkText = Instance.new("TextLabel")
mkText.Parent = mkBtn
mkText.Size = UDim2.new(1, -24, 1, 0)
mkText.Position = UDim2.fromOffset(12, 0)
mkText.BackgroundTransparency = 1
mkText.Text = cfg.uiToggleKey.Name
mkText.TextColor3 = TEXT
mkText.TextSize = 12
mkText.Font = Enum.Font.GothamMedium
mkText.TextXAlignment = Enum.TextXAlignment.Left

local listeningForKey = false
mkBtn.MouseButton1Click:Connect(function()
	listeningForKey = true
	mkText.Text = "Press a key..."
	mkText.TextColor3 = Color3.fromRGB(180, 150, 195)
end)

UIS.InputBegan:Connect(function(input, processed)
	if listeningForKey then
		if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode ~= Enum.KeyCode.Unknown then
			cfg.uiToggleKey = input.KeyCode
			listeningForKey = false
			mkText.Text = input.KeyCode.Name
			mkText.TextColor3 = TEXT
			return
		end
	end
	if processed then return end
	if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode == cfg.uiToggleKey then
		main.Visible = not main.Visible
	end
end)

--==================================================
-- SILENT AIM
--==================================================

local function isHoldingRevolver()
	if not cfg.bypassRevolver then return false end
	local char = lp.Character
	if not char then return false end
	local tool = char:FindFirstChildOfClass("Tool")
	if tool then
		local n = string.lower(tool.Name)
		if string.find(n, "revolver") or string.find(n, "rev") then
			return true
		end
	end
	return false
end

local fovCircle = Drawing.new("Circle")
fovCircle.Thickness = 1.5
fovCircle.NumSides = 64
fovCircle.Radius = cfg.silentAimFOV
fovCircle.Color = cfg.silentAimFOVColor
fovCircle.Filled = false
fovCircle.Visible = false
fovCircle.Transparency = 0.8

local silentAimCachedPart = nil

local function getHum(p)
	local c = p and p.Character
	return c and c:FindFirstChildOfClass("Humanoid")
end
local function getHRP(p)
	local c = p and p.Character
	return c and c:FindFirstChild("HumanoidRootPart")
end
local function isAlive(p)
	local h = getHum(p)
	return h and h.Health > 0
end
local function isKnocked(p)
	if not cfg.silentAimKnockCheck then return false end
	local char = p.Character
	if not char then return false end
	local effects = char:FindFirstChild("Bodyeffects") or char:FindFirstChild("BodyEffects")
	if not effects then return false end
	local ko = effects:FindFirstChild("K.O") or effects:FindFirstChild("KO")
	local dead = effects:FindFirstChild("Dead")
	if ko and ko.Value == true then return true end
	if dead and dead.Value == true then return true end
	return false
end
local function wallBetween(pos)
	if not cfg.silentAimWallCheck then return false end
	local ro = cam.CFrame.Position
	local rd = pos - ro
	local params = RaycastParams.new()
	params.FilterDescendantsInstances = {lp.Character}
	params.FilterType = Enum.RaycastFilterType.Exclude
	local hit = workspace:Raycast(ro, rd, params)
	if not hit then return false end
	for _, p in pairs(Players:GetPlayers()) do
		if p.Character and hit.Instance:IsDescendantOf(p.Character) then return false end
	end
	return true
end
local function safeWorldToViewport(pos)
	local sp, on = Vector3.new(), false
	pcall(function() sp, on = cam:WorldToViewportPoint(pos) end)
	return sp, on
end
local function getClosestBodyPart(char)
	local closestPart, shortestDist = nil, math.huge
	local mousePos = UIS:GetMouseLocation()
	for _, pName in ipairs(bodyPartsList) do
		if pName ~= "Closest Part" then
			local part = char:FindFirstChild(pName)
			if part then
				local screenPos, onScreen = safeWorldToViewport(part.Position)
				local dist = onScreen and (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude or math.huge
				if dist < shortestDist then
					shortestDist = dist
					closestPart = part
				end
			end
		end
	end
	return closestPart or char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
end
local function getTargetPart(char)
	if cfg.silentAimPart == "Closest Part" then
		return getClosestBodyPart(char)
	end
	return char:FindFirstChild(cfg.silentAimPart) or char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
end
local function getClosestPlayerToCursor()
	local closestPlayer = nil
	local shortestDist = cfg.silentAimFOV
	local mousePos = UIS:GetMouseLocation()
	for _, p in pairs(Players:GetPlayers()) do
		if p ~= lp and isAlive(p) and not whitelist[p.UserId] and not isKnocked(p) then
			local hrp = getHRP(p)
			if hrp then
				local dist3D = (hrp.Position - cam.CFrame.Position).Magnitude
				if dist3D <= cfg.silentAimMaxDist then
					local sp, onScreen = safeWorldToViewport(hrp.Position)
					if onScreen then
						local dist2D = (Vector2.new(sp.X, sp.Y) - mousePos).Magnitude
						if dist2D < shortestDist then
							local part = getTargetPart(p.Character)
							if part and not wallBetween(part.Position) then
								shortestDist = dist2D
								closestPlayer = part
							end
						end
					end
				end
			end
		end
	end
	return closestPlayer
end

local _grm = getrawmetatable(game)
local _oldIndex = _grm.__index
setreadonly(_grm, false)
_grm.__index = function(self, key)
	if not checkcaller() and self == mouse and cfg.silentAim and not isHoldingRevolver() then
		if (key == "Hit" or key == "Target" or key == "UnitRay") and silentAimCachedPart then
			if math.random(1, 100) <= cfg.silentAimHitChance then
				local origin = cam.CFrame.Position
				local hitPos = silentAimCachedPart.Position
				if key == "UnitRay" then
					return Ray.new(origin, (hitPos - origin).Unit)
				elseif key == "Hit" then
					return CFrame.new(hitPos)
				elseif key == "Target" then
					return silentAimCachedPart
				end
			end
		end
	end
	return _oldIndex(self, key)
end
setreadonly(_grm, true)

task.spawn(function()
	while task.wait() do
		local mousePos = UIS:GetMouseLocation()
		fovCircle.Position = mousePos
		fovCircle.Radius = cfg.silentAimFOV
		fovCircle.Visible = cfg.silentAim and cfg.silentAimFOVShow and not isHoldingRevolver()
		if cfg.silentAim and not isHoldingRevolver() then
			silentAimCachedPart = getClosestPlayerToCursor()
		else
			silentAimCachedPart = nil
		end
	end
end)

local siP = pages["silent"]
local siO = 1
makeToggle(siP, "Silent Aim", cfg.silentAim, siO, function(v) cfg.silentAim = v end)
siO = siO + 1
makeToggle(siP, "Show FOV", cfg.silentAimFOVShow, siO, function(v) cfg.silentAimFOVShow = v end)
siO = siO + 1
makeSlider(siP, "FOV", 10, 1000, cfg.silentAimFOV, siO, function(v) cfg.silentAimFOV = v end, false)
siO = siO + 2
makeSlider(siP, "Hit Chance", 1, 100, cfg.silentAimHitChance, siO, function(v) cfg.silentAimHitChance = v end, false)
siO = siO + 2
makeSlider(siP, "Max Dist", 100, 2000, cfg.silentAimMaxDist, siO, function(v) cfg.silentAimMaxDist = v end, false)
siO = siO + 2
makeDropdown(siP, "Hit Part", bodyPartsList, cfg.silentAimPart, siO, function(v)
	cfg.silentAimPart = v
	cfg.silentAimClosestPart = (v == "Closest Part")
end)
siO = siO + 2
makeToggle(siP, "Bypass Revolver", cfg.bypassRevolver, siO, function(v) cfg.bypassRevolver = v end)
siO = siO + 1
makeToggle(siP, "Wall Check", cfg.silentAimWallCheck, siO, function(v) cfg.silentAimWallCheck = v end)
siO = siO + 1
makeToggle(siP, "Knock Check", cfg.silentAimKnockCheck, siO, function(v) cfg.silentAimKnockCheck = v end)

print("[MelsHC] Loaded")
