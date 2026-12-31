--==================================================
-- LZZIN HUB | WINDUI | MOBILE
-- Aimbot + ESP + FOV Visual + Infinite Jump
-- Compatível com Delta Executor Mobile
--==================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

--==================================================
-- CONFIGURAÇÕES PADRÃO
--==================================================

local Defaults = {
    -- Aimbot
    Aimbot = false,
    FOV = 120,
    Smoothness = 5,
    AimPart = "Head",
    TeamCheck = true,
    VisibleCheck = false,
    MaxAimbotDistance = 500,

    -- FOV Visual
    ShowFOV = true,

    -- ESP
    ESP = false,
    ESPDistance = 500,
    ShowNames = true,
    ShowHealth = true,
    ShowDistance = true,
    ShowBox = true,

    -- Misc
    InfiniteJump = false,
}

local Settings = table.clone(Defaults)
local Connections = {}
local ESPInstances = {}
local UIControls = {}
local CONFIG_FILE = "LzzinHub.json"
local Destroyed = false
local BindActive = false

--==================================================
-- HELPERS
--==================================================

local function Connect(signal, callback)
    local connection = signal:Connect(callback)
    table.insert(Connections, connection)
    return connection
end

local function GetCharacterParts(character)
    if not character then return nil, nil, nil end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    local root = character:FindFirstChild("HumanoidRootPart")
    local head = character:FindFirstChild("Head")

    if not head then
        head = character:FindFirstChild("UpperTorso")
            or character:FindFirstChild("Torso")
            or root
    end

    return humanoid, root, head
end

--==================================================
-- CONFIG PERSISTENTE
--==================================================

local function SaveConfig()
    if not (writefile and isfile) then
        return false, "Executor sem suporte a arquivos"
    end

    local success, err = pcall(function()
        writefile(CONFIG_FILE, HttpService:JSONEncode(Settings))
    end)

    return success, err
end

local function LoadConfig()
    if not (readfile and isfile) then
        return false, "Leitura de arquivos indisponível"
    end

    local success, result = pcall(function()
        if not isfile(CONFIG_FILE) then
            return false, "Arquivo não encontrado"
        end

        local data = HttpService:JSONDecode(readfile(CONFIG_FILE))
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
    Accent = "Green",
})

local CombatTab = Window:Tab({ Title = "Aimbot", Icon = "crosshair" })
local VisualTab = Window:Tab({ Title = "Visual", Icon = "eye" })
local MiscTab = Window:Tab({ Title = "Misc", Icon = "wrench" })
local ConfigTab = Window:Tab({ Title = "Config", Icon = "settings" })

--==================================================
-- NOTIFY
--==================================================

local function Notify(message)
    pcall(function()
        WindUI:Notify({
            Title = "Lzzin Hub",
            Content = message,
            Duration = 3,
        })
    end)
end

--==================================================
-- FOV CIRCLE
--==================================================

local Circle

pcall(function()
    if Drawing and Drawing.new then
        Circle = Drawing.new("Circle")
        Circle.Color = Color3.fromRGB(0, 255, 100)
        Circle.Thickness = 2
        Circle.NumSides = 64
        Circle.Filled = false
        Circle.Visible = false
    end
end)

--==================================================
-- ESP
--==================================================

