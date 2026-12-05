-- ============================================================
-- ZION SCRIPTS - VISUAL + ANIMAÇÃO DE CARREGAMENTO
-- ============================================================
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

local Theme = {
    Background = Color3.fromRGB(15, 15, 18),
    Surface = Color3.fromRGB(25, 25, 30),
    Accent = Color3.fromRGB(200, 200, 210),
    Text = Color3.fromRGB(220, 220, 230),
    TextDim = Color3.fromRGB(130, 130, 140),
    White = Color3.fromRGB(255, 255, 255)
}

local Config = {
    ESP = { Enabled = false, Boxes = false, Names = false },
    Aimbot = { Enabled = false, FOV = 120, Smoothness = 0.2 },
    Botoes = { ShootSheriff = false }
}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ZionScripts"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

-- ==========================================
-- 1. TELA DE CARREGAMENTO (PRIMEIRO)
-- ==========================================
local LoadingGui = Instance.new("ScreenGui")
LoadingGui.Name = "ZionLoading"
LoadingGui.ResetOnSpawn = false
LoadingGui.Parent = CoreGui

local LoadingBG = Instance.new("Frame")
LoadingBG.Size = UDim2.new(1, 0, 1, 0)
LoadingBG.BackgroundColor3 = Theme.Background
LoadingBG.BorderSizePixel = 0
LoadingBG.Parent = LoadingGui

local LoadText = Instance.new("TextLabel")
LoadText.Size = UDim2.new(0, 300, 0, 50)
LoadText.Position = UDim2.new(0.5, -150, 0.5, -50)
LoadText.BackgroundTransparency = 1
LoadText.Text = ""
LoadText.TextColor3 = Theme.White
LoadText.Font = Enum.Font.GothamBlack
LoadText.TextSize = 30
LoadText.Parent = LoadingBG

local BarBG = Instance.new("Frame")
BarBG.Size = UDim2.new(0, 300, 0, 6)
BarBG.Position = UDim2.new(0.5, -150, 0.5, 20)
BarBG.BackgroundColor3 = Theme.Surface
BarBG.Parent = LoadingBG
Instance.new("UICorner", BarBG).CornerRadius = UDim.new(1, 0)

local BarFill = Instance.new("Frame")
BarFill.Size = UDim2.new(0, 0, 1, 0)
BarFill.BackgroundColor3 = Theme.White
BarFill.Parent = BarBG
Instance.new("UICorner", BarFill).CornerRadius = UDim.new(1, 0)

local PercentText = Instance.new("TextLabel")
PercentText.Size = UDim2.new(0, 300, 0, 20)
PercentText.Position = UDim2.new(0.5, -150, 0.5, 30)
PercentText.BackgroundTransparency = 1
PercentText.Text = "0%"
PercentText.TextColor3 = Theme.TextDim
PercentText.Font = Enum.Font.Gotham
PercentText.TextSize = 12
PercentText.Parent = LoadingBG

-- Rodando a animação (o script espera ela terminar)
task.spawn(function()
    local str = "ZION SCRIPTS"
    for i = 1, #str do
        LoadText.Text = string.sub(str, 1, i)
        task.wait(0.05)
    end
    task.wait(0.2)

    for i = 1, 100 do
        BarFill.Size = UDim2.new(i / 100, 0, 1, 0)
        PercentText.Text = i .. "%"
        task.wait(0.02) 
    end

    task.wait(0.4)
    local fadeInfo = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    TweenService:Create(LoadingBG, fadeInfo, {BackgroundTransparency = 1}):Play()
    TweenService:Create(LoadText, fadeInfo, {TextTransparency = 1}):Play()
    TweenService:Create(BarBG, fadeInfo, {BackgroundTransparency = 1}):Play()
    TweenService:Create(BarFill, fadeInfo, {BackgroundTransparency = 1}):Play()
    TweenService:Create(PercentText, fadeInfo, {TextTransparency = 1}):Play()
    task.wait(0.6)
    LoadingGui:Destroy()
end)

-- ==========================================
-- 2. INTERFACE PRINCIPAL (FICA OCULTA ATÉ A ANIMAÇÃO ACABAR)
-- ==========================================
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 600, 0, 420)
Main.Position = UDim2.new(0.5, -300, 0.5, -210)
Main.BackgroundColor3 = Theme.Background
Main.BorderSizePixel = 0
Main.Visible = false -- Só aparece no final
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 8)

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, -20, 0, 40)
TopBar.Position = UDim2.new(0, 10, 0, 10)
TopBar.BackgroundColor3 = Theme.Surface
TopBar.Parent = Main
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 6)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0, 150, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "ZION SCRIPTS"
Title.TextColor3 = Theme.White
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 14
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

