-- ============================================================
-- ZION SCRIPTS - PASSO 1 (APENAS VISUAL ONYX + BOTÕES)
-- ============================================================
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

-- Cores idênticas ao Onyx
local Theme = {
    Background = Color3.fromRGB(18, 18, 20),
    Sidebar = Color3.fromRGB(24, 24, 27),
    Element = Color3.fromRGB(32, 32, 36),
    ElementHover = Color3.fromRGB(45, 45, 50),
    Accent = Color3.fromRGB(220, 70, 40), -- Laranja/Vermelho Onyx
    Text = Color3.fromRGB(230, 230, 235),
    TextDim = Color3.fromRGB(150, 150, 160),
    White = Color3.fromRGB(255, 255, 255)
}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ZionScriptsVisual"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

-- ==========================================
-- JANELA PRINCIPAL E BOTÕES DE CONTROLE
-- ==========================================
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 640, 0, 440)
Main.Position = UDim2.new(0.5, -320, 0.5, -220)
Main.BackgroundColor3 = Theme.Background
Main.BorderSizePixel = 0
Main.Visible = false -- Fica oculto até a animação acabar
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 6)
Instance.new("UIStroke", Main).Color = Color3.fromRGB(50, 50, 55)

-- Botão Fechar
local CloseBtn = Instance.new("TextButton", Main)
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -40, 0, 10)
CloseBtn.BackgroundColor3 = Theme.Element
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Theme.White
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 4)
CloseBtn.MouseEnter:Connect(function() TweenService:Create(CloseBtn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Accent}):Play() end)
CloseBtn.MouseLeave:Connect(function() TweenService:Create(CloseBtn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Element}):Play() end)
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

-- Botão Minimizar
local MinBtn = Instance.new("TextButton", Main)
MinBtn.Size = UDim2.new(0, 30, 0, 30)
MinBtn.Position = UDim2.new(1, -80, 0, 10)
MinBtn.BackgroundColor3 = Theme.Element
MinBtn.Text = "—"
MinBtn.TextColor3 = Theme.White
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 14
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 4)
MinBtn.MouseEnter:Connect(function() TweenService:Create(MinBtn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.ElementHover}):Play() end)
MinBtn.MouseLeave:Connect(function() TweenService:Create(MinBtn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Element}):Play() end)

local isMinimized = false
MinBtn.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    if isMinimized then
        Main.Size = UDim2.new(0, 640, 0, 50)
        Sidebar.Visible = false
        Content.Visible = false
        MinBtn.Text = "🗖"
    else
        Main.Size = UDim2.new(0, 640, 0, 440)
        Sidebar.Visible = true
        Content.Visible = true
        MinBtn.Text = "—"
    end
end)

-- ==========================================
-- MENU LATERAL (SIDEBAR)
-- ==========================================
local Sidebar = Instance.new("Frame", Main)
Sidebar.Size = UDim2.new(0, 170, 1, -20)
Sidebar.Position = UDim2.new(0, 10, 0, 10)
Sidebar.BackgroundColor3 = Theme.Sidebar
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 6)

local Title = Instance.new("TextLabel", Sidebar)
Title.Size = UDim2.new(1, -20, 0, 40)
Title.Position = UDim2.new(0, 15, 0, 5)
Title.BackgroundTransparency = 1
Title.Text = "ZION SCRIPTS"
Title.TextColor3 = Theme.White
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left

-- Sistema de Arrastar
local dragging, dragStart, startPos
Sidebar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true; dragStart = input.Position; startPos = Main.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- ==========================================
-- ÁREA DE CONTEÚDO
-- ==========================================
local Content = Instance.new("Frame", Main)
Content.Size = UDim2.new(1, -190, 1, -20)
Content.Position = UDim2.new(0, 180, 0, 10)
Content.BackgroundTransparency = 1

