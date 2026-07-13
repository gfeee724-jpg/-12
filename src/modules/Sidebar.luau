-- Sidebar.luau
-- Creates a vertical navigation bar with tabs and animations

local Utils = require(script.Parent:WaitForChild("Utils"))
local Theme = require(script.Parent:WaitForChild("Theme"))

local Sidebar = {}

local Tween = Utils.Tween

function Sidebar.CreateSidebar(opts)
    opts = opts or {}
    local parent = opts.Parent or workspace
    local width = opts.Width or 240
    local tabs = opts.Tabs or {"Tab1","Tab2"}

    local root = Instance.new("Frame")
    root.Name = "Sidebar"
    root.Size = UDim2.new(0, width, 1, 0)
    root.Position = UDim2.new(0, 0, 0, 0)
    root.BackgroundColor3 = Theme.Colors.BackgroundSecondary
    root.Parent = parent

    Utils.AddCorner(root, UDim.new(0,8))
    Utils.AddStroke(root, Theme.Colors.Border, 1, 0.94)

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 8)
    layout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    layout.Parent = root

    local buttons = {}
    local active

    local function setActive(btn)
        if active == btn then return end
        if active then
            Tween(active, {BackgroundColor3 = Theme.Colors.BackgroundSecondary}, Theme.Animation.Hover)
            local leftInd = active:FindFirstChild("LeftInd")
            if leftInd then leftInd.Visible = false end
        end
        active = btn
        Tween(active, {BackgroundColor3 = Color3.fromRGB(40,40,40)}, Theme.Animation.Hover)
        local leftInd = active:FindFirstChild("LeftInd")
        if leftInd then leftInd.Visible = true end
        Sidebar.OnTabChanged:Fire(active.Name)
    end

    -- Create tab buttons
    for i, name in ipairs(tabs) do
        local btn = Instance.new("TextButton")
        btn.Name = name
        btn.Size = UDim2.new(1, -12, 0, 46)
        btn.BackgroundColor3 = Theme.Colors.BackgroundSecondary
        btn.Text = "  "..name
        btn.TextColor3 = Theme.Colors.TextPrimary
        btn.Font = Theme.Font
        btn.TextSize = 15
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.AutoButtonColor = false
        btn.Parent = root

        local leftInd = Instance.new("Frame")
        leftInd.Name = "LeftInd"
        leftInd.Size = UDim2.new(0, 4, 1, -8)
        leftInd.Position = UDim2.new(0, 0, 0, 4)
        leftInd.BackgroundColor3 = Theme.Colors.Accent
        leftInd.Visible = false
        leftInd.Parent = btn

        Utils.AddCorner(btn, UDim.new(0,8))

        btn.MouseEnter:Connect(function()
            Tween(btn, {BackgroundColor3 = Color3.fromRGB(34,34,34)}, Theme.Animation.Hover)
        end)
        btn.MouseLeave:Connect(function()
            if btn ~= active then
                Tween(btn, {BackgroundColor3 = Theme.Colors.BackgroundSecondary}, Theme.Animation.Hover)
            end
        end)
        btn.MouseButton1Click:Connect(function()
            setActive(btn)
        end)

        buttons[name] = btn
    end

    -- default active
    Sidebar = Sidebar or {}
    Sidebar.OnTabChanged = Instance.new("BindableEvent")
    setActive(root:FindFirstChild(tabs[1]))

    return {
        Root = root,
        Buttons = buttons,
        OnTabChanged = Sidebar.OnTabChanged.Event,
    }
end

return Sidebar
