-- ============================================================
-- ZION SCRIPTS - TESTE DE INTERFACE (GARANTIDO)
-- ============================================================
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- AVISO NO CHAT (Para sabermos se o script iniciou)
print("Script iniciou! Criando interface...")

-- Cria a interface na pasta do jogador (mais seguro que o CoreGui)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ZionTeste"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- JANELA PRINCIPAL (Bem no meio da tela)
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 400, 0, 300)
Main.Position = UDim2.new(0.5, -200, 0.5, -150)
Main.BackgroundColor3 = Color3.fromRGB(18, 18, 20)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 8)

-- Texto no meio só para testar
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = "ZION SCRIPTS FUNCIONOU!"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 20
Title.Parent = Main

-- Botão para fechar
local Btn = Instance.new("TextButton")
Btn.Size = UDim2.new(0, 100, 0, 40)
Btn.Position = UDim2.new(0.5, -50, 1, -60)
Btn.BackgroundColor3 = Color3.fromRGB(220, 70, 40)
Btn.Text = "FECHAR"
Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
Btn.Font = Enum.Font.GothamBold
Btn.Parent = Main
Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6)

Btn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)
