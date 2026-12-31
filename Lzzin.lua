-- ============================================================
-- Lzzin/Eb do delta — WindUI Style (Delta Android / EB)
-- Tema: Preto / Azul-escuro / Azul neon
-- Sem auto-shot • ESP em tempo real • Arrastável • Minimizável
-- ============================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- ============================================================
-- ESTADO GLOBAL
-- ============================================================
local State = {
    aimHeadIndicator = false,
    aimTorsoIndicator = false,
    aimTargetPart = "Head",
    fovVisible = true,
    fovSize = 3.0,
    fovThickness = 1.5,
    fovColor = Color3.fromRGB(255, 255, 255),
    fovTransparency = 0.0,

    espEnabled = false,
    espName = true,
    espHealth = true,
    espDistance = true,
    espBox = true,
    espColor = Color3.fromRGB(0, 170, 255),

    infiniteJump = false,
}

-- ============================================================
-- TEMA
-- ============================================================
local Theme = {
    bg = Color3.fromRGB(14, 16, 22),
    bg2 = Color3.fromRGB(20, 23, 32),
    card = Color3.fromRGB(26, 30, 42),
    card2 = Color3.fromRGB(32, 37, 52),
    accent = Color3.fromRGB(0, 170, 255),
    accent2 = Color3.fromRGB(0, 120, 210),
    text = Color3.fromRGB(235, 240, 250),
    textDim = Color3.fromRGB(140, 150, 170),
    green = Color3.fromRGB(40, 200, 120),
    red = Color3.fromRGB(220, 70, 70),
}

local function corner(p, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 10)
    c.Parent = p
    return c
end
local function stroke(p, col, th, tr)
    local s = Instance.new("UIStroke")
    s.Color = col or Theme.accent
    s.Thickness = th or 1
    s.Transparency = tr or 0
    s.Parent = p
    return s
end
local function grad(p, c1, c2, rot)
    local g = Instance.new("UIGradient")
    g.Color = ColorSequence.new(c1 or Theme.bg2, c2 or Theme.bg)
    g.Rotation = rot or 90
    g.Parent = p
    return g
end
local function guiParent()
    local ok, hui = pcall(function() return gethui() end)
    if ok and hui then return hui end
    local ok2, cg = pcall(function() return game:GetService("CoreGui") end)
    if ok2 and cg then return cg end
    return LocalPlayer:WaitForChild("PlayerGui")
end

-- ============================================================
-- SCREEN GUI
-- ============================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LzzinEbDelta"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999
ScreenGui.Parent = guiParent()

-- Dimensões (compactas)
local W, H = 330, 400
local HEADER = 42

-- Janela principal
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, W, 0, H)
Main.Position = UDim2.new(0.5, -W / 2, 0.5, -H / 2)
Main.BackgroundColor3 = Theme.bg
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = ScreenGui
corner(Main, 16)
stroke(Main, Color3.fromRGB(45, 55, 80), 1, 0.4)
grad(Main, Theme.bg2, Theme.bg, 90)

-- ============================================================
-- CABEÇALHO (arrastável)
-- ============================================================
local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, HEADER)
Header.BackgroundColor3 = Theme.bg2
Header.BorderSizePixel = 0
Header.Parent = Main
corner(Header, 16)

local HCover = Instance.new("Frame")
HCover.Size = UDim2.new(1, 0, 0, 12)
HCover.Position = UDim2.new(0, 0, 1, -12)
HCover.BackgroundColor3 = Theme.bg2
HCover.BorderSizePixel = 0
HCover.Parent = Header

local Logo = Instance.new("Frame")
Logo.Size = UDim2.new(0, 24, 0, 24)
Logo.Position = UDim2.new(0, 12, 0.5, -12)
Logo.BackgroundColor3 = Theme.accent
Logo.BorderSizePixel = 0
Logo.Parent = Header
corner(Logo, 6)

local LogoText = Instance.new("TextLabel")
LogoText.Size = UDim2.new(1, 0, 1, 0)
LogoText.BackgroundTransparency = 1
LogoText.Text = "L"
LogoText.TextColor3 = Color3.fromRGB(0, 0, 0)
LogoText.Font = Enum.Font.GothamBlack
LogoText.TextSize = 13
LogoText.Parent = Logo

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0, 170, 1, 0)
Title.Position = UDim2.new(0, 44, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Lzzin/Eb do delta"
Title.TextColor3 = Theme.text
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 26, 0, 26)
MinBtn.Position = UDim2.new(1, -66, 0.5, -13)
MinBtn.BackgroundColor3 = Theme.card
MinBtn.BorderSizePixel = 0
MinBtn.Text = "−"
MinBtn.TextColor3 = Theme.text
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 16
MinBtn.Parent = Header
corner(MinBtn, 7)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 26, 0, 26)
CloseBtn.Position = UDim2.new(1, -34, 0.5, -13)
CloseBtn.BackgroundColor3 = Theme.card
CloseBtn.BorderSizePixel = 0
CloseBtn.Text = "×"
CloseBtn.TextColor3 = Theme.red
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 16
CloseBtn.Parent = Header
corner(CloseBtn, 7)

