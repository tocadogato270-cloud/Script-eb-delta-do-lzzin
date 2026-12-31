--==================================================
-- LZZIN HUB | WINDUI | MOBILE
-- Interface organizada
--==================================================

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")

local Player = Players.LocalPlayer

local Settings = {
    Aimbot = false,
    FOV = 120,
    Smoothness = 5,
    AimPart = "Head",
    TeamCheck = true,
    VisibleCheck = false,
    MaxAimbotDistance = 500,

    ShowFOV = true,
    ESP = false,
    ESPDistance = 500,
    ShowNames = true,
    ShowHealth = true,
    ShowDistance = true,
    ShowBox = true,

    InfiniteJump = false
}

--==================================================
-- WINDUI
--==================================================

local success, WindUI = pcall(function()
    return loadstring(game:HttpGet(
        "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"
    ))()
end)

if not success or not WindUI then
    warn("Falha ao carregar WindUI")
    return
end

WindUI:SetTheme("Dark")

local Window = WindUI:CreateWindow({
    Title = "LZZIN HUB",
    Icon = "shield",
    Author = "Lzzin",
    Folder = "LzzinHub",
    Size = UDim2.fromOffset(550, 450),
    Theme = "Dark",
    SideBarWidth = 150
})

--==================================================
-- ABAS
--==================================================

local CombatTab = Window:Tab({
    Title = "Aimbot",
    Icon = "crosshair"
})

local VisualTab = Window:Tab({
    Title = "Visual",
    Icon = "eye"
})

local MiscTab = Window:Tab({
    Title = "Misc",
    Icon = "wrench"
})

local ConfigTab = Window:Tab({
    Title = "Config",
    Icon = "settings"
})

--==================================================
-- AIMBOT
--==================================================

CombatTab:Section({
    Title = "Configurações de mira"
})

CombatTab:Toggle({
    Title = "Ativar Aimbot",
    Value = Settings.Aimbot,
    Callback = function(v)
        Settings.Aimbot = v
    end
})

CombatTab:Slider({
    Title = "FOV",
    Value = Settings.FOV,
    Min = 10,
    Max = 500,
    Rounding = 0,
    Callback = function(v)
        Settings.FOV = v
    end
})

CombatTab:Slider({
    Title = "Suavidade",
    Value = Settings.Smoothness,
    Min = 1,
    Max = 30,
    Rounding = 0,
    Callback = function(v)
        Settings.Smoothness = v
    end
})

CombatTab:Dropdown({
    Title = "Parte de mira",
    Values = {"Head", "Torso", "HumanoidRootPart"},
    Value = Settings.AimPart,
    Callback = function(v)
        Settings.AimPart = v
    end
})

CombatTab:Toggle({
    Title = "Ignorar time",
    Value = Settings.TeamCheck,
    Callback = function(v)
        Settings.TeamCheck = v
    end
})

CombatTab:Toggle({
    Title = "Checar linha de visão",
    Value = Settings.VisibleCheck,
    Callback = function(v)
        Settings.VisibleCheck = v
    end
})

CombatTab:Slider({
    Title = "Distância máxima (Studs)",
    Value = Settings.MaxAimbotDistance,
    Min = 50,
    Max = 2000,
    Rounding = 0,
    Callback = function(v)
        Settings.MaxAimbotDistance = v
    end
})

--==================================================
-- VISUAL
--==================================================

VisualTab:Section({
    Title = "FOV Visual"
})

VisualTab:Toggle({
    Title = "Mostrar círculo FOV",
    Value = Settings.ShowFOV,
    Callback = function(v)
        Settings.ShowFOV = v
    end
})

VisualTab:Section({
    Title = "ESP"
})

VisualTab:Toggle({
    Title = "Ativar ESP",
    Value = Settings.ESP,
    Callback = function(v)
        Settings.ESP = v
    end
})

VisualTab:Slider({
    Title = "Distância ESP",
    Value = Settings.ESPDistance,
    Min = 50,
    Max = 2000,
    Rounding = 0,
    Callback = function(v)
        Settings.ESPDistance = v
    end
})

VisualTab:Toggle({
    Title = "Mostrar nomes",
    Value = Settings.ShowNames,
    Callback = function(v)
        Settings.ShowNames = v
    end
})

VisualTab:Toggle({
    Title = "Mostrar vida",
    Value = Settings.ShowHealth,
    Callback = function(v)
        Settings.ShowHealth = v
    end
})

VisualTab:Toggle({
    Title = "Mostrar distância",
    Value = Settings.ShowDistance,
    Callback = function(v)
        Settings.ShowDistance = v
    end
})

VisualTab:Toggle({
    Title = "Mostrar Highlight",
    Value = Settings.ShowBox,
    Callback = function(v)
        Settings.ShowBox = v
    end
})

--==================================================
-- MISC
--==================================================

MiscTab:Section({
    Title = "Movimentação"
})

MiscTab:Toggle({
    Title = "Infinite Jump",
    Value = Settings.InfiniteJump,
    Callback = function(v)
        Settings.InfiniteJump = v
    end
})

--==================================================
-- CONFIG
--==================================================

local function Notify(msg)
    WindUI:Notify({
        Title = "LZZIN HUB",
        Content = msg,
        Duration = 3
    })
end

ConfigTab:Section({
    Title = "Gerenciamento"
})

ConfigTab:Button({
    Title = "Salvar configurações",
    Callback = function()
        if not writefile then
            Notify("Salvamento indisponível")
            return
        end

        local ok = pcall(function()
            writefile(
                "LzzinHub.json",
                HttpService:JSONEncode(Settings)
            )
        end)

        Notify(ok and "Configurações salvas!" or "Erro ao salvar")
    end
})

ConfigTab:Button({
    Title = "Carregar configurações",
    Callback = function()
        if not readfile or not isfile then
            Notify("Leitura indisponível")
            return
        end

        local ok = pcall(function()
            if not isfile("LzzinHub.json") then
                error("Arquivo não encontrado")
            end

            local data = HttpService:JSONDecode(
                readfile("LzzinHub.json")
            )

            for key in pairs(Settings) do
                if data[key] ~= nil then
                    Settings[key] = data[key]
                end
            end
        end)

        Notify(ok and "Configurações carregadas!" or "Erro ao carregar")
    end
})

ConfigTab:Button({
    Title = "Restaurar padrões",
    Callback = function()
        Notify("Reinicie o painel para restaurar os valores iniciais.")
    end
})

ConfigTab:Section({
    Title = "Sobre"
})

ConfigTab:Button({
    Title = "Informações do LZZIN HUB",
    Callback = function()
        Notify("LZZIN HUB - Mobile Edition")
    end
})

Window:SelectTab(1)

Notify("LZZIN HUB iniciado!")
print("LZZIN HUB carregado")
