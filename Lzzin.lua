
--==================================================
-- LZZIN HUB | WINDUI | MOBILE
-- Dashboard visual e configurações
--==================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

--==================================================
-- CONFIGURAÇÕES
--==================================================

local Defaults = {
    FOV = 120,
    ShowFOV = true,
    ESP = false,
    ShowNames = true,
    ShowHealth = true,
    ShowDistance = true,
    ESPDistance = 500
}

local Settings = table.clone(Defaults)
local Connections = {}
local Highlights = {}
local Labels = {}

local CONFIG_FILE = "LzzinHub.json"
local Destroyed = false

--==================================================
-- CONEXÕES
--==================================================

local function Connect(signal, callback)
    local connection = signal:Connect(callback)
    table.insert(Connections, connection)
    return connection
end

--==================================================
-- CONFIGURAÇÃO PERSISTENTE
--==================================================

local function SaveConfig()
    if not (writefile and isfile) then
        return false, "Executor sem suporte a arquivos"
    end

    local success, err = pcall(function()
        writefile(
            CONFIG_FILE,
            HttpService:JSONEncode(Settings)
        )
    end)

    return success, err
end

local function LoadConfig()
    if not (readfile and isfile) then
        return false, "Leitura de arquivos indisponível"
    end

    local success, result = pcall(function()
        if not isfile(CONFIG_FILE) then
            return false
        end

        local data = HttpService:JSONDecode(
            readfile(CONFIG_FILE)
        )

        assert(type(data) == "table")

        for key, default in pairs(Defaults) do
            if type(data[key]) == type(default) then
                Settings[key] = data[key]
            end
        end

        return true
    end)

    if not success then
        return false, result
    end

    return result
end

LoadConfig()

--==================================================
-- WINDUI
--==================================================

local success, WindUI = pcall(function()
    return loadstring(game:HttpGet(
        "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"
    ))()
end)

if not success or not WindUI then
    warn("Lzzin Hub: falha ao carregar WindUI")
    return
end

pcall(function()
    WindUI:SetTheme("Dark")
end)

local Window = WindUI:CreateWindow({
    Title = "Lzzin Hub",
    Icon = "shield",
    Author = "Lzzin",
    Folder = "LzzinHub",
    Size = UDim2.fromOffset(580, 460),
    Transparent = true,
    Theme = "Dark",
    SideBarWidth = 180,
    HasOutline = false,
    Accent = "Green"
})

local Main = Window:Tab({
    Title = "Principal",
    Icon = "home"
})

local Visual = Window:Tab({
    Title = "Visual",
    Icon = "eye"
})

local Config = Window:Tab({
    Title = "Configurações",
    Icon = "settings"
})

--==================================================
-- NOTIFICAÇÕES
--==================================================

local function Notify(message)
    pcall(function()
        WindUI:Notify({
            Title = "Lzzin Hub",
            Content = message,
            Duration = 3
        })
    end)
end

--==================================================
-- CÍRCULO FOV VISUAL
--==================================================

local Circle

pcall(function()
    if Drawing then
        Circle = Drawing.new("Circle")
        Circle.Color = Color3.fromRGB(0, 255, 100)
        Circle.Thickness = 2
        Circle.NumSides = 64
        Circle.Filled = false
        Circle.Visible = false
    end
end)

Connect(RunService.RenderStepped, function()
    if Destroyed or not Circle then
        return
    end

    Camera = workspace.CurrentCamera

    local viewport = Camera.ViewportSize

    Circle.Position = Vector2.new(
        viewport.X / 2,
        viewport.Y / 2
    )

    Circle.Radius = Settings.FOV
    Circle.Visible = Settings.ShowFOV
end)

--==================================================
-- INFORMAÇÕES DO JOGADOR LOCAL
--==================================================

local function GetPlayerInfo()
    local character = LocalPlayer.Character
    local humanoid = character
        and character:FindFirstChildOfClass("Humanoid")

    if not humanoid then
        return "Personagem não carregado"
    end

    return string.format(
        "Vida: %d / %d",
        math.floor(humanoid.Health),
        math.floor(humanoid.MaxHealth)
    )
end

--==================================================
-- ABA PRINCIPAL
--==================================================

Main:Section({
    Title = "Lzzin Hub"
})

Main:Paragraph({
    Title = "Bem-vindo",
    Desc = "Painel mobile de configurações e recursos visuais."
})

Main:Paragraph({
    Title = "Status do personagem",
    Desc = GetPlayerInfo()
})

Main:Button({
    Title = "Atualizar informações",
    Callback = function()
        Notify(GetPlayerInfo())
    end
})

--==================================================
-- ABA VISUAL
--==================================================

Visual:Section({
    Title = "FOV Visual"
})

Visual:Toggle({
    Title = "Mostrar círculo",
    Value = Settings.ShowFOV,
    Callback = function(value)
        Settings.ShowFOV = value
    end
})

Visual:Slider({
    Title = "Tamanho do círculo",
    Value = Settings.FOV,
    Min = 10,
    Max = 400,
    Rounding = 0,
    Callback = function(value)
        Settings.FOV = value
    end
})

Visual:Section({
    Title = "Informações"
})

Visual:Paragraph({
    Title = "Informações do painel",
    Desc = "O círculo é apenas visual. Não altera a mira nem seleciona jogadores."
})

--==================================================
-- ABA CONFIGURAÇÕES
--==================================================

Config:Section({
    Title = "Gerenciamento"
})

Config:Button({
    Title = "Salvar configurações",
    Callback = function()
        local ok, err = SaveConfig()

        if ok then
            Notify("Configurações salvas!")
        else
            warn(err)
            Notify("Falha ao salvar configurações.")
        end
    end
})

Config:Button({
    Title = "Carregar configurações",
    Callback = function()
        local ok, err = LoadConfig()

        if ok then
            Notify("Configurações carregadas. Reinicie o painel para atualizar os controles.")
        else
            warn(err)
            Notify("Não foi possível carregar.")
        end
    end
})

Config:Button({
    Title = "Restaurar padrões",
    Callback = function()
        for key, value in pairs(Defaults) do
            Settings[key] = value
        end

        Notify("Valores padrão restaurados.")
    end
})

--==================================================
-- LIMPEZA COMPLETA
--==================================================

local function Cleanup()
    if Destroyed then
        return
    end

    Destroyed = true

    for _, connection in ipairs(Connections) do
        pcall(function()
            connection:Disconnect()
        end)
    end

    table.clear(Connections)

    for _, highlight in pairs(Highlights) do
        pcall(function()
            highlight:Destroy()
        end)
    end

    table.clear(Highlights)

    for _, label in pairs(Labels) do
        pcall(function()
            label:Destroy()
        end)
    end

    table.clear(Labels)

    if Circle then
        pcall(function()
            Circle:Remove()
        end)

        Circle = nil
    end

    pcall(function()
        Window:Destroy()
    end)

    pcall(function()
        WindUI:Destroy()
    end)
end

Config:Section({
    Title = "Desativação"
})

Config:Button({
    Title = "Desativar Lzzin Hub",
    Callback = function()
        Cleanup()
    end
})

--==================================================
-- FINALIZAÇÃO
--==================================================

Window:SelectTab(1)

Notify("Lzzin Hub carregado!")
print("Lzzin Hub iniciado com sucesso.")
