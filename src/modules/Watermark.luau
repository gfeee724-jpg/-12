-- Watermark.luau
-- Floating top-left watermark with status info

local Utils = require(script.Parent:WaitForChild("Utils"))
local Theme = require(script.Parent:WaitForChild("Theme"))

local Watermark = {}

function Watermark.Create(opts)
    opts = opts or {}
    local parent = opts.Parent or workspace

    local root = Instance.new("Frame")
    root.Name = "AtheriumWatermark"
    root.Size = UDim2.new(0, 220, 0, 64)
    root.Position = UDim2.new(0, 16, 0, 16)
    root.BackgroundColor3 = Theme.Colors.Card
    root.BackgroundTransparency = 0
    root.ZIndex = 10
    root.Parent = parent

    Utils.AddCorner(root, UDim.new(0,8))
    Utils.AddStroke(root, Theme.Colors.Border, 1, 0.94)

    local logo = Instance.new("ImageLabel")
    logo.Name = "Logo"
    logo.Size = UDim2.new(0,36,0,36)
    logo.Position = UDim2.new(0,8,0,14)
    logo.BackgroundTransparency = 1
    logo.Image = "rbxassetid://98669905904811"
    logo.Parent = root

    local title = Instance.new("TextLabel")
    title.Name = "Title"
    title.BackgroundTransparency = 1
    title.Position = UDim2.new(0,54,0,8)
    title.Size = UDim2.new(1,-62,0,20)
    title.Font = Theme.Font
    title.Text = "ATHERIUM • MM2"
    title.TextColor3 = Theme.Colors.TextPrimary
    title.TextSize = 14
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.Parent = root

    local status = Instance.new("TextLabel")
    status.Name = "Status"
    status.BackgroundTransparency = 1
    status.Position = UDim2.new(0,54,0,30)
    status.Size = UDim2.new(1,-62,0,18)
    status.Font = Theme.Font
    status.Text = "FPS 0 • Ping n/a • v1.0"
    status.TextColor3 = Theme.Colors.TextSecondary
    status.TextSize = 12
    status.TextXAlignment = Enum.TextXAlignment.Left
    status.Parent = root

    -- live update hook
    spawn(function()
        local fps = 0
        local last = tick()
        local frames = 0
        game:GetService("RunService").RenderStepped:Connect(function()
            frames += 1
            if tick() - last >= 1 then
                fps = frames
                frames = 0
                last = tick()
                status.Text = string.format("FPS %d • Ping n/a • v1.0", fps)
            end
        end)
    end)

    return root
end

return Watermark
