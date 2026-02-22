local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "SS Sploit",
   LoadingTitle = "SS Sploit",
   LoadingSubtitle = "by Claude and Kinsel",
   ConfigurationSaving = {
      Enabled = false,
   },
   Discord = {
      Enabled = false,
   },
   KeySystem = false,
})

-- ╔══════════════════════════════╗
-- ║            MAIN              ║
-- ╚══════════════════════════════╝
local MainTab = Window:CreateTab("Main", 4483362458)

MainTab:CreateSlider({
   Name = "Speed",
   Range = {16, 500},
   Increment = 1,
   CurrentValue = 16,
   Flag = "SpeedSlider",
   Callback = function(Value)
      local player = game.Players.LocalPlayer
      if player.Character and player.Character:FindFirstChild("Humanoid") thenl
         player.Character.Humanoid.WalkSpeed = Value
      end
   end,
})

MainTab:CreateSlider({
   Name = "Jump Power",
   Range = {50, 500},
   Increment = 1,
   CurrentValue = 50,
   Flag = "JumpSlider",
   Callback = function(Value)
      local player = game.Players.LocalPlayer
      if player.Character and player.Character:FindFirstChild("Humanoid") then
         player.Character.Humanoid.JumpPower = Value
      end
   end,
})

MainTab:CreateSlider({
   Name = "Gravity",
   Range = {0, 196},
   Increment = 1,
   CurrentValue = 196,
   Flag = "GravitySlider",
   Callback = function(Value)
      workspace.Gravity = Value
   end,
})

local noclipEnabled = false
local noclipConnection

MainTab:CreateToggle({
   Name = "Noclip",
   CurrentValue = false,
   Flag = "NoclipToggle",
   Callback = function(Value)
      noclipEnabled = Value
      if noclipEnabled then
         noclipConnection = game:GetService("RunService").Stepped:Connect(function()
            local player = game.Players.LocalPlayer
            if player.Character then
               for _, part in pairs(player.Character:GetDescendants()) do
                  if part:IsA("BasePart") then
                     part.CanCollide = false
                  end
               end
            end
         end)
      else
         if noclipConnection then
            noclipConnection:Disconnect()
            noclipConnection = nil
         end
         local player = game.Players.LocalPlayer
         if player.Character then
            for _, part in pairs(player.Character:GetDescendants()) do
               if part:IsA("BasePart") then
                  part.CanCollide = true
               end
            end
         end
      end
   end,
})

local swimEnabled = false
local swimConnection

MainTab:CreateToggle({
   Name = "Swim",
   CurrentValue = false,
   Flag = "SwimToggle",
   Callback = function(Value)
      swimEnabled = Value
      local player = game.Players.LocalPlayer
      local character = player.Character
      if swimEnabled then
         if character and character:FindFirstChild("Humanoid") then
            character.Humanoid.PlatformStand = true
         end
         swimConnection = game:GetService("RunService").RenderStepped:Connect(function()
            character = player.Character
            if character and character:FindFirstChildOfClass("Humanoid") then
               local hrp = character:FindFirstChild("HumanoidRootPart")
               local uis = game:GetService("UserInputService")
               if hrp then
                  local vel = Vector3.new(0, 0, 0)
                  if uis:IsKeyDown(Enum.KeyCode.W) then vel = vel + workspace.CurrentCamera.CFrame.LookVector * 2 end
                  if uis:IsKeyDown(Enum.KeyCode.S) then vel = vel - workspace.CurrentCamera.CFrame.LookVector * 2 end
                  if uis:IsKeyDown(Enum.KeyCode.A) then vel = vel - workspace.CurrentCamera.CFrame.RightVector * 2 end
                  if uis:IsKeyDown(Enum.KeyCode.D) then vel = vel + workspace.CurrentCamera.CFrame.RightVector * 2 end
                  if uis:IsKeyDown(Enum.KeyCode.Space) then vel = vel + Vector3.new(0, 2, 0) end
                  if uis:IsKeyDown(Enum.KeyCode.LeftShift) then vel = vel - Vector3.new(0, 2, 0) end
                  hrp.Velocity = vel * 3
               end
            end
         end)
      else
         if swimConnection then
            swimConnection:Disconnect()
            swimConnection = nil
         end
         if character and character:FindFirstChild("Humanoid") then
            character.Humanoid.PlatformStand = false
         end
      end
   end,
})

