local Players = game:GetService("Players")

local RunService = game:GetService("RunService")

local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer

local Camera = workspace.CurrentCamera

--==================================================

-- CONFIG

--==================================================

local WalkSpeed = 16

local FOVRadius = 150

local AimbotEnabled = false

local ESPEnabled = false

local MenuOpen = true

--==================================================

-- GUI

--==================================================

local Gui = Instance.new("ScreenGui")

Gui.Name = "BlackControlMenu"

Gui.ResetOnSpawn = false

Gui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Botón para abrir

local OpenButton = Instance.new("TextButton")

OpenButton.Size = UDim2.new(0, 120, 0, 40)

OpenButton.Position = UDim2.new(0, 15, 0.5, 0)

OpenButton.BackgroundColor3 = Color3.fromRGB(0,0,0)

OpenButton.TextColor3 = Color3.fromRGB(255,255,255)

OpenButton.Text = "OPEN MENU"

OpenButton.Visible = false

OpenButton.Parent = Gui

-- Menú

local Main = Instance.new("Frame")

Main.Size = UDim2.new(0, 300, 0, 430)

Main.Position = UDim2.new(0.5, -150, 0.5, -215)

Main.BackgroundColor3 = Color3.fromRGB(0,0,0)

Main.BorderSizePixel = 0

Main.Parent = Gui

-- Título

local Title = Instance.new("TextLabel")

Title.Size = UDim2.new(1, -50, 0, 45)

Title.BackgroundTransparency = 1

Title.Text = "BLACK MENU"

Title.TextColor3 = Color3.fromRGB(255,255,255)

Title.TextSize = 22

Title.Parent = Main

-- Cerrar

local Close = Instance.new("TextButton")

Close.Size = UDim2.new(0, 45, 0, 45)

Close.Position = UDim2.new(1, -45, 0, 0)

Close.BackgroundColor3 = Color3.fromRGB(30,30,30)

Close.Text = "X"

Close.TextColor3 = Color3.fromRGB(255,255,255)

Close.TextSize = 20

Close.Parent = Main

Close.MouseButton1Click:Connect(function()

    Main.Visible = false

    OpenButton.Visible = true

    MenuOpen = false

end)

OpenButton.MouseButton1Click:Connect(function()

    Main.Visible = true

    OpenButton.Visible = false

    MenuOpen = true

end)

--==================================================

-- SCROLLING

--==================================================

local Scroll = Instance.new("ScrollingFrame")

Scroll.Size = UDim2.new(1, -10, 1, -55)

Scroll.Position = UDim2.new(0, 5, 0, 50)

Scroll.BackgroundTransparency = 1

Scroll.BorderSizePixel = 0

Scroll.ScrollBarThickness = 5

Scroll.CanvasSize = UDim2.new(0,0,0,650)

Scroll.Parent = Main

local Layout = Instance.new("UIListLayout")

Layout.Padding = UDim.new(0,8)

Layout.HorizontalAlignment = Enum.HorizontalAlignment.Center

Layout.Parent = Scroll

--==================================================

-- FUNCIONES UI

--==================================================

local function createButton(text)

    local Button = Instance.new("TextButton")

    Button.Size = UDim2.new(0, 260, 0, 45)

    Button.BackgroundColor3 = Color3.fromRGB(25,25,25)

    Button.TextColor3 = Color3.fromRGB(255,255,255)

    Button.TextSize = 17

    Button.Text = text

    Button.Parent = Scroll

    return Button

end

--==================================================

-- WALK SPEED

--==================================================

local SpeedButton = createButton("WalkSpeed: 16")

SpeedButton.MouseButton1Click:Connect(function()

    WalkSpeed += 10

    if WalkSpeed > 100 then

        WalkSpeed = 16

    end

    SpeedButton.Text = "WalkSpeed: "..WalkSpeed

    local Character = LocalPlayer.Character

    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

    if Humanoid then

        Humanoid.WalkSpeed = WalkSpeed

    end

end)

--==================================================

-- FOV CIRCLE

--==================================================

local FOVCircle = Instance.new("Frame")

FOVCircle.Name = "FOVCircle"

FOVCircle.Size = UDim2.new(0, FOVRadius*2, 0, FOVRadius*2)

FOVCircle.Position = UDim2.new(0.5, -FOVRadius, 0.5, -FOVRadius)

FOVCircle.BackgroundTransparency = 1

FOVCircle.Visible = false

FOVCircle.Parent = Gui

local Circle = Instance.new("UICorner")

Circle.CornerRadius = UDim.new(1,0)

Circle.Parent = FOVCircle

local Stroke = Instance.new("UIStroke")

Stroke.Color = Color3.fromRGB(0,0,0)

Stroke.Thickness = 3

Stroke.Parent = FOVCircle

local FOVButton = createButton("FOV: OFF")

FOVButton.MouseButton1Click:Connect(function()

    FOVCircle.Visible = not FOVCircle.Visible

    if FOVCircle.Visible then

        FOVButton.Text = "FOV: ON"

    else

        FOVButton.Text = "FOV: OFF"

    end

end)

--==================================================

-- AIMBOT

--==================================================

local AimbotButton = createButton("Aimbot: OFF")

