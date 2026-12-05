-- ============================================================
-- HELLO KITTY DARK HUB - MM2 (PARTE 1: INTERFACE)
-- ============================================================
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Theme = {
    Background = Color3.fromRGB(12, 8, 10),
    Surface = Color3.fromRGB(22, 14, 18),
    Accent = Color3.fromRGB(200, 30, 60),
    Pink = Color3.fromRGB(255, 150, 180),
    White = Color3.fromRGB(255, 255, 255),
    Text = Color3.fromRGB(220, 220, 230)
}

local Config = {
    ESP = { Enabled = false, Names = true, Boxes = true, Roles = true },
    Aimbot = { Enabled = false, FOV = 120, Smoothness = 0.2, Key = Enum.UserInputType.MouseButton2 }
}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HelloKittyDark"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 500, 0, 350)
MainFrame.Position = UDim2.new(0.5, -250, 0.5, -175)
MainFrame.BackgroundColor3 = Theme.Background
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 40)
TopBar.BackgroundColor3 = Theme.Surface
TopBar.Parent = MainFrame
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "♡ HELLO KITTY DARK HUB"
Title.TextColor3 = Theme.Pink
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

-- Sistema de Arrastar
local dragging, dragInput, dragStart, startPos
TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
TopBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Área das Abas
local TabContainer = Instance.new("Frame")
TabContainer.Size = UDim2.new(0, 120, 1, -50)
TabContainer.Position = UDim2.new(0, 10, 0, 45)
TabContainer.BackgroundTransparency = 1
TabContainer.Parent = MainFrame

local ContentContainer = Instance.new("Frame")
ContentContainer.Size = UDim2.new(1, -140, 1, -50)
ContentContainer.Position = UDim2.new(0, 130, 0, 45)
ContentContainer.BackgroundColor3 = Theme.Surface
ContentContainer.Parent = MainFrame
Instance.new("UICorner", ContentContainer).CornerRadius = UDim.new(0, 8)

local function CreateTab(name, yPos)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 35)
    btn.Position = UDim2.new(0, 0, 0, yPos)
    btn.BackgroundColor3 = Theme.Background
    btn.Text = name
    btn.TextColor3 = Theme.Text
    btn.Font = Enum.Font.GothamBold
    btn.Parent = TabContainer
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    return btn
end

local EspTabBtn = CreateTab("👁 ESP", 0)
local AimTabBtn = CreateTab("🎯 AIMBOT", 40)

local EspPage = Instance.new("Frame")
EspPage.Size = UDim2.new(1, -20, 1, -20)
EspPage.Position = UDim2.new(0, 10, 0, 10)
EspPage.BackgroundTransparency = 1
EspPage.Parent = ContentContainer

local AimPage = Instance.new("Frame")
AimPage.Size = UDim2.new(1, -20, 1, -20)
AimPage.Position = UDim2.new(0, 10, 0, 10)
AimPage.BackgroundTransparency = 1
AimPage.Visible = false
AimPage.Parent = ContentContainer

EspTabBtn.MouseButton1Click:Connect(function() EspPage.Visible = true; AimPage.Visible = false end)
AimTabBtn.MouseButton1Click:Connect(function() EspPage.Visible = false; AimPage.Visible = true end)

-- Criação de Botões Toggle
local function CreateToggle(parent, text, yPos, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 30)
    btn.Position = UDim2.new(0, 0, 0, yPos)
    btn.BackgroundColor3 = Theme.Background
    btn.Text = text
    btn.TextColor3 = Theme.Text
    btn.Font = Enum.Font.Gotham
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    
    local state = false
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.BackgroundColor3 = state and Theme.Accent or Theme.Background
        callback(state)
    end)
end

CreateToggle(EspPage, "Ativar ESP", 0, function(v) Config.ESP.Enabled = v end)
CreateToggle(EspPage, "Mostrar Caixas", 40, function(v) Config.ESP.Boxes = v end)
CreateToggle(AimPage, "Ativar Aimbot", 0, function(v) Config.Aimbot.Enabled = v end)

-- ============================================================
-- FIM DA PARTE 1 - COLE A PARTE 2 LOGO ABAIXO DESTA LINHA
-- ============================================================
-- ============================================================
-- PARTE 2: LÓGICA DO ESP, AIMBOT E DETECTOR
-- ============================================================

-- Lógica para pegar a cor com base na função (Role Detector)
local function GetRoleColor(player)
    -- Como o MM2 não expõe as funções de forma direta no cliente de forma segura,
    -- usamos a cor vermelha para Murder, azul para Sheriff e verde para Innocent como padrão.
    -- (Isso é uma estimativa visual, não a função real do servidor)
    local char = player.Character
    if not char then return Color3.fromRGB(60, 220, 100) end
    
    -- Verifica se tem faca (Murder)
    local hasKnife = false
    local hasGun = false
    
    for _, tool in pairs(char:GetChildren()) do
        if tool:IsA("Tool") then
            if string.find(tool.Name:lower(), "knife") then hasKnife = true end
            if string.find(tool.Name:lower(), "gun") then hasGun = true end
        end
    end
    
    if hasKnife then return Color3.fromRGB(255, 40, 40) end -- Vermelho (Murder)
    if hasGun then return Color3.fromRGB(60, 130, 255) end  -- Azul (Sheriff)
    return Color3.fromRGB(60, 220, 100) -- Verde (Innocent)
