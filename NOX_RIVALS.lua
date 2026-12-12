
--[[
    NØX HUB - RIVALS EDITION
    CYBER SHR 1K
    Version 1.0.0

    Standalone Roblox Studio LocalScript.
    Cosmetic preview and local audio player.
    Does not modify RIVALS or other players.
]]

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local Theme = {
    Background = Color3.fromRGB(8, 15, 11),
    Panel = Color3.fromRGB(15, 31, 21),
    Green = Color3.fromRGB(55, 255, 110),
    Blue = Color3.fromRGB(50, 220, 255),
    Pink = Color3.fromRGB(255, 65, 200),
    Crimson = Color3.fromRGB(150, 25, 45),
    White = Color3.fromRGB(240, 245, 240),
    Grey = Color3.fromRGB(145, 160, 150)
}

local function create(class, props, parent)
    local obj = Instance.new(class)
    for property, value in pairs(props) do
        obj[property] = value
    end
    obj.Parent = parent
    return obj
end

local function round(obj, radius)
    create("UICorner", {
        CornerRadius = UDim.new(0, radius or 8)
    }, obj)
end

local function outline(obj, color)
    create("UIStroke", {
        Color = color or Theme.Pink,
        Thickness = 1,
        Transparency = 0.2
    }, obj)
end

local function label(parent, text, size, position, fontSize)
    return create("TextLabel", {
        Size = size,
        Position = position,
        BackgroundTransparency = 1,
        Text = text,
        TextColor3 = Theme.White,
        TextSize = fontSize or 14,
        Font = Enum.Font.GothamBold,
        TextWrapped = true
    }, parent)
end

local function button(parent, text, position, size)
    local b = create("TextButton", {
        Size = size or UDim2.new(1, -12, 0, 36),
        Position = position or UDim2.new(),
        BackgroundColor3 = Color3.fromRGB(25, 48, 33),
        Text = text,
        TextColor3 = Theme.White,
        TextSize = 13,
        Font = Enum.Font.GothamBold,
        AutoButtonColor = true
    }, parent)

    round(b, 7)
    outline(b, Theme.Pink)

    return b
end

-- GUI ROOT

