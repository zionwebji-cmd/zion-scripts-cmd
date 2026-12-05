-- ============================================================
-- ZION SCRIPTS - MÓDULO DE LÓGICA (logic.lua)
-- ============================================================
local Logic = {}
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local State = { Aimbot = false, ESP = false }

function Logic.ToggleAimbot(bool)
    State.Aimbot = bool
end

function Logic.ToggleESP(bool)
    State.ESP = bool
end

-- Aimbot Logic
UserInputService.InputBegan:Connect(function(input, gp)
    if gp or not State.Aimbot then return end
    if input.UserInputType == Enum.UserInputType.MouseButton2 then
        -- Lógica básica de mirar no mais próximo
        local closest, dist = nil, 120
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
                local head = p.Character.Head
                local screenPos, onScreen = Camera:WorldToViewportPoint(head.Position)
                local mousePos = UserInputService:GetMouseLocation()
                if onScreen then
                    local d = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
                    if d < dist then dist, closest = d, head end
                end
            end
        end
        if closest then
            Camera.CFrame = CFrame.new(Camera.CFrame.Position, closest.Position)
        end
    end
end)

-- ESP Logic
RunService.RenderStepped:Connect(function()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("Head") then
            local esp = p.Character:FindFirstChild("ESP_Box")
            if State.ESP then
                if not esp then
                    local h = Instance.new("Highlight", p.Character)
                    h.Name = "ESP_Box"
                end
            else
                if esp then esp:Destroy() end
            end
        end
    end
end)

return Logic
