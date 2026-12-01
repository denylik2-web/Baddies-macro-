local Players = game:GetService("Players")
local VirtualInputManager = game:GetService("VirtualInputManager")
local CoreGui = game:GetService("CoreGui")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "BaddiesMacroGui"
gui.ResetOnSpawn = false

pcall(function()
    gui.Parent = CoreGui
end)

if not gui.Parent then
    gui.Parent = player:WaitForChild("PlayerGui")
end

local button = Instance.new("TextButton")
button.Name = "MacroButton"
button.Size = UDim2.fromOffset(76, 76)
button.Position = UDim2.new(0.27, 0, 0.17, 0)
button.BackgroundColor3 = Color3.fromRGB(135, 75, 220)
button.Text = "MACRO"
button.TextColor3 = Color3.fromRGB(255, 255, 255)
button.TextSize = 14
button.Font = Enum.Font.GothamBold
button.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(1, 0)
corner.Parent = button

local busy = false

local function pressKey(keyCode)
    VirtualInputManager:SendKeyEvent(true, keyCode, false, game)
    task.wait(0.01)
    VirtualInputManager:SendKeyEvent(false, keyCode, false, game)
end

local function leftClick()
    local camera = workspace.CurrentCamera
    local viewport = camera.ViewportSize

    local x = math.floor(viewport.X / 2)
    local y = math.floor(viewport.Y / 2)

    VirtualInputManager:SendMouseButtonEvent(
        x, y, 0, true, game, 0
    )

    task.wait(0.01)

    VirtualInputManager:SendMouseButtonEvent(
        x, y, 0, false, game, 0
    )
end

button.Activated:Connect(function()
    if busy then
        return
    end

    busy = true

    pressKey(Enum.KeyCode.One)
    task.wait(0.01)

    leftClick()
    task.wait(0.01)

    pressKey(Enum.KeyCode.Two)
    task.wait(0.01)

    leftClick()

    busy = false
end)
