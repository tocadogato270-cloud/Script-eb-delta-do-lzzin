--[[
    Lzzin Hub v2 - Estilo Delta/EB
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local Flags = {
    Aimbot = false,
    MostrarFOV = true,
    FOVRadius = 120,
    TeamCheck = true,
    Smoothness = 0.22,

    ESP = false,
    ESPDistanciaMax = 150,
    ESPMostrarVida = true,
    ESPMostrarNome = true,
    ESPMostrarDist = true,

    AutoJJS = false,
    AutoParkour = false,
    ParkourSpeedMode = 2,
    AutoTAF = false,

    ToggleKey = Enum.KeyCode.RightShift
}

local parentGui = (gethui and gethui()) or game:GetService("CoreGui") or LocalPlayer:WaitForChild("PlayerGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LzzinHub_UI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = parentGui

local FOVCircle = Instance.new("Frame")
FOVCircle.Name = "FOVCircle"
FOVCircle.AnchorPoint = Vector2.new(0.5, 0.5)
FOVCircle.Position = UDim2.fromScale(0.5, 0.5)
FOVCircle.Size = UDim2.new(0, Flags.FOVRadius * 2, 0, Flags.FOVRadius * 2)
FOVCircle.BackgroundTransparency = 1
FOVCircle.Visible = false
FOVCircle.Parent = ScreenGui

local FOVCorner = Instance.new("UICorner")
FOVCorner.CornerRadius = UDim.new(1, 0)
FOVCorner.Parent = FOVCircle

local FOVStroke = Instance.new("UIStroke")
FOVStroke.Color = Color3.fromRGB(0, 230, 65)
FOVStroke.Thickness = 1.8
FOVStroke.Parent = FOVCircle

local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "LzzinESP"
ESPFolder.Parent = ScreenGui

local FloatingIcon = Instance.new("ImageButton")
FloatingIcon.Name = "FloatingIcon"
FloatingIcon.Size = UDim2.new(0, 58, 0, 58)
FloatingIcon.Position = UDim2.new(0.5, -29, 0.18, 0)
FloatingIcon.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
FloatingIcon.Image = "rbxassetid://6031091004"
FloatingIcon.ImageColor3 = Color3.fromRGB(255, 255, 255)
FloatingIcon.Parent = ScreenGui

local FloatingCorner = Instance.new("UICorner")
FloatingCorner.CornerRadius = UDim.new(0, 12)
FloatingCorner.Parent = FloatingIcon

local FloatingStroke = Instance.new("UIStroke")
FloatingStroke.Color = Color3.fromRGB(55, 140, 255)
FloatingStroke.Thickness = 2.5
FloatingStroke.Parent = FloatingIcon

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 580, 0, 380)
MainFrame.Position = UDim2.new(0.5, -290, 0.5, -190)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 18)
MainFrame.BackgroundTransparency = 0.04
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(45, 45, 45)
MainStroke.Thickness = 1.5
MainStroke.Parent = MainFrame

local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"
TopBar.Size = UDim2.new(1, 0, 0, 44)
TopBar.BackgroundTransparency = 1
TopBar.Parent = MainFrame

local TopIcon = Instance.new("ImageLabel")
TopIcon.Size = UDim2.new(0, 24, 0, 24)
TopIcon.Position = UDim2.new(0, 12, 0, 10)
TopIcon.BackgroundTransparency = 1
TopIcon.Image = "rbxassetid://6031091004"
TopIcon.Parent = TopBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(0, 150, 0, 18)
TitleLabel.Position = UDim2.new(0, 44, 0, 5)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "Lzzin Hub"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 14
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TopBar

local SubTitleLabel = Instance.new("TextLabel")
SubTitleLabel.Size = UDim2.new(0, 150, 0, 14)
SubTitleLabel.Position = UDim2.new(0, 44, 0, 22)
SubTitleLabel.BackgroundTransparency = 1
SubTitleLabel.Text = "Lzzin"
SubTitleLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
SubTitleLabel.Font = Enum.Font.Gotham
SubTitleLabel.TextSize = 11
SubTitleLabel.TextXAlignment = Enum.TextXAlignment.Left
SubTitleLabel.Parent = TopBar

local function criarBotaoTop(texto, posX)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 28, 0, 28)
    btn.Position = UDim2.new(1, posX, 0, 8)
    btn.BackgroundTransparency = 1
    btn.Text = texto
    btn.TextColor3 = Color3.fromRGB(190, 190, 190)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 14
    btn.Parent = TopBar
    return btn
