-- Controls.luau
-- Toggle, Slider, Dropdown, Button, Keybind implementations

local Utils = require(script.Parent:WaitForChild("Utils"))
local Theme = require(script.Parent:WaitForChild("Theme"))
local Tween = Utils.Tween
local Controls = {}

-- CreateToggle(options) -> {Frame, State (BindableEvent)}
function Controls.CreateToggle(opts)
    opts = opts or {}
    local parent = opts.Parent or workspace
    local label = opts.Label or "Toggle"

    local root = Instance.new("Frame")
    root.Name = "ToggleRow"
    root.Size = UDim2.new(1, -32, 0, 36)
    root.BackgroundTransparency = 1
    root.Parent = parent

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.8, 0, 1, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.Font = Theme.Font
    lbl.TextSize = 14
    lbl.TextColor3 = Theme.Colors.TextPrimary
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = root

    local sw = Instance.new("Frame")
    sw.Name = "Switch"
    sw.Size = UDim2.new(0, 48, 0, 24)
    sw.Position = UDim2.new(1, -56, 0.5, 0)
    sw.AnchorPoint = Vector2.new(1,0.5)
    sw.BackgroundColor3 = Color3.fromRGB(40,40,40)
    sw.Parent = root
    Utils.AddCorner(sw, UDim.new(0, 12))

    local knob = Instance.new("Frame")
    knob.Name = "Knob"
    knob.Size = UDim2.new(0, 20, 0, 20)
    knob.Position = UDim2.new(0, 2, 0.5, 0)
    knob.AnchorPoint = Vector2.new(0,0.5)
    knob.BackgroundColor3 = Color3.fromRGB(230,230,230)
    knob.Parent = sw
    Utils.AddCorner(knob, UDim.new(0, 10))

    local state = false
    local toggleEvent = Instance.new("BindableEvent")

    local function setState(v)
        state = v
        if state then
            Tween(knob, {Position = UDim2.new(1, -22, 0.5, 0)}, {Time=0.14})
            Tween(sw, {BackgroundColor3 = Theme.Colors.Accent}, {Time=0.14})
        else
            Tween(knob, {Position = UDim2.new(0, 2, 0.5, 0)}, {Time=0.14})
            Tween(sw, {BackgroundColor3 = Color3.fromRGB(40,40,40)}, {Time=0.14})
        end
        toggleEvent:Fire(state)
    end

    sw.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 then
            setState(not state)
        end
    end)

    return {Frame = root, Set = setState, OnChange = toggleEvent.Event}
end

-- CreateSlider(options) -> {Frame, Value (BindableEvent)}
function Controls.CreateSlider(opts)
    opts = opts or {}
    local parent = opts.Parent or workspace
    local label = opts.Label or "Slider"
    local min = opts.Min or 0
    local max = opts.Max or 100
    local initial = math.clamp(opts.Value or min, min, max)

    local root = Instance.new("Frame")
    root.Name = "SliderRow"
    root.Size = UDim2.new(1, -32, 0, 48)
    root.BackgroundTransparency = 1
    root.Parent = parent

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.5, 0, 0, 18)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.Font = Theme.Font
    lbl.TextSize = 14
    lbl.TextColor3 = Theme.Colors.TextPrimary
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = root

    local valueLbl = Instance.new("TextLabel")
    valueLbl.Size = UDim2.new(0.2, 0, 0, 18)
    valueLbl.Position = UDim2.new(1, -140, 0, 0)
    valueLbl.AnchorPoint = Vector2.new(1,0)
    valueLbl.BackgroundTransparency = 1
    valueLbl.Text = tostring(initial)
    valueLbl.Font = Theme.Font
    valueLbl.TextSize = 14
    valueLbl.TextColor3 = Theme.Colors.TextSecondary
    valueLbl.TextXAlignment = Enum.TextXAlignment.Right
    valueLbl.Parent = root

    local track = Instance.new("Frame")
    track.Name = "Track"
    track.Size = UDim2.new(0.92, 0, 0, 8)
    track.Position = UDim2.new(0, 16, 0, 22)
    track.BackgroundColor3 = Color3.fromRGB(36,36,36)
    track.Parent = root
    Utils.AddCorner(track, UDim.new(0, 6))

    local fill = Instance.new("Frame")
    fill.Name = "Fill"
    fill.Size = UDim2.new((initial - min)/(max - min), 0, 1, 0)
    fill.BackgroundColor3 = Theme.Colors.Accent
    fill.Parent = track
    Utils.AddCorner(fill, UDim.new(0, 6))

    local thumb = Instance.new("ImageButton")
    thumb.Name = "Thumb"
    thumb.Size = UDim2.new(0, 16, 0, 16)
    thumb.Position = UDim2.new(fill.Size.X.Scale, -8, 0.5, 0)
    thumb.AnchorPoint = Vector2.new(0.5,0.5)
    thumb.BackgroundColor3 = Theme.Colors.Accent
    thumb.Parent = track
    Utils.AddCorner(thumb, UDim.new(0, 8))

    local dragging = false
    local valueEvent = Instance.new("BindableEvent")

    local function setValueFromX(x)
        local absX = math.clamp(x, 0, track.AbsoluteSize.X)
        local t = absX / track.AbsoluteSize.X
        local value = math.floor((min + (max-min)*t)+0.5)
        fill.Size = UDim2.new(t,0,1,0)
        thumb.Position = UDim2.new(t, 0, 0.5, 0)
        valueLbl.Text = tostring(value)
        valueEvent:Fire(value)
    end

    thumb.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
        end
    end)
    thumb.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)

    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local rel = input.Position.X - track.AbsolutePosition.X
            setValueFromX(rel)
        end
    end)

    return {Frame = root, OnChange = valueEvent.Event}