-- ============================================================
-- PÍLULA FLUTUANTE (quando minimizado)
-- ============================================================
local Pill = Instance.new("TextButton")
Pill.Name = "Pill"
Pill.Size = UDim2.new(0, 54, 0, 32)
Pill.Position = UDim2.new(0, 16, 0.5, -16)
Pill.BackgroundColor3 = Theme.bg2
Pill.BorderSizePixel = 0
Pill.Text = "Lz"
Pill.TextColor3 = Theme.accent
Pill.Font = Enum.Font.GothamBlack
Pill.TextSize = 13
Pill.Visible = false
Pill.Parent = ScreenGui
corner(Pill, 16)
stroke(Pill, Theme.accent, 1.2, 0.3)

do
    local d, s, o = false, nil, nil
    Pill.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            d = true; s = i.Position; o = Pill.Position
            i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End then d = false end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if d and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then
            local delta = i.Position - s
            Pill.Position = UDim2.new(o.X.Scale, o.X.Offset + delta.X, o.Y.Scale, o.Y.Offset + delta.Y)
        end
    end)
end

-- ============================================================
-- ARRASTAR JANELA
-- ============================================================
do
    local drag, start, orig = false, nil, nil
    Header.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            local p = i.Position
            local mAbs, mSz = MinBtn.AbsolutePosition, MinBtn.AbsoluteSize
            local cAbs, cSz = CloseBtn.AbsolutePosition, CloseBtn.AbsoluteSize
            local onMin = p.X >= mAbs.X and p.X <= mAbs.X + mSz.X and p.Y >= mAbs.Y and p.Y <= mAbs.Y + mSz.Y
            local onClose = p.X >= cAbs.X and p.X <= cAbs.X + cSz.X and p.Y >= cAbs.Y and p.Y <= cAbs.Y + cSz.Y
            if not onMin and not onClose then
                drag = true; start = i.Position; orig = Main.Position
                i.Changed:Connect(function()
                    if i.UserInputState == Enum.UserInputState.End then drag = false end
                end)
            end
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if drag and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then
            local d = i.Position - start
            Main.Position = UDim2.new(orig.X.Scale, orig.X.Offset + d.X, orig.Y.Scale, orig.Y.Offset + d.Y)
        end
    end)
end

-- ============================================================
-- SIDEBAR (navegação)
-- ============================================================
local Side = Instance.new("Frame")
Side.Name = "Sidebar"
Side.Size = UDim2.new(0, 82, 1, -HEADER - 12)
Side.Position = UDim2.new(0, 10, 0, HEADER + 6)
Side.BackgroundColor3 = Theme.bg2
Side.BorderSizePixel = 0
Side.Parent = Main
corner(Side, 12)

-- Conteúdo (direita)
local Content = Instance.new("Frame")
Content.Name = "Content"
Content.Size = UDim2.new(1, -104, 1, -HEADER - 12)
Content.Position = UDim2.new(0, 94, 0, HEADER + 6)
Content.BackgroundColor3 = Theme.card
Content.BorderSizePixel = 0
Content.ClipsDescendants = true
Content.Parent = Main
corner(Content, 12)

-- Título da página
local PageTitle = Instance.new("TextLabel")
PageTitle.Size = UDim2.new(1, -24, 0, 26)
PageTitle.Position = UDim2.new(0, 12, 0, 8)
PageTitle.BackgroundTransparency = 1
PageTitle.Text = "AIM"
PageTitle.TextColor3 = Theme.text
PageTitle.Font = Enum.Font.GothamBold
PageTitle.TextSize = 13
PageTitle.TextXAlignment = Enum.TextXAlignment.Left
PageTitle.Parent = Content

local PageScroll = Instance.new("ScrollingFrame")
PageScroll.Size = UDim2.new(1, -16, 1, -44)
PageScroll.Position = UDim2.new(0, 8, 0, 36)
PageScroll.BackgroundTransparency = 1
PageScroll.BorderSizePixel = 0
PageScroll.ScrollBarThickness = 3
PageScroll.ScrollBarImageColor3 = Theme.accent
PageScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
PageScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
PageScroll.Parent = Content