local function CreateESP(player, char, head)
    local existing = ESPInstances[player]
    if existing then
        for _, inst in pairs(existing) do
            if typeof(inst) == "Instance" then
                pcall(function() inst:Destroy() end)
            end
        end
    end

    local data = { char = char }

    if Settings.ShowBox then
        local highlight = Instance.new("Highlight")
        highlight.Adornee = char
        highlight.FillColor = Color3.fromRGB(0, 255, 100)
        highlight.FillTransparency = 0.75
        highlight.OutlineColor = Color3.fromRGB(0, 255, 100)
        highlight.OutlineTransparency = 0
        highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        highlight.Parent = char
        data.highlight = highlight
    end

    local billboard = Instance.new("BillboardGui")
    billboard.Adornee = head
    billboard.Size = UDim2.new(0, 140, 0, 64)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.LightInfluence = 0
    billboard.MaxDistance = 1000
    billboard.Parent = head
    data.billboard = billboard

    if Settings.ShowNames then
        local nameLabel = Instance.new("TextLabel")
        nameLabel.Size = UDim2.new(1, 0, 0, 18)
        nameLabel.BackgroundTransparency = 1
        nameLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
        nameLabel.TextStrokeTransparency = 0.4
        nameLabel.Font = Enum.Font.GothamBold
        nameLabel.TextSize = 13
        nameLabel.Text = player.DisplayName
        nameLabel.Parent = billboard
        data.nameLabel = nameLabel
    end

    if Settings.ShowHealth then
        local healthBg = Instance.new("Frame")
        healthBg.Size = UDim2.new(1, 0, 0, 6)
        healthBg.Position = UDim2.new(0, 0, 0, 20)
        healthBg.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
        healthBg.BorderSizePixel = 0
        healthBg.Parent = billboard

        local healthFill = Instance.new("Frame")
        healthFill.Size = UDim2.new(1, 0, 1, 0)
        healthFill.BackgroundColor3 = Color3.fromRGB(0, 255, 100)
        healthFill.BorderSizePixel = 0
        healthFill.Parent = healthBg

        local healthText = Instance.new("TextLabel")
        healthText.Size = UDim2.new(1, 0, 0, 14)
        healthText.Position = UDim2.new(0, 0, 0, 28)
        healthText.BackgroundTransparency = 1
        healthText.TextColor3 = Color3.fromRGB(255, 255, 255)
        healthText.TextStrokeTransparency = 0.4
        healthText.Font = Enum.Font.Gotham
        healthText.TextSize = 11
        healthText.Text = ""
        healthText.Parent = billboard

        data.healthFill = healthFill
        data.healthText = healthText
    end

    if Settings.ShowDistance then
        local distText = Instance.new("TextLabel")
        distText.Size = UDim2.new(1, 0, 0, 14)
        distText.Position = UDim2.new(0, 0, 0, 44)
        distText.BackgroundTransparency = 1
        distText.TextColor3 = Color3.fromRGB(200, 200, 200)
        distText.TextStrokeTransparency = 0.4
        distText.Font = Enum.Font.Gotham
        distText.TextSize = 11
        distText.Text = ""
        distText.Parent = billboard
        data.distText = distText
    end

    ESPInstances[player] = data
    return data
end

local function RemoveESP(player)
    local data = ESPInstances[player]
    if not data then return end

    for key, inst in pairs(data) do
        if key ~= "char" and typeof(inst) == "Instance" then
            pcall(function() inst:Destroy() end)
        end
    end

    ESPInstances[player] = nil
end

local function ClearAllESP()
    for player, _ in pairs(ESPInstances) do
        RemoveESP(player)
    end
end

local function UpdateESP()
    if not Camera then return end

    local camPos = Camera.CFrame.Position
    local localChar = LocalPlayer.Character

    -- Limpa instâncias inválidas (player saiu, char mudou, morreu)
    for player, data in pairs(ESPInstances) do
        if not player.Parent
            or not player.Character
            or player.Character ~= data.char
            or not data.char.Parent
        then
            RemoveESP(player)
        end
    end

    -- Cria/atualiza ESP
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local char = player.Character
            local humanoid, root, head = GetCharacterParts(char)

            local show = humanoid ~= nil
                and humanoid.Health > 0
                and head ~= nil

            if show and Settings.TeamCheck
                and player.Team and LocalPlayer.Team
                and player.Team == LocalPlayer.Team
            then
                show = false
            end

            if show then
                local dist = (head.Position - camPos).Magnitude
                if dist > Settings.ESPDistance then
                    show = false
                end
            end

            if show then
                local data = ESPInstances[player]
                if not data or data.char ~= char then
                    data = CreateESP(player, char, head)
                end

                if data then
                    local dist = (head.Position - camPos).Magnitude

                    if data.healthFill and humanoid then
                        local ratio = math.clamp(
                            humanoid.Health / math.max(humanoid.MaxHealth, 1),
                            0, 1
                        )
                        data.healthFill.Size = UDim2.new(ratio, 0, 1, 0)

                        local r = math.floor(255 * (1 - ratio))
                        local g = math.floor(255 * ratio)
                        data.healthFill.BackgroundColor3 = Color3.fromRGB(r, g, 0)
                    end

                    if data.healthText and humanoid then
                        data.healthText.Text = string.format(
                            "%d / %d",
                            math.floor(humanoid.Health),
                            math.floor(humanoid.MaxHealth)
                        )
                    end

                    if data.distText then
                        data.distText.Text = string.format("%dm", math.floor(dist))
                    end
                end
            else
                RemoveESP(player)
            end
        end
    end
end

--==================================================
-- AIMBOT
--==================================================

local function GetAimPart(char)
    local part = char:FindFirstChild(Settings.AimPart)
    if part then return part end

    if Settings.AimPart == "Torso" then
        part = char:FindFirstChild("UpperTorso")
        if part then return part end
    end

    return char:FindFirstChild("Head")
        or char:FindFirstChild("HumanoidRootPart")
end

local function HasLineOfSight(fromPos, targetPart, localChar)
    local dir = (targetPart.Position - fromPos)
    local params = RaycastParams.new()
    params.FilterDescendantsInstances = { localChar, targetPart.Parent }
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.IgnoreWater = true

    local result = workspace:Raycast(fromPos, dir, params)
    return result == nil
end