local Gui = create("ScreenGui", {
    Name = "NOX_RIVALS",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, PlayerGui)

local Main = create("Frame", {
    Size = UDim2.fromOffset(650, 430),
    Position = UDim2.new(0.5, -325, 0.5, -215),
    BackgroundColor3 = Theme.Background,
    BorderSizePixel = 0
}, Gui)

round(Main, 12)
outline(Main, Theme.Pink)

-- DRAGGING

local dragging = false
local dragStart
local startPosition

local Header = create("Frame", {
    Size = UDim2.new(1, 0, 0, 55),
    BackgroundColor3 = Theme.Panel,
    BorderSizePixel = 0
}, Main)

round(Header, 12)

label(
    Header,
    "NØX HUB  |  RIVALS EDITION",
    UDim2.new(0.8, 0, 1, 0),
    UDim2.fromOffset(15, 0),
    19
)

local Close = button(
    Header,
    "X",
    UDim2.new(1, -45, 0, 10),
    UDim2.fromOffset(32, 32)
)

Close.MouseButton1Click:Connect(function()
    Main.Visible = false
end)

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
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

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- NAVIGATION

local Sidebar = create("Frame", {
    Position = UDim2.fromOffset(10, 65),
    Size = UDim2.fromOffset(155, 350),
    BackgroundColor3 = Theme.Panel,
    BorderSizePixel = 0
}, Main)

round(Sidebar, 8)

local Content = create("Frame", {
    Position = UDim2.fromOffset(175, 65),
    Size = UDim2.fromOffset(465, 350),
    BackgroundColor3 = Theme.Panel,
    BorderSizePixel = 0
}, Main)

round(Content, 8)

local pages = {}

local function newPage(name)
    local page = create("ScrollingFrame", {
        Name = name,
        Size = UDim2.new(1, -16, 1, -16),
        Position = UDim2.fromOffset(8, 8),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false
    }, Content)

    create("UIListLayout", {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder
    }, page)

    pages[name] = page
    return page
end

local function heading(parent, text)
    return label(
        parent,
        text,
        UDim2.new(1, -10, 0, 35),
        UDim2.new(),
        17
    )
end

local function showPage(name)
    for pageName, page in pairs(pages) do
        page.Visible = pageName == name
    end
end

local function nav(name)
    local b = button(
        Sidebar,
        name,
        UDim2.fromOffset(6, 0),
        UDim2.new(1, -12, 0, 38)
    )

    b.MouseButton1Click:Connect(function()
        showPage(name)
    end)

    return b
end

-- PAGE 1: COSMETIC PREVIEW

local Preview = newPage("Cosmetics")

heading(Preview, "ASSAULT RIFLE COSMETIC PREVIEW")

local Viewport = create("ViewportFrame", {
    Size = UDim2.new(1, -10, 0, 180),
    BackgroundColor3 = Color3.fromRGB(5, 12, 8),
    BorderSizePixel = 0
}, Preview)

round(Viewport, 8)

local World = Instance.new("WorldModel")
World.Parent = Viewport

local Camera = Instance.new("Camera")
Camera.Parent = Viewport
Viewport.CurrentCamera = Camera

Camera.CFrame = CFrame.lookAt(
    Vector3.new(5, 3, 7),
    Vector3.new(0, 0, 0)
)

local function part(parent, name, size, position, color, material)
    local p = Instance.new("Part")
    p.Name = name
    p.Size = size
    p.Position = position
    p.Anchored = true
    p.CanCollide = false
    p.Color = color
    p.Material = material or Enum.Material.SmoothPlastic
    p.Parent = parent
    return p
end

local rifle

local function buildRifle(color, material)
    World:ClearAllChildren()

    rifle = Instance.new("Model")
    rifle.Name = "AssaultRiflePreview"
    rifle.Parent = World

    part(
        rifle, "Receiver",
        Vector3.new(3, 0.55, 0.65),
        Vector3.new(0, 0, 0),
        color, material
    )

    part(
        rifle, "Barrel",
        Vector3.new(2.5, 0.18, 0.18),
        Vector3.new(2.3, 0.05, 0),
        Color3.fromRGB(55, 55, 55)
    )

    part(
        rifle, "Stock",
        Vector3.new(1.2, 0.4, 0.4),
        Vector3.new(-2, 0, 0),
        color, material
    )

    part(
        rifle, "Grip",
        Vector3.new(0.4, 0.9, 0.4),
        Vector3.new(-0.3, -0.6, 0),
        Color3.fromRGB(35, 35, 35)
    )

    part(
        rifle, "Magazine",
        Vector3.new(0.55, 1, 0.45),
        Vector3.new(0.5, -0.65, 0),
        color, material
    )

    part(
        rifle, "Sight",
        Vector3.new(0.4, 0.25, 0.35),
        Vector3.new(0, 0.4, 0),
        Color3.fromRGB(25, 25, 25)
    )
end

local skins = {
    ["Classic"] = {
        Color3.fromRGB(80, 85, 75),
        Enum.Material.SmoothPlastic
    },

    ["Crimson"] = {
        Color3.fromRGB(190, 25, 45),
        Enum.Material.SmoothPlastic
    },

    ["Neon Blue"] = {
        Color3.fromRGB(20, 160, 255),
        Enum.Material.Neon
    },

    ["Toxic Green"] = {
        Color3.fromRGB(45, 255, 90),
        Enum.Material.Neon
    },

    ["Gold"] = {
        Color3.fromRGB(230, 180, 45),
        Enum.Material.Metal
    },

    ["Shadow"] = {
        Color3.fromRGB(25, 25, 30),
        Enum.Material.Metal
    },

    ["Pink"] = {
        Color3.fromRGB(255, 65, 190),
        Enum.Material.Neon
    }
}

local selectedSkin = "Classic"

local skinInfo = label(
    Preview,
    "Selected: Classic",
    UDim2.new(1, -10, 0, 28),
    UDim2.new(),
    13
)

for skinName, skinData in pairs(skins) do
    local b = button(Preview, "Select " .. skinName)

    b.MouseButton1Click:Connect(function()
        selectedSkin = skinName

        buildRifle(
            skinData[1],
            skinData[2]
        )

        skinInfo.Text = "Selected: " .. skinName
    end)
end

buildRifle(
    skins.Classic[1],
    skins.Classic[2]
)

-- PAGE 2: LOCAL SOUND PLAYER

local SoundPage = newPage("Sound Player")

heading(SoundPage, "LOCAL SOUND PLAYER")

label(
    SoundPage,
    "Enter an audio asset ID that you own or are authorized to use.",
    UDim2.new(1, -10, 0, 40),
    UDim2.new(),
    12
)

local SoundInput = create("TextBox", {
    Size = UDim2.new(1, -10, 0, 38),
    BackgroundColor3 = Color3.fromRGB(25, 40, 30),
    TextColor3 = Theme.White,
    PlaceholderText = "Audio asset ID",
    PlaceholderColor3 = Theme.Grey,
    Text = "",
    TextSize = 14,
    Font = Enum.Font.Gotham,
    ClearTextOnFocus = false
}, SoundPage)

round(SoundInput, 7)
outline(SoundInput, Theme.Blue)

local sound = Instance.new("Sound")
sound.Name = "NOXLocalPreview"
sound.Volume = 0.7
sound.Parent = PlayerGui

local SoundStatus = label(
    SoundPage,
    "Status: Waiting for audio",
    UDim2.new(1, -10, 0, 28),
    UDim2.new(),
    12
)

local Play = button(SoundPage, "PLAY SOUND")
local Stop = button(SoundPage, "STOP SOUND")

Play.MouseButton1Click:Connect(function()
    local id = SoundInput.Text:match("%d+")

    if not id then
        SoundStatus.Text = "Status: Enter a valid numeric asset ID"
        return
    end

    sound:Stop()
    sound.SoundId = "rbxassetid://" .. id

    local success = pcall(function()
        sound:Play()
    end)

    if success then
        SoundStatus.Text = "Status: Preview requested"
    else
        SoundStatus.Text = "Status: Could not play audio"
    end
end)

Stop.MouseButton1Click:Connect(function()
    sound:Stop()
    SoundStatus.Text = "Status: Stopped"
end)

-- PAGE 3: COMMAND DIRECTORY

local Commands = newPage("Commands")

heading(Commands, "COMMAND DIRECTORY")

local commandList = {
    ["/help"] = "Show available commands.",
    ["/menu"] = "Open the main menu.",
    ["/code"] = "Start a coding task.",
    ["/debug"] = "Investigate a code error.",
    ["/explain"] = "Explain a programming concept.",
    ["/optimize"] = "Review performance.",
    ["/review"] = "Review source code.",
    ["/build"] = "Plan a new project.",
    ["/status"] = "Show project status.",
    ["/reset"] = "Reset local GUI settings."
}

local Search = create("TextBox", {
    Size = UDim2.new(1, -10, 0, 38),
    BackgroundColor3 = Color3.fromRGB(25, 40, 30),
    TextColor3 = Theme.White,
    PlaceholderText = "Search commands...",
    Text = "",
    ClearTextOnFocus = false,
    Font = Enum.Font.Gotham,
    TextSize = 13
}, Commands)

round(Search, 7)

local Description = label(
    Commands,
    "Select a command to see its description.",
    UDim2.new(1, -10, 0, 45),
    UDim2.new(),
    12
)

local commandButtons = {}

local function refreshCommands()
    for name, b in pairs(commandButtons) do
        b:Destroy()
        commandButtons[name] = nil
    end

    for name, desc in pairs(commandList) do
        if name:lower():find(Search.Text:lower(), 1, true) then
            local b = button(Commands, name)

            commandButtons[name] = b

            b.MouseButton1Click:Connect(function()
                Description.Text = name .. " - " .. desc
            end)
        end
    end
end

Search:GetPropertyChangedSignal("Text"):Connect(refreshCommands)
refreshCommands()

-- PAGE 4: SETTINGS

local Settings = newPage("Settings")

heading(Settings, "SETTINGS")

local visibility = button(Settings, "Hide GUI")

visibility.MouseButton1Click:Connect(function()
    Main.Visible = false
end)

local reset = button(Settings, "Reset Preview")

reset.MouseButton1Click:Connect(function()
    selectedSkin = "Classic"

    buildRifle(
        skins.Classic[1],
        skins.Classic[2]
    )

    skinInfo.Text = "Selected: Classic"
end)

local info = label(
    Settings,
    "NØX HUB v1.0.0\nRight Shift: Toggle GUI\nLocal preview only.",
    UDim2.new(1, -10, 0, 75),
    UDim2.new(),
    13
)

-- NAV BUTTONS

nav("Cosmetics")
nav("Sound Player")
nav("Commands")
nav("Settings")

showPage("Cosmetics")

-- RIGHT SHIFT TOGGLE

UserInputService.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.RightShift then
        Main.Visible = not Main.Visible
    end
end)

print("[NØX HUB] RIVALS Edition loaded.")
