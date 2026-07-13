-- Card.luau
-- Small card component used in the main content area

local Utils = require(script.Parent:WaitForChild("Utils"))
local Theme = require(script.Parent:WaitForChild("Theme"))

local Card = {}

function Card.CreateCard(opts)
    opts = opts or {}
    local parent = opts.Parent or workspace
    local title = opts.Title or "Title"
    local desc = opts.Description or "Description"

    local root = Instance.new("Frame")
    root.Name = "Card"
    root.Size = UDim2.new(1, -40, 0, 140)
    root.BackgroundColor3 = Theme.Colors.Card
    root.BorderSizePixel = 0
    root.Parent = parent

    Utils.AddCorner(root, UDim.new(0,8))
    Utils.AddStroke(root, Theme.Colors.Border, 1, 0.94)

    local header = Instance.new("Frame")
    header.Name = "Header"
    header.Size = UDim2.new(1, 0, 0, 44)
    header.BackgroundTransparency = 1
    header.Parent = root

    local titleLbl = Instance.new("TextLabel")
    titleLbl.Name = "Title"
    titleLbl.BackgroundTransparency = 1
    titleLbl.Position = UDim2.new(0, 16, 0, 8)
    titleLbl.Size = UDim2.new(1, -32, 0, 28)
    titleLbl.Font = Theme.Font
    titleLbl.Text = title
    titleLbl.TextColor3 = Theme.Colors.TextPrimary
    titleLbl.TextSize = 18
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.Parent = header

    local descLbl = Instance.new("TextLabel")
    descLbl.Name = "Description"
    descLbl.BackgroundTransparency = 1
    descLbl.Position = UDim2.new(0, 16, 0, 28)
    descLbl.Size = UDim2.new(1, -32, 0, 16)
    descLbl.Font = Theme.Font
    descLbl.Text = desc
    descLbl.TextColor3 = Theme.Colors.TextSecondary
    descLbl.TextSize = 12
    descLbl.TextXAlignment = Enum.TextXAlignment.Left
    descLbl.Parent = header

    local body = Instance.new("Frame")
    body.Name = "Body"
    body.Size = UDim2.new(1, 0, 1, -52)
    body.Position = UDim2.new(0, 0, 0, 52)
    body.BackgroundTransparency = 1
    body.Parent = root

    return {
        Root = root,
        Header = header,
        Title = titleLbl,
        Description = descLbl,
        Body = body,
    }
end

return Card
