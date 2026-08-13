--// Aim Assist System - Roblox Studio
--// Coloque em: StarterPlayer > StarterPlayerScripts (LocalScript)

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

--// CONFIGURAÇÕES
local Settings = {
    Enabled = false,
    FOV = 150,
    Smoothness = 0.08,
    MaxDistance = 500,
}

--// CORES
local Cores = {
    Fundo = Color3.fromRGB(18, 18, 26),
    Painel = Color3.fromRGB(28, 28, 38),
    Azul = Color3.fromRGB(0, 170, 255),
    Verde = Color3.fromRGB(0, 220, 100),
    Vermelho = Color3.fromRGB(255, 70, 70),
    Cinza = Color3.fromRGB(60, 60, 70),
    Texto = Color3.fromRGB(255, 255, 255),
    TextoFraco = Color3.fromRGB(160, 160, 170),
}

--// CRIAR GUI
local SG = Instance.new("ScreenGui")
SG.Name = "AimAssistGUI"
SG.ResetOnSpawn = false
SG.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
SG.Parent = LocalPlayer:WaitForChild("PlayerGui")

--// FUNÇÃO AUXILIAR: Corner
local function Corner(parent, r)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, r or 10)
    c.Parent = parent
    return c
end

--// FUNÇÃO AUXILIAR: Sombra
local function Sombra(parent)
    local s = Instance.new("ImageLabel")
    s.Name = "Shadow"
    s.AnchorPoint = Vector2.new(0.5, 0.5)
    s.Position = UDim2.new(0.5, 0, 0.5, 4)
    s.Size = UDim2.new(1, 30, 1, 30)
    s.BackgroundTransparency = 1
    s.Image = "rbxassetid://5554236805"
    s.ImageColor3 = Color3.new(0, 0, 0)
    s.ImageTransparency = 0.5
    s.ScaleType = Enum.ScaleType.Slice
    s.SliceCenter = Rect.new(23, 23, 277, 277)
    s.ZIndex = parent.ZIndex - 1
    s.Parent = parent
end

--// FRAME PRINCIPAL
local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.new(0, 300, 0, 380)
Main.Position = UDim2.new(0, -320, 0.5, -190)
Main.BackgroundColor3 = Cores.Fundo
Main.BorderSizePixel = 0
Main.ZIndex = 10
Corner(Main, 16)
Sombra(Main)
Main.Parent = SG

--// TÍTULO
local Barra = Instance.new("Frame")
Barra.Size = UDim2.new(1, 0, 0, 48)
Barra.BackgroundColor3 = Cores.Painel
Barra.BorderSizePixel = 0
Barra.ZIndex = 11
Corner(Barra, 16)
Barra.Parent = Main

local Fix = Instance.new("Frame")
Fix.Size = UDim2.new(1, 0, 0, 20)
Fix.Position = UDim2.new(0, 0, 1, -20)
Fix.BackgroundColor3 = Cores.Painel
Fix.BorderSizePixel = 0
Fix.ZIndex = 11
Fix.Parent = Barra

local Titulo = Instance.new("TextLabel")
Titulo.Size = UDim2.new(1, -60, 1, 0)
Titulo.Position = UDim2.new(0, 16, 0, 0)
Titulo.BackgroundTransparency = 1
Titulo.Text = "⚡ AIM ASSIST"
Titulo.TextColor3 = Cores.Azul
Titulo.TextSize = 18
Titulo.Font = Enum.Font.GothamBold
Titulo.TextXAlignment = Enum.TextXAlignment.Left
Titulo.ZIndex = 12
Titulo.Parent = Barra

--// BOTÃO MINIMIZAR
local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 32, 0, 32)
MinBtn.Position = UDim2.new(1, -40, 0.5, -16)
MinBtn.BackgroundColor3 = Cores.Painel
MinBtn.Text = "−"
MinBtn.TextColor3 = Cores.Texto
MinBtn.TextSize = 20
MinBtn.Font = Enum.Font.GothamBold
MinBtn.ZIndex = 12
Corner(MinBtn, 8)
MinBtn.Parent = Barra

--// CONTEÚDO
local Content = Instance.new("Frame")
Content.Name = "Content"
Content.Size = UDim2.new(1, -28, 1, -60)
Content.Position = UDim2.new(0, 14, 0, 52)
Content.BackgroundTransparency = 1
Content.ZIndex = 11
Content.Parent = Main

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0, 10)
Layout.SortOrder = Enum.SortOrder.LayoutOrder
Layout.Parent = Content