local Pages = {}
local TabButtons = {}
local function CreateTab(name, xOffset)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 80, 0, 30)
    btn.Position = UDim2.new(0, xOffset, 0.5, -15)
    btn.BackgroundColor3 = Theme.Background
    btn.Text = name
    btn.TextColor3 = Theme.TextDim
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.Parent = TopBar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)
    
    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, -20, 1, -60)
    page.Position = UDim2.new(0, 10, 0, 50)
    page.BackgroundTransparency = 1
    page.ScrollBarThickness = 2
    page.ScrollBarImageColor3 = Theme.Accent
    page.Visible = false
    page.Parent = Main
    
    local layout = Instance.new("UIListLayout", page)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Padding = UDim.new(0, 6)

    return btn, page
end

local TabCombat, PageCombat = CreateTab("COMBATE", 170)
local TabESP, PageESP = CreateTab("ESP", 255)
local TabMM2, PageMM2 = CreateTab("MM2 / TROLL", 340)
local TabConfig, PageConfig = CreateTab("CONFIGS", 455)

local function SwitchTab(activeBtn, activePage)
    for _, btn in pairs(TabButtons) do
        btn.BackgroundColor3 = Theme.Background
        btn.TextColor3 = Theme.TextDim
    end
    for _, p in pairs(Pages) do
        p.Visible = false
    end
    activeBtn.BackgroundColor3 = Theme.Surface
    activeBtn.TextColor3 = Theme.White
    activePage.Visible = true
end

table.insert(TabButtons, TabCombat); table.insert(Pages, PageCombat)
table.insert(TabButtons, TabESP); table.insert(Pages, PageESP)
table.insert(TabButtons, TabMM2); table.insert(Pages, PageMM2)
table.insert(TabButtons, TabConfig); table.insert(Pages, PageConfig)

TabCombat.MouseButton1Click:Connect(function() SwitchTab(TabCombat, PageCombat) end)
TabESP.MouseButton1Click:Connect(function() SwitchTab(TabESP, PageESP) end)
TabMM2.MouseButton1Click:Connect(function() SwitchTab(TabMM2, PageMM2) end)
TabConfig.MouseButton1Click:Connect(function() SwitchTab(TabConfig, PageConfig) end)

-- Sistema de Arrastar
local dragging, dragStart, startPos
TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
        input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Componente de Toggle
function CreateToggle(parent, titleText, descText, defaultState, callback)
    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(1, 0, 0, 45)
    bg.BackgroundColor3 = Theme.Surface
    bg.Parent = parent
    Instance.new("UICorner", bg).CornerRadius = UDim.new(0, 6)

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -60, 0, 20)
    title.Position = UDim2.new(0, 10, 0, 4)
    title.BackgroundTransparency = 1
    title.Text = titleText
    title.TextColor3 = Theme.White
    title.Font = Enum.Font.GothamBold
    title.TextSize = 12
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = bg

    local desc = Instance.new("TextLabel")
    desc.Size = UDim2.new(1, -60, 0, 14)
    desc.Position = UDim2.new(0, 10, 0, 24)
    desc.BackgroundTransparency = 1
    desc.Text = descText
    desc.TextColor3 = Theme.TextDim
    desc.Font = Enum.Font.Gotham
    desc.TextSize = 10
    desc.TextXAlignment = Enum.TextXAlignment.Left
    desc.Parent = bg

    local toggleBg = Instance.new("Frame")
    toggleBg.Size = UDim2.new(0, 36, 0, 18)
    toggleBg.Position = UDim2.new(1, -46, 0.5, -9)
    toggleBg.BackgroundColor3 = defaultState and Theme.Accent or Theme.Background
    toggleBg.Parent = bg
    Instance.new("UICorner", toggleBg).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 14, 0, 14)
    knob.Position = defaultState and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
    knob.BackgroundColor3 = Theme.White
    knob.Parent = toggleBg
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.Parent = bg

    local state = defaultState
    btn.MouseButton1Click:Connect(function()
        state = not state
        if state then
            TweenService:Create(toggleBg, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Accent}):Play()
            TweenService:Create(knob, TweenInfo.new(0.2), {Position = UDim2.new(1, -16, 0.5, -7)}):Play()
        else
            TweenService:Create(toggleBg, TweenInfo.new(0.2), {BackgroundColor3 = Theme.Background}):Play()
            TweenService:Create(knob, TweenInfo.new(0.2), {Position = UDim2.new(0, 2, 0.5, -7)}):Play()
        end
        callback(state)
    end)
end

-- Faz o menu principal aparecer só no final da animação de loading
task.spawn(function()
    task.wait(3.5) -- Tempo exato da animação
    Main.Visible = true
    SwitchTab(TabCombat, PageCombat)
end)
