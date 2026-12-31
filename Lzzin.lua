-- ============================================================
-- Lzzin/Eb do delta — Completo (Wallbang + Aimbot + ESP + FOV)
-- Tema: Preto / Azul-escuro / Azul neon | Delta Android (EB)
-- ============================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Tween = game:GetService("TweenService")
local LP = Players.LocalPlayer

local State = {
    -- AIM / Aimbot
    aimbotEnabled = false,
    aimbotAutoFire = false,
    aimbotFovCheck = true,
    aimbotSmooth = 0.25,
    targetPart = "Head",
    headInd = false,
    torsoInd = false,
    wallbang = false, -- atravessar paredes
    -- FOV
    fovVis = true,
    fovSize = 3.0,
    fovThick = 1.5,
    fovTrans = 0.0,
    fovCol = Color3.fromRGB(255, 255, 255),
    -- ESP
    espOn = false,
    espName = true,
    espHp = true,
    espDist = true,
    espBox = true,
    espCol = Color3.fromRGB(0, 170, 255),
    -- MOV
    infJump = false,
}

local espData = {}
local indData = {}

local T = {
    bg = Color3.fromRGB(14, 16, 22),
    bg2 = Color3.fromRGB(20, 23, 32),
    card = Color3.fromRGB(26, 30, 42),
    card2 = Color3.fromRGB(32, 37, 52),
    acc = Color3.fromRGB(0, 170, 255),
    acc2 = Color3.fromRGB(0, 120, 210),
    txt = Color3.fromRGB(235, 240, 250),
    dim = Color3.fromRGB(140, 150, 170),
    grn = Color3.fromRGB(40, 200, 120),
    red = Color3.fromRGB(220, 70, 70),
}

local function crn(p, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 10)
    c.Parent = p
    return c
end

local function str(p, c, th, tr)
    local s = Instance.new("UIStroke")
    s.Color = c or T.acc
    s.Thickness = th or 1
    s.Transparency = tr or 0
    s.Parent = p
    return s
end

local function guiParent()
    local ok, h = pcall(function() return gethui() end)
    if ok and h then return h end
    local ok2, c = pcall(function() return game:GetService("CoreGui") end)
    if ok2 and c then return c end
    return LP:WaitForChild("PlayerGui")
end

-- ============================================================
-- INTERFACE PRINCIPAL
-- ============================================================
local SG = Instance.new("ScreenGui")
SG.Name = "LzzinEbDelta"
SG.ResetOnSpawn = false
SG.IgnoreGuiInset = true
SG.DisplayOrder = 999
SG.Parent = guiParent()

local W, H, HH = 330, 400, 42
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, W, 0, H)
Main.Position = UDim2.new(0.5, -W / 2, 0.5, -H / 2)
Main.BackgroundColor3 = T.bg
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Parent = SG
crn(Main, 16)
str(Main, Color3.fromRGB(45, 55, 80), 1, 0.4)

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, HH)
Header.BackgroundColor3 = T.bg2
Header.BorderSizePixel = 0
Header.Parent = Main
crn(Header, 16)

local Logo = Instance.new("Frame")
Logo.Size = UDim2.new(0, 24, 0, 24)
Logo.Position = UDim2.new(0, 12, 0.5, -12)
Logo.BackgroundColor3 = T.acc
Logo.BorderSizePixel = 0
Logo.Parent = Header
crn(Logo, 6)

local LogoT = Instance.new("TextLabel")
LogoT.Size = UDim2.new(1, 0, 1, 0)
LogoT.BackgroundTransparency = 1
LogoT.Text = "L"
LogoT.TextColor3 = Color3.new(0, 0, 0)
LogoT.Font = Enum.Font.GothamBlack
LogoT.TextSize = 13
LogoT.Parent = Logo

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0, 170, 1, 0)
Title.Position = UDim2.new(0, 44, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "Lzzin/Eb do delta"
Title.TextColor3 = T.txt
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 26, 0, 26)
MinBtn.Position = UDim2.new(1, -66, 0.5, -13)
MinBtn.BackgroundColor3 = T.card
MinBtn.BorderSizePixel = 0
MinBtn.Text = "−"
MinBtn.TextColor3 = T.txt
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 16
MinBtn.Parent = Header
crn(MinBtn, 7)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 26, 0, 26)
CloseBtn.Position = UDim2.new(1, -34, 0.5, -13)
CloseBtn.BackgroundColor3 = T.card
CloseBtn.BorderSizePixel = 0
CloseBtn.Text = "×"
CloseBtn.TextColor3 = T.red
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 16
CloseBtn.Parent = Header
crn(CloseBtn, 7)