end

local BtnMin = criarBotaoTop("-", -96)
local BtnMax = criarBotaoTop("⛶", -64)
local BtnClose = criarBotaoTop("✕", -30)

local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Size = UDim2.new(0, 135, 1, -44)
Sidebar.Position = UDim2.new(0, 0, 0, 44)
Sidebar.BackgroundTransparency = 1
Sidebar.Parent = MainFrame

local SidebarLayout = Instance.new("UIListLayout")
SidebarLayout.Padding = UDim.new(0, 6)
SidebarLayout.SortOrder = Enum.SortOrder.LayoutOrder
SidebarLayout.Parent = Sidebar

local SidebarPadding = Instance.new("UIPadding")
SidebarPadding.PaddingLeft = UDim.new(0, 10)
SidebarPadding.PaddingTop = UDim.new(0, 4)
SidebarPadding.Parent = Sidebar

local ContentArea = Instance.new("Frame")
ContentArea.Name = "ContentArea"
ContentArea.Size = UDim2.new(1, -145, 1, -54)
ContentArea.Position = UDim2.new(0, 135, 0, 44)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainFrame

local ContentTitle = Instance.new("TextLabel")
ContentTitle.Size = UDim2.new(1, -20, 0, 26)
ContentTitle.Position = UDim2.new(0, 10, 0, 0)
ContentTitle.BackgroundTransparency = 1
ContentTitle.Text = "Aimbot"
ContentTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
ContentTitle.Font = Enum.Font.GothamBold
ContentTitle.TextSize = 15
ContentTitle.TextXAlignment = Enum.TextXAlignment.Left
ContentTitle.Parent = ContentArea

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(0, 200, 0, 20)
StatusLabel.Position = UDim2.new(1, -210, 0, 4)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = ""
StatusLabel.TextColor3 = Color3.fromRGB(0, 230, 100)
StatusLabel.Font = Enum.Font.GothamBold
StatusLabel.TextSize = 12
StatusLabel.TextXAlignment = Enum.TextXAlignment.Right
StatusLabel.Parent = ContentArea

local Pages = {}
local TabButtons = {}

local function criarAba(nome, icone, ordem)
    local tabBtn = Instance.new("TextButton")
    tabBtn.Name = "Tab_" .. nome
    tabBtn.Size = UDim2.new(1, 0, 0, 34)
    tabBtn.BackgroundColor3 = Color3.fromRGB(32, 32, 32)
    tabBtn.BackgroundTransparency = 1
    tabBtn.Text = "  " .. icone .. "  " .. nome
    tabBtn.TextColor3 = Color3.fromRGB(180, 180, 180)
    tabBtn.Font = Enum.Font.GothamMedium
    tabBtn.TextSize = 13
    tabBtn.TextXAlignment = Enum.TextXAlignment.Left
    tabBtn.LayoutOrder = ordem
    tabBtn.Parent = Sidebar

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 8)
    btnCorner.Parent = tabBtn

    local page = Instance.new("Frame")
    page.Name = "Page_" .. nome
    page.Size = UDim2.new(1, -20, 1, -34)
    page.Position = UDim2.new(0, 10, 0, 32)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = ContentArea

    local pageLayout = Instance.new("UIListLayout")
    pageLayout.Padding = UDim.new(0, 7)
    pageLayout.SortOrder = Enum.SortOrder.LayoutOrder
    pageLayout.Parent = page

    local pagePad = Instance.new("UIPadding")
    pagePad.PaddingRight = UDim.new(0, 6)
    pagePad.Parent = page

    Pages[nome] = page
    TabButtons[nome] = tabBtn

    tabBtn.MouseButton1Click:Connect(function()
        for n, p in pairs(Pages) do
            p.Visible = (n == nome)
            TabButtons[n].BackgroundTransparency = (n == nome) and 0 or 1
            TabButtons[n].TextColor3 = (n == nome) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(170, 170, 170)
        end
        ContentTitle.Text = nome
    end)

    return page