local Pages = {}; local TabButtons = {}; local ActiveTab = nil
local function CreateTab(name, icon, yPos)
    local btn = Instance.new("TextButton", Sidebar)
    btn.Size = UDim2.new(1, -20, 0, 35)
    btn.Position = UDim2.new(0, 10, 0, yPos)
    btn.BackgroundColor3 = Theme.Sidebar
    btn.Text = "  " .. icon .. "  " .. name
    btn.TextColor3 = Theme.TextDim
    btn.Font = Enum.Font.GothamBold; btn.TextSize = 12; btn.TextXAlignment = Enum.TextXAlignment.Left
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
    
    btn.MouseEnter:Connect(function() if ActiveTab ~= btn then TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Element}):Play() end end)
    btn.MouseLeave:Connect(function() if ActiveTab ~= btn then TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Sidebar}):Play() end end)

    local page = Instance.new("ScrollingFrame", Content)
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.ScrollBarThickness = 3; page.ScrollBarImageColor3 = Theme.Accent
    page.Visible = false
    local layout = Instance.new("UIListLayout", page)
    layout.SortOrder = Enum.SortOrder.LayoutOrder; layout.Padding = UDim.new(0, 8)

    btn.MouseButton1Click:Connect(function()
        if ActiveTab then ActiveTab.btn.BackgroundColor3 = Theme.Sidebar; ActiveTab.btn.TextColor3 = Theme.TextDim; ActiveTab.page.Visible = false end
        btn.BackgroundColor3 = Theme.Element; btn.TextColor3 = Theme.White; page.Visible = true
        ActiveTab = {btn = btn, page = page}
    end)
    table.insert(TabButtons, btn); table.insert(Pages, page)
    return btn, page
end

local TabCombat, PageCombat = CreateTab("Combate", "⚔", 90)
local TabESP, PageESP = CreateTab("Visualizar", "👁", 130)
local TabMM2, PageMM2 = CreateTab("MM2 / Troll", "💣", 170)
local TabConfig, PageConfig = CreateTab("Configs", "⚙", 210)

-- ==========================================
-- COMPONENTES DE BOTÕES (ONYX)
-- ==========================================
local function CreateToggle(parent, titleText, descText, defaultState, callback)
    local bg = Instance.new("Frame", parent)
    bg.Size = UDim2.new(1, -10, 0, 55)
    bg.BackgroundColor3 = Theme.Element
    Instance.new("UICorner", bg).CornerRadius = UDim.new(0, 6)

    local title = Instance.new("TextLabel", bg)
    title.Size = UDim2.new(1, -60, 0, 20); title.Position = UDim2.new(0, 15, 0, 8)
    title.BackgroundTransparency = 1; title.Text = titleText; title.TextColor3 = Theme.White
    title.Font = Enum.Font.GothamBold; title.TextSize = 14; title.TextXAlignment = Enum.TextXAlignment.Left

    local desc = Instance.new("TextLabel", bg)
    desc.Size = UDim2.new(1, -60, 0, 14); desc.Position = UDim2.new(0, 15, 0, 30)
    desc.BackgroundTransparency = 1; desc.Text = descText; desc.TextColor3 = Theme.TextDim
    desc.Font = Enum.Font.Gotham; desc.TextSize = 11; desc.TextXAlignment = Enum.TextXAlignment.Left

    local toggleBg = Instance.new("Frame", bg)
    toggleBg.Size = UDim2.new(0, 40, 0, 20); toggleBg.Position = UDim2.new(1, -55, 0.5, -10)
    toggleBg.BackgroundColor3 = defaultState and Theme.Accent or Theme.Sidebar
    Instance.new("UICorner", toggleBg).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame", toggleBg)
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = defaultState and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
    knob.BackgroundColor3 = Theme.White
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local btn = Instance.new("TextButton", bg)
    btn.Size = UDim2.new(1, 0, 1, 0); btn.BackgroundTransparency = 1; btn.Text = ""

    local state = defaultState
    btn.MouseButton1Click:Connect(function()
        state = not state
        if state then
            TweenService:Create(toggleBg, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Accent}):Play()
            TweenService:Create(knob, TweenInfo.new(0.2), {Position = UDim2.new(1, -18, 0.5, -8)}):Play()
        else
            TweenService:Create(toggleBg, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Sidebar}):Play()
            TweenService:Create(knob, TweenInfo.new(0.2), {Position = UDim2.new(0, 2, 0.5, -8)}):Play()
        end
        callback(state)
    end)
end

