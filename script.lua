-- ============================================================
-- ZION SCRIPTS - TEMA SATORU GOJO (PARTE 1: INTERFACE)
-- ============================================================
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Cores Tema Gojo (Roxo/Azul/Branco)
local Theme = {
    Background = Color3.fromRGB(15, 12, 20), -- Fundo escuro
    Surface = Color3.fromRGB(25, 20, 35),    -- Painel
    Accent = Color3.fromRGB(120, 80, 255),   -- Roxo Gojo
    Blue = Color3.fromRGB(80, 180, 255),     -- Azul Gojo
    White = Color3.fromRGB(240, 245, 255),   -- Branco
    Text = Color3.fromRGB(200, 200, 220)
}

local Config = {
    ESP = { Enabled = false, Names = true, Boxes = true },
    Aimbot = { Enabled = false, FOV = 120, Smoothness = 0.2 },
    Botoes = { ShootSheriff = false }
}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ZionScripts"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 600, 0, 400)
MainFrame.Position = UDim2.new(0.5, -300, 0.5, -200)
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
Title.Text = "Zion Scripts | Gojo Theme"
Title.TextColor3 = Theme.Accent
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

-- Menu Lateral
local SideBar = Instance.new("Frame")
SideBar.Size = UDim2.new(0, 150, 1, -50)
SideBar.Position = UDim2.new(0, 0, 0, 40)
SideBar.BackgroundColor3 = Theme.Surface
SideBar.Parent = MainFrame

local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -160, 1, -50)
Content.Position = UDim2.new(0, 155, 0, 45)
Content.BackgroundColor3 = Theme.Background
Content.Parent = MainFrame
Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 8)

local function CreateTab(name, yPos, text)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 35)
    btn.Position = UDim2.new(0, 5, 0, yPos)
    btn.BackgroundColor3 = Theme.Background
    btn.Text = " " .. text
    btn.TextColor3 = Theme.Text
    btn.Font = Enum.Font.GothamBold
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = SideBar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    return btn
end

local TabCombat = CreateTab("Combat", 5, "⚔ Combate")
local TabESP = CreateTab("ESP", 45, "👁 ESP")
local TabBotoes = CreateTab("Botoes", 85, "🎮 Botões")

local PageCombat = Instance.new("Frame", Content)
PageCombat.Size = UDim2.new(1, -20, 1, -20)
PageCombat.Position = UDim2.new(0, 10, 0, 10)
PageCombat.BackgroundTransparency = 1
PageCombat.Visible = false

local PageESP = Instance.new("Frame", Content)
PageESP.Size = UDim2.new(1, -20, 1, -20)
PageESP.Position = UDim2.new(0, 10, 0, 10)
PageESP.BackgroundTransparency = 1
PageESP.Visible = false

local PageBotoes = Instance.new("Frame", Content)
PageBotoes.Size = UDim2.new(1, -20, 1, -20)
PageBotoes.Position = UDim2.new(0, 10, 0, 10)
PageBotoes.BackgroundTransparency = 1
PageBotoes.Visible = true

TabCombat.MouseButton1Click:Connect(function() PageCombat.Visible = true; PageESP.Visible = false; PageBotoes.Visible = false end)
TabESP.MouseButton1Click:Connect(function() PageCombat.Visible = false; PageESP.Visible = true; PageBotoes.Visible = false end)
TabBotoes.MouseButton1Click:Connect(function() PageCombat.Visible = false; PageESP.Visible = false; PageBotoes.Visible = true end)

-- Função para criar os Toggles
local function CreateToggle(parent, text, yPos, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 35)
    btn.Position = UDim2.new(0, 0, 0, yPos)
    btn.BackgroundColor3 = Theme.Surface
    btn.Text = " " .. text
    btn.TextColor3 = Theme.Text
    btn.Font = Enum.Font.Gotham
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    
    local state = false
    btn.MouseButton1Click:Connect(function()
        state = not state
        btn.BackgroundColor3 = state and Theme.Accent or Theme.Surface
        callback(state)
    end)
end

CreateToggle(PageCombat, "Ativar Aimbot", 0, function(v) Config.Aimbot.Enabled = v end)
CreateToggle(PageESP, "Ativar ESP", 0, function(v) Config.ESP.Enabled = v end)
CreateToggle(PageESP, "Mostrar Nomes", 40, function(v) Config.ESP.Names = v end)
CreateToggle(PageBotoes, "Botão: Atirar no Xerife", 0, function(v) Config.Botoes.ShootSheriff = v end)