end

-- CreateButton(options)
function Controls.CreateButton(opts)
    opts = opts or {}
    local parent = opts.Parent or workspace
    local txt = opts.Text or "Button"

    local root = Instance.new("Frame")
    root.Name = "ButtonFrame"
    root.Size = UDim2.new(0, 120, 0, 36)
    root.BackgroundTransparency = 1
    root.Parent = parent

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.AnchorPoint = Vector2.new(0,0)
    btn.BackgroundColor3 = Color3.fromRGB(60,60,60)
    btn.Text = txt
    btn.Font = Theme.Font
    btn.TextSize = 14
    btn.TextColor3 = Theme.Colors.TextPrimary
    btn.Parent = root
    Utils.AddCorner(btn, UDim.new(0,8))

    btn.MouseEnter:Connect(function()
        Tween(btn, {BackgroundColor3 = Color3.fromRGB(75,75,75)}, Theme.Animation.Hover)
    end)
    btn.MouseLeave:Connect(function()
        Tween(btn, {BackgroundColor3 = Color3.fromRGB(60,60,60)}, Theme.Animation.Hover)
    end)
    btn.MouseButton1Down:Connect(function()
        Tween(btn, {Size = UDim2.new(0.98,0,0.98,0)}, {Time=0.06})
    end)
    btn.MouseButton1Up:Connect(function()
        Tween(btn, {Size = UDim2.new(1,0,1,0)}, {Time=0.06})
    end)

    return {Frame = root, Button = btn}
end

-- CreateKeybind(options)
function Controls.CreateKeybind(opts)
    opts = opts or {}
    local parent = opts.Parent or workspace
    local label = opts.Label or "Keybind"

    local root = Instance.new("Frame")
    root.Name = "KeybindRow"
    root.Size = UDim2.new(1, -32, 0, 36)
    root.BackgroundTransparency = 1
    root.Parent = parent

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(0.7,0,1,0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.Font = Theme.Font
    lbl.TextSize = 14
    lbl.TextColor3 = Theme.Colors.TextPrimary
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = root

    local keyLbl = Instance.new("TextButton")
    keyLbl.Size = UDim2.new(0, 110, 0, 26)
    keyLbl.Position = UDim2.new(1, -116, 0.5, 0)
    keyLbl.AnchorPoint = Vector2.new(1,0.5)
    keyLbl.BackgroundColor3 = Color3.fromRGB(36,36,36)
    keyLbl.Text = "[ ]"
    keyLbl.Font = Theme.Font
    keyLbl.TextSize = 14
    keyLbl.TextColor3 = Theme.Colors.TextSecondary
    keyLbl.Parent = root
    Utils.AddCorner(keyLbl, UDim.new(0,6))

    local capturing = false
    local currentKey = "None"
    local bindEvent = Instance.new("BindableEvent")

    keyLbl.MouseButton1Click:Connect(function()
        capturing = true
        keyLbl.Text = "Press a key..."
        keyLbl.TextColor3 = Theme.Colors.TextPrimary
    end)

    game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
        if capturing and input.UserInputType == Enum.UserInputType.Keyboard then
            currentKey = input.KeyCode.Name
            keyLbl.Text = "["..currentKey.."]"
            keyLbl.TextColor3 = Theme.Colors.TextSecondary
            capturing = false
            bindEvent:Fire(currentKey)
        end
    end)

    return {Frame = root, OnBind = bindEvent.Event}
end

return Controls