local function GetClosestPlayer()

    local closest = nil

    local shortest = FOVRadius

    for _, player in ipairs(Players:GetPlayers()) do

        if player ~= LocalPlayer then

            local Character = player.Character

            local Head = Character and Character:FindFirstChild("Head")

            local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

            if Head and Humanoid and Humanoid.Health > 0 then

                local Position, Visible = Camera:WorldToViewportPoint(Head.Position)

                if Visible then

                    local Center = Vector2.new(

                        Camera.ViewportSize.X/2,

                        Camera.ViewportSize.Y/2

                    )

                    local Distance = (

                        Vector2.new(Position.X,Position.Y) - Center

                    ).Magnitude

                    if Distance < shortest then

                        shortest = Distance

                        closest = Head

                    end

                end

            end

        end

    end

    return closest

end

AimbotButton.MouseButton1Click:Connect(function()

    AimbotEnabled = not AimbotEnabled

    if AimbotEnabled then

        AimbotButton.Text = "Aimbot: ON"

    else

        AimbotButton.Text = "Aimbot: OFF"

    end

end)

--==================================================

-- ESP

--==================================================

local ESPButton = createButton("ESP: OFF")

local function AddESP(player)

    if player == LocalPlayer then

        return

    end

    local Character = player.Character

    if not Character then

        return

    end

    if Character:FindFirstChild("BlackESP") then

        return

    end

    local Highlight = Instance.new("Highlight")

    Highlight.Name = "BlackESP"

    Highlight.FillTransparency = 0.7

    Highlight.OutlineTransparency = 0

    Highlight.Parent = Character

    local Head = Character:FindFirstChild("Head")

    if Head then

        local Billboard = Instance.new("BillboardGui")

        Billboard.Name = "ESPInfo"

        Billboard.Size = UDim2.new(0,180,0,50)

        Billboard.StudsOffset = Vector3.new(0,3,0)

        Billboard.AlwaysOnTop = true

        Billboard.Parent = Head

        local Label = Instance.new("TextLabel")

        Label.Size = UDim2.new(1,0,1,0)

        Label.BackgroundTransparency = 1

        Label.TextColor3 = Color3.fromRGB(255,255,255)

        Label.TextSize = 14

        Label.Text = player.Name

        Label.Parent = Billboard

    end

end

local function RemoveESP(player)

    local Character = player.Character

    if Character then

        local Highlight = Character:FindFirstChild("BlackESP")

        if Highlight then

            Highlight:Destroy()

        end

        local Head = Character:FindFirstChild("Head")

        if Head then

            local Info = Head:FindFirstChild("ESPInfo")

            if Info then

                Info:Destroy()

            end

        end

    end

end

ESPButton.MouseButton1Click:Connect(function()

    ESPEnabled = not ESPEnabled

    if ESPEnabled then

        ESPButton.Text = "ESP: ON"

        for _, player in ipairs(Players:GetPlayers()) do

            AddESP(player)

        end

    else

        ESPButton.Text = "ESP: OFF"

        for _, player in ipairs(Players:GetPlayers()) do

            RemoveESP(player)

        end

    end

end)

--==================================================

-- PLAYER COUNT

--==================================================

local PlayerCount = Instance.new("TextLabel")

PlayerCount.Size = UDim2.new(0,260,0,40)

PlayerCount.BackgroundColor3 = Color3.fromRGB(20,20,20)

PlayerCount.TextColor3 = Color3.fromRGB(255,255,255)

PlayerCount.TextSize = 17

PlayerCount.Parent = Scroll

local function UpdatePlayerCount()

    PlayerCount.Text = "Players in server: "..#Players:GetPlayers()

end

UpdatePlayerCount()

Players.PlayerAdded:Connect(UpdatePlayerCount)

Players.PlayerRemoving:Connect(UpdatePlayerCount)

--==================================================

-- AIMBOT LOOP

--==================================================

RunService.RenderStepped:Connect(function()

    if AimbotEnabled then

        local Target = GetClosestPlayer()

        if Target then

            Camera.CFrame = CFrame.lookAt(

                Camera.CFrame.Position,

                Target.Position

            )

        end

    end

end)

--==================================================

-- CHARACTER RESPAWN

--==================================================

LocalPlayer.CharacterAdded:Connect(function(Character)

    local Humanoid = Character:WaitForChild("Humanoid")

    task.wait(0.2)

    Humanoid.WalkSpeed = WalkSpeed

end)

--==================================================

-- DRAG MENU

--==================================================

local dragging = false

local dragStart

local startPos

Title.InputBegan:Connect(function(input)

    if input.UserInputType == Enum.UserInputType.MouseButton1

    or input.UserInputType == Enum.UserInputType.Touch then

        dragging = true

        dragStart = input.Position

        startPos = Main.Position

        input.Changed:Connect(function()

            if input.UserInputState == Enum.UserInputState.End then

                dragging = false

            end

        end)

    end

end)

UserInputService.InputChanged:Connect(function(input)

    if dragging and (

        input.UserInputType == Enum.UserInputType.MouseMovement

        or input.UserInputType == Enum.UserInputType.Touch

    ) then

        local delta = input.Position - dragStart

        Main.Position = UDim2.new(

            startPos.X.Scale,

            startPos.X.Offset + delta.X,

            startPos.Y.Scale,

            startPos.Y.Offset + delta.Y

        )

    end

end)
