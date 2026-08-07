local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")

local IsActive = false -- Статус работы скрипта (выключен по умолчанию)

-- Функция, которая срабатывает при касании
local function onTouch(otherPart)
    if not IsActive then return end -- Если скрипт выключен, ничего не делаем
    
    local character = otherPart.Parent
    local targetPlayer = Players:GetPlayerFromCharacter(character)
    
    if targetPlayer and targetPlayer ~= LocalPlayer then
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid and humanoid.Health > 0 then
            humanoid.Health = 0 -- Убивает игрока при касании
        end
    end
end

-- Привязка касания ко всем частям вашего тела
local function setupTouch(character)
    for _, part in ipairs(character:GetChildren()) do
        if part:IsA("BasePart") then
            part.Touched:Connect(onTouch)
        end
    end
end

if LocalPlayer.Character then setupTouch(LocalPlayer.Character) end
LocalPlayer.CharacterAdded:Connect(setupTouch)

-- СОЗДАНИЕ ИНТЕРФЕЙСА (GUI КНОПКИ)
-- Удаляем старую кнопку, если скрипт запускается повторно
if CoreGui:FindFirstChild("TouchKillGui") then
    CoreGui.TouchKillGui:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TouchKillGui"
ScreenGui.Parent = CoreGui

local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "ToggleButton"
ToggleButton.Parent = ScreenGui
ToggleButton.Size = UDim2.new(0, 140, 0, 50)
ToggleButton.Position = UDim2.new(0.8, 0, 0.3, 0) -- Положение на экране
ToggleButton.Text = "Touch Kill: OFF"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.BackgroundColor3 = Color3.fromRGB(150, 0, 0) -- Красный цвет (выключено)
ToggleButton.Font = Enum.Font.SourceSansBold
ToggleButton.TextSize = 18

-- Скругление углов для кнопки
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = ToggleButton

-- Логика переключения кнопки ON/OFF
ToggleButton.MouseButton1Click:Connect(function()
    IsActive = not IsActive
    if IsActive then
        ToggleButton.Text = "Touch Kill: ON"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(0, 150, 0) -- Зеленый цвет (включено)
    else
        ToggleButton.Text = "Touch Kill: OFF"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(150, 0, 0) -- Красный цвет
    end
end)
