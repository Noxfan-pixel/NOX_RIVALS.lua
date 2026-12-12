
--[[
    CYBER SHR 1K
    Client-side visual interface
    Version: 1.0.0
    No gameplay exploits or combat manipulation.
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local CONFIG_FILE = "CYBERSHR1K_Config.json"

local Config = {
    CrosshairEnabled = true,
    CrosshairSize = 12,
    CrosshairColor = "Green",
    ShowDot = true,
    MenuVisible = true
}

local COLORS = {
    Background = Color3.fromRGB(15, 10, 13),
    Panel = Color3.fromRGB(29, 15, 21),
    Crimson = Color3.fromRGB(130, 15, 43),
    Green = Color3.fromRGB(0, 255, 90),
    White = Color3.fromRGB(240, 240, 240),
    Gray = Color3.fromRGB(130, 130, 130)
}

-- Remove previous interface
local Old = PlayerGui:FindFirstChild("CYBERSHR1K")
if Old then Old:Destroy() end

-- Main GUI
local GUI = Instance.new("ScreenGui")
GUI.Name = "CYBERSHR1K"
GUI.ResetOnSpawn = false
GUI.IgnoreGuiInset = true
GUI.Parent = PlayerGui

local function Create(class, properties, parent)
    local obj = Instance.new(class)
    for key, value in pairs(properties) do
        obj[key] = value
    end
    obj.Parent = parent
    return obj
end

local function Corner(parent, radius)
    Create("UICorner", {
        CornerRadius = UDim.new(0, radius or 8)
    }, parent)
end

local function Stroke(parent, color)
    Create("UIStroke", {
        Color = color or COLORS.Green,
        Thickness = 1.3,
        Transparency = 0.15
    }, parent)
end

local function Label(parent, text, size, position)
    return Create("TextLabel", {
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = COLORS.White,
        Font = Enum.Font.GothamBold,
        TextSize = size or 14,
        Position = position or UDim2.new(),
        Size = UDim2.new(1, 0, 0, 25),
        TextXAlignment = Enum.TextXAlignment.Left
    }, parent)
end

-- Main window
local Main = Create("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(590, 390),
    Position = UDim2.new(0.5, -295, 0.5, -195),
    BackgroundColor3 = COLORS.Background,
    BorderSizePixel = 0
}, GUI)

Corner(Main, 12)
Stroke(Main, COLORS.Crimson)

-- Header
local Header = Create("Frame", {
    Size = UDim2.new(1, 0, 0, 55),
    BackgroundColor3 = COLORS.Panel,
    BorderSizePixel = 0
}, Main)

Corner(Header, 12)

Label(Header, "CYBER SHR 1K", 20, UDim2.fromOffset(16, 7))

local Subtitle = Create("TextLabel", {
    BackgroundTransparency = 1,
    Text = "HACKED BY THE SILENT HACKER RAJ",
    TextColor3 = COLORS.Green,
    Font = Enum.Font.Gotham,
    TextSize = 9,
    Position = UDim2.fromOffset(17, 32),
    Size = UDim2.fromOffset(280, 15),
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

local Close = Create("TextButton", {
    Text = "X",
    TextColor3 = COLORS.Green,
    Font = Enum.Font.GothamBold,
    TextSize = 17,
    BackgroundColor3 = COLORS.Crimson,
    Size = UDim2.fromOffset(35, 30),
    Position = UDim2.new(1, -45, 0, 12)
}, Header)
Corner(Close, 6)

Close.MouseButton1Click:Connect(function()
    GUI:Destroy()
end)

-- Draggable window
local dragging = false
local dragStart, startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- Navigation
local Sidebar = Create("Frame", {
    Position = UDim2.fromOffset(10, 65),
    Size = UDim2.new(0, 145, 1, -75),
    BackgroundColor3 = COLORS.Panel,
    BorderSizePixel = 0
}, Main)
Corner(Sidebar, 8)

local Content = Create("Frame", {
    Position = UDim2.fromOffset(165, 65),
    Size = UDim2.new(1, -175, 1, -75),
    BackgroundColor3 = COLORS.Panel,
    BorderSizePixel = 0,
    ClipsDescendants = true
}, Main)
Corner(Content, 8)

local Pages = {}
local CurrentPage

local function NewPage(name)
    local page = Create("Frame", {
        Name = name,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Visible = false
    }, Content)

    local padding = Create("UIPadding", {
        PaddingTop = UDim.new(0, 12),
        PaddingLeft = UDim.new(0, 12),
        PaddingRight = UDim.new(0, 12)
    }, page)

    local layout = Create("UIListLayout", {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, page)

    Pages[name] = page
    return page
end

local function OpenPage(name)
    for pageName, page in pairs(Pages) do
        page.Visible = pageName == name
    end
    CurrentPage = name
end

local function NavButton(name)
    local button = Create("TextButton", {
        Size = UDim2.new(1, -12, 0, 38),
        Position = UDim2.fromOffset(6, 0),
        BackgroundColor3 = COLORS.Background,
        Text = name,
        TextColor3 = COLORS.Green,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        BorderSizePixel = 0
    }, Sidebar)

    Corner(button, 6)

    button.MouseButton1Click:Connect(function()
        OpenPage(name)
    end)
end

local navLayout = Create("UIListLayout", {
    Padding = UDim.new(0, 7),
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
    SortOrder = Enum.SortOrder.LayoutOrder
}, Sidebar)

-- Crosshair overlay
local Crosshair = Create("Frame", {
    Name = "Crosshair",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(100, 100),
    BackgroundTransparency = 1,
    Visible = Config.CrosshairEnabled
}, GUI)

local function MakeLine(name, size, position)
    local line = Create("Frame", {
        Name = name,
        Size = size,
        Position = position,
        BackgroundColor3 = COLORS.Green,
        BorderSizePixel = 0
    }, Crosshair)
    Corner(line, 2)
    return line
end

local Top = MakeLine("Top", UDim2.fromOffset(2, 10),
    UDim2.new(0.5, -1, 0.5, -18))

local Bottom = MakeLine("Bottom", UDim2.fromOffset(2, 10),
    UDim2.new(0.5, -1, 0.5, 8))

local Left = MakeLine("Left", UDim2.fromOffset(10, 2),
    UDim2.new(0.5, -18, 0.5, -1))

local Right = MakeLine("Right", UDim2.fromOffset(10, 2),
    UDim2.new(0.5, 8, 0.5, -1))

local Dot = Create("Frame", {
    Size = UDim2.fromOffset(4, 4),
    Position = UDim2.new(0.5, -2, 0.5, -2),
    BackgroundColor3 = COLORS.Green,
    BorderSizePixel = 0
}, Crosshair)
Corner(Dot, 10)

local function UpdateCrosshair()
    local s = Config.CrosshairSize
    local color = Config.CrosshairColor == "Green"
        and COLORS.Green
        or COLORS.Crimson

    Top.Size = UDim2.fromOffset(2, s)
    Top.Position = UDim2.new(0.5, -1, 0.5, -s - 4)

    Bottom.Size = UDim2.fromOffset(2, s)
    Bottom.Position = UDim2.new(0.5, -1, 0.5, 4)

    Left.Size = UDim2.fromOffset(s, 2)
    Left.Position = UDim2.new(0.5, -s - 4, 0.5, -1)

    Right.Size = UDim2.fromOffset(s, 2)
    Right.Position = UDim2.new(0.5, 4, 0.5, -1)

    for _, obj in ipairs(Crosshair:GetChildren()) do
        if obj:IsA("Frame") then
            obj.BackgroundColor3 = color
        end
    end

    Dot.Visible = Config.ShowDot
    Crosshair.Visible = Config.CrosshairEnabled
end

-- UI controls
local function Toggle(parent, text, default, callback)
    local state = default

    local button = Create("TextButton", {
        Size = UDim2.new(1, 0, 0, 35),
        BackgroundColor3 = COLORS.Background,
        Text = text .. ": " .. (state and "ON" or "OFF"),
        TextColor3 = COLORS.Green,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        BorderSizePixel = 0
    }, parent)

    Corner(button, 6)
    Stroke(button, COLORS.Crimson)

    button.MouseButton1Click:Connect(function()
        state = not state
        button.Text = text .. ": " .. (state and "ON" or "OFF")
        callback(state)
    end)

    return button
end

local function Slider(parent, text, minimum, maximum, default, callback)
    local holder = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 55),
        BackgroundTransparency = 1
    }, parent)

    local label = Label(holder, text .. ": " .. default, 12)
    label.Size = UDim2.new(1, 0, 0, 22)

    local bar = Create("TextButton", {
        Position = UDim2.fromOffset(0, 30),
        Size = UDim2.new(1, -5, 0, 12),
        BackgroundColor3 = COLORS.Background,
        Text = "",
        AutoButtonColor = false
    }, holder)
    Corner(bar, 6)

    local fill = Create("Frame", {
        Size = UDim2.new((default - minimum) / (maximum - minimum), 0, 1, 0),
        BackgroundColor3 = COLORS.Green,
        BorderSizePixel = 0
    }, bar)
    Corner(fill, 6)

    local function SetValue(input)
        local ratio = math.clamp(
            (input.Position.X - bar.AbsolutePosition.X)
                / bar.AbsoluteSize.X, 0, 1)

        local value = math.floor(
            minimum + (maximum - minimum) * ratio
        )

        fill.Size = UDim2.new(ratio, 0, 1, 0)
        label.Text = text .. ": " .. value
        callback(value)
    end

    bar.MouseButton1Down:Connect(function()
        SetValue({Position = UIS:GetMouseLocation()})
    end)

    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            SetValue(input)
        end
    end)

    return holder
