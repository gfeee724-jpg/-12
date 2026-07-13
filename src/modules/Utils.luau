-- Utils.luau
-- Helper functions: tween wrapper, quick instance builders, UI element convenience

local TweenService = game:GetService("TweenService")
local Utils = {}

-- Tween wrapper
function Utils.Tween(instance, props, info)
    info = info or {Time = 0.2, Style = Enum.EasingStyle.Quad, Direction = Enum.EasingDirection.Out}
    local tweenInfo = TweenInfo.new(info.Time or 0.2, info.Style or Enum.EasingStyle.Quad, info.Direction or Enum.EasingDirection.Out)
    local tween = TweenService:Create(instance, tweenInfo, props)
    tween:Play()
    return tween
end

-- Quick creation helper
function Utils.New(className, props)
    local inst = Instance.new(className)
    if props then
        for k,v in pairs(props) do
            pcall(function() inst[k] = v end)
        end
    end
    return inst
end

-- Apply rounded corners
function Utils.AddCorner(parent, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = radius or UDim.new(0, 8)
    corner.Parent = parent
    return corner
end

-- Add stroke
function Utils.AddStroke(parent, color, thickness, transparency)
    local stroke = Instance.new("UIStroke")
    stroke.Color = color or Color3.new(1,1,1)
    stroke.Thickness = thickness or 1
    stroke.Transparency = transparency or 0.94
    stroke.Parent = parent
    return stroke
end

-- Add gradient subtle
function Utils.AddGradient(parent, color1, color2, rotation)
    local g = Instance.new("UIGradient")
    g.Color = ColorSequence.new(color1 or Color3.new(1,1,1), color2 or Color3.new(0.9,0.9,0.9))
    g.Rotation = rotation or 90
    g.Parent = parent
    return g
end

-- Simple shadow (Frame behind)
function Utils.AddShadow(parent)
    local shadow = Instance.new("Frame")
    shadow.Name = "_shadow"
    shadow.AnchorPoint = Vector2.new(0.5,0.5)
    shadow.Position = UDim2.new(0.5,0.5,0.5,0)
    shadow.Size = UDim2.new(1,12,1,12)
    shadow.BackgroundColor3 = Color3.new(0,0,0)
    shadow.BackgroundTransparency = 0.45
    shadow.ZIndex = parent.ZIndex - 1
    shadow.Parent = parent
    Utils.AddCorner(shadow, UDim.new(0, 12))
    return shadow
end

return Utils
