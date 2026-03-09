local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

local invisActive = false

-- [[ СОЗДАЕМ КНОПКУ ]] --
local screenGui = Instance.new("ScreenGui", player:WaitForChild("PlayerGui"))
local button = Instance.new("TextButton", screenGui)
button.Size = UDim2.new(0, 200, 0, 50)
button.Position = UDim2.new(0.5, -100, 0.05, 0)
button.Text = "СТАТЬ ПРИЗРАКОМ 👻"
button.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
button.TextColor3 = Color3.new(1, 1, 1)
button.Font = Enum.Font.FredokaOne
button.TextSize = 18
Instance.new("UICorner", button)

-- [[ МАГИЯ НЕВИДИМОСТИ ]] --
local function toggleInvis()
    invisActive = not invisActive
    local char = player.Character
    if not char then return end
    
    local root = char:FindFirstChild("HumanoidRootPart")
    local lowerTorso = char:FindFirstChild("LowerTorso") or char:FindFirstChild("Torso")

    if invisActive then
        -- Мы "отрываем" персонажа от корневой части для сервера
        if char:FindFirstChild("UpperTorso") then -- R15
            char.UpperTorso:BreakJoints()
            char.UpperTorso.CFrame = CFrame.new(0, 9999, 0)
        else -- R6
            char.Torso:BreakJoints()
            char.Torso.CFrame = CFrame.new(0, 9999, 0)
        end
        
        button.Text = "ТЫ В ТЕНИ 👤"
        button.BackgroundColor3 = Color3.fromRGB(100, 0, 0)
        print("Трафик кушается, инвиз работает! 😎")
    else
        -- Чтобы вернуться в мир живых, проще всего ресетнуться
        char:BreakJoints()
        button.Text = "РЕСПАВН... 🔄"
        button.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    end
end

button.MouseButton1Click:Connect(toggleInvis)