-- ============================================================
-- FIM DA PARTE 1
-- ============================================================
-- ============================================================
-- ZION SCRIPTS - PARTE 2 (LÓGICA E BOTÕES FLUTUANTES - ATUALIZADA)
-- ============================================================

-- Memória do Detector de Funções
local Memorizados = { Murder = nil, Sheriff = nil }

-- Função de checar função (Mão e Mochila)
local function ChecarFerramentas(player)
    if not player or player == LocalPlayer or not player.Character then return end
    
    local char = player.Character
    local backpack = player:FindFirstChild("Backpack")
    local hasKnife, hasGun = false, false
    
    -- Checa o que está na mão
    for _, tool in pairs(char:GetChildren()) do
        if tool:IsA("Tool") then
            local name = tool.Name:lower()
            if string.find(name, "knife") or string.find(name, "dagger") then hasKnife = true end
            if string.find(name, "gun") or string.find(name, "revolver") then hasGun = true end
        end
    end
    
    -- Checa o que está na mochila
    if backpack then
        for _, tool in pairs(backpack:GetChildren()) do
            if tool:IsA("Tool") then
                local name = tool.Name:lower()
                if string.find(name, "knife") or string.find(name, "dagger") then hasKnife = true end
                if string.find(name, "gun") or string.find(name, "revolver") then hasGun = true end
            end
        end
    end
    
    -- Salva na memória se encontrar
    if hasKnife then Memorizados.Murder = player.Name end
    if hasGun then Memorizados.Sheriff = player.Name end
end

-- VARREDURA CONSTANTE (A cada 0.5 segundos ele checa a mochila de todos)
task.spawn(function()
    while task.wait(0.5) do
        for _, p in pairs(Players:GetPlayers()) do
            ChecarFerramentas(p)
        end
    end
end)

-- Retorna a cor baseada na função (Tema Gojo: Roxo, Azul, Branco)
local function GetRoleColor(player)
    if Memorizados.Murder == player.Name then return Theme.Accent end -- Roxo (Murder)
    if Memorizados.Sheriff == player.Name then return Theme.Blue end   -- Azul (Sheriff)
    return Theme.White -- Branco (Innocent)
end

-- SISTEMA DE ESP
local ESPObjects = {}
local function UpdateESP()
    if not Config.ESP.Enabled then
        for _, obj in pairs(ESPObjects) do if obj then obj:Destroy() end end
        ESPObjects = {}
        return
    end

    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local hrp = player.Character:FindFirstChild("HumanoidRootPart")
            local head = player.Character:FindFirstChild("Head")
            local hum = player.Character:FindFirstChildOfClass("Humanoid")

            if hrp and head and hum and hum.Health > 0 then
                local cor = GetRoleColor(player)
                
                -- Caixa (Highlight)
                if Config.ESP.Boxes then
                    if not ESPObjects[player.Name .. "_Box"] then
                        local highlight = Instance.new("Highlight")
                        highlight.Adornee = player.Character
                        highlight.Parent = player.Character
                        ESPObjects[player.Name .. "_Box"] = highlight
                    end
                    ESPObjects[player.Name .. "_Box"].FillColor = cor
                    ESPObjects[player.Name .. "_Box"].OutlineColor = cor
                    ESPObjects[player.Name .. "_Box"].FillTransparency = 0.7
                end

                -- Nome e Distância
                if Config.ESP.Names then
                    if not ESPObjects[player.Name .. "_Text"] then
                        local billboard = Instance.new("BillboardGui")
                        billboard.Size = UDim2.new(0, 200, 0, 50)
                        billboard.StudsOffset = Vector3.new(0, 2.5, 0)
                        billboard.AlwaysOnTop = true
                        billboard.Adornee = head
                        billboard.Parent = player.Character
                        
                        local text = Instance.new("TextLabel", billboard)
                        text.Size = UDim2.new(1, 0, 1, 0)
                        text.BackgroundTransparency = 1
                        text.Font = Enum.Font.GothamBold
                        text.TextSize = 14
                        text.TextStrokeTransparency = 0
                        ESPObjects[player.Name .. "_Text"] = billboard
                    end
                    local dist = math.floor((hrp.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude)
                    ESPObjects[player.Name .. "_Text"].TextLabel.TextColor3 = cor
                    ESPObjects[player.Name .. "_Text"].TextLabel.Text = player.Name .. "\n[" .. dist .. "m]"
                end
            end
        end
    end
end
RunService.RenderStepped:Connect(UpdateESP)


-- SISTEMA DE AIMBOT
local fovCircle = Drawing.new("Circle")
fovCircle.Thickness = 2
fovCircle.Color = Theme.Accent
fovCircle.Filled = false

local function GetClosestTarget()
    local mousePos = UserInputService:GetMouseLocation()
    local bestTarget, bestDist = nil, Config.Aimbot.FOV
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local head = player.Character:FindFirstChild("Head")
            local hum = player.Character:FindFirstChildOfClass("Humanoid")
            if head and hum and hum.Health > 0 then
                local screenPos, onScreen = Camera:WorldToViewportPoint(head.Position)
                if onScreen then
                    local dist = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
                    if dist < bestDist then bestDist, bestTarget = dist, head end
                end
            end
        end
    end
    return bestTarget
end

RunService.RenderStepped:Connect(function()
    if fovCircle then
        fovCircle.Visible = Config.Aimbot.Enabled
        fovCircle.Radius = Config.Aimbot.FOV
        fovCircle.Position = UserInputService:GetMouseLocation()
    end
end)

-- Lógica do Aimbot no botão direito do mouse
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.UserInputType == Enum.UserInputType.MouseButton2 and Config.Aimbot.Enabled then
        local target = GetClosestTarget()
        if target then
            Camera.CFrame = Camera.CFrame:Lerp(CFrame.new(Camera.CFrame.Position, target.Position), Config.Aimbot.Smoothness)
        end
    end
end)