local function CreateActionButton(parent, titleText, descText, callback)
    local bg = Instance.new("Frame", parent)
    bg.Size = UDim2.new(1, -10, 0, 55)
    bg.BackgroundColor3 = Theme.Element
    Instance.new("UICorner", bg).CornerRadius = UDim.new(0, 6)

    local title = Instance.new("TextLabel", bg)
    title.Size = UDim2.new(1, -20, 0, 20); title.Position = UDim2.new(0, 15, 0, 8)
    title.BackgroundTransparency = 1; title.Text = titleText; title.TextColor3 = Theme.White
    title.Font = Enum.Font.GothamBold; title.TextSize = 14; title.TextXAlignment = Enum.TextXAlignment.Left

    local desc = Instance.new("TextLabel", bg)
    desc.Size = UDim2.new(1, -20, 0, 14); desc.Position = UDim2.new(0, 15, 0, 30)
    desc.BackgroundTransparency = 1; desc.Text = descText; desc.TextColor3 = Theme.TextDim
    desc.Font = Enum.Font.Gotham; desc.TextSize = 11; desc.TextXAlignment = Enum.TextXAlignment.Left

    local btn = Instance.new("TextButton", bg)
    btn.Size = UDim2.new(1, 0, 1, 0); btn.BackgroundTransparency = 1; btn.Text = ""

    btn.MouseEnter:Connect(function() TweenService:Create(bg, TweenInfo.new(0.2), {BackgroundColor3 = Theme.ElementHover}):Play() end)
    btn.MouseLeave:Connect(function() TweenService:Create(bg, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Element}):Play() end)
    btn.MouseButton1Click:Connect(callback)
end

-- ==========================================
-- PREENCHENDO COM EXEMPLOS VISUAIS
-- ==========================================
CreateToggle(PageCombat, "Aimbot", "Ativa a mira automática no inimigo.", false, function(v) print("Aimbot visual:", v) end)
CreateToggle(PageCombat, "Silent Aim", "Faz o tiro acertar mesmo sem mirar.", false, function(v) print("Silent Aim visual:", v) end)
CreateActionButton(PageCombat, "Forçar Tiro", "Puxa a mira e atira no alvo atual.", function() print("Botão Forçar Tiro clicado!") end)

CreateToggle(PageESP, "ESP de Jogadores", "Mostra as caixas ao redor dos jogadores.", false, function(v) print("ESP visual:", v) end)

CreateToggle(PageMM2, "Fake Bomb", "Pula se estiver com a bomba.", false, function(v) print("Fake Bomb visual:", v) end)

-- Inicia na primeira aba
TabCombat.MouseButton1Click:Fire()

-- ==========================================
-- ANIMAÇÃO DE CARREGAMENTO
-- ==========================================
local LoadingGui = Instance.new("ScreenGui")
LoadingGui.Name = "ZionLoading"
LoadingGui.ResetOnSpawn = false
LoadingGui.Parent = CoreGui

local LoadingBG = Instance.new("Frame", LoadingGui)
LoadingBG.Size = UDim2.new(1, 0, 1, 0)
LoadingBG.BackgroundColor3 = Theme.Background

local LoadText = Instance.new("TextLabel", LoadingBG)
LoadText.Size = UDim2.new(0, 300, 0, 50)
LoadText.Position = UDim2.new(0.5, -150, 0.5, -40)
LoadText.BackgroundTransparency = 1
LoadText.Text = "ZION SCRIPTS"
LoadText.TextColor3 = Theme.White
LoadText.Font = Enum.Font.GothamBlack
LoadText.TextSize = 25
LoadText.TextTransparency = 1

local BarBG = Instance.new("Frame", LoadingBG)
BarBG.Size = UDim2.new(0, 200, 0, 4)
BarBG.Position = UDim2.new(0.5, -100, 0.5, 20)
BarBG.BackgroundColor3 = Theme.Sidebar
Instance.new("UICorner", BarBG).CornerRadius = UDim.new(1, 0)

local BarFill = Instance.new("Frame", BarBG)
BarFill.Size = UDim2.new(0, 0, 1, 0)
BarFill.BackgroundColor3 = Theme.Accent
Instance.new("UICorner", BarFill).CornerRadius = UDim.new(1, 0)

task.spawn(function()
    TweenService:Create(LoadText, TweenInfo.new(0.5), {TextTransparency = 0}):Play()
    task.wait(0.5)
    for i = 1, 100 do
        BarFill.Size = UDim2.new(i / 100, 0, 1, 0)
        task.wait(0.02)
    end
    task.wait(0.3)
    TweenService:Create(LoadingBG, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
    TweenService:Create(LoadText, TweenInfo.new(0.5), {TextTransparency = 1}):Play()
    TweenService:Create(BarBG, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
    TweenService:Create(BarFill, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
    task.wait(0.5)
    LoadingGui:Destroy()
    Main.Visible = true
end)

print("Passo 1 (Apenas Visual + Botões) Carregado com sucesso!")
