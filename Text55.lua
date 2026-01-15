local Players = game:GetService("Players")
local player = Players.LocalPlayer

repeat task.wait() until player.Character
repeat task.wait() until player.Character:FindFirstChild("HumanoidRootPart")

-- Función para teletransportar
local function teleportTo(position)
    local character = player.Character
    local hrp = character:WaitForChild("HumanoidRootPart")
    hrp.CFrame = CFrame.new(position)
end

-- Lista de coordenadas a teletransportar automáticamente
local autoWinCoordinates = {
    Vector3.new(-3438, 953, -661),  -- primera coordenada
    Vector3.new(-3538, 1076, -471)  -- segunda coordenada
}

-- Teleport automático
for _, position in ipairs(autoWinCoordinates) do
    teleportTo(position)
    task.wait(1) -- tiempo entre cada TP
end