end

local PageAimbot = criarAba("Aimbot", "🎯", 1)
local PageVisual = criarAba("Visual", "👁️", 2)
local PageMisc   = criarAba("Misc", "🔧", 3)
local PageConfig = criarAba("Config", "⚙️", 4)local function criarToggle(parent, texto, estadoInicial, callback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 36)
    row.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
    row.BackgroundTransparency = 0.15
    row.Parent = parent

    local rowCorner = Instance.new("UICorner")
    rowCorner.CornerRadius = UDim.new(0, 8)
    rowCorner.Parent = row

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -70, 1, 0)
    label.Position = UDim2.new(0, 12, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = texto
    label.TextColor3 = Color3.fromRGB(235, 235, 235)
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = row

    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0, 44, 0, 20)
    toggleBtn.Position = UDim2.new(1, -54, 0.5, -10)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
    toggleBtn.Text = ""
    toggleBtn.AutoButtonColor = false
    toggleBtn.Parent = row

    local tCorner = Instance.new("UICorner")
    tCorner.CornerRadius = UDim.new(1, 0)
    tCorner.Parent = toggleBtn

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 14, 0, 14)
    knob.Position = UDim2.new(0, 3, 0.5, -7)
    knob.BackgroundColor3 = Color3.fromRGB(230, 230, 230)
    knob.Parent = toggleBtn

    local kCorner = Instance.new("UICorner")
    kCorner.CornerRadius = UDim.new(1, 0)
    kCorner.Parent = knob

    local ativo = estadoInicial
    local function atualizar()
        if ativo then
            toggleBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
            TweenService:Create(knob, TweenInfo.new(0.15), {Position = UDim2.new(1, -17, 0.5, -7)}):Play()
        else
            toggleBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
            TweenService:Create(knob, TweenInfo.new(0.15), {Position = UDim2.new(0, 3, 0.5, -7)}):Play()
        end
        if callback then callback(ativo) end
    end

    atualizar()

    toggleBtn.MouseButton1Click:Connect(function()
        ativo = not ativo
        atualizar()
    end)

    return row
end

