-- ##############################################
-- ⚡ DARK X DELTA ALL-IN-ONE v3.0
-- 🎮 SUPPORT: Arsenal | Fishing | Obby | All Games
-- 🔑 KEY SYSTEM: AUTO-LOAD
-- 💀 DELTA EXECUTOR COMPATIBLE
-- ##############################################

if not game:IsLoaded() then task.wait(2) end
local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

-- ========================
-- DELTA COMPATIBILITY FIX
-- ========================
getgenv().DELTA_MODE = true
local function DeltaNotify(title, desc)
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = title,
        Text = desc,
        Duration = 3,
        Icon = "rbxassetid://4483345998"
    })
end

DeltaNotify("DARK X DELTA", "Loading Universal Script...")

-- ========================
-- UNIVERSAL UI LOADER
-- ========================
local Library = nil
local success, err = pcall(function()
    -- TRY RAYFIELD FIRST (Best for Delta)
    Library = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Rayfield/main/source.lua'))()
end)

if not success then
    -- FALLBACK TO VENYX (Lightweight)
    Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Stefanuk12/Venyx-UI-Library/main/source.lua"))()
end

-- ========================
-- MAIN WINDOW
-- ========================
local Window = Library:CreateWindow({
    Name = "⚡ DARK X DELTA v3.0",
    LoadingTitle = "Loading Universal Hub...",
    LoadingSubtitle = "Detecting Game: " .. game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name,
    ConfigurationSaving = { Enabled = true, FolderName = "DarkXDelta" },
    KeySystem = false, -- Auto unlock biar gak ribet
    KeySettings = {
        Title = "DELTA ACCESS",
        Subtitle = "Access Granted",
        Note = "Delta Executor Detected",
        Key = {"DELTA-ACCESS-2026"}
    }
})

-- ========================
-- 🎮 GAME DETECTION SYSTEM
-- ========================
local GameName = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
local GameTab = Window:CreateTab("🎮 " .. string.sub(GameName, 1, 15))

-- GAME-SPECIFIC FEATURES
if string.find(GameName:lower(), "arsenal") then
    -- ========================
    -- 🔫 ARSENAL FEATURES
    -- ========================
    local ArsenalSection = GameTab:CreateSection("🔫 ARSENAL HACKS")
    
    -- AIMBOT
    ArsenalSection:CreateToggle({
        Name = "🎯 SILENT AIMBOT",
        CurrentValue = false,
        Callback = function(state)
            getgenv().ArsenalAimbot = state
            if state then
                spawn(function()
                    local camera = workspace.CurrentCamera
                    while getgenv().ArsenalAimbot and task.wait() do
                        pcall(function()
                            local closest, dist = nil, math.huge
                            for _, player in pairs(Players:GetPlayers()) do
                                if player ~= LP and player.Character and player.Character:FindFirstChild("Head") then
                                    local headPos, onScreen = camera:WorldToViewportPoint(player.Character.Head.Position)
                                    if onScreen then
                                        local magnitude = (Vector2.new(headPos.X, headPos.Y) - Vector2.new(camera.ViewportSize.X/2, camera.ViewportSize.Y/2)).Magnitude
                                        if magnitude < dist and magnitude < 200 then
                                            dist = magnitude
                                            closest = player.Character.Head
                                        end
                                    end
                                end
                            end
                            if closest then
                                camera.CFrame = CFrame.new(camera.CFrame.Position, closest.Position)
                            end
                        end)
                    end
                end)
            end
        end
    })

    -- ESP
    ArsenalSection:CreateToggle({
        Name = "👁️ WALLHACK ESP",
        CurrentValue = false,
        Callback = function(state)
            getgenv().ArsenalESP = state
            if state then
                for _, player in pairs(Players:GetPlayers()) do
                    if player ~= LP and player.Character then
                        local highlight = Instance.new("Highlight")
                        highlight.FillColor = Color3.fromRGB(255, 0, 0)
                        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                        highlight.Parent = player.Character
                    end
                end
            else
                for _, obj in pairs(workspace:GetChildren()) do
                    if obj:IsA("Highlight") then
                        obj:Destroy()
                    end
                end
            end
        end
    })

    -- INFINITE AMMO
    ArsenalSection:CreateToggle({
        Name = "🔫 INFINITE AMMO",
        CurrentValue = false,
        Callback = function(state)
            getgenv().InfiniteAmmo = state
            if state then
                spawn(function()
                    while getgenv().InfiniteAmmo and task.wait(0.5) do
                        pcall(function()
                            for _, tool in pairs(LP.Character:GetChildren()) do
                                if tool:IsA("Tool") and tool:FindFirstChild("Ammo") then
                                    tool.Ammo.Value = 999
                                end
                            end
                        end)
                    end
                end)
            end
        end
    })