-- ============================================================
-- SISTEMA DE BOTÕES FLUTUANTES (ON-SCREEN BUTTONS)
-- ============================================================
local BotoesGui = Instance.new("ScreenGui")
BotoesGui.Name = "ZionBotoes"
BotoesGui.ResetOnSpawn = false
BotoesGui.Parent = CoreGui

-- Botão de Atirar no Xerife
local ShootBtn = Instance.new("TextButton")
ShootBtn.Size = UDim2.new(0, 70, 0, 70)
ShootBtn.Position = UDim2.new(0.1, 0, 0.5, 0) -- Fica do lado esquerdo da tela
ShootBtn.BackgroundColor3 = Theme.Accent
ShootBtn.Text = "Atirar\nXerife"
ShootBtn.TextColor3 = Theme.White
ShootBtn.Font = Enum.Font.GothamBold
ShootBtn.TextSize = 12
ShootBtn.Visible = false
ShootBtn.Parent = BotoesGui
Instance.new("UICorner", ShootBtn).CornerRadius = UDim.new(1, 0)

-- Arrastar o botão pela tela
local draggingBtn, dragStartBtn, startPosBtn
ShootBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingBtn = true
        dragStartBtn = input.Position
        startPosBtn = ShootBtn.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then draggingBtn = false end
        end)
    end
end)
ShootBtn.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        if draggingBtn then
            local delta = input.Position - dragStartBtn
            ShootBtn.Position = UDim2.new(startPosBtn.X.Scale, startPosBtn.X.Offset + delta.X, startPosBtn.Y.Scale, startPosBtn.Y.Offset + delta.Y)
        end
    end
end)

-- Lógica de atirar no Xerife ao clicar
ShootBtn.MouseButton1Click:Connect(function()
    if not Memorizados.Sheriff then return end -- Se não achou o xerife, não faz nada
    
    for _, p in pairs(Players:GetPlayers()) do
        if Memorizados.Sheriff == p.Name and p.Character then
            local head = p.Character:FindFirstChild("Head")
            if head then
                -- Puxa a mira
                Camera.CFrame = CFrame.new(Camera.CFrame.Position, head.Position)
                task.wait(0.05)
                -- Simula o clique do mouse
                local VirtualUser = game:GetService("VirtualUser")
                VirtualUser:CaptureController()
                VirtualUser:ClickButton1(Vector2.new(0,0))
                VirtualUser:ClickButton1(Vector2.new(0,0))
                break
            end
        end
    end
end)

