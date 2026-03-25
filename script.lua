-- [[ 💎 BLOXFRUITBOY: ULTIMATE STABLE EDITION 💎 ]] --

local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("BloxFruitBoy | Diamond Edition", "DarkTheme")

-- إنشاء التبويبات
local MainTab = Window:NewTab("Main")
local MainSection = MainTab:NewSection("Auto Systems")

local FruitTab = Window:NewTab("Fruit Snatcher")
local FruitSection = FruitTab:NewSection("Collect Fruits")

-- [1] زر تفعيل صيد الفواكه
FruitSection:NewToggle("Enable Fruit Snatcher", "يجمع الفواكه تلقائياً من الخريطة", function(state)
    getgenv().GoldenFruitCollector = state
    if state then
        startAdvancedSnatcher()
    end
end)

-- [2] زر تفعيل المغناطيس
MainSection:NewToggle("Auto Magnet Farm", "يسحب الأعداء ويضرب تلقائياً", function(state)
    getgenv().AutoFarm = state
    if state then
        startMagnetFarm()
    end
end)

-- [3] التحكم في مسافة المغناطيس
MainSection:NewSlider("Magnet Distance", "حدد المسافة", 150, 10, function(s)
    getgenv().MagnetDistance = s
end)

-- وظيفة صيد الفواكه
function startAdvancedSnatcher()
    task.spawn(function()
        while getgenv().GoldenFruitCollector do
            task.wait(1)
            pcall(function()
                for _, fruit in pairs(game.Workspace:GetChildren()) do
                    if fruit:IsA("Tool") and (string.find(fruit.Name, "Fruit") or string.find(fruit.Name, "Dessert")) then
                        local char = game.Players.LocalPlayer.Character
                        if char and char:FindFirstChild("HumanoidRootPart") and fruit:FindFirstChild("Handle") then
                            char.HumanoidRootPart.CFrame = fruit.Handle.CFrame
                            firetouchinterest(char.HumanoidRootPart, fruit.Handle, 0)
                            firetouchinterest(char.HumanoidRootPart, fruit.Handle, 1)
                        end
                    end
                end
            end)
        end
    end)
end

-- وظيفة المغناطيس والضرب
function startMagnetFarm()
    task.spawn(function()
        while getgenv().AutoFarm do
            task.wait(0.1)
            pcall(function()
                local char = game.Players.LocalPlayer.Character
                for _, v in pairs(game.Workspace.Enemies:GetChildren()) do
                    if v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                        if (v.HumanoidRootPart.Position - char.HumanoidRootPart.Position).Magnitude < (getgenv().MagnetDistance or 50) then
                            v.HumanoidRootPart.CFrame = char.HumanoidRootPart.CFrame * CFrame.new(0, 0, -5)
                            v.HumanoidRootPart.CanCollide = false
                            game:GetService("VirtualUser"):Button1Down(Vector2.new(0,0), game.Workspace.CurrentCamera.CFrame)
                        end
                    end
                end
            end)
        end
    end)
end

warn("🚀 BloxFruitBoy UI Ready!")