end

-- Sistema de ESP
local ESPObjects = {}

local function UpdateESP()
    if not Config.ESP.Enabled then
        for _, obj in pairs(ESPObjects) do
            if obj then obj:Destroy() end
        end
        ESPObjects = {}
        return
    end

    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local hrp = player.Character:FindFirstChild("HumanoidRootPart")
            local head = player.Character:FindFirstChild("Head")
            local hum = player.Character:FindFirstChildOfClass("Humanoid")

            if hrp and head and hum and hum.Health > 0 then
                -- Cria o Highlight (Caixa ao redor)
                if Config.ESP.Boxes then
                    if not ESPObjects[player.Name .. "_Box"] then
                        local highlight = Instance.new("Highlight")
                        highlight.Name = "HK_ESP_Box"
                        highlight.Adornee = player.Character
                        highlight.Parent = player.Character
                        ESPObjects[player.Name .. "_Box"] = highlight
                    end
                    ESPObjects[player.Name .. "_Box"].FillColor = GetRoleColor(player)
                    ESPObjects[player.Name .. "_Box"].OutlineColor = GetRoleColor(player)
                    ESPObjects[player.Name .. "_Box"].FillTransparency = 0.6
                else
                    if ESPObjects[player.Name .. "_Box"] then
                        ESPObjects[player.Name .. "_Box"]:Destroy()
                        ESPObjects[player.Name .. "_Box"] = nil
                    end
                end

                -- Cria a BillboardGui (Nome e Distância)
                if Config.ESP.Names then
                    if not ESPObjects[player.Name .. "_Text"] then
                        local billboard = Instance.new("BillboardGui")
                        billboard.Name = "HK_ESP_Text"
                        billboard.Size = UDim2.new(0, 200, 0, 50)
                        billboard.StudsOffset = Vector3.new(0, 2.5, 0)
                        billboard.AlwaysOnTop = true
                        billboard.Adornee = head
                        billboard.Parent = player.Character

                        local textLabel = Instance.new("TextLabel")
                        textLabel.Size = UDim2.new(1, 0, 1, 0)
                        textLabel.BackgroundTransparency = 1
                        textLabel.TextColor3 = GetRoleColor(player)
                        textLabel.Font = Enum.Font.GothamBold
                        textLabel.TextSize = 14
                        textLabel.TextStrokeTransparency = 0
                        textLabel.Parent = billboard

                        ESPObjects[player.Name .. "_Text"] = billboard
                    end
                    
                    local dist = math.floor((hrp.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude)
                    local roleColor = GetRoleColor(player)
                    ESPObjects[player.Name .. "_Text"].TextLabel.TextColor3 = roleColor
                    ESPObjects[player.Name .. "_Text"].TextLabel.Text = player.Name .. "\n[" .. dist .. "m]"
                else
                    if ESPObjects[player.Name .. "_Text"] then
                        ESPObjects[player.Name .. "_Text"]:Destroy()
                        ESPObjects[player.Name .. "_Text"] = nil
                    end
                end
            end
        end
    end
end

RunService.RenderStepped:Connect(UpdateESP)

-- Sistema de Aimbot
local fovCircle = nil
pcall(function()
    fovCircle = Drawing.new("Circle")
    fovCircle.Thickness = 1.5
    fovCircle.Color = Theme.Accent
    fovCircle.Filled = false
    fovCircle.Visible = false
end)

local function GetClosestTarget()
    local mousePos = UserInputService:GetMouseLocation()
    local bestTarget = nil
    local bestDist = Config.Aimbot.FOV

    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local head = player.Character:FindFirstChild("Head")
            local hum = player.Character:FindFirstChildOfClass("Humanoid")
            
            if head and hum and hum.Health > 0 then
                local screenPos, onScreen = Camera:WorldToViewportPoint(head.Position)
                if onScreen then
                    local dist = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
                    if dist < bestDist then
                        bestDist = dist
                        bestTarget = head
                    end
                end
            end
        end
    end
    return bestTarget
end

UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.UserInputType == Config.Aimbot.Key and Config.Aimbot.Enabled then
        local target = GetClosestTarget()
        if target then
            Camera.CFrame = Camera.CFrame:Lerp(CFrame.new(Camera.CFrame.Position, target.Position), Config.Aimbot.Smoothness)
        end
    end
end)

RunService.RenderStepped:Connect(function()
    if fovCircle then
        fovCircle.Visible = Config.Aimbot.Enabled
        fovCircle.Radius = Config.Aimbot.FOV
        fovCircle.Position = UserInputService:GetMouseLocation()
    end
end)

print("Hello Kitty Dark Hub carregado com sucesso!")