-- Atualizar a visibilidade e cor do botão
task.spawn(function()
    while task.wait(0.5) do
        if Config.Botoes.ShootSheriff then
            ShootBtn.Visible = true
            if Memorizados.Sheriff == nil then
                ShootBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60) -- Cinza (não achou o xerife ainda)
                ShootBtn.Text = "Xerife\nOculto"
            else
                ShootBtn.BackgroundColor3 = Theme.Accent -- Roxo (Xerife encontrado)
                ShootBtn.Text = "Atirar\nXerife"
            end
        else
            ShootBtn.Visible = false
        end
    end
end)

-- Limpar memória ao sair da partida
Players.PlayerRemoving:Connect(function(player)
    if Memorizados.Murder == player.Name then Memorizados.Murder = nil end
    if Memorizados.Sheriff == player.Name then Memorizados.Sheriff = nil end
end)

print("Zion Scripts (Gojo Theme) carregado com sucesso!")
-- ============================================================
-- ZION SCRIPTS - PARTE 3 (FUNÇÕES DE JOGABILIDADE E TROLLING)
-- ============================================================

-- 1. FAKE BOMB (Pulo com a bomba)
-- Essa função te dá um impulso gigante para cima se você estiver com a bomba.
local function BombJump()
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("Bomb") then -- Verifica se está com a bomba na mão
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hrp and hum then
            hrp.Velocity = Vector3.new(hrp.Velocity.X, 150, hrp.Velocity.Z) -- Força do pulo
        end
    end
end

-- 2. JOGAR FACA (Auto Throw)
-- Faz a faca voar direto no jogador mais próximo se você for o Murderer
local function AutoThrowKnife()
    local char = LocalPlayer.Character
    local murder = Memorizados.Murder
    
    if murder == LocalPlayer.Name and char then
        local knife = char:FindFirstChild("Knife") or (LocalPlayer:FindFirstChild("Backpack") and LocalPlayer.Backpack:FindFirstChild("Knife"))
        
        if knife then
            local targetPart = nil
            local shortestDist = 100 -- Alcance máximo da faca (studs)
            
            for _, p in pairs(Players:GetPlayers()) do
                if p ~= LocalPlayer and p.Character and p.Name ~= Memorizados.Sheriff then
                    local head = p.Character:FindFirstChild("Head")
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    if head and hum and hum.Health > 0 then
                        local dist = (head.Position - char.HumanoidRootPart.Position).Magnitude
                        if dist < shortestDist then
                            shortestDist = dist
                            targetPart = head
                        end
                    end
                end
            end
            
            if targetPart then
                -- Mira e atira a faca
                Camera.CFrame = CFrame.new(Camera.CFrame.Position, targetPart.Position)
                task.wait(0.05)
                local VirtualUser = game:GetService("VirtualUser")
                VirtualUser:CaptureController()
                VirtualUser:ClickButton1(Vector2.new(0,0))
            end
        end
    end
end

-- 3. NO-CLIP (Atravessar Paredes)
local NoclipEnabled = false
RunService.Stepped:Connect(function()
    if NoclipEnabled and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then
                part.CanCollide = false
            end
        end
    end
end)

-- ============================================================
-- ADICIONANDO OS BOTÕES NA INTERFACE (PARTE 1)
-- ============================================================

-- Vamos criar uma nova aba chamada "Troll / MM2" na barra lateral
local TabMM2 = CreateTab("MM2", 125, "💣 MM2 / Troll")

-- Criar a página para essa aba
local PageMM2 = Instance.new("Frame")
PageMM2.Size = UDim2.new(1, -20, 1, -20)
PageMM2.Position = UDim2.new(0, 10, 0, 10)
PageMM2.BackgroundTransparency = 1
PageMM2.Visible = false
PageMM2.Parent = Content

-- Lógica para esconder as outras páginas ao clicar na nova aba
TabMM2.MouseButton1Click:Connect(function() 
    PageCombat.Visible = false
    PageESP.Visible = false
    PageBotoes.Visible = false
    PageMM2.Visible = true
end)

-- Adicionando os Toggles na aba nova
CreateToggle(PageMM2, "Ativar No Clip (Atravessar)", 0, function(v) NoclipEnabled = v end)
CreateToggle(PageMM2, "Botão: Fake Bomb", 40, function(v) 
    -- Quando ligado, o botão flutuante aparece
    FakeBombBtn.Visible = v 
end)
CreateToggle(PageMM2, "Botão: Jogar Faca", 80, function(v) 
    -- Quando ligado, o botão flutuante aparece
    AutoThrowBtn.Visible = v 
end)

