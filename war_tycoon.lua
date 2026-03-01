local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Fahd Hub | War Tycoon Pro 🎖️",
   LoadingTitle = "جاري تحميل سكربت فهد...",
   LoadingSubtitle = "بواسطة فهد",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "FahdScripts",
      FileName = "WarTycoon"
   }
})

-- قسم المزارع (Auto Farm)
local FarmTab = Window:CreateTab("المزارع التلقائية 🚜", 4483362458)

FarmTab:CreateToggle({
   Name = "Auto Collect (تجميع الأموال)",
   CurrentValue = false,
   Callback = function(Value)
      _G.Collect = Value
      spawn(function()
         while _G.Collect do
            task.wait(1)
            pcall(function()
               local collector = workspace.Tycoons[game.Players.LocalPlayer.Team.Name].Essentials.Collector.Handle
               firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, collector, 0)
               firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, collector, 1)
            end)
         end
      end)
   end,
})

FarmTab:CreateToggle({
   Name = "Auto Steal Oil (سرقة البراميل تلقائياً)",
   CurrentValue = false,
   Callback = function(Value)
      _G.AutoOil = Value
      spawn(function()
         while _G.AutoOil do
            task.wait(1)
            pcall(function()
               for _, v in pairs(workspace.OilSilos:GetChildren()) do
                  if v:FindFirstChild("CollectPrompt") then
                     fireproximityprompt(v.CollectPrompt)
                  end
               end
            end)
         end
      end)
   end,
})

-- قسم القتال (Combat & Aimbot)
local CombatTab = Window:CreateTab("القتال والأيم بوت 🔫", 4483362458)

CombatTab:CreateButton({
   Name = "Aimbot (تفعيل الأيم بوت)",
   Callback = function()
      -- كود أيم بوت بسيط يركز على أقرب لاعب
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Exunys/Aimbot-V2/main/Resources/Scripts/Main.lua"))()
      Rayfield:Notify({Title = "Fahd Hub", Content = "تم تفعيل الأيم بوت بنجاح!", Duration = 5})
   end,
})

-- قسم الحركة (Movement)
local MoveTab = Window:CreateTab("الحركة والطيران ✈️", 4483362458)

MoveTab:CreateToggle({
   Name = "Fly (الطيران)",
   CurrentValue = false,
   Callback = function(Value)
      if Value then
         loadstring(game:HttpGet("https://raw.githubusercontent.com/XNEOFF/FlyGuiV3/main/FlyGuiV3.lua"))()
      else
         -- لإغلاق الطيران تحتاج لإعادة تشغيل السكربت أو استخدام زر الإغلاق في قائمة الطيران
      end
   end,
})

MoveTab:CreateSlider({
   Name = "Speed (السرعة)",
   Range = {16, 300},
   Increment = 1,
   Suffix = "Speed",
   CurrentValue = 16,
   Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
   end,
})

-- قسم الحقوق
local CreditsTab = Window:CreateTab("الحقوق 📜", 4483362458)
CreditsTab:CreateLabel("صنع بواسطة المطور: فهد")