local function criarNumero(parent, texto, valorInicial, passo, minVal, maxVal)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 36)
    row.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
    row.BackgroundTransparency = 0.15
    row.Parent = parent

    local rowCorner = Instance.new("UICorner")
    rowCorner.CornerRadius = UDim.new(0, 8)
    rowCorner.Parent = row

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -135, 1, 0)
    label.Position = UDim2.new(0, 12, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = texto
    label.TextColor3 = Color3.fromRGB(235, 235, 235)
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = row

    local btnMenos = Instance.new("TextButton")
    btnMenos.Size = UDim2.new(0, 26, 0, 24)
    btnMenos.Position = UDim2.new(1, -122, 0.5, -12)
    btnMenos.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    btnMenos.Text = "-"
    btnMenos.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnMenos.Font = Enum.Font.GothamBold
    btnMenos.TextSize = 14
    btnMenos.Parent = row
    Instance.new("UICorner", btnMenos).CornerRadius = UDim.new(0, 6)

    local box = Instance.new("TextBox")
    box.Size = UDim2.new(0, 52, 0, 24)
    box.Position = UDim2.new(1, -94, 0.5, -12)
    box.BackgroundColor3 = Color3.fromRGB(38, 38, 38)
    box.Text = tostring(valorInicial)
    box.TextColor3 = Color3.fromRGB(255, 255, 255)
    box.Font = Enum.Font.GothamBold
    box.TextSize = 12
    box.ClearTextOnFocus = false
    box.Parent = row
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 6)

    local btnMais = Instance.new("TextButton")
    btnMais.Size = UDim2.new(0, 26, 0, 24)
    btnMais.Position = UDim2.new(1, -40, 0.5, -12)
    btnMais.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    btnMais.Text = "+"
    btnMais.TextColor3 = Color3.fromRGB(255, 255, 255)
    btnMais.Font = Enum.Font.GothamBold
    btnMais.TextSize = 14
    btnMais.Parent = row
    Instance.new("UICorner", btnMais).CornerRadius = UDim.new(0, 6)

    local function ajustar(v)
        v = math.clamp(tonumber(v) or valorInicial, minVal, maxVal)
        box.Text = tostring(math.floor(v))
    end

    btnMenos.MouseButton1Click:Connect(function()
        ajustar((tonumber(box.Text) or valorInicial) - passo)
    end)
    btnMais.MouseButton1Click:Connect(function()
        ajustar((tonumber(box.Text) or valorInicial) + passo)
    end)

    return box
end

local function criarBotaoAcao(parent, texto, textoBotao, callback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 36)
    row.BackgroundColor3 = Color3.fromRGB(28, 28, 28)
    row.BackgroundTransparency = 0.15
    row.Parent = parent

    local rowCorner = Instance.new("UICorner")
    rowCorner.CornerRadius = UDim.new(0, 8)
    rowCorner.Parent = row

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -120, 1, 0)
    label.Position = UDim2.new(0, 12, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = texto
    label.TextColor3 = Color3.fromRGB(235, 235, 235)
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = row

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 90, 0, 24)
    btn.Position = UDim2.new(1, -100, 0.5, -12)
    btn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    btn.Text = textoBotao
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.Parent = row

    local bCorner = Instance.new("UICorner")
    bCorner.CornerRadius = UDim.new(0, 6)
    bCorner.Parent = btn

    btn.MouseButton1Click:Connect(function()
        if callback then callback(btn) end
    end)
    return row, btn
end

criarToggle(PageAimbot, "Ativar aimbot (Cabeça)", Flags.Aimbot, function(v) Flags.Aimbot = v end)
criarToggle(PageAimbot, "Mostrar Círculo FOV", Flags.MostrarFOV, function(v) Flags.MostrarFOV = v end)
criarToggle(PageAimbot, "Ignorar aliados (Team Check)", Flags.TeamCheck, function(v) Flags.TeamCheck = v end)

local BoxFOV = criarNumero(PageAimbot, "Raio do FOV", Flags.FOVRadius, 10, 20, 600)
local BoxSuave = criarNumero(PageAimbot, "Suavidade (x100)", math.floor(Flags.Smoothness * 100), 5, 5, 100)

criarToggle(PageVisual, "Ativar ESP", Flags.ESP, function(v) Flags.ESP = v end)
criarToggle(PageVisual, "Mostrar Nome", Flags.ESPMostrarNome, function(v) Flags.ESPMostrarNome = v end)
criarToggle(PageVisual, "Mostrar Vida", Flags.ESPMostrarVida, function(v) Flags.ESPMostrarVida = v end)
criarToggle(PageVisual, "Mostrar Distância", Flags.ESPMostrarDist, function(v) Flags.ESPMostrarDist = v end)
local BoxESPDist = criarNumero(PageVisual, "Distância Máx. ESP", Flags.ESPDistanciaMax, 25, 10, 5000)

