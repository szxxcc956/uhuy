--=== SPEED HUB CUSTOM - RAYFIELD EDITION ===--
-- Versi: 1.0 (Rayfield UI)
-- Support: Escape Tsunami For Brainrot

-- Load Library Rayfield
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- Buat Window
local Window = Rayfield:CreateWindow({
   Name = "Speed Hub | Escape Tsunami",
   Icon = 0,
   LoadingTitle = "Speed Hub",
   LoadingSubtitle = "by " .. game.Players.LocalPlayer.Name,
   Theme = "Default",
   ToggleUIKeybind = "RightShift",
   DisableRayfieldPrompts = false,
   DisableBuildWarnings = false,
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "SpeedHub",
      FileName = "EscapeTsunami"
   },
   Discord = {
      Enabled = false,
      Invite = "noinvitelink",
      RememberJoins = false
   },
   KeySystem = false
})

--=== VARIABEL ===--
local Player = game.Players.LocalPlayer
local Char = Player.Character or Player.CharacterAdded:Wait()
local Root = Char:WaitForChild("HumanoidRootPart")
local Humanoid = Char.Humanoid

-- Base Position
local Spawn = workspace:FindFirstChild("Spawn") or workspace:FindFirstChild("Base")
getgenv().BasePosition = Spawn and Spawn.CFrame or Root.CFrame

-- Options
local Options = {
    AutoFarm = false,
    MinRarity = 1,
    FarmRadius = 200,
    ReturnToBase = true,
    CollectDelay = 0.5,
    AutoBring = false,
    BringRadius = 100,
    WalkSpeed = 16,
    JumpPower = 50,
    FlyMode = false,
    NoClip = false,
    InfiniteJump = false,
    RemoveWalls = false,
    AntiTsunami = false,
    ESPEnabled = false
}

--=== FUNGSI UTILITY ===--
function TweenTo(Position, Speed)
    Speed = Speed or Options.WalkSpeed * 3
    local Tween = game:GetService("TweenService"):Create(
        Root,
        TweenInfo.new((Root.Position - Position).Magnitude / Speed),
        {CFrame = CFrame.new(Position)}
    )
    Tween:Play()
    return Tween
end

function GetRarity(Name)
    Name = Name:lower()
    if Name:find("divine") then return 10
    elseif Name:find("celestial") then return 9
    elseif Name:find("secret") then return 8
    elseif Name:find("cosmic") then return 7
    elseif Name:find("mythical") then return 6
    elseif Name:find("legendary") then return 5
    elseif Name:find("epic") then return 4
    elseif Name:find("rare") then return 3
    elseif Name:find("uncommon") then return 2
    else return 1 end
end

function CollectItem(Item)
    if Item:IsA("Model") then
        for _, Part in pairs(Item:GetDescendants()) do
            if Part:IsA("BasePart") then
                firetouchinterest(Root, Part, 0)
                firetouchinterest(Root, Part, 1)
            end
        end
    else
        firetouchinterest(Root, Item, 0)
        firetouchinterest(Root, Item, 1)
    end
end

--=== NOTIFIKASI ===--
Rayfield:Notify({
   Title = "Speed Hub Loaded",
   Content = "Tekan RightShift untuk buka menu",
   Duration = 3,
})

--=== [TAB FARM] ===--
local FarmTab = Window:CreateTab("Farming", "rbxassetid://4483362458")
local FarmSection = FarmTab:CreateSection("Auto Farm")

-- Toggle Auto Farm
local FarmToggle = FarmTab:CreateToggle({
    Name = "Auto Farm Brainrot",
    CurrentValue = false,
    Flag = "AutoFarm",
    Callback = function(Value)
        Options.AutoFarm = Value
        
        while Options.AutoFarm do
            task.wait(0.3)
            
            local BestItem, BestScore = nil, -1e9
            for _, Obj in pairs(workspace:GetDescendants()) do
                local IsTarget = (Obj:IsA("Model") and Obj:FindFirstChild("Humanoid") and Obj.Name:find("Brainrot")) or
                                (Obj:IsA("Part") and (Obj.Name:find("LuckyBlock") or Obj.Name:find("Lucky Block")))
                
                if IsTarget then
                    local Rarity = GetRarity(Obj.Name)
                    if Rarity >= Options.MinRarity then
                        local Score = (Rarity * 100) - (Root.Position - Obj.Position).Magnitude
                        if Score > BestScore and (Root.Position - Obj.Position).Magnitude < Options.FarmRadius then
                            BestScore, BestItem = Score, Obj
                        end
                    end
                end
            end
            
            if BestItem then
                TweenTo(BestItem.Position)
                task.wait(0.2)
                CollectItem(BestItem)
                task.wait(Options.CollectDelay)
                
                if Options.ReturnToBase then
                    TweenTo(getgenv().BasePosition.Position)
                    task.wait(0.5)
                end
            else
                if Options.ReturnToBase then
                    TweenTo(getgenv().BasePosition.Position)
                end
                task.wait(1)
            end
        end
    end
})