-- Pílula flutuante (minimizado)
local Pill = Instance.new("TextButton")
Pill.Size = UDim2.new(0, 54, 0, 32)
Pill.Position = UDim2.new(0, 16, 0.5, -16)
Pill.BackgroundColor3 = T.bg2
Pill.BorderSizePixel = 0
Pill.Text = "Lz"
Pill.TextColor3 = T.acc
Pill.Font = Enum.Font.GothamBlack
Pill.TextSize = 13
Pill.Visible = false
Pill.Parent = SG
crn(Pill, 16)
str(Pill, T.acc, 1.2, 0.3)

-- Arrastar pílula e janela
local function makeDraggable(obj, handle)
    local d, s, o = false, nil, nil
    handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            if obj == Main then
                local p = i.Position
                local ma, ms = MinBtn.AbsolutePosition, MinBtn.AbsoluteSize
                local ca, cs = CloseBtn.AbsolutePosition, CloseBtn.AbsoluteSize
                local onM = p.X >= ma.X and p.X <= ma.X + ms.X and p.Y >= ma.Y and p.Y <= ma.Y + ms.Y
                local onC = p.X >= ca.X and p.X <= ca.X + cs.X and p.Y >= ca.Y and p.Y <= ca.Y + cs.Y
                if onM or onC then return end
            end
            d = true; s = i.Position; o = obj.Position
            i.Changed:Connect(function() if i.UserInputState == Enum.UserInputState.End then d = false end end)
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if d and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then
            local dd = i.Position - s
            obj.Position = UDim2.new(o.X.Scale, o.X.Offset + dd.X, o.Y.Scale, o.Y.Offset + dd.Y)
        end
    end)
end
makeDraggable(Main, Header)
makeDraggable(Pill, Pill)

-- Sidebar e Conteúdo
local Side = Instance.new("Frame")
Side.Size = UDim2.new(0, 82, 1, -HH - 12)
Side.Position = UDim2.new(0, 10, 0, HH + 6)
Side.BackgroundColor3 = T.bg2
Side.BorderSizePixel = 0
Side.Parent = Main
crn(Side, 12)

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -104, 1, -HH - 12)
Content.Position = UDim2.new(0, 94, 0, HH + 6)
Content.BackgroundColor3 = T.card
Content.BorderSizePixel = 0
Content.ClipsDescendants = true
Content.Parent = Main
crn(Content, 12)

local PageTitle = Instance.new("TextLabel")
PageTitle.Size = UDim2.new(1, -24, 0, 26)
PageTitle.Position = UDim2.new(0, 12, 0, 8)
PageTitle.BackgroundTransparency = 1
PageTitle.Text = "AIM"
PageTitle.TextColor3 = T.txt
PageTitle.Font = Enum.Font.GothamBold
PageTitle.TextSize = 13
PageTitle.TextXAlignment = Enum.TextXAlignment.Left
PageTitle.Parent = Content

local sideBtns, pages, curPage = {}, {}, nil

local function switchPage(name)
    if curPage == name then return end
    for _, p in pairs(pages) do p.Visible = false end
    if pages[name] then pages[name].Visible = true end
    for n, b in pairs(sideBtns) do
        if n == name then
            b.BackgroundColor3 = T.card2
            b.TextColor3 = T.acc
            str(b, T.acc, 1, 0.5)
        else
            b.BackgroundColor3 = T.bg2
            b.TextColor3 = T.dim
            str(b, Color3.fromRGB(40, 46, 62), 1, 0.7)
        end
    end
    PageTitle.Text = name
    curPage = name
end

