-- ============================================================
-- ZION SCRIPTS - INTERFACE PREMIUM (GOJO THEME) - CUSTOM
-- ============================================================
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

-- CORES DO GOJO
local Colors = {
    Background = Color3.fromRGB(10, 10, 15),
    Surface = Color3.fromRGB(18, 18, 25),
    Accent = Color3.fromRGB(130, 70, 255),     -- Roxo Gojo
    Blue = Color3.fromRGB(60, 170, 255),       -- Azul Gojo
    White = Color3.fromRGB(245, 245, 255),
    Text = Color3.fromRGB(200, 200, 220),
    Stroke = Color3.fromRGB(130, 70, 255)      -- Borda Roxa
}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ZionScripts"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

-- JANELA PRINCIPAL
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 550, 0, 380)
Main.Position = UDim2.new(0.5, -275, 0.5, -190)
Main.BackgroundColor3 = Colors.Background
Main.BorderSizePixel = 0
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)

local Stroke = Instance.new("UIStroke", Main)
Stroke.Color = Colors.Stroke
Stroke.Thickness = 1.5
Stroke.Transparency = 0.2

-- BARRA SUPERIOR (Para arrastar)
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 40)
TopBar.BackgroundColor3 = Colors.Surface
TopBar.Parent = Main
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -20, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "ZION SCRIPTS | GOJO"
Title.TextColor3 = Colors.White
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TopBar

local function Drag(frame, bar)
    local dragging, dragInput, dragStart, startPos
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; dragStart = input.Position; startPos = frame.Position
            input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
        end
    end)
    bar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            if dragging then
                local delta = input.Position - dragStart
                frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
            end
        end
    end)
end
Drag(Main, TopBar)

-- MENU LATERAL (Abas)
local SideBar = Instance.new("Frame")
SideBar.Size = UDim2.new(0, 140, 1, -50)
SideBar.Position = UDim2.new(0, 10, 0, 50)
SideBar.BackgroundColor3 = Colors.Surface
SideBar.Parent = Main
Instance.new("UICorner", SideBar).CornerRadius = UDim.new(0, 8)

-- ÁREA DE CONTEÚDO
local Content = Instance.new("Frame")
Content.Size = UDim2.new(1, -170, 1, -50)
Content.Position = UDim2.new(0, 160, 0, 50)
Content.BackgroundTransparency = 1
Content.Parent = Main

-- FUNÇÃO PARA CRIAR ABA
local currentTabBtn = nil
local function CreateTab(name, yPos)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 35)
    btn.Position = UDim2.new(0, 5, 0, yPos)
    btn.BackgroundColor3 = Colors.Background
    btn.Text = " " .. name
    btn.TextColor3 = Colors.Text
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = SideBar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    
    btn.MouseEnter:Connect(function() TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Colors.Accent, TextColor3 = Colors.White}):Play() end)
    btn.MouseLeave:Connect(function() 
        if currentTabBtn ~= btn then TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Colors.Background, TextColor3 = Colors.Text}):Play() end 
    end)
    
    return btn
end

local TabCombat = CreateTab("⚔ Combate", 10)
local TabESP = CreateTab("👁 Visualizar", 50)
local TabBotoes = CreateTab("🎮 Botões", 90)
local TabConfig = CreateTab("⚙ Configurações", 130)

-- PÁGINAS
local function CreatePage()
    local page = Instance.new("Frame")
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.Visible = false
    page.Parent = Content
    return page
end

local PageCombat = CreatePage()
local PageESP = CreatePage()
local PageBotoes = CreatePage()
local PageConfig = CreatePage()

local function SelectTab(btn, page)
    currentTabBtn = btn
    PageCombat.Visible = false; PageESP.Visible = false; PageBotoes.Visible = false; PageConfig.Visible = false
    page.Visible = true
    TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Colors.Accent, TextColor3 = Colors.White}):Play()
end

TabCombat.MouseButton1Click:Connect(function() SelectTab(TabCombat, PageCombat) end)
TabESP.MouseButton1Click:Connect(function() SelectTab(TabESP, PageESP) end)
TabBotoes.MouseButton1Click:Connect(function() SelectTab(TabBotoes, PageBotoes) end)
TabConfig.MouseButton1Click:Connect(function() SelectTab(TabConfig, PageConfig) end)

SelectTab(TabCombat, PageCombat) -- Inicia no Combate

-- COMPONENTES (Botões e Toggles)
local function CreateToggle(parent, text, yPos, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 35)
    btn.Position = UDim2.new(0, 0, 0, yPos)
    btn.BackgroundColor3 = Colors.Surface
    btn.Text = "  " .. text
    btn.TextColor3 = Colors.Text
    btn.Font = Enum.Font.GothamBold
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    
    local state = false
    btn.MouseButton1Click:Connect(function()
        state = not state
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = state and Colors.Accent or Colors.Surface, TextColor3 = state and Colors.White or Colors.Text}):Play()
        callback(state)
    end)
end

local function CreateButton(parent, text, yPos, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 35)
    btn.Position = UDim2.new(0, 0, 0, yPos)
    btn.BackgroundColor3 = Colors.Surface
    btn.Text = "  " .. text
    btn.TextColor3 = Colors.Blue
    btn.Font = Enum.Font.GothamBold
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    
    btn.MouseEnter:Connect(function() TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Colors.Accent, TextColor3 = Colors.White}):Play() end)
    btn.MouseLeave:Connect(function() TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Colors.Surface, TextColor3 = Colors.Blue}):Play() end)
    btn.MouseButton1Click:Connect(callback)
end

-- Adicionando botões de teste para você ver as cores
CreateToggle(PageCombat, "Ativar Aimbot", 0, function(v) end)
CreateToggle(PageESP, "Ativar ESP", 0, function(v) end)
CreateButton(PageConfig, "❌ Fechar Zion Scripts", 0, function()
    ScreenGui:Destroy()
end)

print("Interface Gojo Customizada Carregada!")