local function GetBestTarget()
    if not Camera then return nil end

    local viewport = Camera.ViewportSize
    local center = Vector2.new(viewport.X / 2, viewport.Y / 2)
    local camPos = Camera.CFrame.Position
    local localChar = LocalPlayer.Character

    local bestTarget, bestScore = nil, Settings.FOV

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local char = player.Character
            local humanoid, root, _ = GetCharacterParts(char)

            if humanoid and humanoid.Health > 0 then
                local skip = false

                if Settings.TeamCheck
                    and player.Team and LocalPlayer.Team
                    and player.Team == LocalPlayer.Team
                then
                    skip = true
                end

                if not skip then
                    local aimPart = GetAimPart(char)

                    if aimPart then
                        local dist3D = (aimPart.Position - camPos).Magnitude

                        if dist3D <= Settings.MaxAimbotDistance then
                            local screenPos, onScreen =
                                Camera:WorldToViewportPoint(aimPart.Position)

                            if onScreen then
                                local screenDist = (
                                    Vector2.new(screenPos.X, screenPos.Y) - center
                                ).Magnitude

                                if screenDist < bestScore then
                                    if not Settings.VisibleCheck
                                        or HasLineOfSight(camPos, aimPart, localChar)
                                    then
                                        bestScore = screenDist
                                        bestTarget = aimPart
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return bestTarget
end

local function AimbotTick()
    if Destroyed or not Settings.Aimbot then return end

    Camera = workspace.CurrentCamera
    if not Camera then return end

    local localChar = LocalPlayer.Character
    if not localChar then return end

    local localHumanoid = localChar:FindFirstChildOfClass("Humanoid")
    if not localHumanoid or localHumanoid.Health <= 0 then return end

    local target = GetBestTarget()
    if not target then return end

    local camPos = Camera.CFrame.Position
    local dir = (target.Position - camPos).Unit
    local targetCF = CFrame.lookAt(camPos, camPos + dir)

    local alpha = 1 / math.max(Settings.Smoothness, 1)
    Camera.CFrame = Camera.CFrame:Lerp(targetCF, alpha)
end

local function StartAimbotBind()
    if BindActive then return end
    BindActive = true

    pcall(function()
        RunService:BindToRenderStep(
            "LzzinAimbot",
            Enum.RenderPriority.Camera.Value + 1,
            AimbotTick
        )
    end)
end

local function StopAimbotBind()
    if not BindActive then return end
    BindActive = false

    pcall(function()
        RunService:UnbindFromRenderStep("LzzinAimbot")
    end)
end

StartAimbotBind()

--==================================================
-- INFINITE JUMP
--==================================================

local InfiniteJumpConnection

local function StartInfiniteJump()
    if InfiniteJumpConnection then return end

    InfiniteJumpConnection = UserInputService.JumpRequest:Connect(function()
        if Destroyed or not Settings.InfiniteJump then return end

        local char = LocalPlayer.Character
        local humanoid = char and char:FindFirstChildOfClass("Humanoid")
        if not humanoid then return end

        humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end)

    table.insert(Connections, InfiniteJumpConnection)
end

local function StopInfiniteJump()
    if InfiniteJumpConnection then
        pcall(function() InfiniteJumpConnection:Disconnect() end)
        InfiniteJumpConnection = nil
    end
end

--==================================================
-- RENDER LOOP (VISUAL)
--==================================================

Connect(RunService.RenderStepped, function()
    if Destroyed then return end

    Camera = workspace.CurrentCamera
    if not Camera then return end

    if Circle then
        local viewport = Camera.ViewportSize
        Circle.Position = Vector2.new(viewport.X / 2, viewport.Y / 2)
        Circle.Radius = Settings.FOV
        Circle.Visible = Settings.ShowFOV
    end

    if Settings.ESP then
        UpdateESP()
    elseif next(ESPInstances) then
        ClearAllESP()
    end
end)

--==================================================
-- UI: AIMBOT TAB
--==================================================

CombatTab:Section({ Title = "Aimbot" })

UIControls.Aimbot = CombatTab:Toggle({
    Title = "Ativar aimbot",
    Value = Settings.Aimbot,
    Callback = function(value) Settings.Aimbot = value end,
})

UIControls.FOV = CombatTab:Slider({
    Title = "FOV do aimbot",
    Value = Settings.FOV,
    Min = 10,
    Max = 500,
    Rounding = 0,
    Callback = function(value) Settings.FOV = value end,
})

UIControls.Smoothness = CombatTab:Slider({
    Title = "Suavidade (1 = instantâneo)",
    Value = Settings.Smoothness,
    Min = 1,
    Max = 30,
    Rounding = 0,
    Callback = function(value) Settings.Smoothness = value end,
})

CombatTab:Dropdown({
    Title = "Parte de mira",
    Values = { "Head", "HumanoidRootPart", "Torso" },
    Value = Settings.AimPart,
    Callback = function(value) Settings.AimPart = value end,
})