-- ============================================================
-- CRIANDO OS BOTÕES FLUTUANTES PARA ESSAS NOVAS FUNÇÕES
-- ============================================================

-- Botão da Fake Bomb
local FakeBombBtn = Instance.new("TextButton")
FakeBombBtn.Size = UDim2.new(0, 70, 0, 70)
FakeBombBtn.Position = UDim2.new(0.1, 0, 0.6, 0) -- Fica embaixo do botão de atirar
FakeBombBtn.BackgroundColor3 = Theme.Blue
FakeBombBtn.Text = "Fake\nBomb"
FakeBombBtn.TextColor3 = Theme.White
FakeBombBtn.Font = Enum.Font.GothamBold
FakeBombBtn.TextSize = 12
FakeBombBtn.Visible = false
FakeBombBtn.Parent = BotoesGui
Instance.new("UICorner", FakeBombBtn).CornerRadius = UDim.new(1, 0)

-- Arrastar o botão da Fake Bomb
local dragFB, dragStartFB, startPosFB
FakeBombBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragFB = true
        dragStartFB = input.Position
        startPosFB = FakeBombBtn.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragFB = false end end)
    end
end)
FakeBombBtn.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        if dragFB then
            local delta = input.Position - dragStartFB
            FakeBombBtn.Position = UDim2.new(startPosFB.X.Scale, startPosFB.X.Offset + delta.X, startPosFB.Y.Scale, startPosFB.Y.Offset + delta.Y)
        end
    end
end)
-- Clicar no botão executa o pulo
FakeBombBtn.MouseButton1Click:Connect(BombJump)

-- Botão de Jogar Faca
local AutoThrowBtn = Instance.new("TextButton")
AutoThrowBtn.Size = UDim2.new(0, 70, 0, 70)
AutoThrowBtn.Position = UDim2.new(0.1, 0, 0.7, 0) -- Fica embaixo da Fake Bomb
AutoThrowBtn.BackgroundColor3 = Theme.Accent
AutoThrowBtn.Text = "Jogar\nFaca"
AutoThrowBtn.TextColor3 = Theme.White
AutoThrowBtn.Font = Enum.Font.GothamBold
AutoThrowBtn.TextSize = 12
AutoThrowBtn.Visible = false
AutoThrowBtn.Parent = BotoesGui
Instance.new("UICorner", AutoThrowBtn).CornerRadius = UDim.new(1, 0)

-- Arrastar o botão da Faca
local dragAT, dragStartAT, startPosAT
AutoThrowBtn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragAT = true
        dragStartAT = input.Position
        startPosAT = AutoThrowBtn.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragAT = false end end)
    end
end)
AutoThrowBtn.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        if dragAT then
            local delta = input.Position - dragStartAT
            AutoThrowBtn.Position = UDim2.new(startPosAT.X.Scale, startPosAT.X.Offset + delta.X, startPosAT.Y.Scale, startPosAT.Y.Offset + delta.Y)
        end
    end
end)
-- Clicar no botão executa o arremesso
AutoThrowBtn.MouseButton1Click:Connect(AutoThrowKnife)

print("Zion Scripts - Parte 3 Carregada com Sucesso!")
-- ============================================================
-- ZION SCRIPTS - PARTE 4 (TELEPORTE, GUN DROP E CONFIGURAÇÕES)
-- ============================================================

-- 1. TELEPORTES
local function TeleportToPlayer(targetName)
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    for _, p in pairs(Players:GetPlayers()) do
        if p.Name == targetName and p.Character then
            local targetHrp = p.Character:FindFirstChild("HumanoidRootPart")
            if targetHrp then
                hrp.CFrame = targetHrp.CFrame * CFrame.new(0, 0, 3) -- Teleporta para frente do jogador
                break
            end
        end
    end
end