local function mkSide(name, label, order)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -14, 0, 32)
    b.Position = UDim2.new(0, 7, 0, 7 + (order - 1) * 38)
    b.BackgroundColor3 = T.bg2
    b.BorderSizePixel = 0
    b.Text = label
    b.TextColor3 = T.dim
    b.Font = Enum.Font.GothamBold
    b.TextSize = 10
    b.Parent = Side
    crn(b, 8)
    str(b, Color3.fromRGB(40, 46, 62), 1, 0.7)
    sideBtns[name] = b

    local sc = Instance.new("ScrollingFrame")
    sc.Size = UDim2.new(1, -16, 1, -44)
    sc.Position = UDim2.new(0, 8, 0, 36)
    sc.BackgroundTransparency = 1
    sc.BorderSizePixel = 0
    sc.ScrollBarThickness = 3
    sc.ScrollBarImageColor3 = T.acc
    sc.CanvasSize = UDim2.new(0, 0, 0, 0)
    sc.AutomaticCanvasSize = Enum.AutomaticSize.Y
    sc.ScrollingEnabled = true
    sc.ScrollingDirection = Enum.ScrollingDirection.Y
    sc.Active = true
    sc.ElasticBehavior = Enum.ElasticBehavior.Never
    sc.Visible = false
    sc.Parent = Content

    local l = Instance.new("UIListLayout")
    l.Padding = UDim.new(0, 6)
    l.SortOrder = Enum.SortOrder.LayoutOrder
    l.Parent = sc

    local pad = Instance.new("UIPadding")
    pad.PaddingBottom = UDim.new(0, 12)
    pad.Parent = sc

    pages[name] = sc
    b.MouseButton1Click:Connect(function() switchPage(name) end)
    return sc
end

local AimP = mkSide("Aim", "AIM", 1)
local EspP = mkSide("ESP", "ESP", 2)
local MovP = mkSide("Mov", "MOV", 3)
local VisP = mkSide("Visual", "VISUAL", 4)

-- ============================================================
-- COMPONENTES
-- ============================================================
local function mkCard(parent, label, h)
    local c = Instance.new("Frame")
    c.Size = UDim2.new(1, -4, 0, h or 38)
    c.BackgroundColor3 = T.card2
    c.BorderSizePixel = 0
    c.Parent = parent
    crn(c, 10)
    local lb = Instance.new("TextLabel")
    lb.Size = UDim2.new(1, -80, 1, 0)
    lb.Position = UDim2.new(0, 12, 0, 0)
    lb.BackgroundTransparency = 1
    lb.Text = label
    lb.TextColor3 = T.txt
    lb.Font = Enum.Font.Gotham
    lb.TextSize = 11
    lb.TextXAlignment = Enum.TextXAlignment.Left
    lb.Parent = c
    return c
end

local function mkToggle(parent, label, init, cb)
    local c = mkCard(parent, label, 38)
    local st = init or false
    local tr = Instance.new("Frame")
    tr.Size = UDim2.new(0, 42, 0, 20)
    tr.Position = UDim2.new(1, -52, 0.5, -10)
    tr.BackgroundColor3 = st and T.grn or Color3.fromRGB(60, 66, 84)
    tr.BorderSizePixel = 0
    tr.Parent = c
    crn(tr, 10)

    local k = Instance.new("Frame")
    k.Size = UDim2.new(0, 14, 0, 14)
    k.Position = st and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
    k.BackgroundColor3 = Color3.new(1, 1, 1)
    k.BorderSizePixel = 0
    k.Parent = tr
    crn(k, 7)

    local sl = Instance.new("TextLabel")
    sl.Size = UDim2.new(0, 36, 0, 14)
    sl.Position = UDim2.new(1, -92, 0.5, -7)
    sl.BackgroundTransparency = 1
    sl.Text = st and "ON" or "OFF"
    sl.TextColor3 = st and T.grn or T.dim
    sl.Font = Enum.Font.GothamBold
    sl.TextSize = 9
    sl.Parent = c

    c.MouseButton1Click:Connect(function()
        st = not st
        tr.BackgroundColor3 = st and T.grn or Color3.fromRGB(60, 66, 84)
        sl.Text = st and "ON" or "OFF"
        sl.TextColor3 = st and T.grn or T.dim
        Tween:Create(k, TweenInfo.new(0.15), {
            Position = st and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
        }):Play()
        if cb then cb(st) end
    end)
    return c
end

