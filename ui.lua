-- ============================================================
-- ZION SCRIPTS - MÓDULO DE INTERFACE (ui.lua) ATUALIZADO
-- ============================================================
local UIModule = {}
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = game:GetService("Players").LocalPlayer

local Theme = {
    Background = Color3.fromRGB(18, 18, 20), 
    Sidebar = Color3.fromRGB(24, 24, 27),
    Element = Color3.fromRGB(32, 32, 36), 
    Accent = Color3.fromRGB(220, 70, 40), -- Laranja Onyx
    Text = Color3.fromRGB(230, 230, 235), 
    TextDim = Color3.fromRGB(150, 150, 160), 
    White = Color3.fromRGB(255, 255, 255)
}

function UIModule.CreateUI(Logic)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "ZionModular"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

    local Main = Instance.new("Frame")
    Main.Size = UDim2.new(0, 640, 0, 440)
    Main.Position = UDim2.new(0.5, -320, 0.5, -220)
    Main.BackgroundColor3 = Theme.Background
    Main.Parent = ScreenGui
    Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 6)
    Instance.new("UIStroke", Main).Color = Color3.fromRGB(50, 50, 55)

    -- Menu Lateral
    local Sidebar = Instance.new("Frame", Main)
    Sidebar.Size = UDim2.new(0, 170, 1, -20); Sidebar.Position = UDim2.new(0, 10, 0, 10)
    Sidebar.BackgroundColor3 = Theme.Sidebar
    Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 6)

    local Content = Instance.new("Frame", Main)
    Content.Size = UDim2.new(1, -190, 1, -20); Content.Position = UDim2.new(0, 180, 0, 10)
    Content.BackgroundTransparency = 1

    local Pages = {}; local TabButtons = {}; local ActiveTab = nil
    
    local function CreateTab(name, yPos)
        local btn = Instance.new("TextButton", Sidebar)
        btn.Size = UDim2.new(1, -20, 0, 35); btn.Position = UDim2.new(0, 10, 0, yPos)
        btn.BackgroundColor3 = Theme.Sidebar; btn.Text = "  " .. name; btn.TextColor3 = Theme.TextDim
        btn.Font = Enum.Font.GothamBold; btn.TextSize = 12; btn.TextXAlignment = Enum.TextXAlignment.Left
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 4)

        local page = Instance.new("ScrollingFrame", Content)
        page.Size = UDim2.new(1, 0, 1, 0); page.BackgroundTransparency = 1; page.Visible = false
        page.ScrollBarThickness = 2; page.ScrollBarImageColor3 = Theme.Accent
        local layout = Instance.new("UIListLayout", page); layout.Padding = UDim.new(0, 8)

        btn.MouseButton1Click:Connect(function()
            if ActiveTab then 
                ActiveTab.btn.BackgroundColor3 = Theme.Sidebar
                ActiveTab.btn.TextColor3 = Theme.TextDim
                ActiveTab.page.Visible = false 
            end
            btn.BackgroundColor3 = Theme.Element
            btn.TextColor3 = Theme.White
            page.Visible = true
            ActiveTab = {btn = btn, page = page}
        end)
        table.insert(TabButtons, btn); table.insert(Pages, page)
        return page
    end

    local PageCombat = CreateTab("⚔ Combate", 50)
    local PageESP = CreateTab("👁 Visualizar", 90)
    local PageMM2 = CreateTab("💣 MM2 / Troll", 130)

    -- Criação do Botão Toggle (IDÊNTICO ONYX)
    local function CreateToggle(parent, title, desc, default, callback)
        local bg = Instance.new("Frame", parent)
        bg.Size = UDim2.new(1, -10, 0, 50) -- Altura 50 igual Onyx
        bg.BackgroundColor3 = Theme.Element
        Instance.new("UICorner", bg).CornerRadius = UDim.new(0, 6)
        
        -- Barrinha laranja na esquerda
        local line = Instance.new("Frame", bg)
        line.Size = UDim2.new(0, 3, 0, 30); line.Position = UDim2.new(0, 0, 0.5, -15)
        line.BackgroundColor3 = Theme.Accent

        local titleLbl = Instance.new("TextLabel", bg)
        titleLbl.Size = UDim2.new(1, -60, 0, 20); titleLbl.Position = UDim2.new(0, 15, 0, 6)
        titleLbl.BackgroundTransparency = 1; titleLbl.Text = title; titleLbl.TextColor3 = Theme.White
        titleLbl.Font = Enum.Font.GothamBold; titleLbl.TextSize = 13; titleLbl.TextXAlignment = Enum.TextXAlignment.Left

        local descLbl = Instance.new("TextLabel", bg)
        descLbl.Size = UDim2.new(1, -60, 0, 14); descLbl.Position = UDim2.new(0, 15, 0, 26)
        descLbl.BackgroundTransparency = 1; descLbl.Text = desc; descLbl.TextColor3 = Theme.TextDim
        descLbl.Font = Enum.Font.Gotham; descLbl.TextSize = 10; descLbl.TextXAlignment = Enum.TextXAlignment.Left

        local toggleBg = Instance.new("Frame", bg)
        toggleBg.Size = UDim2.new(0, 36, 0, 18); toggleBg.Position = UDim2.new(1, -46, 0.5, -9)
        toggleBg.BackgroundColor3 = default and Theme.Accent or Theme.Background
        Instance.new("UICorner", toggleBg).CornerRadius = UDim.new(1, 0)
        
        local knob = Instance.new("Frame", toggleBg)
        knob.Size = UDim2.new(0, 14, 0, 14)
        knob.Position = default and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
        knob.BackgroundColor3 = Theme.White
        Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
        
        local btn = Instance.new("TextButton", bg)
        btn.Size = UDim2.new(1, 0, 1, 0); btn.BackgroundTransparency = 1; btn.Text = ""
        
        local state = default
        btn.MouseButton1Click:Connect(function()
            state = not state
            TweenService:Create(toggleBg, TweenInfo.new(0.2), {BackgroundColor3 = state and Theme.Accent or Theme.Background}):Play()
            TweenService:Create(knob, TweenInfo.new(0.2), {Position = state and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)}):Play()
            callback(state)
        end)
    end

    -- Criação do Botão de Ação (Para clicar e fazer algo)
    local function CreateButton(parent, title, desc, callback)
        local bg = Instance.new("Frame", parent)
        bg.Size = UDim2.new(1, -10, 0, 50)
        bg.BackgroundColor3 = Theme.Element
        Instance.new("UICorner", bg).CornerRadius = UDim.new(0, 6)

        local titleLbl = Instance.new("TextLabel", bg)
        titleLbl.Size = UDim2.new(1, -20, 0, 20); titleLbl.Position = UDim2.new(0, 15, 0, 6)
        titleLbl.BackgroundTransparency = 1; titleLbl.Text = title; titleLbl.TextColor3 = Theme.White
        titleLbl.Font = Enum.Font.GothamBold; titleLbl.TextSize = 13; titleLbl.TextXAlignment = Enum.TextXAlignment.Left

        local descLbl = Instance.new("TextLabel", bg)
        descLbl.Size = UDim2.new(1, -20, 0, 14); descLbl.Position = UDim2.new(0, 15, 0, 26)
        descLbl.BackgroundTransparency = 1; descLbl.Text = desc; descLbl.TextColor3 = Theme.TextDim
        descLbl.Font = Enum.Font.Gotham; descLbl.TextSize = 10; descLbl.TextXAlignment = Enum.TextXAlignment.Left

        local btn = Instance.new("TextButton", bg)
        btn.Size = UDim2.new(1, 0, 1, 0); btn.BackgroundTransparency = 1; btn.Text = ""
        btn.MouseButton1Click:Connect(callback)
    end

    -- Conectando a Interface com as Funções
    CreateToggle(PageCombat, "Aimbot", "Mira automática no inimigo mais próximo.", false, function(v) Logic.ToggleAimbot(v) end)
    CreateButton(PageCombat, "Atirar no Xerife", "Puxa a mira e atira no xerife.", function() Logic.AtirarXerife() end)
    
    CreateToggle(PageESP, "ESP de Jogadores", "Mostra caixa e nome de todos.", false, function(v) Logic.ToggleESP(v) end)
    
    CreateToggle(PageMM2, "Fake Bomb", "Pulo alto se estiver com a bomba.", false, function(v) Logic.ToggleFakeBomb(v) end)
    CreateToggle(PageMM2, "Auto Grab Gun", "Pega a arma caída no chão.", false, function(v) Logic.ToggleAutoGrab(v) end)
    
    -- Ativa a primeira aba ao abrir
    TabButtons[1].BackgroundColor3 = Theme.Element
    TabButtons[1].TextColor3 = Theme.White
    Pages[1].Visible = true
end

return UIModule
