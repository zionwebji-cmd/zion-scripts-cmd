-- ============================================================
-- ZION SCRIPTS - CÉREBRO PRINCIPAL (MAIN)
-- ============================================================
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

-- Link base do seu GitHub (substitua pelo seu link raw base)
local BASE_URL = "https://raw.githubusercontent.com/zionwebji-cmd/zion-scripts-cmd/main/"

print("Carregando Módulos...")

-- Carrega o Módulo da Interface (UI)
local successUI, UIModule = pcall(function()
    return loadstring(game:HttpGet(BASE_URL .. "ui.lua"))()
end)

-- Carrega o Módulo de Funções (Lógica)
local successLogic, LogicModule = pcall(function()
    return loadstring(game:HttpGet(BASE_URL .. "logic.lua"))()
end)

if successUI and successLogic then
    -- Cria a Interface passando as funções de lógica como parâmetro
    UIModule.CreateUI(LogicModule)
    print("Zion Scripts carregado com sucesso (Modo Modular)!")
else
    warn("Erro ao carregar os módulos. Verifique se os arquivos ui.lua e logic.lua existem no GitHub.")
end
--atualização 2
