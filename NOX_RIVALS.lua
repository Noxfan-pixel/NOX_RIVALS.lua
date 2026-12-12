
--================================================
-- CYBER SHR 1K | NOX DARK EDITION
-- COMPLETE OLD GUI REPLACEMENT
-- LOCAL COSMETIC PREVIEW ONLY
--================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

-- REMOVE OLD INTERFACES
local function Cleanup(parent)
    pcall(function()
        for _, gui in ipairs(parent:GetChildren()) do
            if gui:IsA("ScreenGui") and (
                gui.Name == "CYBERSHR1K"
                or gui.Name == "NOXRIVALS"
                or gui.Name == "NOX_DARK"
            ) then
                gui:Destroy()
            end
        end
    end)
end

Cleanup(CoreGui)

pcall(function()
    Cleanup(Players.LocalPlayer:WaitForChild("PlayerGui"))
end)

-- COLORS
local C = {
    BG = Color3.fromRGB(5, 5, 8),
    PANEL = Color3.fromRGB(12, 12, 17),
    CARD = Color3.fromRGB(19, 17, 23),
    RED = Color3.fromRGB(120, 12, 37),
    REDLIGHT = Color3.fromRGB(180, 20, 55),
    GREEN = Color3.fromRGB(0, 255, 110),
    WHITE = Color3.fromRGB(240, 240, 245),
    GRAY = Color3.fromRGB(115, 115, 125)
}

local function New(class, props, parent)
    local obj = Instance.new(class)
    for k,v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function Corner(obj, radius)
    New("UICorner", {
        CornerRadius = UDim.new(0, radius)
    }, obj)
end

local function Outline(obj, color)
    New("UIStroke", {
        Color = color,
        Thickness = 1,
        Transparency = 0.15
    }, obj)
end

