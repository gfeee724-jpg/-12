-- Main.local.lua
-- Entry point: assembles the Atherium GUI using modular components

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Require modules (file layout: src/modules/*.luau)
local MODULE_PATH = script:FindFirstAncestor("src") or script.Parent
local modulesFolder = script:FindFirstChild("modules") or script.Parent:FindFirstChild("modules")

local Theme = require(modulesFolder:WaitForChild("Theme"))
local Utils = require(modulesFolder:WaitForChild("Utils"))
local Window = require(modulesFolder:WaitForChild("Window"))
local Sidebar = require(modulesFolder:WaitForChild("Sidebar"))
local Card = require(modulesFolder:WaitForChild("Card"))
local Controls = require(modulesFolder:WaitForChild("Controls"))
local Watermark = require(modulesFolder:WaitForChild("Watermark"))

-- Create ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AtheriumUI"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.Parent = playerGui

-- Create main window
local mainWindow = Window.CreateWindow({
    Parent = screenGui,
    Size = UDim2.new(0, 1200, 0, 720),
    Position = UDim2.new(0.5, 0, 0.5, 0),
})

-- Sidebar
local sidebar = Sidebar.CreateSidebar({
    Parent = mainWindow.Content,
    Width = 240,
    Tabs = {"Dashboard","Combat","Visuals","ESP","Players","Auto Farm","Teleport","Inventory","Misc","Config"}
})

-- Main content area: ScrollingFrame container
local contentArea = mainWindow.Content:FindFirstChild("ContentArea")

-- Populate sample cards for the Dashboard tab
local function populateDashboard()
    contentArea:ClearAllChildren()

    local layout = Instance.new("UIListLayout")
    layout.SortOrder = Enum.SortOrder.Name
    layout.Padding = UDim.new(0, 18)
    layout.Parent = contentArea

    for i = 1, 6 do
        local card = Card.CreateCard({
            Parent = contentArea,
            Title = "Feature "..i,
            Description = "Description for feature "..i,
        })

        -- Add controls inside card
        local togg = Controls.CreateToggle({Parent = card.Body, Label = "Enable Feature"})
        togg.Frame.Position = UDim2.new(0,0,0,8)

        local slider = Controls.CreateSlider({Parent = card.Body, Label = "Strength", Min = 0, Max = 100, Value = 45})
        slider.Frame.Position = UDim2.new(0,0,0,56)

        local btn = Controls.CreateButton({Parent = card.Body, Text = "Apply"})
        btn.Frame.Position = UDim2.new(1,-120,1,-44)
    end
end

populateDashboard()

-- Hook sidebar tab change
sidebar.OnTabChanged:Connect(function(tab)
    if tab == "Dashboard" then
        populateDashboard()
    else
        -- simple placeholder content for other tabs
        contentArea:ClearAllChildren()
        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, -24, 0, 40)
        lbl.Position = UDim2.new(0, 12, 0, 12)
        lbl.BackgroundTransparency = 1
        lbl.Text = tab
        lbl.TextColor3 = Theme.Colors.TextPrimary
        lbl.Font = Enum.Font.Gotham
        lbl.TextSize = 24
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.Parent = contentArea
    end
end)

-- Watermark
local watermark = Watermark.Create({Parent = screenGui})

-- Footer
local footer = Instance.new("Frame")
footer.Size = UDim2.new(1, -40, 0, 28)
footer.Position = UDim2.new(0, 20, 1, -38)
footer.AnchorPoint = Vector2.new(0,1)
footer.BackgroundTransparency = 1
footer.Parent = mainWindow.Content

local footerLabel = Instance.new("TextLabel")
footerLabel.Size = UDim2.new(1,0,1,0)
footerLabel.BackgroundTransparency = 1
footerLabel.Text = "Atherium Premium • Version 1.0 • Roblox Murder Mystery 2"
footerLabel.Font = Enum.Font.Gotham
footerLabel.TextSize = 12
footerLabel.TextColor3 = Theme.Colors.TextSecondary
footerLabel.TextTransparency = 0.1
footerLabel.Parent = footer

-- FPS and clock updates
spawn(function()
    local fpsLabel = mainWindow.TopBar:FindFirstChild("RightPanel"):FindFirstChild("FPS")
    local pingLabel = mainWindow.TopBar:FindFirstChild("RightPanel"):FindFirstChild("Ping")
    local timeLabel = mainWindow.TopBar:FindFirstChild("RightPanel"):FindFirstChild("Clock")

    local last = tick()
    local frames = 0
    RunService.RenderStepped:Connect(function()
        frames += 1
        if tick() - last >= 1 then
            fpsLabel.Text = string.format("FPS %d", frames)
            frames = 0
            last = tick()
        end
    end)

    -- Clock
    while true do
        local t = os.date("*t")
        timeLabel.Text = string.format("%02d:%02d:%02d", t.hour, t.min, t.sec)
        -- Ping approximation (fallback)
        local ok, ping = pcall(function()
            return math.floor(workspace:GetServerTimeNow() % 1000) -- placeholder
        end)
        if ok then
            pingLabel.Text = string.format("Ping %dms", (ping%999))
        else
            pingLabel.Text = "Ping n/a"
        end
        wait(1)
    end
end)

-- Opening animation
Window.Open(mainWindow.Root)

-- Expose API if needed
return {
    ScreenGui = screenGui,
    Window = mainWindow,
    Sidebar = sidebar,
}