-- 2. ESP DO GUN DROP (Arma no chão)
local GunESPObjects = {}
local function UpdateGunESP()
    if not Config.ESP.Enabled then
        for _, obj in pairs(GunESPObjects) do if obj then obj:Destroy() end end
        GunESPObjects = {}
        return
    end

    for _, obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") and obj.Name == "GunDrop" then
            if not GunESPObjects[obj] then
                local highlight = Instance.new("Highlight")
                highlight.Adornee = obj
                highlight.FillColor = Theme.Blue
                highlight.OutlineColor = Theme.Blue
                highlight.Parent = obj
                GunESPObjects[obj] = highlight
                
                local billboard = Instance.new("BillboardGui")
                billboard.Size = UDim2.new(0, 100, 0, 30)
                billboard.StudsOffset = Vector3.new(0, 1.5, 0)
                billboard.AlwaysOnTop = true
                billboard.Adornee = obj
                billboard.Parent = obj
                
                local text = Instance.new("TextLabel", billboard)
                text.Size = UDim2.new(1, 0, 1, 0)
                text.BackgroundTransparency = 1
                text.Text = "🔫 Arma Dropada"
                text.TextColor3 = Theme.Blue
                text.Font = Enum.Font.GothamBold
                text.TextSize = 12
                text.TextStrokeTransparency = 0
                
                GunESPObjects[obj] = billboard
            end
        end
    end
end
RunService.RenderStepped:Connect(UpdateGunESP)

-- ============================================================
-- ADICIONANDO AS NOVAS ABAS NA INTERFACE
-- ============================================================

-- Aba de Teleporte
local TabTeleport = CreateTab("Teleport", 165, "⚡ Teleporte")
local PageTeleport = Instance.new("Frame")
PageTeleport.Size = UDim2.new(1, -20, 1, -20)
PageTeleport.Position = UDim2.new(0, 10, 0, 10)
PageTeleport.BackgroundTransparency = 1
PageTeleport.Visible = false
PageTeleport.Parent = Content

TabTeleport.MouseButton1Click:Connect(function() 
    PageCombat.Visible = false; PageESP.Visible = false; PageBotoes.Visible = false; PageMM2.Visible = false; PageTeleport.Visible = true
end)

-- Botões de Teleporte
local function CreateButton(parent, text, yPos, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 35)
    btn.Position = UDim2.new(0, 0, 0, yPos)
    btn.BackgroundColor3 = Theme.Surface
    btn.Text = " " .. text
    btn.TextColor3 = Theme.Text
    btn.Font = Enum.Font.GothamBold
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    btn.MouseButton1Click:Connect(callback)
end

CreateButton(PageTeleport, "⚡ Teleportar para o Murder", 0, function()
    if Memorizados.Murder then TeleportToPlayer(Memorizados.Murder) end
end)

CreateButton(PageTeleport, "⚡ Teleportar para o Xerife", 45, function()
    if Memorizados.Sheriff then TeleportToPlayer(Memorizados.Sheriff) end
end)

-- Aba de Configurações (Settings)
local TabConfig = CreateTab("Settings", 205, "⚙ Configurações")
local PageConfig = Instance.new("Frame")
PageConfig.Size = UDim2.new(1, -20, 1, -20)
PageConfig.Position = UDim2.new(0, 10, 0, 10)
PageConfig.BackgroundTransparency = 1
PageConfig.Visible = false
PageConfig.Parent = Content

TabConfig.MouseButton1Click:Connect(function() 
    PageCombat.Visible = false; PageESP.Visible = false; PageBotoes.Visible = false; PageMM2.Visible = false; PageTeleport.Visible = false; PageConfig.Visible = true
end)

-- Botão de Fechar o Script
CreateButton(PageConfig, "❌ Fechar Zion Scripts", 0, function()
    -- Desliga o Aimbot e ESP
    Config.Aimbot.Enabled = false
    Config.ESP.Enabled = false
    fovCircle.Visible = false
    
    -- Limpa tudo da tela
    for _, obj in pairs(ESPObjects) do if obj then obj:Destroy() end end
    for _, obj in pairs(GunESPObjects) do if obj then obj:Destroy() end end
    
    -- Destrói as Interfaces
    ScreenGui:Destroy()
    BotoesGui:Destroy()
    
    -- Restaura a câmera
    workspace.CurrentCamera.CameraSubject = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
end)

-- Botão de Resetar Câmera (Caso ela bugue)
CreateButton(PageConfig, "🔄 Resetar Câmera", 45, function()
    if LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then workspace.CurrentCamera.CameraSubject = hum end
    end
end)

print("Zion Scripts - Carregamento 100% concluído!")