-- Slider Farm Radius
FarmTab:CreateSlider({
    Name = "Farm Radius",
    Range = {50, 500},
    Increment = 10,
    Suffix = "studs",
    CurrentValue = 200,
    Flag = "FarmRadius",
    Callback = function(Value)
        Options.FarmRadius = Value
    end
})

-- Dropdown Rarity
FarmTab:CreateDropdown({
    Name = "Minimum Rarity",
    Options = {"1 Common","2 Uncommon","3 Rare","4 Epic","5 Legendary",
               "6 Mythical","7 Cosmic","8 Secret","9 Celestial","10 Divine"},
    CurrentOption = "1 Common",
    Flag = "MinRarity",
    Callback = function(Option)
        Options.MinRarity = tonumber(Option:sub(1,2))
    end
})

-- Slider Delay
FarmTab:CreateSlider({
    Name = "Collect Delay",
    Range = {0.1, 2},
    Increment = 0.1,
    Suffix = "dtk",
    CurrentValue = 0.5,
    Flag = "CollectDelay",
    Callback = function(Value)
        Options.CollectDelay = Value
    end
})

--=== [TAB BASE] ===--
local BaseTab = Window:CreateTab("Base", "rbxassetid://4483362458")
local BaseSection = BaseTab:CreateSection("Base Settings")

-- Toggle Return to Base
BaseTab:CreateToggle({
    Name = "Return to Base",
    CurrentValue = true,
    Flag = "ReturnToBase",
    Callback = function(Value)
        Options.ReturnToBase = Value
    end
})

-- Button Set Base
BaseTab:CreateButton({
    Name = "Set Base Position",
    Callback = function()
        getgenv().BasePosition = Root.CFrame
        Rayfield:Notify({
            Title = "Base Set",
            Content = "Posisi base tersimpan",
            Duration = 2
        })
    end
})

-- Button Teleport ke Base
BaseTab:CreateButton({
    Name = "Teleport to Base",
    Callback = function()
        TweenTo(getgenv().BasePosition.Position)
    end
})

-- Toggle Auto Collect Money
BaseTab:CreateToggle({
    Name = "Auto Collect Money",
    CurrentValue = false,
    Flag = "AutoMoney",
    Callback = function(Value)
        Options.AutoMoney = Value
        
        while Options.AutoMoney do
            task.wait(2)
            for _, Obj in pairs(workspace:GetDescendants()) do
                if Obj:IsA("BasePart") and (Obj.Name:find("Money") or Obj.Name:find("Coin") or 
                   Obj.BrickColor == BrickColor.new("Bright yellow")) then
                   
                    if (Obj.Position - getgenv().BasePosition.Position).Magnitude < 50 then
                        TweenTo(Obj.Position)
                        task.wait(0.1)
                        firetouchinterest(Root, Obj, 0)
                        firetouchinterest(Root, Obj, 1)
                    end
                end
            end
        end
    end
})

--=== [TAB AUTO BRING] ===--
local BringTab = Window:CreateTab("Bring", "rbxassetid://4483362458")
local BringSection = BringTab:CreateSection("Auto Bring")

-- Toggle Auto Bring
BringTab:CreateToggle({
    Name = "Auto Bring Items",
    CurrentValue = false,
    Flag = "AutoBring",
    Callback = function(Value)
        Options.AutoBring = Value
        
        while Options.AutoBring do
            task.wait(0.2)
            for _, Obj in pairs(workspace:GetDescendants()) do
                local IsTarget = (Obj:IsA("Model") and Obj:FindFirstChild("Humanoid") and Obj.Name:find("Brainrot")) or
                                (Obj:IsA("Part") and (Obj.Name:find("LuckyBlock") or Obj.Name:find("Lucky Block")))
                
                if IsTarget and (Root.Position - Obj.Position).Magnitude < Options.BringRadius then
                    local OldPos = Root.CFrame
                    Root.CFrame = Obj.CFrame * CFrame.new(0, 2, 0)
                    task.wait(0.05)
                    CollectItem(Obj)
                    Root.CFrame = OldPos
                end
            end
        end
    end
})

