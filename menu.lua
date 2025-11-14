--== ULTRA VIP ALL-IN-ONE – MOBILE – SWITCH UI ==--

pcall(function()
    if game.CoreGui:FindFirstChild("UltraVIP_All") then
        game.CoreGui.UltraVIP_All:Destroy()
    end
end)

local CoreGui = game:GetService("CoreGui")
local UIS = game:GetService("UserInputService")

local Gui = Instance.new("ScreenGui")
Gui.Name = "UltraVIP_All"
Gui.Parent = CoreGui

-- Function to create main window
local function CreateMainFrame()
    local F = Instance.new("Frame")
    F.Size = UDim2.new(0, 420, 0, 320)
    F.Position = UDim2.new(0.5, -210, 0.5, -160)
    F.BackgroundColor3 = Color3.fromRGB(20,20,20)
    F.Active = true
    F.Draggable = true
    F.Parent = Gui
    return F
end

local Main = CreateMainFrame()

local function AddTitle(Frame, txt, color)
    local T = Instance.new("TextLabel")
    T.Size = UDim2.new(1,0,0,40)
    T.Position = UDim2.new(0,0,0,0)
    T.BackgroundColor3 = Color3.fromRGB(15,15,15)
    T.Text = txt
    T.TextColor3 = color
    T.TextScaled = true
    T.Parent = Frame
    return T
end

local Title = AddTitle(Main, "ULTRA VIP – ALL UI", Color3.fromRGB(200,255,255))

-- Tab frame
local TabFrame = Instance.new("Frame")
TabFrame.Size = UDim2.new(1,0,0,35)
TabFrame.Position = UDim2.new(0,0,0,45)
TabFrame.BackgroundTransparency = 1
TabFrame.Parent = Main

local function CreateTab(name, xpos)
    local B = Instance.new("TextButton")
    B.Size = UDim2.new(0, 130, 1,0)
    B.Position = UDim2.new(0, xpos,0,0)
    B.BackgroundColor3 = Color3.fromRGB(25,25,25)
    B.Text = name
    B.TextColor3 = Color3.fromRGB(150,200,255)
    B.TextScaled = true
    B.Parent = TabFrame
    return B
end

local btnFPS = CreateTab("FPS Boost",0)
local btnBF = CreateTab("Blox Fruits",140)
local btnMisc = CreateTab("Other",280)

-- Create page
local function NewPage()
    local P = Instance.new("Frame")
    P.Size = UDim2.new(1,-20,1,-95)
    P.Position = UDim2.new(0,10,0,90)
    P.BackgroundColor3 = Color3.fromRGB(15,15,20)
    P.Visible = false
    P.Parent = Main
    return P
end

local PageFPS = NewPage()
local PageBF = NewPage()
local PageMisc = NewPage()

local function ShowPage(p)
    PageFPS.Visible=false
    PageBF.Visible=false
    PageMisc.Visible=false
    p.Visible=true
end

ShowPage(PageFPS)

btnFPS.MouseButton1Click:Connect(function() ShowPage(PageFPS) end)
btnBF.MouseButton1Click:Connect(function() ShowPage(PageBF) end)
btnMisc.MouseButton1Click:Connect(function() ShowPage(PageMisc) end)

