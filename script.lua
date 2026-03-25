print("VOID X PRO MAX - VOIDWARE EDITION")

local plr = game.Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")

local S = {
    theme = Color3.fromRGB(255, 50, 100),
    speed = 16, jump = 50, noclip = false, 
    autoclick = false, autoeat = false, infOxygen = false
}

-- [[ NOTIFY SYSTEM ]]
local function Notify(title, text, color)
    local nFrame = Instance.new("Frame", plr.PlayerGui:FindFirstChildWhichIsA("ScreenGui"))
    nFrame.Size = UDim2.new(0, 220, 0, 65)
    nFrame.Position = UDim2.new(1, 10, 0.7, 0)
    nFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
    nFrame.BackgroundTransparency = 0.2
    Instance.new("UICorner", nFrame).CornerRadius = UDim.new(0, 10)
    local nStroke = Instance.new("UIStroke", nFrame)
    nStroke.Thickness = 2
    nStroke.Color = color or S.theme
    
    local tl = Instance.new("TextLabel", nFrame)
    tl.Size = UDim2.new(1, -20, 0, 25)
    tl.Position = UDim2.new(0, 10, 0, 5)
    tl.Text = "⚡ " .. title:upper()
    tl.TextColor3 = color or S.theme
    tl.Font = Enum.Font.GothamBold
    tl.BackgroundTransparency = 1
    tl.TextXAlignment = Enum.TextXAlignment.Left

    local tx = Instance.new("TextLabel", nFrame)
    tx.Size = UDim2.new(1, -20, 0, 30)
    tx.Position = UDim2.new(0, 10, 0, 30)
    tx.Text = text
    tx.TextColor3 = Color3.new(0.9, 0.9, 0.9)
    tx.Font = Enum.Font.Gotham
    tx.TextSize = 11
    tx.BackgroundTransparency = 1
    tx.TextXAlignment = Enum.TextXAlignment.Left

    nFrame:TweenPosition(UDim2.new(1, -230, 0.7, 0), "Out", "Back", 0.3)
    task.delay(4, function()
        nFrame:TweenPosition(UDim2.new(1, 10, 0.7, 0), "In", "Quad", 0.3)
        task.wait(0.4)
        nFrame:Destroy()
    end)
end

-- [[ GUI ]]
local gui = Instance.new("ScreenGui", plr:WaitForChild("PlayerGui"))
gui.ResetOnSpawn = false

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,520,0,420)
main.Position = UDim2.new(0.5,-260,0.5,-210)
main.BackgroundColor3 = Color3.fromRGB(15,15,15)
Instance.new("UICorner", main).CornerRadius = UDim.new(0,15)
local stroke = Instance.new("UIStroke", main)
stroke.Thickness = 2
stroke.Color = S.theme

local sidebar = Instance.new("Frame", main)
sidebar.Size = UDim2.new(0,120,1,0)
sidebar.BackgroundColor3 = Color3.fromRGB(10,10,10)
Instance.new("UICorner", sidebar)

local content = Instance.new("Frame", main)
content.Size = UDim2.new(1,-125,1,-10)
content.Position = UDim2.new(0,125,0,5)
content.BackgroundTransparency = 1

local function CreateTab(name, y)
    local b = Instance.new("TextButton", sidebar)
    b.Size = UDim2.new(1,-10,0,35)
    b.Position = UDim2.new(0,5,0,y)
    b.Text = name:upper()
    b.BackgroundColor3 = Color3.fromRGB(20,20,20)
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    Instance.new("UICorner", b)
    return b
end

local tabs = {Farm = CreateTab("Farm", 10), Visuals = CreateTab("Visuals", 50), Players = CreateTab("Players", 90), Misc = CreateTab("Misc", 130)}
local pages = {}

for k, _ in pairs(tabs) do
    local p = Instance.new("ScrollingFrame", content)
    p.Size = UDim2.new(1,0,1,0)
    p.CanvasSize = UDim2.new(0,0,0,1000)
    p.BackgroundTransparency = 1
    p.Visible = false
    pages[k] = p
end
pages.Farm.Visible = true

local function AddButton(parent, text, y, callback)
    local b = Instance.new("TextButton", parent)
    b.Size = UDim2.new(0.95,0,0,38)
    b.Position = UDim2.new(0,0,0,y)
    b.Text = text:upper()
    b.BackgroundColor3 = Color3.fromRGB(25,25,25)
    b.TextColor3 = Color3.new(1,1,1)
    b.Font = Enum.Font.GothamBold
    Instance.new("UICorner", b)
    b.MouseButton1Click:Connect(callback)
    return b
end

-- [[ PLAYERS TAB LOGIC ]]
local function UpdatePlayerList()
    for _, v in pairs(pages.Players:GetChildren()) do v:Destroy() end
    local yPos = 0
    for _, p in pairs(game.Players:GetPlayers()) do
        local pb = AddButton(pages.Players, "BRING TO: " .. p.Name, yPos, function()
            local char = p.Character
            if char and char:FindFirstChild("HumanoidRootPart") then
                local count = 0
                for _, item in pairs(workspace:GetDescendants()) do
                    if item:IsA("BasePart") and (item:FindFirstChild("ClickDetector") or item.Name == "Wood" or item.Name == "Stone") then
                        item.CFrame = char.HumanoidRootPart.CFrame
                        count = count + 1
                    end
                end
                Notify("Bring", "Items brought to " .. p.Name, S.theme)
            end
        end)
        yPos = yPos + 45
    end
end

game.Players.PlayerAdded:Connect(UpdatePlayerList)
game.Players.PlayerRemoving:Connect(UpdatePlayerList)
UpdatePlayerList()

-- [[ FARM FUNCTIONS ]]
AddButton(pages.Farm, "Bring to Me", 0, function()
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") and (v:FindFirstChild("ClickDetector") or v.Name == "Wood") then
            v.CFrame = plr.Character.HumanoidRootPart.CFrame
        end
    end
    Notify("Voidware", "All resources brought to you", S.theme)
end)

AddButton(pages.Farm, "Auto Clicker", 45, function(self)
    S.autoclick = not S.autoclick
    self.BackgroundColor3 = S.autoclick and S.theme or Color3.fromRGB(25,25,25)
    task.spawn(function()
        while S.autoclick do
            VirtualUser:Button1Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
            task.wait(0.1)
        end
    end)
end)

-- [[ VISUALS ]]
AddButton(pages.Visuals, "Full Bright", 0, function()
    Lighting.Brightness = 2
    Lighting.ClockTime = 14
    Lighting.GlobalShadows = false
    Notify("Visuals", "Full Bright Enabled", S.theme)
end)

-- [[ TAB SWITCH ]]
for n, b in pairs(tabs) do b.MouseButton1Click:Connect(function() 
    for _, p in pairs(pages) do p.Visible = false end
    pages[n].Visible = true
end) end

Notify("Void X Pro", "Players Tab & Bring All Ready", S.theme)
