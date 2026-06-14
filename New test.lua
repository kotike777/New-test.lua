-- Mobile Naoya Zenin Dash Script
local UserInputService = game:GetService("UserInputService")
local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

-- Оптимизировано для мобильного управления
local function onMobileDash()
    local dashForce = Instance.new("BodyVelocity")
    dashForce.MaxForce = Vector3.new(1e5, 0, 1e5)
    dashForce.Velocity = rootPart.CFrame.LookVector * 120
    dashForce.Parent = rootPart
    
    -- Убираем импульс через 0.3 секунды для резкости
    task.wait(0.3)
    dashForce:Destroy()
end

-- Обработка тапа по экрану или кнопке
UserInputService.TouchTapInWorld:Connect(function(position, processed)
    if not processed then
        onMobileDash()
    end
end)

humanoid.WalkSpeed = 30