local function mkSlider(parent, label, min, max, step, init, cb)
    local c = mkCard(parent, label, 48)
    local vl = Instance.new("TextLabel")
    vl.Size = UDim2.new(0, 44, 0, 16)
    vl.Position = UDim2.new(1, -54, 0, 4)
    vl.BackgroundTransparency = 1
    vl.Text = string.format("%.1f", init)
    vl.TextColor3 = T.acc
    vl.Font = Enum.Font.GothamBold
    vl.TextSize = 9
    vl.TextXAlignment = Enum.TextXAlignment.Right
    vl.Parent = c

    local tr = Instance.new("Frame")
    tr.Size = UDim2.new(1, -24, 0, 5)
    tr.Position = UDim2.new(0, 12, 0, 32)
    tr.BackgroundColor3 = Color3.fromRGB(50, 56, 74)
    tr.BorderSizePixel = 0
    tr.Parent = c
    crn(tr, 3)

    local f = Instance.new("Frame")
    f.Size = UDim2.new((init - min) / (max - min), 0, 1, 0)
    f.BackgroundColor3 = T.acc
    f.BorderSizePixel = 0
    f.Parent = tr
    crn(f, 3)

    local hd = Instance.new("Frame")
    hd.Size = UDim2.new(0, 12, 0, 12)
    hd.Position = UDim2.new((init - min) / (max - min), -6, 0.5, -6)
    hd.BackgroundColor3 = Color3.new(1, 1, 1)
    hd.BorderSizePixel = 0
    hd.Parent = tr
    crn(hd, 6)

    local cv = init
    local dr = false
    local function upd(i)
        local a = tr.AbsolutePosition
        local sz = tr.AbsoluteSize
        local rx = math.clamp((i.Position.X - a.X) / sz.X, 0, 1)
        local raw = min + rx * (max - min)
        local st = math.floor(raw / step + 0.5) * step
        st = math.clamp(st, min, max)
        st = math.floor(st * 10 + 0.5) / 10
        if st ~= cv then
            cv = st
            local pc = (st - min) / (max - min)
            f.Size = UDim2.new(pc, 0, 1, 0)
            hd.Position = UDim2.new(pc, -6, 0.5, -6)
            vl.Text = string.format("%.1f", st)
            if cb then cb(st) end
        end
    end
    tr.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
            dr = true; upd(i)
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if dr and (i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseMovement) then upd(i) end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then dr = false end
    end)
    return c
end

local function mkColor(parent, label, cols, idx0, cb)
    local c = mkCard(parent, label, 38)
    local idx = idx0 or 1
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 66, 0, 22)
    b.Position = UDim2.new(1, -78, 0.5, -11)
    b.BackgroundColor3 = cols[idx].color
    b.BorderSizePixel = 0
    b.Text = cols[idx].name
    b.TextColor3 = Color3.new(0, 0, 0)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 8
    b.Parent = c
    crn(b, 11)
    b.MouseButton1Click:Connect(function()
        idx = idx % #cols + 1
        b.BackgroundColor3 = cols[idx].color
        b.Text = cols[idx].name
        if cb then cb(cols[idx].color) end
    end)
    return c
end

-- ============================================================
-- ABA AIM
-- ============================================================
mkToggle(AimP, "Aimbot ON/OFF", false, function(v) State.aimbotEnabled = v end)
mkToggle(AimP, "Auto Fire", false, function(v) State.aimbotAutoFire = v end)
mkToggle(AimP, "Verificar FOV", true, function(v) State.aimbotFovCheck = v end)
mkToggle(AimP, "Atravessar Paredes (Wallbang)", false, function(v)
    State.wallbang = v
end)
mkSlider(AimP, "Suavidade Mira", 0.05, 0.95, 0.05, 0.25, function(v) State.aimbotSmooth = v end)

do
    local c = mkCard(AimP, "Parte Alvo", 38)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 66, 0, 22)
    b.Position = UDim2.new(1, -78, 0.5, -11)
    b.BackgroundColor3 = T.acc2
    b.BorderSizePixel = 0
    b.Text = "CABEÇA"
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 8
    b.Parent = c
    crn(b, 11)
    b.MouseButton1Click:Connect(function()
        if State.targetPart == "Head" then
            State.targetPart = "Torso"; b.Text = "TRONCO"
        else
            State.targetPart = "Head"; b.Text = "CABEÇA"
        end
    end)
end

mkToggle(AimP, "Indicador na Cabeça", false, function(v) State.headInd = v end)
mkToggle(AimP, "Indicador no Tronco", false, function(v) State.torsoInd = v end)
mkToggle(AimP, "Círculo FOV Visível", true, function(v) State.fovVis = v end)
mkSlider(AimP, "Tamanho FOV", 1.0, 10.0, 0.1, 3.0, function(v) State.fovSize = v end)
mkSlider(AimP, "Espessura FOV", 1, 5, 0.5, 1.5, function(v) State.fovThick = v end)