UIControls.TeamCheck = CombatTab:Toggle({
    Title = "Ignorar time",
    Value = Settings.TeamCheck,
    Callback = function(value) Settings.TeamCheck = value end,
})

UIControls.VisibleCheck = CombatTab:Toggle({
    Title = "Checar linha de visão",
    Value = Settings.VisibleCheck,
    Callback = function(value) Settings.VisibleCheck = value end,
})

UIControls.MaxAimbotDistance = CombatTab:Slider({
    Title = "Distância máxima",
    Value = Settings.MaxAimbotDistance,
    Min = 50,
    Max = 2000,
    Rounding = 0,
    Callback = function(value) Settings.MaxAimbotDistance = value end,
})

--==================================================
-- UI: VISUAL TAB
--==================================================

VisualTab:Section({ Title = "FOV Visual" })

UIControls.ShowFOV = VisualTab:Toggle({
    Title = "Mostrar círculo FOV",
    Value = Settings.ShowFOV,
    Callback = function(value) Settings.ShowFOV = value end,
})

VisualTab:Section({ Title = "ESP" })

UIControls.ESP = VisualTab:Toggle({
    Title = "Ativar ESP",
    Value = Settings.ESP,
    Callback = function(value) Settings.ESP = value end,
})

UIControls.ESPDistance = VisualTab:Slider({
    Title = "Distância máxima do ESP",
    Value = Settings.ESPDistance,
    Min = 50,
    Max = 2000,
    Rounding = 0,
    Callback = function(value) Settings.ESPDistance = value end,
})

UIControls.ShowNames = VisualTab:Toggle({
    Title = "Mostrar nomes",
    Value = Settings.ShowNames,
    Callback = function(value) Settings.ShowNames = value end,
})

UIControls.ShowHealth = VisualTab:Toggle({
    Title = "Mostrar barra de vida",
    Value = Settings.ShowHealth,
    Callback = function(value) Settings.ShowHealth = value end,
})

UIControls.ShowDistance = VisualTab:Toggle({
    Title = "Mostrar distância",
    Value = Settings.ShowDistance,
    Callback = function(value) Settings.ShowDistance = value end,
})

UIControls.ShowBox = VisualTab:Toggle({
    Title = "Mostrar caixa (Highlight)",
    Value = Settings.ShowBox,
    Callback = function(value) Settings.ShowBox = value end,
})

--==================================================
-- UI: MISC TAB
--==================================================

MiscTab:Section({ Title = "Infinite Jump" })

UIControls.InfiniteJump = MiscTab:Toggle({
    Title = "Infinite Jump",
    Value = Settings.InfiniteJump,
    Callback = function(value)
        Settings.InfiniteJump = value
        if value then
            StartInfiniteJump()
        else
            StopInfiniteJump()
        end
    end,
})

if Settings.InfiniteJump then
    StartInfiniteJump()
end

--==================================================
-- UI: CONFIG TAB
--==================================================

ConfigTab:Section({ Title = "Gerenciamento" })

ConfigTab:Button({
    Title = "Salvar configurações",
    Callback = function()
        local ok, err = SaveConfig()
        if ok then
            Notify("Configurações salvas.")
        else
            warn("Lzzin Hub: " .. tostring(err))
            Notify("Falha ao salvar.")
        end
    end,
})

ConfigTab:Button({
    Title = "Carregar configurações",
    Callback = function()
        local ok, err = LoadConfig()
        if ok then
            Notify("Carregado. Reinicie o painel para refletir.")
        else
            warn("Lzzin Hub: " .. tostring(err))
            Notify("Falha ao carregar.")
        end
    end,
})

ConfigTab:Button({
    Title = "Restaurar padrões",
    Callback = function()
        for key, value in pairs(Defaults) do
            Settings[key] = value
        end
        Notify("Padrões restaurados.")
    end,
})

--==================================================
-- CLEANUP
--==================================================

local function Cleanup()
    if Destroyed then return end
    Destroyed = true

    StopAimbotBind()
    StopInfiniteJump()

    for _, connection in ipairs(Connections) do
        pcall(function() connection:Disconnect() end)
    end
    table.clear(Connections)

    ClearAllESP()
    table.clear(ESPInstances)

    if Circle then
        pcall(function() Circle:Remove() end)
        Circle = nil
    end

    pcall(function() Window:Destroy() end)
    pcall(function() WindUI:Destroy() end)
end

ConfigTab:Section({ Title = "Desativação" })

ConfigTab:Button({
    Title = "Desativar Lzzin Hub",
    Callback = function() Cleanup() end,
})

--==================================================
-- INIT
--==================================================

Window:SelectTab(1)
Notify("Lzzin Hub carregado.")
print("Lzzin Hub iniciado com sucesso.")
