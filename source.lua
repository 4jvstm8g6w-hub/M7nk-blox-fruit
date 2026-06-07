-- M7nk Blox Fruits Ultimate All-In-One Hub
local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/shlexware/Orion/main/source')))()
local Window = OrionLib:MakeWindow({Name = "M7nk Pro Hub | Blox Fruits", HidePremium = false, SaveConfig = true})
local P = game.Players.LocalPlayer

-- [الزر العائم M7nk]
local ScreenGui = Instance.new("ScreenGui", game:GetService("CoreGui"))
local M7nkButton = Instance.new("TextButton", ScreenGui)
M7nkButton.Size = UDim2.new(0, 80, 0, 40)
M7nkButton.Position = UDim2.new(0.02, 0, 0.4, 0)
M7nkButton.Text = "M7nk"
M7nkButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
M7nkButton.TextColor3 = Color3.new(1, 1, 1)
M7nkButton.Draggable = true
Instance.new("UICorner", M7nkButton).CornerRadius = UDim.new(0, 8)
M7nkButton.MouseButton1Click:Connect(function() OrionLib:ToggleTabControl() end)

-- [رسالة الترحيب]
OrionLib:MakeNotification({Name = "M7nk Pro Hub", Content = "أهلاً M7nk، تم تفعيل نظام السيطرة!", Image = "rbxassetid://4483345998", Time = 5})

_G.Settings = {AutoHit = false, AutoFarm = false, AutoChest = false}

-- 1. تبويب القتال والزراعة
local CombatTab = Window:MakeTab({Name = "القتال والزراعة", Icon = "rbxassetid://4483345998"})
CombatTab:AddToggle({Name = "الضرب التلقائي (Auto Hit)", Callback = function(v) _G.Settings.AutoHit = v end})
CombatTab:AddToggle({Name = "الزراعة التلقائية (Auto Farm)", Callback = function(v) _G.Settings.AutoFarm = v end})

-- 2. تبويب التنقل
local TeleportTab = Window:MakeTab({Name = "قائمة التنقل (Portal)", Icon = "rbxassetid://4483345998"})
local Islands = {"Starter Island", "Jungle", "Desert", "Snow Mountain", "Sky Island"}
for _, IslandName in pairs(Islands) do
    TeleportTab:AddButton({Name = "انتقل إلى: " .. IslandName, Callback = function()
        local target = workspace:FindFirstChild(IslandName) or workspace:FindFirstChild("Islands"):FindFirstChild(IslandName)
        if target then P.Character.HumanoidRootPart.CFrame = target.CFrame + Vector3.new(0, 10, 0) end
    end})
end

-- 3. تبويب الثروة
local MoneyTab = Window:MakeTab({Name = "الثروة (Auto Chest)", Icon = "rbxassetid://4483345998"})
MoneyTab:AddToggle({Name = "جمع الصناديق التلقائي", Callback = function(v) _G.Settings.AutoChest = v end})

-- 4. الخدمات
local MiscTab = Window:MakeTab({Name = "خدمات وأمان", Icon = "rbxassetid://4483345998"})
MiscTab:AddToggle({Name = "سرعة خارقة", Callback = function(v) P.Character.Humanoid.WalkSpeed = v and 100 or 16 end})
MiscTab:AddButton({Name = "إغلاق السكربت نهائياً", Callback = function() ScreenGui:Destroy() OrionLib:Destroy() end})

-- [المحرك الأساسي]
game:GetService("RunService").Heartbeat:Connect(function()
    if _G.Settings.AutoHit then
        local tool = P.Character:FindFirstChildOfClass("Tool")
        if tool then tool:Activate() end
    end
    if _G.Settings.AutoChest then
        for _, chest in pairs(workspace:GetDescendants()) do
            if (chest.Name == "Chest" or chest.Name == "Chest1") and chest:FindFirstChild("Handle") then
                if P.Character and P.Character:FindFirstChild("HumanoidRootPart") then
                    P.Character.HumanoidRootPart.CFrame = chest.Handle.CFrame
                    task.wait(0.3)
                end
            end
        end
    end
end)

OrionLib:Init()