-- Slider Bring Radius
BringTab:CreateSlider({
    Name = "Bring Radius",
    Range = {10, 500},
    Increment = 10,
    Suffix = "studs",
    CurrentValue = 100,
    Flag = "BringRadius",
    Callback = function(Value)
        Options.BringRadius = Value
    end
})

--=== [TAB MOVEMENT] ===--
local MoveTab = Window:CreateTab("Movement", "rbxassetid://4483362458")
local MoveSection = MoveTab:CreateSection("Player Settings")

-- Slider WalkSpeed
MoveTab:CreateSlider({
    Name = "Walk Speed",
    Range = {16, 500},
    Increment = 5,
    Suffix = "studs/s",
    CurrentValue = 16,
    Flag = "WalkSpeed",
    Callback = function(Value)
        Options.WalkSpeed = Value
        Humanoid.WalkSpeed = Value
    end
})

-- Slider JumpPower
MoveTab:CreateSlider({
    Name = "Jump Power",
    Range = {50, 500},
    Increment = 10,
    Suffix = "",
    CurrentValue = 50,
    Flag = "JumpPower",
    Callback = function(Value)
        Options.JumpPower = Value
        Humanoid.JumpPower = Value
    end
})

-- Toggle Fly Mode
MoveTab:CreateToggle({
    Name = "Fly Mode",
    CurrentValue = false,
    Flag = "FlyMode",
    Callback = function(Value)
        Options.FlyMode = Value
        
        if Value then
            local BV = Instance.new("BodyVelocity")
            BV.Parent = Root
            BV.MaxForce = Vector3.new(4000, 4000, 4000)
            
            spawn(function()
                while Options.FlyMode do
                    task.wait()
                    local MoveDir = Vector3.new(0, 0, 0)
                    local Input = game:GetService("UserInputService")
                    
                    if Input:IsKeyDown(Enum.KeyCode.W) then
                        MoveDir = MoveDir + workspace.CurrentCamera.CFrame.LookVector
                    end
                    if Input:IsKeyDown(Enum.KeyCode.S) then
                        MoveDir = MoveDir - workspace.CurrentCamera.CFrame.LookVector
                    end
                    if Input:IsKeyDown(Enum.KeyCode.A) then
                        MoveDir = MoveDir - workspace.CurrentCamera.CFrame.RightVector
                    end
                    if Input:IsKeyDown(Enum.KeyCode.D) then
                        MoveDir = MoveDir + workspace.CurrentCamera.CFrame.RightVector
                    end
                    if Input:IsKeyDown(Enum.KeyCode.Space) then
                        MoveDir = MoveDir + Vector3.new(0, 1, 0)
                    end
                    if Input:IsKeyDown(Enum.KeyCode.LeftControl) then
                        MoveDir = MoveDir + Vector3.new(0, -1, 0)
                    end
                    
                    BV.Velocity = MoveDir * 50
                end
                BV:Destroy()
            end)
        end
    end
})

-- Toggle NoClip
MoveTab:CreateToggle({
    Name = "NoClip",
    CurrentValue = false,
    Flag = "NoClip",
    Callback = function(Value)
        Options.NoClip = Value
    end
})

-- Toggle Infinite Jump
MoveTab:CreateToggle({
    Name = "Infinite Jump",
    CurrentValue = false,
    Flag = "InfiniteJump",
    Callback = function(Value)
        Options.InfiniteJump = Value
    end
})

-- Jump Handler
game:GetService("UserInputService").JumpRequest:Connect(function()
    if Options.InfiniteJump then
        Humanoid:ChangeState("Jumping")
    end
end)

-- Noclip Handler
game:GetService("RunService").Stepped:Connect(function()
    if Options.NoClip and Char then
        for _, Part in pairs(Char:GetDescendants()) do
            if Part:IsA("BasePart") then
                Part.CanCollide = false
            end
        end
    end
end)

