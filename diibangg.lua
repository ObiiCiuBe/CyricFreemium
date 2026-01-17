local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local LocalPlayer = Players.LocalPlayer

-- Biến điều khiển
_G.FastAttack = false

--------------------------------------------------------------------------------
-- 1. TẢI THƯ VIỆN FLUENT
--------------------------------------------------------------------------------
local Fluent = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()

local Window = Fluent:CreateWindow({
    Title = "Cyric Hub Freemiun - Blox Fruit",
    SubTitle = "By BăngDii",
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Acrylic = true, 
    Theme = "Darker",
    MinimizeKey = Enum.KeyCode.RightControl
})

local Tabs = {
    Attack = Window:AddTab({ Title = "Tab Attack", Icon = "sword" }),
    ScriptBnn = Window:AddTab({ Title = "Tab Script Bnn", Icon = "scroll" }),
    Settings = Window:AddTab({ Title = "Tab Setting", Icon = "settings" })
}

local Options = Fluent.Options

--------------------------------------------------------------------------------
-- 2. LOGIC ĐÁNH NHANH (Fast Attack)
--------------------------------------------------------------------------------
task.spawn(function()
    while true do
        if _G.FastAttack then
            pcall(function()
                -- Kiểm tra nếu nhân vật có cầm Tool (Vũ khí)
                local tool = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool")
                if tool then
                    -- Cách 1: Kích hoạt Tool trực tiếp
                    tool:Activate()
                    
                    -- Cách 2: Giả lập click chuột trái (Đảm bảo trúng 99% trong hầu hết các game)
                    VirtualUser:CaptureController()
                    VirtualUser:Button1Down(Vector2.new(100, 100)) -- Tọa độ giả lập không quan trọng
                end
            end)
            -- Đánh khoảng 2 lần / 1 giây (0.5s mỗi lần) như bạn yêu cầu
            task.wait(0.5) 
        else
            task.wait(0.2) -- Giảm tải CPU khi không bật
        end
    end
end)

--------------------------------------------------------------------------------
-- 3. THIẾT LẬP GIAO DIỆN
--------------------------------------------------------------------------------

-- Toggle Đánh Nhanh
local AttackToggle = Tabs.Attack:AddToggle("DiiBangg", {Title = "Click DiiBangg (Fast Attack)", Default = false })
AttackToggle:OnChanged(function()
    _G.FastAttack = Options.DiiBangg.Value
end)

-- Stop Tween (Vẫn giữ nút theo yêu cầu của bạn để dừng các tác vụ khác)
Tabs.Attack:AddButton({
    Title = "Stop All",
    Description = "Dừng tất cả chức năng đang chạy",
    Callback = function()
        _G.FastAttack = false
        Options.DiiBangg:SetValue(false)
        print("Đã dừng mọi hoạt động!")
    end
})

-- Các Tab khác giữ nguyên cấu trúc bạn yêu cầu
Tabs.ScriptBnn:AddButton({
    Title = "Infinite Yield",
    Description = "Admin Commands",
    Callback = function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
    end
})

-- Tab Settings & Auto V4
InterfaceManager:SetLibrary(Fluent)
InterfaceManager:BuildInterfaceSection(Tabs.Settings)

local V4Toggle = Tabs.Settings:AddToggle("AutoV4", {Title = "Auto V4", Default = false })
V4Toggle:OnChanged(function()
    task.spawn(function()
        while Options.AutoV4.Value do
            task.wait(1)
            game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.Y, false, game)
            task.wait(0.1)
            game:GetService("VirtualInputManager"):SendKeyEvent(false, Enum.KeyCode.Y, false, game)
        end
    end)
end)

--------------------------------------------------------------------------------
-- 4. NÚT BẬT TẮT GUI HÌNH TRÒN (CUSTOM)
--------------------------------------------------------------------------------
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "TieuBangToggle"
ScreenGui.Parent = game:GetService("CoreGui")

local ImageButton = Instance.new("ImageButton")
local UICorner = Instance.new("UICorner")

ImageButton.Name = "ToggleButton"
ImageButton.Parent = ScreenGui
ImageButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
-- Vị trí và kích thước đúng như yêu cầu của bạn
ImageButton.Position = UDim2.new(0.10615778, 0, 0.16217947, 0)
ImageButton.Size = UDim2.new(0, 40, 0, 40)
ImageButton.Draggable = true -- Có thể kéo di chuyển
ImageButton.Image = "rbxassetid://18366967733" -- Thay ID ảnh của bạn tại đây

UICorner.CornerRadius = UDim.new(1, 0)
UICorner.Parent = ImageButton

local visible = true
ImageButton.MouseButton1Click:Connect(function()
    visible = not visible
    -- Giả lập bấm phím RightControl để ẩn/hiện Fluent
    game:GetService("VirtualInputManager"):SendKeyEvent(true, Enum.KeyCode.RightControl, false, game)
    game:GetService("VirtualInputManager"):SendKeyEvent(false, Enum.KeyCode.RightControl, false, game)
end)

Window:SelectTab(1)