elseif string.find(GameName:lower(), "fishing") or string.find(GameName:lower(), "fish") then
    -- ========================
    -- 🎣 FISHING SIMULATOR HACKS
    -- ========================
    local FishSection = GameTab:CreateSection("🎣 FISHING HACKS")
    
    FishSection:CreateToggle({
        Name = "🤖 AUTO FISH",
        CurrentValue = false,
        Callback = function(state)
            getgenv().AutoFish = state
            if state then
                DeltaNotify("FISHING", "Auto Fish Activated")
                spawn(function()
                    while getgenv().AutoFish and task.wait(1) do
                        pcall(function()
                            -- Auto fish logic here
                            game:GetService("ReplicatedStorage").Events.FishingCast:FireServer()
                            task.wait(3)
                            game:GetService("ReplicatedStorage").Events.FishingReel:FireServer()
                        end)
                    end
                end)
            end
        end
    })

    FishSection:CreateToggle({
        Name = "💰 AUTO SELL FISH",
        CurrentValue = false,
        Callback = function(state)
            getgenv().AutoSell = state
        end
    })

    FishSection:CreateSlider({
        Name = "FISHING SPEED",
        Range = {1, 10},
        Increment = 1,
        Suffix = "x",
        CurrentValue = 1,
        Callback = function(value)
            getgenv().FishSpeed = value
        end
    })