criarToggle(PageMisc, "Auto JJS (Polichinelos Q/E)", Flags.AutoJJS, function(v) Flags.AutoJJS = v end)
criarToggle(PageMisc, "Auto Parkour (Teleporte)", Flags.AutoParkour, function(v) Flags.AutoParkour = v end)
criarBotaoAcao(PageMisc, "Velocidade Parkour", "Rápido", function(btn)
    if Flags.ParkourSpeedMode == 1 then
        Flags.ParkourSpeedMode = 2; btn.Text = "Rápido"
    elseif Flags.ParkourSpeedMode == 2 then
        Flags.ParkourSpeedMode = 3; btn.Text = "Super Rápido"
    else
        Flags.ParkourSpeedMode = 1; btn.Text = "Lento"
    end
end)
criarToggle(PageMisc, "Auto TAF", Flags.AutoTAF, function(v) Flags.AutoTAF = v end)

local rowAtualizar, btnAtualizar = criarBotaoAcao(PageConfig, "Aplicar todas as mudanças", "Atualizar Tudo", function() end)

criarBotaoAcao(PageConfig, "Mostrar/Ocultar Hub", "RightShift", function()
    MainFrame.Visible = not MainFrame.Visible
end)
criarBotaoAcao(PageConfig, "Destruir Interface", "Fechar Hub", function()
    ScreenGui:Destroy()
end)

local function limparESP()
    for _, v in ipairs(ESPFolder:GetChildren()) do
        v:Destroy()
    end
end

local function atualizarTudo()
    Flags.FOVRadius = math.clamp(tonumber(BoxFOV.Text) or Flags.FOVRadius, 20, 600)
    Flags.Smoothness = math.clamp((tonumber(BoxSuave.Text) or 22) / 100, 0.05, 1)
    Flags.ESPDistanciaMax = math.clamp(tonumber(BoxESPDist.Text) or Flags.ESPDistanciaMax, 10, 5000)

    local tam = Flags.FOVRadius * 2
    FOVCircle.Size = UDim2.new(0, tam, 0, tam)

    limparESP()

    StatusLabel.Text = "✔ Tudo atualizado!"
    task.delay(2, function()
        if StatusLabel and StatusLabel.Parent then
            StatusLabel.Text = ""
        end
    end)
end

btnAtualizar.MouseButton1Click:Connect(atualizarTudo)

for n, p in pairs(Pages) do
    p.Visible = (n == "Aimbot")
    TabButtons[n].BackgroundTransparency = (n == "Aimbot") and 0 or 1
    TabButtons[n].TextColor3 = (n == "Aimbot") and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(170, 170, 170)
end

local function tornarArrastavel(frame, handle)
    local arrastando, inicio, posInicial = false, nil, nil
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            arrastando = true
            inicio = input.Position
            posInicial = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    arrastando = false
                end
            end)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if arrastando and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - inicio
            frame.Position = UDim2.new(
                posInicial.X.Scale, posInicial.X.Offset + delta.X,
                posInicial.Y.Scale, posInicial.Y.Offset + delta.Y
            )
        end
    end)
end

tornarArrastavel(MainFrame, TopBar)
tornarArrastavel(FloatingIcon, FloatingIcon)

BtnClose.MouseButton1Click:Connect(function() MainFrame.Visible = false end)
BtnMin.MouseButton1Click:Connect(function() MainFrame.Visible = false end)
BtnMax.MouseButton1Click:Connect(function() MainFrame.Visible = not MainFrame.Visible end)
FloatingIcon.MouseButton1Click:Connect(function() MainFrame.Visible = not MainFrame.Visible end)

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Flags.ToggleKey then
        MainFrame.Visible = not MainFrame.Visible
    end