local PageList = Instance.new("UIListLayout")
PageList.Padding = UDim.new(0, 8)
PageList.SortOrder = Enum.SortOrder.LayoutOrder
PageList.Parent = PageScroll

-- ============================================================
-- BOTÕES DA SIDEBAR
-- ============================================================
local sideButtons = {}
local pages = {}
local currentPage = nil

local function switchPage(name)
    if currentPage == name then return end
    for _, p in pairs(pages) do p.Visible = false end
    if pages[name] then pages[name].Visible = true end
    for n, b in pairs(sideButtons) do
        if n == name then
            b.BackgroundColor3 = Theme.card2
            b.TextColor3 = Theme.accent
            stroke(b, Theme.accent, 1, 0.5)
        else
            b.BackgroundColor3 = Theme.bg2
            b.TextColor3 = Theme.textDim
            stroke(b, Color3.fromRGB(40, 46, 62), 1, 0.7)
        end
    end
    PageTitle.Text = name
    currentPage = name
end

local function makeSideButton(name, label, order)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -14, 0, 32)
    btn.Position = UDim2.new(0, 7, 0, 7 + (order - 1) * 38)
    btn.BackgroundColor3 = Theme.bg2
    btn.BorderSizePixel = 0
    btn.Text = label
    btn.TextColor3 = Theme.textDim
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 10
    btn.Parent = Side
    corner(btn, 8)
    stroke(btn, Color3.fromRGB(40, 46, 62), 1, 0.7)
    sideButtons[name] = btn

    local page = Instance.new("Frame")
    page.Size = UDim2.new(1, -16, 1, -44)
    page.Position = UDim2.new(0, 8, 0, 36)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = Content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 8)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = page

    pages[name] = page
    btn.MouseButton1Click:Connect(function() switchPage(name) end)
    return page
end

local AimPage = makeSideButton("Aim", "AIM", 1)
local EspPage = makeSideButton("ESP", "ESP", 2)
local MovPage = makeSideButton("Mov", "MOV", 3)
local VisualPage = makeSideButton("Visual", "VISUAL", 4)

-- ============================================================
-- COMPONENTES (estilo WindUI)
-- ============================================================
local function makeCard(parent, label, height)
    local card = Instance.new("Frame")
    card.Size = UDim2.new(1, -4, 0, height or 46)
    card.BackgroundColor3 = Theme.card2
    card.BorderSizePixel = 0
    card.Parent = parent
    corner(card, 10)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -80, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.TextColor3 = Theme.text
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = card

    return card
end

local function makeToggle(parent, label, initial, callback)
    local card = makeCard(parent, label, 40)
    local state = initial or false

    local track = Instance.new("Frame")
    track.Size = UDim2.new(0, 44, 0, 22)
    track.Position = UDim2.new(1, -56, 0.5, -11)
    track.BackgroundColor3 = state and Theme.green or Color3.fromRGB(60, 66, 84)
    track.BorderSizePixel = 0
    track.Parent = card
    corner(track, 11)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = state and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.BorderSizePixel = 0
    knob.Parent = track
    corner(knob, 8)

    local stateLbl = Instance.new("TextLabel")
    stateLbl.Size = UDim2.new(0, 42, 0, 16)
    stateLbl.Position = UDim2.new(1, -104, 0.5, -8)
    stateLbl.BackgroundTransparency = 1
    stateLbl.Text = state and "ON" or "OFF"
    stateLbl.TextColor3 = state and Theme.green or Theme.textDim
    stateLbl.Font = Enum.Font.GothamBold
    stateLbl.TextSize = 9
    stateLbl.Parent = card

    local function toggle()
        state = not state
        track.BackgroundColor3 = state and Theme.green or Color3.fromRGB(60, 66, 84)
        stateLbl.Text = state and "ON" or "OFF"
        stateLbl.TextColor3 = state and Theme.green or Theme.textDim
        TweenService:Create(knob, TweenInfo.new(0.15), {
            Position = state and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
        }):Play()
        if callback then callback(state) end
    end

    track.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            toggle()
        end
    end)
    card.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            toggle()
        end
    end)

    return card
end