local floatEnabled = false
local floatConnection

MainTab:CreateToggle({
   Name = "Float",
   CurrentValue = false,
   Flag = "FloatToggle",
   Callback = function(Value)
      floatEnabled = Value
      local player = game.Players.LocalPlayer
      local character = player.Character
      if floatEnabled then
         floatConnection = game:GetService("RunService").RenderStepped:Connect(function()
            character = player.Character
            if character then
               local hrp = character:FindFirstChild("HumanoidRootPart")
               if hrp then
                  hrp.Velocity = Vector3.new(hrp.Velocity.X, 0, hrp.Velocity.Z)
                  hrp.CFrame = hrp.CFrame + Vector3.new(0, 0.1, 0)
               end
            end
         end)
      else
         if floatConnection then
            floatConnection:Disconnect()
            floatConnection = nil
         end
      end
   end,
})

MainTab:CreateButton({
   Name = "Rejoin",
   Callback = function()
      local TeleportService = game:GetService("TeleportService")
      TeleportService:Teleport(game.PlaceId, game.Players.LocalPlayer)
   end,
})

-- ╔══════════════════════════════╗
-- ║        CLIENT SIDED          ║
-- ╚══════════════════════════════╝
local ClientTab = Window:CreateTab("Client-Sided", 4483362458)

local tacoAmount = 1
ClientTab:CreateSlider({
   Name = "Quantidade de Tacos",
   Range = {1, 50},
   Increment = 1,
   CurrentValue = 1,
   Flag = "TacoSlider",
   Callback = function(Value)
      tacoAmount = Value
   end,
})

ClientTab:CreateButton({
   Name = "Spam Tacos",
   Callback = function()
      local player = game.Players.LocalPlayer
      local character = player.Character
      if not character then return end
      local hrp = character:FindFirstChild("HumanoidRootPart")
      if not hrp then return end
      for i = 1, tacoAmount do
         task.spawn(function()
            local success, result = pcall(function()
               return game:GetService("InsertService"):LoadAsset(48158802)
            end)
            if success and result then
               result.Parent = workspace
               local primary = result.PrimaryPart or result:FindFirstChildOfClass("BasePart")
               if primary then
                  result:SetPrimaryPartCFrame(CFrame.new(
                     hrp.Position + Vector3.new(math.random(-10,10), math.random(3,8), math.random(-10,10))
                  ))
               end
               game:GetService("Debris"):AddItem(result, 10)
            else
               local model = Instance.new("Model")
               model.Name = "Taco"
               local body = Instance.new("Part")
               body.Size = Vector3.new(1.5, 0.3, 1)
               body.BrickColor = BrickColor.new("Bright yellow")
               body.Position = hrp.Position + Vector3.new(math.random(-10,10), math.random(3,8), math.random(-10,10))
               body.Parent = model
               model.PrimaryPart = body
               model.Parent = workspace
               game:GetService("Debris"):AddItem(model, 10)
            end
         end)
         task.wait(0.05)
      end
   end,
})

ClientTab:CreateSection("Skybox")

local function setSky(color)
   local lighting = game:GetService("Lighting")
   local sky = lighting:FindFirstChildOfClass("Sky")
   if not sky then
      sky = Instance.new("Sky")
      sky.Parent = lighting
   end
   sky.SkyboxBk = "rbxassetid://1523436941"
   sky.SkyboxDn = "rbxassetid://1523436941"
   sky.SkyboxFt = "rbxassetid://1523436941"
   sky.SkyboxLf = "rbxassetid://1523436941"
   sky.SkyboxRt = "rbxassetid://1523436941"
   sky.SkyboxUp = "rbxassetid://1523436941"
   lighting.OutdoorAmbient = color
   lighting.Ambient = color
   lighting.ColorShift_Top = color
end

ClientTab:CreateButton({
   Name = "🟢 Céu Verde",
   Callback = function() setSky(Color3.fromRGB(0, 180, 0)) end,
})

ClientTab:CreateButton({
   Name = "🟣 Céu Roxo",
   Callback = function() setSky(Color3.fromRGB(128, 0, 200)) end,
})

ClientTab:CreateButton({
   Name = "🔴 Céu Vermelho",
   Callback = function() setSky(Color3.fromRGB(200, 0, 0)) end,
})

ClientTab:CreateButton({
   Name = "🔵 Céu Azul",
   Callback = function() setSky(Color3.fromRGB(0, 80, 255)) end,
})