end

-- HOME PAGE
local Home = NewPage("Home")
Label(Home, "WELCOME TO CYBER SHR 1K", 17)
Label(Home, "Client-side visual interface", 12)
Label(Home, "Version: 1.0.0", 12)
Label(Home, "Status: ONLINE", 12)

-- VISUALS PAGE
local Visuals = NewPage("Visuals")
Label(Visuals, "VISUAL SETTINGS", 17)

Toggle(Visuals, "Crosshair", Config.CrosshairEnabled, function(value)
    Config.CrosshairEnabled = value
    UpdateCrosshair()
end)

Toggle(Visuals, "Crosshair Dot", Config.ShowDot, function(value)
    Config.ShowDot = value
    UpdateCrosshair()
end)

-- CROSSHAIR PAGE
local CrosshairPage = NewPage("Crosshair")
Label(CrosshairPage, "CROSSHAIR CUSTOMIZATION", 16)

Slider(CrosshairPage, "Crosshair Size", 4, 30,
    Config.CrosshairSize, function(value)
        Config.CrosshairSize = value
        UpdateCrosshair()
    end)

local ColorButton = Create("TextButton", {
    Size = UDim2.new(1, 0, 0, 35),
    BackgroundColor3 = COLORS.Background,
    Text = "Switch Crosshair Color",
    TextColor3 = COLORS.Green,
    Font = Enum.Font.GothamBold,
    TextSize = 12
}, CrosshairPage)
Corner(ColorButton, 6)