--// FUNÇÃO: CRIAR SEÇÃO
local function Secao(nome)
    local s = Instance.new("Frame")
    s.Size = UDim2.new(1, 0, 0, 0)
    s.AutomaticSize = Enum.AutomaticSize.Y
    s.BackgroundColor3 = Cores.Painel
    s.BorderSizePixel = 0
    s.ZIndex = 11
    Corner(s, 12)
    s.Parent = Content

    local pad = Instance.new("UIPadding")
    pad.PaddingLeft = UDim.new(0, 12)
    pad.PaddingRight = UDim.new(0, 12)
    pad.PaddingTop = UDim.new(0, 10)
    pad.PaddingBottom = UDim.new(0, 10)
    pad.Parent = s

    local lay = Instance.new("UIListLayout")
    lay.Padding = UDim.new(0, 8)
    lay.SortOrder = Enum.SortOrder.LayoutOrder
    lay.Parent = s

    local h = Instance.new("TextLabel")
    h.Size = UDim2.new(1, 0, 0, 16)
    h.BackgroundTransparency = 1
    h.Text = nome
    h.TextColor3 = Cores.Azul
    h.TextSize = 12
    h.Font = Enum.Font.GothamBold
    h.TextXAlignment = Enum.TextXAlignment.Left
    h.ZIndex = 12
    h.Parent = s

    return s
end

--// SEÇÃO: CONTROLES
local SecControles = Secao("CONTROLES")

-- Toggle Aim
local ToggleRow = Instance.new("Frame")
ToggleRow.Size = UDim2.new(1, 0, 0, 36)
ToggleRow.BackgroundTransparency = 1
ToggleRow.ZIndex = 12
ToggleRow.Parent = SecControles

local ToggleLabel = Instance.new("TextLabel")
ToggleLabel.Size = UDim2.new(1, -70, 1, 0)
ToggleLabel.BackgroundTransparency = 1
ToggleLabel.Text = "Aim Assist"
ToggleLabel.TextColor3 = Cores.Texto
ToggleLabel.TextSize = 14
ToggleLabel.Font = Enum.Font.Gotham
ToggleLabel.TextXAlignment = Enum.TextXAlignment.Left
ToggleLabel.ZIndex = 13
ToggleLabel.Parent = ToggleRow

local ToggleBg = Instance.new("Frame")
ToggleBg.Name = "ToggleBg"
ToggleBg.Size = UDim2.new(0, 50, 0, 28)
ToggleBg.Position = UDim2.new(1, -50, 0.5, -14)
ToggleBg.BackgroundColor3 = Cores.Cinza
ToggleBg.BorderSizePixel = 0
ToggleBg.ZIndex = 13
Corner(ToggleBg, 14)
ToggleBg.Parent = ToggleRow

local ToggleKnob = Instance.new("Frame")
ToggleKnob.Size = UDim2.new(0, 22, 0, 22)
ToggleKnob.Position = UDim2.new(0, 3, 0.5, -11)
ToggleKnob.BackgroundColor3 = Color3.new(1, 1, 1)
ToggleKnob.BorderSizePixel = 0
ToggleKnob.ZIndex = 14
Corner(ToggleKnob, 11)
ToggleKnob.Parent = ToggleBg

local function AtualizarToggle()
    Settings.Enabled = not Settings.Enabled
    local cor = Settings.Enabled and Cores.Verde or Cores.Cinza
    local pos = Settings.Enabled and UDim2.new(1, -25, 0.5, -11) or UDim2.new(0, 3, 0.5, -11)
    TweenService:Create(ToggleBg, TweenInfo.new(0.25), {BackgroundColor3 = cor}):Play()
    TweenService:Create(ToggleKnob, TweenInfo.new(0.25, Enum.EasingStyle.Back), {Position = pos}):Play()
end

ToggleBg.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        AtualizarToggle()
    end
end)

--// STATUS
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, 0, 0, 18)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "⏸️ Desativado"
StatusLabel.TextColor3 = Cores.TextoFraco
StatusLabel.TextSize = 12
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.ZIndex = 12
StatusLabel.Parent = SecControles

--// SEÇÃO: AJUSTES
local SecAjustes = Secao("AJUSTES")