ClientTab:CreateButton({
   Name = "🟠 Céu Laranja",
   Callback = function() setSky(Color3.fromRGB(255, 120, 0)) end,
})

ClientTab:CreateButton({
   Name = "☁️ Céu Normal",
   Callback = function()
      local lighting = game:GetService("Lighting")
      local sky = lighting:FindFirstChildOfClass("Sky")
      if sky then sky:Destroy() end
      lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
      lighting.Ambient = Color3.fromRGB(0, 0, 0)
      lighting.ColorShift_Top = Color3.fromRGB(0, 0, 0)
   end,
})

ClientTab:CreateSection("Animações Clássicas Roblox")

local function applyAnimation(animId)
   local player = game.Players.LocalPlayer
   local character = player.Character
   if not character then return end
   local humanoid = character:FindFirstChildOfClass("Humanoid")
   if not humanoid then return end
   local anim = Instance.new("Animation")
   anim.AnimationId = animId
   local track = humanoid:LoadAnimation(anim)
   track:Play()
end

ClientTab:CreateButton({
   Name = "Idle Clássico",
   Callback = function() applyAnimation("rbxassetid://180435571") end,
})

ClientTab:CreateButton({
   Name = "Andar Clássico",
   Callback = function() applyAnimation("rbxassetid://180426354") end,
})

ClientTab:CreateButton({
   Name = "Pular Clássico",
   Callback = function() applyAnimation("rbxassetid://125750702") end,
})

ClientTab:CreateButton({
   Name = "Cair Clássico",
   Callback = function() applyAnimation("rbxassetid://180436148") end,
})

ClientTab:CreateButton({
   Name = "Nadar Clássico",
   Callback = function() applyAnimation("rbxassetid://180436334") end,
})

ClientTab:CreateSection("Música")

local currentMusic = nil

ClientTab:CreateButton({
   Name = "▶ Music 1",
   Callback = function()
      if currentMusic then
         currentMusic:Destroy()
         currentMusic = nil
      end
      local sound = Instance.new("Sound")
      sound.SoundId = "rbxassetid://129276852097746"
      sound.Volume = 1
      sound.Looped = true
      sound.Parent = workspace
      sound:Play()
      currentMusic = sound
   end,
})

ClientTab:CreateButton({
   Name = "⏹ Parar Música",
   Callback = function()
      if currentMusic then
         currentMusic:Destroy()
         currentMusic = nil
      end
   end,
})

-- ╔══════════════════════════════╗
-- ║        BROOKHAVEN            ║
-- ╚══════════════════════════════╝
local BrookhavenTab = Window:CreateTab("Brookhaven", 4483362458)

BrookhavenTab:CreateButton({
   Name = "Cartola Hub",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Davi999z/Cartola-Hub/refs/heads/main/Brookhaven", true))()
   end,
})

BrookhavenTab:CreateButton({
   Name = "Coquette Hub",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Cat558-uz/Coquette-/refs/heads/main/coquettee.txt"))()
   end,
})

BrookhavenTab:CreateButton({
   Name = "Lyra Hub",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/kayrus999/Lyrapainel/refs/heads/main/Lyrabrookhaven"))()
   end,
})

BrookhavenTab:CreateButton({
   Name = "Drip Hub",
   Callback = function()
      loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Drip-Hub-Big-Update-plus-universal-update-21150"))()
   end,
})

-- ╔══════════════════════════════╗
-- ║             FE               ║
-- ╚══════════════════════════════╝
local FETab = Window:CreateTab("FE", 4483362458)

FETab:CreateButton({
   Name = "FE Ultimate Trolling Gui",
   Callback = function()
      loadstring(game:HttpGet("https://gist.githubusercontent.com/dark-modz/3e50ce0fdd03713dfbeb1845ee6f52d7/raw/630318908f56a984db9568a89e33eadb7998158a/feutg1", true))()
   end,
})

FETab:CreateButton({
   Name = "FE Goner",
   Callback = function()
      loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-FE-Goner-Scrpit-82044"))()
   end,
})

FETab:CreateButton({
   Name = "FE AK 47 (Just a Baseplate)",
   Callback = function()
      loadstring(game:HttpGet("https://rawscripts.net/raw/UP-Just-a-baseplate.-FE-zenith-AK47-rifle-by-melonscripter-needs-hats-114569"))()
   end,
})