-- GUI
local GUI = New("ScreenGui", {
    Name = "NOX_DARK",
    ResetOnSpawn = false,
    DisplayOrder = 999,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, CoreGui)

-- MAIN WINDOW
local Main = New("Frame", {
    Name = "Main",
    Size = UDim2.fromOffset(690, 430),
    Position = UDim2.new(0.5, -345, 0.5, -215),
    BackgroundColor3 = C.BG,
    BorderSizePixel = 0
}, GUI)

Corner(Main, 12)
Outline(Main, C.REDLIGHT)

-- HEADER
local Header = New("Frame", {
    Size = UDim2.new(1, 0, 0, 65),
    BackgroundColor3 = C.PANEL,
    BorderSizePixel = 0
}, Main)

Corner(Header, 12)

New("TextLabel", {
    Position = UDim2.fromOffset(20, 8),
    Size = UDim2.fromOffset(400, 30),
    BackgroundTransparency = 1,
    Text = "NOX",
    TextColor3 = C.WHITE,
    Font = Enum.Font.GothamBlack,
    TextSize = 25,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

New("TextLabel", {
    Position = UDim2.fromOffset(22, 38),
    Size = UDim2.fromOffset(400, 15),
    BackgroundTransparency = 1,
    Text = "CYBER SHR 1K  /  DARK COLLECTION",
    TextColor3 = C.REDLIGHT,
    Font = Enum.Font.GothamBold,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

local Close = New("TextButton", {
    Position = UDim2.new(1, -48, 0, 15),
    Size = UDim2.fromOffset(32, 32),
    BackgroundColor3 = C.RED,
    Text = "×",
    TextColor3 = C.WHITE,
    Font = Enum.Font.GothamBold,
    TextSize = 21
}, Header)

Corner(Close, 7)

Close.MouseButton1Click:Connect(function()
    GUI:Destroy()
end)

-- DRAG
local dragging = false
local dragStart
local startPos

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart

        Main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- LEFT SIDEBAR
local Sidebar = New("Frame", {
    Position = UDim2.fromOffset(10, 75),
    Size = UDim2.new(0, 155, 1, -85),
    BackgroundColor3 = C.PANEL,
    BorderSizePixel = 0
}, Main)

Corner(Sidebar, 9)

New("TextLabel", {
    Position = UDim2.fromOffset(13, 16),
    Size = UDim2.new(1, -26, 0, 20),
    BackgroundTransparency = 1,
    Text = "MENU",
    TextColor3 = C.GRAY,
    Font = Enum.Font.GothamBold,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left
}, Sidebar)

-- ONLY TAB
local SkinTab = New("TextButton", {
    Position = UDim2.fromOffset(8, 48),
    Size = UDim2.new(1, -16, 0, 43),
    BackgroundColor3 = C.RED,
    Text = "   ◈   SKIN CHANGER",
    TextColor3 = C.WHITE,
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left
}, Sidebar)

Corner(SkinTab, 7)

New("TextLabel", {
    Position = UDim2.new(0, 12, 1, -35),
    Size = UDim2.new(1, -20, 0, 18),
    BackgroundTransparency = 1,
    Text = "NOX  /  V2.0",
    TextColor3 = C.GRAY,
    Font = Enum.Font.Gotham,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left
}, Sidebar)

-- CONTENT
local Content = New("Frame", {
    Position = UDim2.fromOffset(175, 75),
    Size = UDim2.new(1, -185, 1, -85),
    BackgroundColor3 = C.PANEL,
    BorderSizePixel = 0
}, Main)

Corner(Content, 9)

-- PAGE TITLE
New("TextLabel", {
    Position = UDim2.fromOffset(20, 16),
    Size = UDim2.new(1, -40, 0, 32),
    BackgroundTransparency = 1,
    Text = "SKIN COLLECTION",
    TextColor3 = C.WHITE,
    Font = Enum.Font.GothamBlack,
    TextSize = 20,
    TextXAlignment = Enum.TextXAlignment.Left
}, Content)

New("TextLabel", {
    Position = UDim2.fromOffset(21, 47),
    Size = UDim2.new(1, -40, 0, 20),
    BackgroundTransparency = 1,
    Text = "SELECT A COSMETIC TO PREVIEW",
    TextColor3 = C.GRAY,
    Font = Enum.Font.Gotham,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left
}, Content)

-- PREVIEW PANEL
local Preview = New("Frame", {
    Position = UDim2.fromOffset(18, 80),
    Size = UDim2.new(1, -36, 0, 105),
    BackgroundColor3 = C.CARD,
    BorderSizePixel = 0
}, Content)

Corner(Preview, 9)
Outline(Preview, C.RED)

New("TextLabel", {
    Position = UDim2.fromOffset(15, 12),
    Size = UDim2.new(1, -30, 0, 18),
    BackgroundTransparency = 1,
    Text = "CURRENT PREVIEW",
    TextColor3 = C.GRAY,
    Font = Enum.Font.GothamBold,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left
}, Preview)

local Selected = New("TextLabel", {
    Position = UDim2.fromOffset(15, 35),
    Size = UDim2.new(1, -30, 0, 28),
    BackgroundTransparency = 1,
    Text = "NO SKIN SELECTED",
    TextColor3 = C.GREEN,
    Font = Enum.Font.GothamBlack,
    TextSize = 17,
    TextXAlignment = Enum.TextXAlignment.Left
}, Preview)

local Description = New("TextLabel", {
    Position = UDim2.fromOffset(15, 68),
    Size = UDim2.new(1, -30, 0, 18),
    BackgroundTransparency = 1,
    Text = "Choose a skin below",
    TextColor3 = C.GRAY,
    Font = Enum.Font.Gotham,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left
}, Preview)

-- SKIN CARDS
New("TextLabel", {
    Position = UDim2.fromOffset(20, 198),
    Size = UDim2.new(1, -40, 0, 20),
    BackgroundTransparency = 1,
    Text = "AVAILABLE PREVIEWS",
    TextColor3 = C.GRAY,
    Font = Enum.Font.GothamBold,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left
}, Content)

local Grid = New("Frame", {
    Position = UDim2.fromOffset(18, 225),
    Size = UDim2.new(1, -36, 0, 145),
    BackgroundTransparency = 1
}, Content)

New("UIGridLayout", {
    CellSize = UDim2.new(0.32, 0, 0, 62),
    CellPadding = UDim2.fromOffset(8, 8)
}, Grid)

local Skins = {
    {"CRIMSON PHANTOM", "LEGENDARY"},
    {"DARK MATTER", "EPIC"},
    {"NIGHTFALL", "RARE"},
    {"BLOOD MOON", "LEGENDARY"},
    {"NEON REAPER", "EPIC"},
    {"SHADOW STRIKE", "RARE"}
}

for _, skin in ipairs(Skins) do
    local card = New("TextButton", {
        BackgroundColor3 = C.CARD,
        Text = "",
        AutoButtonColor = false
    }, Grid)

    Corner(card, 8)
    Outline(card, C.RED)

    New("TextLabel", {
        Position = UDim2.fromOffset(7, 10),
        Size = UDim2.new(1, -14, 0, 22),
        BackgroundTransparency = 1,
        Text = skin[1],
        TextColor3 = C.WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 9,
        TextXAlignment = Enum.TextXAlignment.Left
    }, card)

    New("TextLabel", {
        Position = UDim2.fromOffset(7, 34),
        Size = UDim2.new(1, -14, 0, 15),
        BackgroundTransparency = 1,
        Text = skin[2],
        TextColor3 = C.GREEN,
        Font = Enum.Font.GothamBold,
        TextSize = 8,
        TextXAlignment = Enum.TextXAlignment.Left
    }, card)

    card.MouseButton1Click:Connect(function()
        Selected.Text = skin[1]
        Description.Text = skin[2] .. "  /  LOCAL COSMETIC PREVIEW"

        for _, other in ipairs(Grid:GetChildren()) do
            if other:IsA("TextButton") then
                other.BackgroundColor3 = C.CARD
            end
        end

        card.BackgroundColor3 = C.RED
    end)
end

-- FOOTER
New("TextLabel", {
    Position = UDim2.new(0, 18, 1, -25),
    Size = UDim2.new(1, -36, 0, 16),
    BackgroundTransparency = 1,
    Text = "CYBER SHR 1K  •  RIGHT SHIFT TO HIDE",
    TextColor3 = C.GRAY,
    Font = Enum.Font.Gotham,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left
}, Content)

-- KEYBIND
UIS.InputBegan:Connect(function(input, processed)
    if not processed and input.KeyCode == Enum.KeyCode.RightShift then
        Main.Visible = not Main.Visible
    end
end)

print("NOX DARK EDITION LOADED")