-- FUNÇÃO SLIDER (Mouse + Touch)
local function CriarSlider(parent, texto, min, max, padrao, callback)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 48)
    row.BackgroundTransparency = 1
    row.ZIndex = 12
    row.Parent = parent

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.6, 0, 0, 18)
    lbl.BackgroundTransparency = 1
    lbl.Text = texto
    lbl.TextColor3 = Cores.Texto
    lbl.TextSize = 13
    lbl.Font = Enum.Font.Gotham
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.ZIndex = 13
    lbl.Parent = row

    local val = Instance.new("TextLabel")
    val.Size = UDim2.new(0.4, 0, 0, 18)
    val.Position = UDim2.new(0.6, 0, 0, 0)
    val.BackgroundTransparency = 1
    val.Text = tostring(padrao)
    val.TextColor3 = Cores.Azul
    val.TextSize = 13
    val.Font = Enum.Font.GothamBold
    val.TextXAlignment = Enum.TextXAlignment.Right
    val.ZIndex = 13
    val.Parent = row

    local track = Instance.new("Frame")
    track.Size = UDim2.new(1, 0, 0, 8)
    track.Position = UDim2.new(0, 0, 0, 30)
    track.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    track.BorderSizePixel = 0
    track.ZIndex = 13
    Corner(track, 4)
    track.Parent = row

    local fill = Instance.new("Frame")
    fill.Name = "Fill"
    fill.Size = UDim2.new((padrao - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Cores.Azul
    fill.BorderSizePixel = 0
    fill.ZIndex = 14
    Corner(fill, 4)
    fill.Parent = track

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 18, 0, 18)
    knob.Position = UDim2.new((padrao - min) / (max - min), -9, 0.5, -9)
    knob.BackgroundColor3 = Color3.new(1, 1, 1)
    knob.BorderSizePixel = 0
    knob.ZIndex = 15
    Corner(knob, 9)
    knob.Parent = track

    local glow = Instance.new("ImageLabel")
    glow.Size = UDim2.new(2, 0, 2, 0)
    glow.Position = UDim2.new(0.5, 0, 0.5, 0)
    glow.AnchorPoint = Vector2.new(0.5, 0.5)
    glow.BackgroundTransparency = 1
    glow.Image = "rbxassetid://5587865193"
    glow.ImageColor3 = Cores.Azul
    glow.ImageTransparency = 0.7
    glow.ZIndex = 14
    glow.Parent = knob

    local atual = padrao
    local arrastando = false

    local function Atualizar(input)
        local x = 0
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.MouseButton1 then
            x = input.Position.X
        elseif input.UserInputType == Enum.UserInputType.Touch then
            x = input.Position.X
        end

        local pos = math.clamp((x - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
        atual = math.floor(min + (max - min) * pos)
        fill.Size = UDim2.new(pos, 0, 1, 0)
        knob.Position = UDim2.new(pos, -9, 0.5, -9)
        val.Text = tostring(atual)
        if callback then callback(atual) end
    end

    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            arrastando = true
            Atualizar(input)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if arrastando and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            Atualizar(input)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            arrastando = false
        end
    end)

    return {Get = function() return atual end}
end

-- Sliders
local SliderFOV = CriarSlider(SecAjustes, "Campo de Visão", 30, 300, 150, function(v)
    Settings.FOV = v
end)

local SliderSmooth = CriarSlider(SecAjustes, "Suavização", 1, 50, 8, function(v)
    Settings.Smoothness = v / 100
end)

--// SEÇÃO: INFO
local SecInfo = Secao("INFORMAÇÕES")

local InfoTxt = Instance.new("TextLabel")
InfoTxt.Size = UDim2.new(1, 0, 0, 50)
InfoTxt.BackgroundTransparency = 1
InfoTxt.Text = "[F] Ativar/Desativar\nCírculo azul = FOV | Verde = Alvo"
InfoTxt.TextColor3 = Cores.TextoFraco
InfoTxt.TextSize = 11
InfoTxt.Font = Enum.Font.Gotham
InfoTxt.TextWrapped = true
InfoTxt.TextXAlignment = Enum.TextXAlignment.Left
InfoTxt.ZIndex = 12
InfoTxt.Parent = SecInfo

--// CÍRCULO FOV
local Circle = Instance.new("Frame")
Circle.Name = "FOVCircle"
Circle.Size = UDim2.new(0, Settings.FOV * 2, 0, Settings.FOV * 2)
Circle.Position = UDim2.new(0.5, -Settings.FOV, 0.5, -Settings.FOV)
Circle.BackgroundTransparency = 1
Circle.Visible = false
Circle.Parent = SG
Corner(Circle, 999)

local CircleStroke = Instance.new("UIStroke")
CircleStroke.Color = Cores.Azul
CircleStroke.Thickness = 2
CircleStroke.Transparency = 0.3
CircleStroke.Parent = Circle

--// MINIMIZAR
local minimizado = false
MinBtn.MouseButton1Click:Connect(function()
    minimizado = not minimizado
    if minimizado then
        TweenService:Create(Content, TweenInfo.new(0.3), {Size = UDim2.new(1, -28, 0, 0)}):Play()
        TweenService:Create(Main, TweenInfo.new(0.3), {Size = UDim2.new(0, 300, 0, 52)}):Play()
        MinBtn.Text = "+"
    else
        TweenService:Create(Content, TweenInfo.new(0.3), {Size = UDim2.new(1, -28, 1, -60)}):Play()
        TweenService:Create(Main, TweenInfo.new(0.3), {Size = UDim2.new(0, 300, 0, 380)}):Play()
        MinBtn.Text = "−"
    end
end)

--// ANIMAÇÃO DE ENTRADA
TweenService:Create(Main, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Position = UDim2.new(0, 20, 0.5, -190)
}):Play()

--// TECLA F
UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.F then
        AtualizarToggle()
    end
end)