-- ╔══════════════════════════════╗
-- ║          BACKDOOR            ║
-- ╚══════════════════════════════╝
local BackdoorTab = Window:CreateTab("Backdoor", 4483362458)

BackdoorTab:CreateButton({
   Name = "Sheldeloni Backdoor v666",
   Callback = function()
      loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Sheldoni-Backdoor-v666-43336"))()
   end,
})

BackdoorTab:CreateButton({
   Name = "PCBS v4",
   Callback = function()
      loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-PCBS-V3-111727"))()
   end,
})

-- ╔══════════════════════════════╗
-- ║         BLOX FRUIT           ║
-- ╚══════════════════════════════╝
local BloxFruitTab = Window:CreateTab("Blox Fruit", 4483362458)

BloxFruitTab:CreateButton({
   Name = "Redz Hub",
   Callback = function()
      local Settings = { JoinTeam = "Pirates"; Translator = true; }
      loadstring(game:HttpGet("https://raw.githubusercontent.com/tlredz/Scripts/refs/heads/main/main.luau"))(Settings)
   end,
})

BloxFruitTab:CreateButton({
   Name = "HOHO HUB",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/acsu123/HOHO_H/main/Loading_UI"))()
   end,
})

BloxFruitTab:CreateButton({
   Name = "MONSTER Hub",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/giahuy2511-coder/MonsterHub/refs/heads/main/MonsterHub"))()
   end,
})

BloxFruitTab:CreateButton({
   Name = "BLUE X HUB",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Dev-BlueX/BlueX-Hub/refs/heads/main/Main.lua"))()
   end,
})

BloxFruitTab:CreateButton({
   Name = "Nero Hub",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/NeroHubClub/AutoMythicFruitFinder/refs/heads/main/NeroHubFruitFinder"))()
   end,
})

BloxFruitTab:CreateButton({
   Name = "Dragon Hub (Fast Autofarm)",
   Callback = function()
      repeat wait() until game:IsLoaded() and game.Players.LocalPlayer
      getgenv().team = "Pirates"
      loadstring(game:HttpGet("https://raw.githubusercontent.com/dragonhubdev/dragonwitheveryone/refs/heads/main/Main-BF.lua"))()
   end,
})

BloxFruitTab:CreateButton({
   Name = "King Rua Hub",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/shinichi-dz/phucshinyeuem/refs/heads/main/KingRuaHub.lua"))()
   end,
})

-- ╔══════════════════════════════╗
-- ║       MURDER MYSTERY 2       ║
-- ╚══════════════════════════════╝
local MM2Tab = Window:CreateTab("Murder Mystery 2", 4483362458)

MM2Tab:CreateButton({
   Name = "Overdrive Hub",
   Callback = function()
      loadstring(game:HttpGet("https://api.overdrivehub.xyz/v1/auth"))()
   end,
})

MM2Tab:CreateButton({
   Name = "LuminWare Hub (OP Auto Farm)",
   Callback = function()
      loadstring(game:HttpGet('https://pastefy.app/wDoZyWIp/raw'))()
   end,
})

MM2Tab:CreateButton({
   Name = "Speed Glitch",
   Callback = function()
      loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-SpeedGlitch-OP-48479"))()
   end,
})

-- ╔══════════════════════════════╗
-- ║         PRISON LIFE          ║
-- ╚══════════════════════════════╝
local PrisonTab = Window:CreateTab("Prison Life", 4483362458)

PrisonTab:CreateButton({
   Name = "Selenium Hub",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/zenss555a/script/refs/heads/main/Prison-Life.lua", true))()
   end,
})

PrisonTab:CreateButton({
   Name = "Flash Hub",
   Callback = function()
      loadstring(game:HttpGet("https://pandadevelopment.net/virtual/file/6da93390f1d0e855"))()
   end,
})

-- ╔══════════════════════════════╗
-- ║      NATURAL DISASTER        ║
-- ╚══════════════════════════════╝
local NaturalTab = Window:CreateTab("Natural Disaster", 4483362458)

NaturalTab:CreateButton({
   Name = "ApocHub",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/ApocHub/ApocHub/refs/heads/main/ApocHubMain"))()
   end,
})

