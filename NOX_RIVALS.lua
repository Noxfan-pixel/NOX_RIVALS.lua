
--====================================================
-- CYBER SHR 1K | NOX RIVALS
-- DARK SKIN CHANGER INTERFACE
-- LOCAL COSMETIC PREVIEW ONLY
--====================================================

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

local C = {
    BG = Color3.fromRGB(7, 7, 10),
    PANEL = Color3.fromRGB(13, 13, 18),
    PANEL2 = Color3.fromRGB(20, 18, 24),
    RED = Color3.fromRGB(105, 20, 39),
    RED2 = Color3.fromRGB(160, 25, 55),
    GREEN = Color3.fromRGB(0, 255, 115),
    WHITE = Color3.fromRGB(230, 230, 235),
    GRAY = Color3.fromRGB(110, 110, 120)
}

local old = CoreGui:FindFirstChild("CYBERSHR1K")
if old then old:Destroy() end

local function New(class, props, parent)
    local obj = Instance.new(class)
    for k, v in pairs(props) do
        obj[k] = v
    end
    obj.Parent = parent
    return obj
end

local function Corner(obj, radius)
    New("UICorner", {
        CornerRadius = UDim.new(0, radius or 8)
    }, obj)
end

local function Stroke(obj, color, thickness)
    return New("UIStroke", {
        Color = color,
        Thickness = thickness or 1,
        Transparency = 0.15
    }, obj)
end