--=== [TAB WORLD] ===--
local WorldTab = Window:CreateTab("World", "rbxassetid://4483362458")
local WorldSection = WorldTab:CreateSection("World Settings")

-- Toggle Anti Tsunami
WorldTab:CreateToggle({
    Name = "Auto Avoid Tsunami",
    CurrentValue = false,
    Flag = "AntiTsunami",
    Callback = function(Value)
        Options.AntiTsunami = Value
        
        while Options.AntiTsunami do
            task.wait(0.5)
            local Water = workspace:FindFirstChild("Water") or workspace:FindFirstChild("Tsunami") or workspace:FindFirstChild("Wave")
            
            if Water and Water:IsA("Part") and (Root.Position - Water.Position).Magnitude < 50 then
                local Safe, Highest = nil, 0
                for _, Obj in pairs(workspace:GetDescendants()) do
                    if Obj:IsA("Part") and Obj.Position.Y > Highest then
                        Highest, Safe = Obj.Position.Y, Obj
                    end
                end
                TweenTo((Safe or Root.Position + Vector3.new(0, 200, 0)).Position + Vector3.new(0, 5, 0))
            end
        end
    end
})

-- Toggle Remove Walls
WorldTab:CreateToggle({
    Name = "Remove Walls/Barriers",
    CurrentValue = false,
    Flag = "RemoveWalls",
    Callback = function(Value)
        Options.RemoveWalls = Value
        
        for _, Obj in pairs(workspace:GetDescendants()) do
            if Obj:IsA("Part") and (Obj.Name:find("Wall") or Obj.Name:find("Barrier") or Obj.Name:find("VIP") or Obj.Name:find("Obstacle")) then
                Obj.CanCollide = not Value
                Obj.Transparency = Value and 0.8 or 0
            end
        end
    end
})

--=== [TAB ESP] ===--
local ESPTab = Window:CreateTab("ESP", "rbxassetid://4483362458")
local ESPSection = ESPTab:CreateSection("ESP Settings")

-- Toggle ESP
ESPTab:CreateToggle({
    Name = "Enable ESP",
    CurrentValue = false,
    Flag = "ESPEnabled",
    Callback = function(Value)
        Options.ESPEnabled = Value
        
        if Value then
            spawn(function()
                while Options.ESPEnabled do
                    for _, Obj in pairs(workspace:GetDescendants()) do
                        if Obj:IsA("Model") and Obj:FindFirstChild("Humanoid") and Obj.Name:find("Brainrot") then
                            if not Obj:FindFirstChild("Highlight") then
                                local Highlight = Instance.new("Highlight")
                                Highlight.Parent = Obj
                                Highlight.FillColor = Color3.new(1, 0, 0)
                                Highlight.FillTransparency = 0.5
                            end
                        end
                    end
                    task.wait(2)
                end
                
                for _, Obj in pairs(workspace:GetDescendants()) do
                    if Obj:IsA("Highlight") then Obj:Destroy() end
                end
            end)
        end
    end
})

--=== [TAB TELEPORT] ===--
local TPTab = Window:CreateTab("Teleport", "rbxassetid://4483362458")
local TPSection = TPTab:CreateSection("Quick Teleport")

-- Button To Base
TPTab:CreateButton({
    Name = "Teleport to Base",
    Callback = function()
        TweenTo(getgenv().BasePosition.Position)
    end
})

-- Button To Safe Zone
TPTab:CreateButton({
    Name = "Teleport to Safe Zone",
    Callback = function()
        local Safe, Highest = nil, 0
        for _, Obj in pairs(workspace:GetDescendants()) do
            if Obj:IsA("Part") and Obj.Position.Y > Highest then
                Highest, Safe = Obj.Position.Y, Obj
            end
        end
        TweenTo((Safe or Root.Position + Vector3.new(0, 200, 0)).Position + Vector3.new(0, 5, 0))
    end
})

-- Button To Spawn
TPTab:CreateButton({
    Name = "Teleport to Spawn",
    Callback = function()
        local Spawn = workspace:FindFirstChild("Spawn") or workspace:FindFirstChild("Base")
        if Spawn then TweenTo(Spawn.Position + Vector3.new(0, 5, 0)) end
    end
})

--=== LOAD CONFIG ===--
Rayfield:LoadConfiguration()