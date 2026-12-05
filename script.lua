-- ============================================================
-- ZION SCRIPTS - PASSO 1 (INTERFACE GOJO PTBR)
-- ============================================================
local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()

-- ============================================================
-- FORÇANDO O TEMA DO SATORU GOJO E TRADUZINDO A INTERFACE
-- ============================================================
local GojoColors = {
    Accent = Color3.fromRGB(140, 80, 255),
    Title = Color3.fromRGB(255, 255, 255),
    Dialog = Color3.fromRGB(20, 15, 30),
    Background = Color3.fromRGB(15, 10, 20),
    Outline = Color3.fromRGB(80, 180, 255),
    Button = Color3.fromRGB(30, 20, 45),
    ButtonHover = Color3.fromRGB(140, 80, 255),
    ButtonPressed = Color3.fromRGB(80, 180, 255),
    Toggle = Color3.fromRGB(80, 180, 255),
    Text = Color3.fromRGB(230, 230, 250),
}

for colorName, colorValue in pairs(GojoColors) do
    Fluent.Theme[colorName] = colorValue
end

-- TRADUZINDO TEXTOS PADRÃO DO FLUENT
Fluent.Transparency = 0.15 -- Deixa o fundo mais transparente
Fluent.Texts = {
    Search = "Pesquisar...",
    Toggle = "Ativar/Desativar",
    Save = "Salvar Configurações",
    Load = "Carregar Configurações",
    Delete = "Apagar",
    Cancel = "Cancelar",
    Confirm = "Confirmar",
    Keybind = "Tecla de Atalho",
    Exit = "Sair",
    Minimize = "Minimizar",
    Maximize = "Maximizar"
}

local Window = Fluent:CreateWindow({
    Title = "Zion Scripts",
    SubTitle = "Tema Gojo | MM2",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Acrylic = true, 
    Theme = "Dark", 
    MinimizeKey = Enum.KeyCode.LeftControl
})

-- Criando as abas 100% em PTBR
local Tabs = {
    Combat = Window:AddTab({ Title = "Combate", Icon = "crosshair" }),
    ESP = Window:AddTab({ Title = "Visualizar (ESP)", Icon = "eye" }),
    Buttons = Window:AddTab({ Title = "Botões na Tela", Icon = "gamepad-2" }),
    Player = Window:AddTab({ Title = "Jogador", Icon = "user" }),
    Settings = Window:AddTab({ Title = "Configurações", Icon = "settings" })
}

Window:SelectTab(1)
Fluent:Notify({
    Title = "Zion Scripts",
    Content = "Script iniciado com sucesso!",
    Duration = 5
})

print("Passo 1 concluído: Interface traduzida e carregada.")