--// SISTEMA DE MIRA
local function PegarAlvo()
    local alvo, dist = nil, math.huge
    local centro = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

    for _, player in ipairs(Players:GetPlayers()) do
        if player == LocalPlayer then continue end
        if player.Team == LocalPlayer.Team then continue end

        local char = player.Character
        if not char then continue end

        local head = char:FindFirstChild("Head")
        if not head then continue end

        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if not humanoid or humanoid.Health <= 0 then continue end

        local dist3D = (head.Position - Camera.CFrame.Position).Magnitude
        if dist3D > Settings.MaxDistance then continue end

        local pos, visivel = Camera:WorldToViewportPoint(head.Position)
        if not visivel then continue end

        local distTela = (Vector2.new(pos.X, pos.Y) - centro).Magnitude
        if distTela > Settings.FOV then continue end

        if distTela < dist then
            dist = distTela
            alvo = head
        end
    end
    return alvo
end

--// LOOP
RunService.RenderStepped:Connect(function()
    local fov = Settings.FOV * 2
    Circle.Size = UDim2.new(0, fov, 0, fov)
    Circle.Position = UDim2.new(0.5, -Settings.FOV, 0.5, -Settings.FOV)

    if Settings.Enabled then
        Circle.Visible = true
        local alvo = PegarAlvo()

        if alvo then
            CircleStroke.Color = Cores.Verde
            CircleStroke.Transparency = 0.1
            local alvoCF = CFrame.new(Camera.CFrame.Position, alvo.Position)
            Camera.CFrame = Camera.CFrame:Lerp(alvoCF, Settings.Smoothness)
            StatusLabel.Text = "🔒 Alvo: " .. alvo.Parent.Name
            StatusLabel.TextColor3 = Cores.Verde
        else
            CircleStroke.Color = Cores.Azul
            CircleStroke.Transparency = 0.3
            StatusLabel.Text = "🎯 Procurando alvo..."
            StatusLabel.TextColor3 = Cores.Azul
        end
    else
        Circle.Visible = false
        StatusLabel.Text = "⏸️ Desativado"
        StatusLabel.TextColor3 = Cores.TextoFraco
    end
end)

--// NOTIFICAÇÃO
local Notif = Instance.new("Frame")
Notif.Size = UDim2.new(0, 260, 0, 46)
Notif.Position = UDim2.new(0.5, -130, 1, 60)
Notif.BackgroundColor3 = Cores.Painel
Notif.BorderSizePixel = 0
Notif.ZIndex = 20
Notif.Parent = SG
Corner(Notif, 12)

local NotifTxt = Instance.new("TextLabel")
NotifTxt.Size = UDim2.new(1, -16, 1, 0)
NotifTxt.Position = UDim2.new(0, 8, 0, 0)
NotifTxt.BackgroundTransparency = 1
NotifTxt.Text = "✅ Aim Assist carregado!"
NotifTxt.TextColor3 = Cores.Texto
NotifTxt.TextSize = 13
NotifTxt.Font = Enum.Font.Gotham
NotifTxt.TextWrapped = true
NotifTxt.ZIndex = 21
NotifTxt.Parent = Notif

TweenService:Create(Notif, TweenInfo.new(0.5, Enum.EasingStyle.Back), {
    Position = UDim2.new(0.5, -130, 1, -60)
}):Play()

task.delay(3.5, function()
    TweenService:Create(Notif, TweenInfo.new(0.4), {
        Position = UDim2.new(0.5, -130, 1, 60)
    }):Play()
end)

print("[Aim Assist] Sistema carregado! Pressione F")