end)local function obterCabecaMaisProxima()
    local centro = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    local melhorHead, menorDist = nil, Flags.FOVRadius

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local char = player.Character
            local hum = char:FindFirstChildOfClass("Humanoid")
            local head = char:FindFirstChild("Head")
            local hrp = char:FindFirstChild("HumanoidRootPart")

            if head and hum and hrp and hum.Health > 0 then
                local pular = false
                if Flags.TeamCheck and player.Team and LocalPlayer.Team and player.Team == LocalPlayer.Team then
                    pular = true
                end
                if not pular then
                    local screenPos, visivel = Camera:WorldToViewportPoint(head.Position)
                    if visivel and screenPos.Z > 0 then
                        local distTela = (Vector2.new(screenPos.X, screenPos.Y) - centro).Magnitude
                        if distTela <= menorDist then
                            menorDist = distTela
                            melhorHead = head
                        end
                    end
                end
            end
        end
    end
    return melhorHead
end

RunService.RenderStepped:Connect(function()
    if Flags.MostrarFOV and Flags.Aimbot then
        FOVCircle.Visible = true
        local tam = Flags.FOVRadius * 2
        if FOVCircle.AbsoluteSize.X ~= tam then
            FOVCircle.Size = UDim2.new(0, tam, 0, tam)
        end
    else
        FOVCircle.Visible = false
    end

    if Flags.Aimbot then
        local head = obterCabecaMaisProxima()
        if head then
            local alvoCF = CFrame.new(Camera.CFrame.Position, head.Position)
            Camera.CFrame = Camera.CFrame:Lerp(alvoCF, Flags.Smoothness)
        end
    end
end)

local function criarElementoESP(player)
    local container = Instance.new("Frame")
    container.Name = player.Name .. "_ESP"
    container.BackgroundTransparency = 1
    container.Parent = ESPFolder

    local box = Instance.new("Frame")
    box.Name = "Box"
    box.BackgroundTransparency = 1
    box.Parent = container

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(0, 230, 65)
    stroke.Thickness = 1.5
    stroke.Parent = box

    local healthBg = Instance.new("Frame")
    healthBg.Name = "HealthBg"
    healthBg.Size = UDim2.new(0, 4, 1, 0)
    healthBg.Position = UDim2.new(-1, -6, 0, 0)
    healthBg.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    healthBg.BorderSizePixel = 0
    healthBg.Parent = box

    local healthFill = Instance.new("Frame")
    healthFill.Name = "HealthFill"
    healthFill.Size = UDim2.new(1, 0, 1, 0)
    healthFill.Position = UDim2.new(0, 0, 0, 0)
    healthFill.BackgroundColor3 = Color3.fromRGB(0, 230, 65)
    healthFill.BorderSizePixel = 0
    healthFill.Parent = healthBg

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Name = "NameLabel"
    nameLabel.Size = UDim2.new(1, 80, 0, 16)
    nameLabel.Position = UDim2.new(0.5, -40, 0, -18)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = player.DisplayName
    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLabel.TextStrokeTransparency = 0.4
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextSize = 11
    nameLabel.Parent = box

    local infoLabel = Instance.new("TextLabel")
    infoLabel.Name = "InfoLabel"
    infoLabel.Size = UDim2.new(1, 100, 0, 16)
    infoLabel.Position = UDim2.new(0.5, -50, 1, 2)
    infoLabel.BackgroundTransparency = 1
    infoLabel.Text = ""
    infoLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
    infoLabel.TextStrokeTransparency = 0.4
    infoLabel.Font = Enum.Font.GothamMedium
    infoLabel.TextSize = 10
    infoLabel.Parent = box

    return container, box, nameLabel, infoLabel, healthFill, healthBg, stroke
