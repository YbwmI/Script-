local Players = game:GetService("Players")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Удаляем старое меню, если скрипт запустили повторно
local oldGui = playerGui:FindFirstChild("SpeedJumpMenu")
if oldGui then
	oldGui:Destroy()
end

-- Настройки по умолчанию
local currentSpeed = 16
local currentJump = 50
local enabled = false

-- Функция применения параметров к персонажу
local function applyStats(char)
	if not char then return end
	local hum = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 5)
	if not hum then return end

	if enabled then
		hum.WalkSpeed = currentSpeed
		if hum.UseJumpPower then
			hum.JumpPower = currentJump
		else
			hum.JumpHeight = currentJump / 6.9
		end
	else
		hum.WalkSpeed = 16
		if hum.UseJumpPower then
			hum.JumpPower = 50
		else
			hum.JumpHeight = 7.2
		end
	end
end

player.CharacterAdded:Connect(function(char)
	task.wait(0.2)
	applyStats(char)
end)

-- Создание интерфейса
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SpeedJumpMenu"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.fromOffset(230, 175)
mainFrame.Position = UDim2.new(0.5, -115, 0.25, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true -- позволяет двигать пальцем по экрану
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = mainFrame

-- Верхняя панель
local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 32)
topBar.BackgroundColor3 = Color3.fromRGB(38, 38, 50)
topBar.BorderSizePixel = 0
topBar.Parent = mainFrame

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 10)
topCorner.Parent = topBar

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -40, 1, 0)
title.Position = UDim2.fromOffset(10, 0)
title.BackgroundTransparency = 1
title.Text = "Настройки игрока"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold
title.TextSize = 13
title.Parent = topBar

local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.fromOffset(28, 24)
minBtn.Position = UDim2.new(1, -32, 0, 4)
minBtn.BackgroundColor3 = Color3.fromRGB(65, 65, 85)
minBtn.Text = "-"
minBtn.TextColor3 = Color3.new(1, 1, 1)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 16
minBtn.Parent = topBar
Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 6)

-- Контейнер элементов
local content = Instance.new("Frame")
content.Size = UDim2.new(1, 0, 1, -32)
content.Position = UDim2.fromOffset(0, 32)
content.BackgroundTransparency = 1
content.Parent = mainFrame

-- Поле Скорости
local speedLabel = Instance.new("TextLabel")
speedLabel.Size = UDim2.fromOffset(90, 28)
speedLabel.Position = UDim2.fromOffset(12, 12)
speedLabel.BackgroundTransparency = 1
speedLabel.Text = "Скорость:"
speedLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
speedLabel.TextXAlignment = Enum.TextXAlignment.Left
speedLabel.Font = Enum.Font.Gotham
speedLabel.TextSize = 13
speedLabel.Parent = content

local speedBox = Instance.new("TextBox")
speedBox.Size = UDim2.fromOffset(105, 28)
speedBox.Position = UDim2.fromOffset(110, 12)
speedBox.BackgroundColor3 = Color3.fromRGB(42, 42, 54)
speedBox.Text = "32"
speedBox.PlaceholderText = "16"
speedBox.TextColor3 = Color3.new(1, 1, 1)
speedBox.Font = Enum.Font.GothamBold
speedBox.TextSize = 13
speedBox.ClearTextOnFocus = false
speedBox.Parent = content
Instance.new("UICorner", speedBox).CornerRadius = UDim.new(0, 6)

-- Поле Прыжка
local jumpLabel = Instance.new("TextLabel")
jumpLabel.Size = UDim2.fromOffset(90, 28)
jumpLabel.Position = UDim2.fromOffset(12, 48)
jumpLabel.BackgroundTransparency = 1
jumpLabel.Text = "Прыжок:"
jumpLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
jumpLabel.TextXAlignment = Enum.TextXAlignment.Left
jumpLabel.Font = Enum.Font.Gotham
jumpLabel.TextSize = 13
jumpLabel.Parent = content

local jumpBox = Instance.new("TextBox")
jumpBox.Size = UDim2.fromOffset(105, 28)
jumpBox.Position = UDim2.fromOffset(110, 48)
jumpBox.BackgroundColor3 = Color3.fromRGB(42, 42, 54)
jumpBox.Text = "75"
jumpBox.PlaceholderText = "50"
jumpBox.TextColor3 = Color3.new(1, 1, 1)
jumpBox.Font = Enum.Font.GothamBold
jumpBox.TextSize = 13
jumpBox.ClearTextOnFocus = false
jumpBox.Parent = content
Instance.new("UICorner", jumpBox).CornerRadius = UDim.new(0, 6)

-- Кнопка Применить
local applyBtn = Instance.new("TextButton")
applyBtn.Size = UDim2.fromOffset(100, 32)
applyBtn.Position = UDim2.fromOffset(12, 92)
applyBtn.BackgroundColor3 = Color3.fromRGB(70, 160, 95)
applyBtn.Text = "Применить"
applyBtn.TextColor3 = Color3.new(1, 1, 1)
applyBtn.Font = Enum.Font.GothamBold
applyBtn.TextSize = 13
applyBtn.Parent = content
Instance.new("UICorner", applyBtn).CornerRadius = UDim.new(0, 6)

-- Кнопка Сброс
local resetBtn = Instance.new("TextButton")
resetBtn.Size = UDim2.fromOffset(95, 32)
resetBtn.Position = UDim2.fromOffset(120, 92)
resetBtn.BackgroundColor3 = Color3.fromRGB(170, 65, 65)
resetBtn.Text = "Сброс"
resetBtn.TextColor3 = Color3.new(1, 1, 1)
resetBtn.Font = Enum.Font.GothamBold
resetBtn.TextSize = 13
resetBtn.Parent = content
Instance.new("UICorner", resetBtn).CornerRadius = UDim.new(0, 6)

-- Логика кнопок
applyBtn.MouseButton1Click:Connect(function()
	local s = tonumber(speedBox.Text)
	local j = tonumber(jumpBox.Text)
	if s then currentSpeed = s end
	if j then currentJump = j end
	enabled = true
	applyStats(player.Character)
end)

resetBtn.MouseButton1Click:Connect(function()
	enabled = false
	speedBox.Text = "16"
	jumpBox.Text = "50"
	applyStats(player.Character)
end)

local minimized = false
minBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	content.Visible = not minimized
	if minimized then
		mainFrame.Size = UDim2.fromOffset(230, 32)
		minBtn.Text = "+"
	else
		mainFrame.Size = UDim2.fromOffset(230, 175)
		minBtn.Text = "-"
	end
end)
