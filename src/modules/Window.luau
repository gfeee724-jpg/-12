-- Window.luau
-- Creates the main centered window, top bar and content container

local Utils = require(script.Parent:WaitForChild("Utils"))
local Theme = require(script.Parent:WaitForChild("Theme"))
local Window = {}

local Tween = Utils.Tween

function Window.CreateWindow(opts)
    opts = opts or {}
    local parent = opts.Parent or workspace
    local width = opts.Size and opts.Size.X.Offset or Theme.Sizes.WindowWidth
    local height = opts.Size and opts.Size.Y.Offset or Theme.Sizes.WindowHeight

    -- Root container
    local root = Utils.New("Frame", {
        Name = "AtheriumRoot",
        Size = UDim2.new(0, width, 0, height),
        Position = opts.Position or UDim2.new(0.5, 0, 0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Theme.Colors.BackgroundPrimary,
        ZIndex = 2,
    })

    root.Parent = parent
    Utils.AddCorner(root, Theme.Sizes.CornerRadius)
    Utils.AddStroke(root, Theme.Colors.Border, 1, 0.94)

    -- Top bar
    local topBar = Utils.New("Frame", {
        Name = "TopBar",
        Size = UDim2.new(1, 0, 0, Theme.Sizes.TopBarHeight),
        BackgroundColor3 = Theme.Colors.BackgroundSecondary,
        Parent = root,
    })
    Utils.AddCorner(topBar, UDim.new(0,8))

    -- Left: logo + title
    local left = Utils.New("Frame", {Name = "Left", Size = UDim2.new(0.6, 0, 1, 0), BackgroundTransparency = 1, Parent = topBar})
    local logo = Utils.New("ImageLabel", {Name = "Logo", Size = UDim2.new(0, 36, 0, 36), Position = UDim2.new(0, 16, 0.5, 0), AnchorPoint = Vector2.new(0,0.5), BackgroundTransparency = 1, Image = "rbxassetid://98669905904811", Parent = left})
    local title = Utils.New("TextLabel", {Name = "Title", Position = UDim2.new(0, 62, 0.5, 0), AnchorPoint = Vector2.new(0,0.5), BackgroundTransparency = 1, Text = "ATHERIUM", Font = Theme.Font, TextSize = 20, TextColor3 = Theme.Colors.TextPrimary, TextXAlignment = Enum.TextXAlignment.Left, Parent = left})
    title.TextTransparency = 0

    -- Right: FPS, Ping, Clock
    local right = Utils.New("Frame", {Name = "RightPanel", Size = UDim2.new(0.4, -16, 1, 0), Position = UDim2.new(1, -12, 0, 0), AnchorPoint = Vector2.new(1,0), BackgroundTransparency = 1, Parent = topBar})

    local fps = Utils.New("TextLabel", {Name = "FPS", Size = UDim2.new(0, 120, 1, 0), Position = UDim2.new(1, -360, 0, 0), BackgroundTransparency = 1, Text = "FPS 0", Font = Theme.Font, TextSize = 14, TextColor3 = Theme.Colors.TextSecondary, Parent = right})
    local ping = Utils.New("TextLabel", {Name = "Ping", Size = UDim2.new(0, 120, 1, 0), Position = UDim2.new(1, -230, 0, 0), BackgroundTransparency = 1, Text = "Ping n/a", Font = Theme.Font, TextSize = 14, TextColor3 = Theme.Colors.TextSecondary, Parent = right})
    local clock = Utils.New("TextLabel", {Name = "Clock", Size = UDim2.new(0, 120, 1, 0), Position = UDim2.new(1, -100, 0, 0), BackgroundTransparency = 1, Text = "00:00:00", Font = Theme.Font, TextSize = 14, TextColor3 = Theme.Colors.TextSecondary, Parent = right})

    -- Main content area
    local content = Utils.New("Frame", {Name = "Content", Size = UDim2.new(1, 0, 1, -Theme.Sizes.TopBarHeight), Position = UDim2.new(0,0,0,Theme.Sizes.TopBarHeight), BackgroundTransparency = 1, Parent = root})

    local sidebarParent = Utils.New("Frame", {Name = "SidebarSpace", Size = UDim2.new(0, Theme.Sizes.SidebarWidth, 1, 0), Position = UDim2.new(0,0,0,0), BackgroundTransparency = 1, Parent = content})

    local contentArea = Utils.New("ScrollingFrame", {Name = "ContentArea", Size = UDim2.new(1, -Theme.Sizes.SidebarWidth, 1, 0), Position = UDim2.new(0, Theme.Sizes.SidebarWidth, 0, 0), ScrollBarThickness = 8, BackgroundTransparency = 1, Parent = content})
    contentArea.CanvasSize = UDim2.new(0,0,0,0)

    -- return components and containers
    return {
        Root = root,
        TopBar = topBar,
        Content = content,
        SidebarSpace = sidebarParent,
        ContentArea = contentArea,
    }
end

function Window.Open(root)
    if not root then return end
    root.AnchorPoint = Vector2.new(0.5,0.5)
    root.Position = UDim2.new(0.5,0,0.5,0)
    root.Size = UDim2.new(0, Theme.Sizes.WindowWidth, 0, Theme.Sizes.WindowHeight)
    root.BackgroundTransparency = 1
    Utils.Tween(root, {BackgroundTransparency = 0}, Theme.Animation.Open)
    Utils.Tween(root, {Size = UDim2.new(0, Theme.Sizes.WindowWidth, 0, Theme.Sizes.WindowHeight)}, Theme.Animation.Open)
end

return Window