elseif string.find(GameName:lower(), "obby") or string.find(GameName:lower(), "obstacle") then
    -- ========================
    -- 🏃 OBBY HACKS
    -- ========================
    local ObbySection = GameTab:CreateSection("🏃 OBBY HACKS")
    
    ObbySection:CreateToggle({
        Name = "🚀 AUTO FINISH",
        CurrentValue = false,
        Callback = function(state)
            getgenv().AutoFinish = state
            if state then
                spawn(function()
                    while getgenv().AutoFinish and task.wait(0.5) do
                        pcall(function()
                            local endPart = workspace:FindFirstChild("End") or workspace:FindFirstChild("Finish")
                            if endPart then
                                LP.Character.HumanoidRootPart.CFrame = endPart.CFrame
                            end
                        end)
                    end
                end)
            end
        end
    })

    ObbySection:CreateToggle({
        Name = "👻 NO CLIP",
        CurrentValue = false,
        Callback = function(state)
            getgenv().ObbyNoClip = state
            if state then
                for _, part in pairs(LP.Character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end
    })

    ObbySection:CreateSlider({
        Name = "WALKSPEED",
        Range = {16, 200},
        Increment = 5,
        Suffix = " studs",
        CurrentValue = 16,
        Callback = function(value)
            LP.Character.Humanoid.WalkSpeed = value
        end
    })

else
    -- ========================
    -- 🌐 UNIVERSAL FEATURES
    -- ========================
    local UniversalSection = GameTab:CreateSection("🌐 UNIVERSAL HACKS")
    
    -- FLY SYSTEM
    UniversalSection:CreateToggle({
        Name = "🚀 FLY (WASD + SPACE/CTRL)",
        CurrentValue = false,
        Callback = function(state)
            getgenv().UniversalFly = state
            if state then
                local bodyVelocity = Instance.new("BodyVelocity")
                bodyVelocity.Velocity = Vector3.new(0,0,0)
                bodyVelocity.MaxForce = Vector3.new(1e9,1e9,1e9)
                bodyVelocity.Parent = LP.Character.HumanoidRootPart
                
                RunService.Heartbeat:Connect(function()
                    if not getgenv().UniversalFly then bodyVelocity:Destroy() return end
                    
                    local cam = workspace.CurrentCamera
                    local moveDir = Vector3.new(0,0,0)
                    
                    -- WASD
                    if UIS:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + cam.CFrame.LookVector end
                    if UIS:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - cam.CFrame.LookVector end
                    if UIS:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - cam.CFrame.RightVector end
                    if UIS:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + cam.CFrame.RightVector end
                    
                    -- UP/DOWN
                    if UIS:IsKeyDown(Enum.KeyCode.Space) then moveDir = moveDir + Vector3.new(0,1,0) end
                    if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then moveDir = moveDir + Vector3.new(0,-1,0) end
                    
                    if moveDir.Magnitude > 0 then
                        bodyVelocity.Velocity = moveDir.Unit * 80
                    else
                        bodyVelocity.Velocity = Vector3.new(0,0,0)
                    end
                end)
                
                DeltaNotify("FLY", "WASD + Space/Ctrl to fly")
            end
        end
    })

    -- SPEED HACK
    UniversalSection:CreateSlider({
        Name = "WALKSPEED",
        Range = {16, 300},
        Increment = 5,
        Suffix = " studs",
        CurrentValue = 16,
        Callback = function(value)
            LP.Character.Humanoid.WalkSpeed = value
        end
    })

    -- JUMP POWER
    UniversalSection:CreateSlider({
        Name = "JUMP POWER",
        Range = {50, 500},
        Increment = 10,
        Suffix = " power",
        CurrentValue = 50,
        Callback = function(value)
            LP.Character.Humanoid.JumpPower = value
        end
    })

    -- INF JUMP
    UniversalSection:CreateToggle({
        Name = "INFINITE JUMP",
        CurrentValue = false,
        Callback = function(state)
            getgenv().InfJump = state
            if state then
                UIS.InputBegan:Connect(function(input)
                    if input.KeyCode == Enum.KeyCode.Space then
                        LP.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                    end
                end)
            end
        end
    })
end

-- ========================
-- ⚙️ PLAYER MODS TAB
-- ========================
local PlayerTab = Window:CreateTab("👤 PLAYER MODS")

local VisualSection = PlayerTab:CreateSection("👁️ VISUAL")
VisualSection:CreateToggle({
    Name = "FULLBRIGHT",
    CurrentValue = false,
    Callback = function(state)
        if state then
            game:GetService("Lighting").Brightness = 2
            game:GetService("Lighting").ClockTime = 14
        else
            game:GetService("Lighting").Brightness = 1
            game:GetService("Lighting").ClockTime = 12
        end
    end
})

local UtilitySection = PlayerTab:CreateSection("🛠️ UTILITY")
UtilitySection:CreateButton({
    Name = "TELEPORT TO SPAWN",
    Callback = function()
        local spawn = workspace:FindFirstChild("SpawnLocation") or workspace:FindFirstChild("Spawn")
        if spawn then
            LP.Character.HumanoidRootPart.CFrame = spawn.CFrame
        end
    end
})

UtilitySection:CreateButton({
    Name = "RESET CHARACTER",
    Callback = function()
        LP.Character:BreakJoints()
    end
})

-- ========================
-- 🛠️ SCRIPT BUILDER TAB
-- ========================
local BuilderTab = Window:CreateTab("🛠️ BUILDER")

local CodeSection = BuilderTab:CreateSection("📝 CREATE SCRIPT")
CodeSection:CreateInput({
    Name = "SCRIPT NAME",
    PlaceholderText = "MyScript.lua",
    Callback = function(text)
        getgenv().ScriptName = text
    end
})

CodeSection:CreateButton({
    Name = "GENERATE TEMPLATE",
    Callback = function()
        local template = [[
-- Generated by DARK X DELTA v3.0
print("Script loaded!")

local Players = game:GetService("Players")
local LP = Players.LocalPlayer

-- Your code here:
]]
        setclipboard(template)
        DeltaNotify("BUILDER", "Template copied to clipboard")
    end
})

-- ========================
-- ⚙️ SETTINGS TAB
-- ========================
local SettingsTab = Window:CreateTab("⚙️ SETTINGS")

local ConfigSection = SettingsTab:CreateSection("CONFIG")
ConfigSection:CreateKeybind({
    Name = "TOGGLE GUI KEY",
    CurrentKeybind = "F4",
    HoldToInteract = false,
    Callback = function(key)
        Library:ToggleGUI()
        DeltaNotify("SETTINGS", "GUI Toggle: " .. key)
    end
})

ConfigSection:CreateButton({
    Name = "DESTROY GUI",
    Callback = function()
        Library:Destroy()
        DeltaNotify("DARK X", "GUI Destroyed - Re-execute to reload")
    end
})

-- ========================
-- LOAD COMPLETE
-- ========================
DeltaNotify("DARK X DELTA v3.0", "Loaded for: " .. GameName)
Library:Notify({
    Title = "⚡ DARK X DELTA v3.0",
    Content = "Universal Script Loaded | Game: " .. GameName,
    Duration = 6
})

print([[
===========================================
   DARK X DELTA ALL-IN-ONE v3.0
   Game Detected: ]] .. GameName .. [[
   Features: Arsenal | Fishing | Obby | Universal
   Toggle GUI: F4 Key
===========================================
]])