ColorButton.MouseButton1Click:Connect(function()
    Config.CrosshairColor =
        Config.CrosshairColor == "Green" and "Crimson" or "Green"
    UpdateCrosshair()
end)

-- SETTINGS PAGE
local Settings = NewPage("Settings")
Label(Settings, "GENERAL SETTINGS", 16)

Toggle(Settings, "Menu Visibility", true, function(value)
    Config.MenuVisible = value
    Main.Visible = value
end)

local SaveButton = Create("TextButton", {
    Size = UDim2.new(1, 0, 0, 35),
    BackgroundColor3 = COLORS.Crimson,
    Text = "SAVE CONFIGURATION",
    TextColor3 = COLORS.Green,
    Font = Enum.Font.GothamBold,
    TextSize = 12
}, Settings)
Corner(SaveButton, 6)

local LoadButton = Create("TextButton", {
    Size = UDim2.new(1, 0, 0, 35),
    BackgroundColor3 = COLORS.Crimson,
    Text = "LOAD CONFIGURATION",
    TextColor3 = COLORS.Green,
    Font = Enum.Font.GothamBold,
    TextSize = 12
}, Settings)
Corner(LoadButton, 6)

local function SaveConfig()
    if type(writefile) ~= "function" then
        warn("Local file saving is unavailable.")
        return
    end

    local success, result = pcall(function()
        writefile(CONFIG_FILE, HttpService:JSONEncode(Config))
    end)

    if not success then
        warn("Save failed:", result)
    end
end

local function LoadConfig()
    if type(readfile) ~= "function"
        or type(isfile) ~= "function" then
        warn("Local file loading is unavailable.")
        return
    end

    local success, result = pcall(function()
        if not isfile(CONFIG_FILE) then
            return
        end

        local data = HttpService:JSONDecode(readfile(CONFIG_FILE))

        for key, value in pairs(data) do
            if Config[key] ~= nil
                and typeof(Config[key]) == typeof(value) then
                Config[key] = value
            end
        end

        UpdateCrosshair()
        Crosshair.Visible = Config.CrosshairEnabled
    end)

    if not success then
        warn("Load failed:", result)
    end
end

SaveButton.MouseButton1Click:Connect(SaveConfig)
LoadButton.MouseButton1Click:Connect(LoadConfig)

-- Navigation buttons
for _, name in ipairs({
    "Home",
    "Visuals",
    "Crosshair",
    "Settings"
}) do
    NavButton(name)
end

UpdateCrosshair()
OpenPage("Home")

print("CYBER SHR 1K loaded successfully.")
