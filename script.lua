-- ============================================================
-- ZION SCRIPTS - PASSO 1 (INTERFACE BASE ONYX STYLE)
-- ============================================================
local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()

local Window = Fluent:CreateWindow({
    Title = "Zion Scripts",
    SubTitle = "Gojo Theme | MM2",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Acrylic = true, -- Deixa o fundo com efeito de vidro transparente
    Theme = "Dark", -- Tema escuro padrão
    MinimizeKey = Enum.KeyCode.LeftControl
})

-- Criando as abas do jogo
local Tabs = {
    Combat = Window:AddTab({ Title = "Combate", Icon = "crosshair" }),
    ESP = Window:AddTab({ Title = "ESP", Icon = "eye" }),
    Buttons = Window:AddTab({ Title = "Botões", Icon = "gamepad-2" }),
    Player = Window:AddTab({ Title = "Jogador", Icon = "user" }),
    Settings = Window:AddTab({ Title = "Configs", Icon = "settings" })
}

-- Aviso de que o passo 1 foi concluído
Window:SelectTab(1)
Fluent:Notify({
    Title = "Zion Scripts",
    Content = "Interface Base carregada com sucesso!",
    Duration = 5
})

print("Passo 1 concluído: Interface carregada.")