endRunService.RenderStepped:Connect(function()
    if not Flags.ESP then
        if #ESPFolder:GetChildren() > 0 then limparESP() end
        return
    end

    local ativos = {}

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local char = player.Character
            local hum = char:FindFirstChildOfClass("Humanoid")
            local hrp = char:FindFirstChild("HumanoidRootPart")
            local head = char:FindFirstChild("Head")

            if hum and hrp and head and hum.Health > 0 then
                local dist = (hrp.Position - Camera.CFrame.Position).Magnitude

                if dist <= Flags.ESPDistanciaMax then
                    local topPos, onScreen1 = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.6, 0))
                    local bottomPos, onScreen2 = Camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 2.8, 0))

                    if onScreen1 and onScreen2 and topPos.Z > 0 and bottomPos.Z > 0 then
                        ativos[player.Name] = true

                        local container = ESPFolder:FindFirstChild(player.Name .. "_ESP")
                        if not container then
                            container = criarElementoESP(player)
                        end

                        local box = container:FindFirstChild("Box")
                        local nameLabel = box:FindFirstChild("NameLabel")
                        local infoLabel = box:FindFirstChild("InfoLabel")
                        local healthBg = box:FindFirstChild("HealthBg")
                        local healthFill = healthBg:FindFirstChild("HealthFill")
                        local stroke = box:FindFirstChildOfClass("UIStroke")

                        local altura = math.max(math.abs(bottomPos.Y - topPos.Y), 24)
                        local largura = math.max(altura * 0.55, 18)

                        box.Size = UDim2.new(0, largura, 0, altura)
                        box.Position = UDim2.new(0, topPos.X - largura / 2, 0, topPos.Y)

                        nameLabel.Visible = Flags.ESPMostrarNome
                        if Flags.ESPMostrarNome then
                            nameLabel.Text = player.DisplayName
                        end

                        healthBg.Visible = Flags.ESPMostrarVida
                        local pctVida = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
                        healthFill.Size = UDim2.new(1, 0, pctVida, 0)
                        healthFill.Position = UDim2.new(0, 0, 1 - pctVida, 0)

                        if pctVida > 0.6 then
                            healthFill.BackgroundColor3 = Color3.fromRGB(0, 230, 65)
                            stroke.Color = Color3.fromRGB(0, 230, 65)
                        elseif pctVida > 0.3 then
                            healthFill.BackgroundColor3 = Color3.fromRGB(255, 190, 0)
                            stroke.Color = Color3.fromRGB(255, 190, 0)
                        else
                            healthFill.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
                            stroke.Color = Color3.fromRGB(255, 50, 50)
                        end

                        local partes = {}
                        if Flags.ESPMostrarVida then
                            table.insert(partes, string.format("❤ %d", math.floor(hum.Health)))
                        end
                        if Flags.ESPMostrarDist then
                            table.insert(partes, string.format("%dm", math.floor(dist)))
                        end
                        infoLabel.Text = table.concat(partes, " | ")
                        infoLabel.Visible = (#partes > 0)
                    end
                end
            end
        end
    end

    for _, obj in ipairs(ESPFolder:GetChildren()) do
        local nomePlayer = obj.Name:gsub("_ESP$", "")
        if not ativos[nomePlayer] then
            obj:Destroy()
        end
    end
end)

task.spawn(function()
    while ScreenGui.Parent do
        task.wait(0.35)
        if Flags.AutoJJS then
            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
            task.wait(0.05)
            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
            task.wait(0.05)
            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
        end
    end
end)

local ParkourWaypoints = {}

task.spawn(function()
    while ScreenGui.Parent do
        task.wait(0.4)
        if Flags.AutoParkour and #ParkourWaypoints > 0 then
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            if hrp then
                local duracao = (Flags.ParkourSpeedMode == 1 and 1.2) or (Flags.ParkourSpeedMode == 2 and 0.5) or 0.15
                for _, cf in ipairs(ParkourWaypoints) do
                    if not Flags.AutoParkour then break end
                    TweenService:Create(hrp, TweenInfo.new(duracao, Enum.EasingStyle.Linear), {CFrame = cf + Vector3.new(0, 3, 0)}):Play()
                    task.wait(duracao + 0.05)
                end
            end
        end
    end
end)