-- ============================================================
-- ABA ESP
-- ============================================================
mkToggle(EspP, "ESP ON/OFF", false, function(v) State.espOn = v end)
mkToggle(EspP, "Mostrar Nome", true, function(v) State.espName = v end)
mkToggle(EspP, "Mostrar Vida", true, function(v) State.espHp = v end)
mkToggle(EspP, "Mostrar Distância", true, function(v) State.espDist = v end)
mkToggle(EspP, "Mostrar Caixa", true, function(v) State.espBox = v end)
mkColor(EspP, "Cor do ESP", {
    { name = "Azul", color = Color3.fromRGB(0, 170, 255) },
    { name = "Verde", color = Color3.fromRGB(0, 255, 100) },
    { name = "Vermelho", color = Color3.fromRGB(255, 60, 60) },
    { name = "Amarelo", color = Color3.fromRGB(255, 220, 0) },
    { name = "Roxo", color = Color3.fromRGB(180, 80, 255) },
}, 1, function(col) State.espCol = col end)

-- ============================================================
-- ABA MOV
-- ============================================================
mkToggle(MovP, "Infinite Jump", false, function(v) State.infJump = v end)

do
    local c = mkCard(MovP, "Pânico (Desliga Tudo)", 38)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, 56, 0, 22)
    b.Position = UDim2.new(1, -68, 0.5, -11)
    b.BackgroundColor3 = T.red
    b.BorderSizePixel = 0
    b.Text = "OFF"
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Font = Enum.Font.GothamBold
    b.TextSize = 8
    b.Parent = c
    crn(b, 11)
    b.MouseButton1Click:Connect(function()
        State.aimbotEnabled = false
        State.aimbotAutoFire = false
        State.wallbang = false
        State.espOn = false
        State.headInd = false
        State.torsoInd = false
        State.infJump = false
        State.fovVis = false
        for p, d in pairs(espData) do
            if d.bb then d.bb:Destroy() end
            if d.box then d.box:Destroy() end
            espData[p] = nil
        end
        for p, d in pairs(indData) do
            if d.head then d.head:Destroy() end
            if d.torso then d.torso:Destroy() end
            indData[p] = nil
        end
        b.Text = "OK!"
        task.wait(0.6)
        b.Text = "OFF"
    end)
end

-- ============================================================
-- ABA VISUAL
-- ============================================================
mkToggle(VisP, "Círculo FOV Visível", true, function(v) State.fovVis = v end)
mkSlider(VisP, "Tamanho", 1.0, 10.0, 0.1, 3.0, function(v) State.fovSize = v end)
mkSlider(VisP, "Espessura", 1, 5, 0.5, 1.5, function(v) State.fovThick = v end)
mkSlider(VisP, "Transparência", 0.0, 0.9, 0.1, 0.0, function(v) State.fovTrans = v end)
mkColor(VisP, "Cor do FOV", {
    { name = "Branco", color = Color3.fromRGB(255, 255, 255) },
    { name = "Azul", color = Color3.fromRGB(0, 170, 255) },
    { name = "Verde", color = Color3.fromRGB(0, 255, 100) },
    { name = "Vermelho", color = Color3.fromRGB(255, 60, 60) },
    { name = "Amarelo", color = Color3.fromRGB(255, 220, 0) },
}, 1, function(col) State.fovCol = col end)

-- ============================================================
-- MINIMIZAR / FECHAR
-- ============================================================
local minimized = false
local function setMin(v)
    minimized = v
    if v then
        Side.Visible = false; Content.Visible = false
        Main.Size = UDim2.new(0, W, 0, HH)
        Pill.Visible = true; MinBtn.Text = "+"
    else
        Main.Size = UDim2.new(0, W, 0, H)
        Side.Visible = true; Content.Visible = true
        Pill.Visible = false; MinBtn.Text = "−"
    end
end
MinBtn.MouseButton1Click:Connect(function() setMin(not minimized) end)
Pill.MouseButton1Click:Connect(function() if minimized then setMin(false) end end)
CloseBtn.MouseButton1Click:Connect(function()
    State.aimbotEnabled = false
    State.espOn = false
    State.wallbang = false
    for p, d in pairs(espData) do
        if d.bb then d.bb:Destroy() end
        if d.box then d.box:Destroy() end
    end
    for p, d in pairs(indData) do
        if d.head then d.head:Destroy() end
        if d.torso then d.torso:Destroy() end
    end
    SG:Destroy()
end)

-- ============================================================
-- FOV CIRCLE
-- ======================================================