local function makeSlider(parent, label, min, max, step, initial, callback)
    local card = makeCard(parent, label, 52)
    local valueLbl = Instance.new("TextLabel")
    valueLbl.Size = UDim2.new(0, 44, 0, 16)
    valueLbl.Position = UDim2.new(1, -54, 0, 6)
    valueLbl.BackgroundTransparency = 1
    valueLbl.Text = string.format("%.1f", initial)
    valueLbl.TextColor3 = Theme.accent
    valueLbl.Font = Enum.Font.GothamBold
    valueLbl.TextSize = 10
    valueLbl.TextXAlignment = Enum.TextXAlignment.Right
    valueLbl.Parent = card

    local track = Instance.new("Frame")
    track.Size = UDim2.new(1, -24, 0, 5)
    track.Position = UDim2.new(0, 12, 0, 34)
    track.BackgroundColor3 = Color3.fromRGB(50, 56, 74)
    track.BorderSizePixel = 0
    track.Parent = card
    corner(track, 3)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((initial - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Theme.accent
    fill.BorderSizePixel = 0
    fill.Parent = track
    corner(fill, 3)

    local handle = Instance.new("Frame")
    handle.Size = UDim2.new(0, 12, 0, 12)
    handle.Position = UDim2.new((initial - min) / (max - min), -6, 0.5, -6)
    handle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    handle.BorderSizePixel = 0
    handle.Parent = track
    corner(handle, 6)

    local current = initial
    local dragging = false

    local function update(i)
        local abs = track.AbsolutePosition
        local sz = track.AbsoluteSize
        local rel = math.clamp((i.Position.X - abs.X) / sz.X, 0, 1)
        local raw = min + rel * (max - min)
        local stepped = math.floor(raw / step + 0.5) * step
        stepped = math.clamp(stepped, min, max)
        stepped = math.floor(stepped * 10 + 0.5) / 10
        if stepped ~= current then
            current = stepped
            local pct = (stepped - min) / (max - min)
            fill.Size = UDim2.new(pct, 0, 1, 0)
            handle.Position = UDim2.new(pct, -6, 0.5, -6)
            valueLbl.Text = string.format("%.1f", stepped)
            if callback then callback(stepped) end
        end
    end

    track.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            update(i)
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then
            update(i)
        end
    end)
    UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)

    return card
end

local function makeColorButton(parent, label, colors, initialIdx, callback)
    local card = makeCard(parent, label, 40)
    local idx = initialIdx or 1

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 66, 0, 24)
    btn.Position = UDim2.new(1, -78, 0.5, -12)
    btn.BackgroundColor3 = colors[idx].color
    btn.BorderSizePixel = 0
    btn.Text = colors[idx].name
    btn.TextColor3 = Color3.fromRGB(0, 0, 0)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 9
    btn.Parent = card
    corner(btn, 12)

    btn.MouseButton1Click:Connect(function()
        idx = idx % #colors + 1
        btn.BackgroundColor3 = colors[idx].color
        btn.Text = colors[idx].name
        if callback then callback(colors[idx].color) end
    end)

    return card
end

-- ============================================================
-- ABA AIM
-- ============================================================
makeToggle(AimPage, "Indicador na cabeça", false, function(v) State.aimHeadIndicator = v end)
makeToggle(AimPage, "Indicador no tronco", false, function(v) State.aimTorsoIndicator = v end)

do
    local card = makeCard(AimPage, "Parte alvo", 40)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 66, 0, 24)
    btn.Position = UDim2.new(1, -78, 0.5, -12)
    btn.BackgroundColor3 = Theme.accent2
    btn.BorderSizePixel = 0
    btn.Text = "CABEÇA"
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 9
    btn.Parent = card
    corner(btn, 12)

    btn.MouseButton1Click:Connect(function()
        if State.aimTargetPart == "Head" then
            State.aimTargetPart = "Torso"
            btn.Text = "TRONCO"
        else
            State.aimTargetPart = "Head"
            btn.Text = "CABEÇA"
        end
    end)
end

makeToggle(AimPage, "Círculo FOV visível", true, function(v) State.fovVisible = v end)
makeSlider(AimPage, "Tamanho FOV", 1.0, 10.0, 0.1, 3.0, function(v) State.fovSize = v end)
makeSlider(AimPage, "Espessura FOV", 1, 5, 0.5, 1.5, function(v) State.fovThickness = v end)

-- ============================================================
-- ABA ESP
-- ============================================================
makeToggle(EspPage, "ESP ON/OFF", false, function(v) State.espEnabled = v end)
makeToggle(EspPage, "Mostrar nome", true, function(v) State.espName = v end)
makeToggle(EspPage, "Mostrar vida", true, function(v) State.espHealth = v end)
makeToggle(EspPage, "Mostrar distância", true, function(v) State.espDistance = v end)
makeToggle(EspPage, "Mostrar cai
