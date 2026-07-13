-- Theme.luau
-- Centralized colors, sizes and fonts for Atherium UI

local Theme = {}

Theme.Colors = {
    BackgroundPrimary = Color3.fromHex("0D0D0D"),
    BackgroundSecondary = Color3.fromHex("171717"),
    Card = Color3.fromHex("1E1E1E"),
    Accent = Color3.fromHex("E7E7E7"),
    Border = Color3.new(1,1,1), -- will be used with transparency
    TextPrimary = Color3.new(1,1,1),
    TextSecondary = Color3.fromHex("A6A6A6"),
    Shadow = Color3.new(0,0,0),
}

Theme.Sizes = {
    WindowWidth = 1200,
    WindowHeight = 720,
    CornerRadius = UDim.new(0, 10),
    SidebarWidth = 240,
    TopBarHeight = 60,
}

Theme.Font = Enum.Font.Gotham
Theme.Animation = {
    Open = {Time = 0.28, Style = Enum.EasingStyle.Quint, Direction = Enum.EasingDirection.Out},
    Hover = {Time = 0.18, Style = Enum.EasingStyle.Sine, Direction = Enum.EasingDirection.Out},
}

return Theme