NaturalTab:CreateButton({
   Name = "AXE Hub",
   Callback = function()
      loadstring(game:HttpGet('https://raw.githubusercontent.com/zeroidxx/axe-hub/refs/heads/main/axehub%20nds.txt'))()
   end,
})

NaturalTab:CreateButton({
   Name = "DD Hub",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/ddario66/Test/refs/heads/main/Nature%20disaster"))()
   end,
})

-- ╔══════════════════════════════╗
-- ║   ESCAPE TSUNAMI BRAINROTS   ║
-- ╚══════════════════════════════╝
local TsunamiTab = Window:CreateTab("Escape Tsunami", 4483362458)

TsunamiTab:CreateButton({
   Name = "GODMODE",
   Callback = function()
      loadstring(game:HttpGet("https://rawscripts.net/raw/Escape-Tsunami-For-Brainrots!-Godmode-script-111955"))()
   end,
})

TsunamiTab:CreateButton({
   Name = "Rat Hub X",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/Ratkinator/RatX/refs/heads/main/Loader.lua", true))()
   end,
})

-- ╔══════════════════════════════╗
-- ║          HACKER              ║
-- ╚══════════════════════════════╝
local HackerTab = Window:CreateTab("Hacker", 4483362458)

HackerTab:CreateButton({
   Name = "G00BYD0LAN (Client-Sided)",
   Callback = function()
      loadstring(game:HttpGet("https://raw.githubusercontent.com/4izikRBX/g00byd0lan-gui-v1/refs/heads/main/g00byd0lan%20gui%20script"))()
   end,
})

-- ╔══════════════════════════════╗
-- ║           EXTRAS             ║
-- ╚══════════════════════════════╝
local ExtrasTab = Window:CreateTab("Extras", 4483362458)

ExtrasTab:CreateButton({
   Name = "✅ Ativar Anti-AFK",
   Callback = function()
      wait(0.5)
      local ba = Instance.new("ScreenGui")
      local ca = Instance.new("TextLabel")
      local da = Instance.new("Frame")
      local _b = Instance.new("TextLabel")
      local ab = Instance.new("TextLabel")

      ba.Parent = game.CoreGui
      ba.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
      ca.Parent = ba
      ca.Active = true
      ca.BackgroundColor3 = Color3.new(0.176471, 0.176471, 0.176471)
      ca.Draggable = true
      ca.Position = UDim2.new(0.698610067, 0, 0.098096624, 0)
      ca.Size = UDim2.new(0, 370, 0, 52)
      ca.Font = Enum.Font.SourceSansSemibold
      ca.Text = "Anti Afk"
      ca.TextColor3 = Color3.new(0, 1, 1)
      ca.TextSize = 22

      da.Parent = ca
      da.BackgroundColor3 = Color3.new(0.196078, 0.196078, 0.196078)
      da.Position = UDim2.new(0, 0, 1.0192306, 0)
      da.Size = UDim2.new(0, 370, 0, 107)

      _b.Parent = da
      _b.BackgroundColor3 = Color3.new(0.176471, 0.176471, 0.176471)
      _b.Position = UDim2.new(0, 0, 0.800455689, 0)
      _b.Size = UDim2.new(0, 370, 0, 21)
      _b.Font = Enum.Font.Arial
      _b.Text = "Made by luca#5432"
      _b.TextColor3 = Color3.new(0, 1, 1)
      _b.TextSize = 20

      ab.Parent = da
      ab.BackgroundColor3 = Color3.new(0.176471, 0.176471, 0.176471)
      ab.Position = UDim2.new(0, 0, 0.158377, 0)
      ab.Size = UDim2.new(0, 370, 0, 44)
      ab.Font = Enum.Font.ArialBold
      ab.Text = "Status: Active"
      ab.TextColor3 = Color3.new(0, 1, 1)
      ab.TextSize = 20

      local bb = ga = game:service'VirtualUser'
      game:service'Players'.LocalPlayer.Idled:connect(function()
         bb:CaptureController()
         bb:ClickButton2(Vector2.new())
         ab.Text = "Roblox tried kicking you but I didn't let them!"
         wait(2)
         ab.Text = "Status: Active"
      end)

      Rayfield:Notify({
         Title = "Anti-AFK",
         Content = "Anti-AFK ativado com sucesso! ✅",
         Duration = 3,
      })
   end,
})

Rayfield:Notify({
   Title = "SS Sploit",
   Content = "Carregado com sucesso! ✅",
   Duration = 5,
})