-- Button maker
local function MakeBtn(parent,text,callback)
    local B = Instance.new("TextButton")
    B.Size = UDim2.new(1,-20,0,40)
    B.Position = UDim2.new(0,10,0,(#parent:GetChildren())*45)
    B.BackgroundColor3 = Color3.fromRGB(30,30,35)
    B.TextColor3 = Color3.fromRGB(180,255,255)
    B.TextScaled = true
    B.Text=text
    B.Parent = parent
    B.MouseButton1Click:Connect(callback)
end

-- ======================
-- PAGE 1: FPS BOOST
-- ======================
MakeBtn(PageFPS,"Ultra Mobile",function()
    settings().Rendering.QualityLevel=1
    for _,v in pairs(workspace:GetDescendants()) do
        if v:IsA("ParticleEmitter") or v:IsA("Beam") or v:IsA("Trail") then v.Enabled=false end
    end
    pcall(function() setfpscap(60) end)
end)

MakeBtn(PageFPS,"Ultra Max",function()
    settings().Rendering.QualityLevel=1
    for _,v in pairs(workspace:GetDescendants()) do
        if v:IsA("ParticleEmitter") or v:IsA("Beam") or v:IsA("Trail") then v.Enabled=false end
    end
    pcall(function() setfpscap(120) end)
end)

MakeBtn(PageFPS,"Restore Default",function()
    settings().Rendering.QualityLevel=10
    pcall(function() setfpscap(999) end)
end)

-- ======================
-- PAGE 2: BLOX FRUITS
-- ======================
MakeBtn(PageBF,"Auto Farm Level",function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/BloxScripts/AutoLv/main.lua"))()
end)

MakeBtn(PageBF,"Auto Mastery",function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/BloxScripts/Mastery/main.lua"))()
end)

MakeBtn(PageBF,"ESP Players",function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/BloxScripts/ESP/main.lua"))()
end)

MakeBtn(PageBF,"Auto Fruit",function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/BloxScripts/FruitFinder/main.lua"))()
end)

-- ======================
-- PAGE 3: OTHER
-- ======================
MakeBtn(PageMisc,"Anti AFK",function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/ClassicScripts/antiafk/main.lua"))()
end)

MakeBtn(PageMisc,"Fly",function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/ClassicScripts/fly/main.lua"))()
end)

MakeBtn(PageMisc,"Speed Hack",function()
    local h = game.Players.LocalPlayer.Character:FindFirstChild("Humanoid")
    if h then h.WalkSpeed=50 end
end)

MakeBtn(PageMisc,"Jump Hack",function()
    local h = game.Players.LocalPlayer.Character:FindFirstChild("Humanoid")
    if h then h.JumpPower=150 end
end)

-- ======================
-- UI SWITCHER
-- ======================
local SwitchFrame = Instance.new("Frame")
SwitchFrame.Size=UDim2.new(0,400,0,30)
SwitchFrame.Position=UDim2.new(0.5,-200,0,Main.Position.Y.Offset+Main.Size.Y.Offset+10)
SwitchFrame.BackgroundTransparency=0.5
SwitchFrame.BackgroundColor3=Color3.fromRGB(10,10,12)
SwitchFrame.Parent=Gui

local function SwitchButton(name, color, func)
    local B = Instance.new("TextButton")
    B.Size=UDim2.new(0,120,1,0)
    B.Position=UDim2.new(0,(#SwitchFrame:GetChildren()-1)*130,0,0)
    B.BackgroundColor3=color
    B.Text=name
    B.TextColor3=Color3.fromRGB(255,255,255)
    B.TextScaled=true
    B.Parent=SwitchFrame
    B.MouseButton1Click:Connect(func)
end

SwitchButton("Synapse Dark",Color3.fromRGB(20,20,20),function()
    Main.BackgroundColor3=Color3.fromRGB(20,20,20)
    PageFPS.BackgroundColor3=Color3.fromRGB(15,15,20)
    PageBF.BackgroundColor3=Color3.fromRGB(15,15,20)
    PageMisc.BackgroundColor3=Color3.fromRGB(15,15,20)
end)

SwitchButton("Neon",Color3.fromRGB(50,0,255),function()
    Main.BackgroundColor3=Color3.fromRGB(10,10,15)
    PageFPS.BackgroundColor3=Color3.fromRGB(14,14,20)
    PageBF.BackgroundColor3=Color3.fromRGB(14,14,20)
    PageMisc.BackgroundColor3=Color3.fromRGB(14,14,20)
end)

SwitchButton("Minimal iOS",Color3.fromRGB(0,0,0),function()
    Main.BackgroundColor3=Color3.fromRGB(0,0,0)
    PageFPS.BackgroundColor3=Color3.fromRGB(0,0,0)
    PageBF.BackgroundColor3=Color3.fromRGB(0,0,0)
    PageMisc.BackgroundColor3=Color3.fromRGB(0,0,0)
end)