local GUI = New("ScreenGui", {
    Name = "CYBERSHR1K",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, CoreGui)

-- MAIN WINDOW

local Main = New("Frame", {
    Size = UDim2.fromOffset(700, 455),
    Position = UDim2.new(0.5, -350, 0.5, -227),
    BackgroundColor3 = C.BG,
    BorderSizePixel = 0
}, GUI)

Corner(Main, 12)
Stroke(Main, C.RED, 1.5)

-- HEADER

local Header = New("Frame", {
    Size = UDim2.new(1, 0, 0, 65),
    BackgroundColor3 = C.PANEL,
    BorderSizePixel = 0
}, Main)

Corner(Header, 12)

local Logo = New("TextLabel", {
    Position = UDim2.fromOffset(20, 7),
    Size = UDim2.fromOffset(300, 30),
    BackgroundTransparency = 1,
    Text = "NOX  /  RIVALS",
    TextColor3 = C.WHITE,
    Font = Enum.Font.GothamBlack,
    TextSize = 22,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

local Sub = New("TextLabel", {
    Position = UDim2.fromOffset(21, 38),
    Size = UDim2.fromOffset(350, 15),
    BackgroundTransparency = 1,
    Text = "CYBER SHR 1K  |  PRIVATE INTERFACE",
    TextColor3 = C.RED2,
    Font = Enum.Font.GothamBold,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left
}, Header)

local Close = New("TextButton", {
    Position = UDim2.new(1, -45, 0, 17),
    Size = UDim2.fromOffset(30, 30),
    BackgroundColor3 = C.RED,
    Text = "X",
    TextColor3 = C.WHITE,
    Font = Enum.Font.GothamBold,
    TextSize = 14
}, Header)

Corner(Close, 7)

Close.MouseButton1Click:Connect(function()
    GUI:Destroy()
end)

-- DRAGGING

local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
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
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- SIDEBAR

local Sidebar = New("Frame", {
    Position = UDim2.fromOffset(10, 75),
    Size = UDim2.new(0, 155, 1, -85),
    BackgroundColor3 = C.PANEL,
    BorderSizePixel = 0
}, Main)

Corner(Sidebar, 9)

New("TextLabel", {
    Position = UDim2.fromOffset(12, 15),
    Size = UDim2.new(1, -24, 0, 25),
    BackgroundTransparency = 1,
    Text = "NAVIGATION",
    TextColor3 = C.GRAY,
    Font = Enum.Font.GothamBold,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left
}, Sidebar)

local Nav = New("TextButton", {
    Position = UDim2.fromOffset(8, 50),
    Size = UDim2.new(1, -16, 0, 42),
    BackgroundColor3 = C.RED,
    Text = "   ◈   SKIN CHANGER",
    TextColor3 = C.WHITE,
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left
}, Sidebar)

Corner(Nav, 7)

New("TextLabel", {
    Position = UDim2.new(0, 12, 1, -38),
    Size = UDim2.new(1, -24, 0, 20),
    BackgroundTransparency = 1,
    Text = "VERSION 2.0",
    TextColor3 = C.GRAY,
    Font = Enum.Font.Gotham,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left
}, Sidebar)

-- MAIN CONTENT

local Content = New("Frame", {
    Position = UDim2.fromOffset(175, 75),
    Size = UDim2.new(1, -185, 1, -85),
    BackgroundColor3 = C.PANEL,
    BorderSizePixel = 0
}, Main)

Corner(Content, 9)

local Page = New("ScrollingFrame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    ScrollBarThickness = 3,
    ScrollBarImageColor3 = C.RED2,
    CanvasSize = UDim2.new()
}, Content)

New("UIPadding", {
    PaddingTop = UDim.new(0, 17),
    PaddingLeft = UDim.new(0, 17),
    PaddingRight = UDim.new(0, 17),
    PaddingBottom = UDim.new(0, 15)
}, Page)

local Layout = New("UIListLayout", {
    Padding = UDim.new(0, 12),
    SortOrder = Enum.SortOrder.LayoutOrder
}, Page)

Layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    Page.CanvasSize = UDim2.fromOffset(
        0, Layout.AbsoluteContentSize.Y + 35
    )
end)

local function Label(parent, text, size, color)
    return New("TextLabel", {
        Size = UDim2.new(1, 0, 0, 25),
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = color or C.WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = size or 13,
        TextXAlignment = Enum.TextXAlignment.Left
    }, parent)
end

Label(Page, "SKIN CHANGER", 21, C.WHITE)
Label(Page, "Browse and preview your cosmetic collection.", 11, C.GRAY)

-- SELECTED SKIN PANEL

local SelectedPanel = New("Frame", {
    Size = UDim2.new(1, 0, 0, 100),
    BackgroundColor3 = C.PANEL2,
    BorderSizePixel = 0,
    LayoutOrder = 3
}, Page)

Corner(SelectedPanel, 9)
Stroke(SelectedPanel, C.RED, 1)

Label(SelectedPanel, "CURRENT SELECTION", 10, C.GRAY).Position =
    UDim2.fromOffset(13, 10)

local SelectedName = New("TextLabel", {
    Position = UDim2.fromOffset(13, 34),
    Size = UDim2.new(1, -26, 0, 25),
    BackgroundTransparency = 1,
    Text = "NO SKIN SELECTED",
    TextColor3 = C.GREEN,
    Font = Enum.Font.GothamBold,
    TextSize = 16,
    TextXAlignment = Enum.TextXAlignment.Left
}, SelectedPanel)

local SelectedRarity = New("TextLabel", {
    Position = UDim2.fromOffset(13, 65),
    Size = UDim2.new(1, -26, 0, 18),
    BackgroundTransparency = 1,
    Text = "Choose a cosmetic below",
    TextColor3 = C.GRAY,
    Font = Enum.Font.Gotham,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left
}, SelectedPanel)

-- CATEGORIES

Label(Page, "CATEGORIES", 11, C.GRAY)

local CategoryFrame = New("Frame", {
    Size = UDim2.new(1, 0, 0, 36),
    BackgroundTransparency = 1,
    LayoutOrder = 4
}, Page)

local Categories = {"ALL", "RIFLES", "PISTOLS", "MELEE"}
local CurrentCategory = "ALL"

local function CategoryButton(name, index)
    local b = New("TextButton", {
        Position = UDim2.new((index - 1) * 0.25, 2, 0, 0),
        Size = UDim2.new(0.25, -6, 1, 0),
        BackgroundColor3 = name == CurrentCategory and C.RED or C.BG,
        Text = name,
        TextColor3 = C.WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 9
    }, CategoryFrame)

    Corner(b, 6)

    b.MouseButton1Click:Connect(function()
        CurrentCategory = name

        for _, child in ipairs(CategoryFrame:GetChildren()) do
            if child:IsA("TextButton") then
                child.BackgroundColor3 =
                    child.Text == name and C.RED or C.BG
            end
        end
    end)

    return b
end

for i, name in ipairs(Categories) do
    CategoryButton(name, i)
end

-- COSMETIC COLLECTION

Label(Page, "COSMETIC COLLECTION", 11, C.GRAY)

local SkinGrid = New("Frame", {
    Size = UDim2.new(1, 0, 0, 175),
    BackgroundTransparency = 1,
    LayoutOrder = 6
}, Page)

local Grid = New("UIGridLayout", {
    CellSize = UDim2.new(0.48, 0, 0, 78),
    CellPadding = UDim2.fromOffset(8, 8),
    SortOrder = Enum.SortOrder.LayoutOrder
}, SkinGrid)

local Skins = {
    {name = "Crimson Phantom", rarity = "LEGENDARY", weapon = "RIFLES"},
    {name = "Neon Reaper", rarity = "EPIC", weapon = "RIFLES"},
    {name = "Shadow Strike", rarity = "RARE", weapon = "PISTOLS"},
    {name = "Blood Moon", rarity = "LEGENDARY", weapon = "MELEE"},
    {name = "Nightfall", rarity = "EPIC", weapon = "PISTOLS"},
    {name = "Dark Matter", rarity = "RARE", weapon = "MELEE"}
}

local SkinButtons = {}

local function RefreshSkins()
    for _, button in ipairs(SkinButtons) do
        local skin = button.SkinData
        button.Visible =
            CurrentCategory == "ALL"
            or skin.weapon == CurrentCategory
    end
end

local function SelectSkin(skin)
    SelectedName.Text = skin.name
    SelectedRarity.Text =
        skin.rarity .. "  /  " .. skin.weapon

    for _, button in ipairs(SkinButtons) do
        button.BackgroundColor3 =
            button.SkinData == skin and C.RED or C.PANEL2
    end
end

for i, skin in ipairs(Skins) do
    local card = New("TextButton", {
        BackgroundColor3 = C.PANEL2,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = i
    }, SkinGrid)

    card.SkinData = skin
    Corner(card, 8)
    Stroke(card, C.RED, 1)

    New("TextLabel", {
        Position = UDim2.fromOffset(9, 12),
        Size = UDim2.new(1, -18, 0, 23),
        BackgroundTransparency = 1,
        Text = skin.name,
        TextColor3 = C.WHITE,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left
    }, card)

    New("TextLabel", {
        Position = UDim2.fromOffset(9, 40),
        Size = UDim2.new(1, -18, 0, 17),
        BackgroundTransparency = 1,
        Text = skin.rarity,
        TextColor3 = C.GREEN,
        Font = Enum.Font.GothamBold,
        TextSize = 9,
        TextXAlignment = Enum.TextXAlignment.Left
    }, card)

    card.MouseButton1Click:Connect(function()
        SelectSkin(skin)
    end)

    table.insert(SkinButtons, card)
end

for _, child in ipairs(CategoryFrame:GetChildren()) do
    if child:IsA("TextButton") then
        child.MouseButton1Click:Connect(function()
            RefreshSkins()
        end)
    end
end

-- PREVIEW BUTTON

local PreviewButton = New("TextButton", {
    Size = UDim2.new(1, 0, 0, 40),
    BackgroundColor3 = C.RED,
    Text = "PREVIEW SELECTED SKIN",
    TextColor3 = C.WHITE,
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    LayoutOrder = 7
}, Page)

Corner(PreviewButton, 7)

PreviewButton.MouseButton1Click:Connect(function()
    if SelectedName.Text == "NO SKIN SELECTED" then
        SelectedRarity.Text = "Select a cosmetic first."
        return
    end

    SelectedRarity.Text =
        "LOCAL PREVIEW: " .. SelectedName.Text

    print("Selected cosmetic preview:", SelectedName.Text)
end)

-- RIGHT SHIFT HIDE / SHOW

UIS.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.RightShift then
        Main.Visible = not Main.Visible
    end
end)

print("CYBER SHR 1K | NOX INTERFACE LOADED")
print("Press RIGHT SHIFT to toggle the interface.")
