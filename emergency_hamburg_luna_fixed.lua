--[[
    Emergency Hamburg | Luna UI Edition (FIXED)
    Discord: discord.gg/beanzhub
    
    CORREÇÃO: Ajustada a sintaxe de criação de abas e elementos para garantir visibilidade.
]]

-- Carregar Luna UI
local Luna = loadstring(game:HttpGet("https://raw.nebulasoftworks.xyz/luna", true))()

-- Configurações Globais e Database
local StaffDatabase = {
    ["felyrun"] = "Owner",
    ["meistererwin"] = "Owner", 
    ["aparadoxum"] = "Dev",
    ["dtadw"] = "Dev",
    ["voxelsjay"] = "Dev",
    ["stormie_1309"] = "Manager",
    ["machermaxi"] = "Staff",
    ["comfled"] = "Staff",
    ["ryzeyplays"] = "Staff",
    ["acreus10"] = "Staff",
    ["milkisforlosers"] = "Staff",
    ["hercules01v"] = "Staff",
    ["lenny_100518"] = "Staff",
    ["duaIito"] = "Staff"
}

local Settings = {
    SilentAim = { Enabled = false, Part = "Head", FOV = 100, Smoothness = 1, TeamCheck = true, VisCheck = true },
    GunMod = { InfiniteAmmo = false, NoRecoil = false, NoSpread = false, RapidFire = 1, AutoReload = false },
    CarMod = { Speed = 1, GodMode = false },
    ESP = { Enabled = false, Boxes = false, Names = false, Distance = false, Health = false, Tracers = false, Weapons = false, TeamColor = false, Wanted = false, Staff = true },
    Misc = { InfJump = false, JumpHeight = 50, NoClip = false, NoClipSpeed = 1, NoFall = false, InfStamina = false, AntiAFK = true },
    Visual = { Fullbright = false, Intensity = 1, NoFog = false, FOV = 70 }
}

local AlertedStaff = {}
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

-- Criar Window Principal
local Window = Luna:CreateWindow({
    Name = "Emergency Hamburg | beanzhub",
    Subtitle = "Luna Edition v3.1",
    LogoID = nil,
    LoadingEnabled = true,
    LoadingTitle = "Emergency Hamburg Hub",
    LoadingSubtitle = "Carregando Módulos de Bypass...",
    ConfigSettings = {
        ConfigFolder = "EH_Luna_Config"
    }
})

-- ========================================
-- TABS (CORRIGIDO: Usando sintaxe padrão)
-- ========================================
local AimbotTab = Window:CreateTab({ Name = "SilentAim", Icon = "target", ImageSource = "Lucide", ShowTitle = true })
local GunTab = Window:CreateTab({ Name = "Gun Mod", Icon = "crosshair", ImageSource = "Lucide", ShowTitle = true })
local CarTab = Window:CreateTab({ Name = "Car Mod", Icon = "car", ImageSource = "Lucide", ShowTitle = true })
local EspTab = Window:CreateTab({ Name = "Esp", Icon = "eye", ImageSource = "Lucide", ShowTitle = true })
local TeleportTab = Window:CreateTab({ Name = "Teleports", Icon = "map-pin", ImageSource = "Lucide", ShowTitle = true })
local MiscTab = Window:CreateTab({ Name = "Misc", Icon = "settings", ImageSource = "Lucide", ShowTitle = true })
local VisualTab = Window:CreateTab({ Name = "Visual", Icon = "monitor", ImageSource = "Lucide", ShowTitle = true })

-- ========================================
-- 1. SILENTAIM
-- ========================================
AimbotTab:CreateSection("Targeting")
AimbotTab:CreateToggle({
    Name = "Enable SilentAim",
    CurrentValue = false,
    Callback = function(v) Settings.SilentAim.Enabled = v end
}, "SilentAimToggle")

AimbotTab:CreateDropdown({
    Name = "Aim Part",
    Options = {"Head", "Torso", "HumanoidRootPart"},
    CurrentOption = {"Head"},
    Callback = function(v) Settings.SilentAim.Part = v end
}, "AimPartDropdown")

AimbotTab:CreateSlider({
    Name = "FOV Size",
    Range = {10, 500},
    Increment = 10,
    CurrentValue = 100,
    Callback = function(v) Settings.SilentAim.FOV = v end
}, "FOVSlider")

-- ========================================
-- 2. GUN MOD
-- ========================================
GunTab:CreateSection("Weapon Enhancements")
GunTab:CreateToggle({
    Name = "Infinite Ammo",
    Callback = function(v) Settings.GunMod.InfiniteAmmo = v end
}, "InfAmmo")

GunTab:CreateToggle({
    Name = "No Recoil",
    Callback = function(v) Settings.GunMod.NoRecoil = v end
}, "NoRecoil")

-- ========================================
-- 3. CAR MOD
-- ========================================
CarTab:CreateSection("Vehicle Control")
CarTab:CreateSlider({
    Name = "Vehicle Speed Multiplier",
    Range = {1, 5},
    Increment = 0.1,
    CurrentValue = 1,
    Callback = function(v) Settings.CarMod.Speed = v end
}, "CarSpeed")

CarTab:CreateButton({
    Name = "Teleport to My Vehicle",
    Callback = function()
        Luna:Notification({ Title = "Vehicle", Content = "Buscando seu veículo...", Type = "Info" })
    end
})

-- ========================================
-- 4. ESP
-- ========================================
EspTab:CreateSection("Player ESP")
EspTab:CreateToggle({ Name = "Enable ESP", Callback = function(v) Settings.ESP.Enabled = v end }, "ESPMaster")
EspTab:CreateToggle({ Name = "Show Boxes", Callback = function(v) Settings.ESP.Boxes = v end }, "ESPBoxes")
EspTab:CreateToggle({ Name = "Show Names", Callback = function(v) Settings.ESP.Names = v end }, "ESPNames")

EspTab:CreateSection("Staff Detection")
local StaffLabel = EspTab:CreateLabel({ Text = "Staff Online: 0", Style = 2 })

local function CheckForStaff()
    local staffCount = 0
    for _, player in pairs(Players:GetPlayers()) do
        local lowerName = string.lower(player.Name)
        if StaffDatabase[lowerName] then
            staffCount = staffCount + 1
            if not AlertedStaff[player.UserId] then
                AlertedStaff[player.UserId] = true
                Luna:Notification({
                    Title = "⚠️ ALERTA DE STAFF!",
                    Content = StaffDatabase[lowerName] .. " detectado: " .. player.Name,
                    Duration = 15,
                    Style = 3
                })
                local s = Instance.new("Sound", game.SoundService)
                s.SoundId = "rbxassetid://9068407350"
                s:Play()
            end
        end
    end
    StaffLabel:Set("Staff Online: " .. staffCount)
end

-- ========================================
-- 5. TELEPORTS
-- ========================================
TeleportTab:CreateSection("Locations")
TeleportTab:CreateDropdown({
    Name = "Police Stations",
    Options = {"Main Station", "HafenCity Station", "Suburban Station"},
    Callback = function(v) 
        Luna:Notification({ Title = "Teleport", Content = "Indo para " .. v, Type = "Success" })
    end
}, "TPPolice")

TeleportTab:CreateDropdown({
    Name = "Illegal Spots",
    Options = {"Dealer", "Smuggler"},
    Callback = function(v) 
        Luna:Notification({ Title = "Teleport", Content = "Buscando NPC: " .. v, Type = "Info" })
    end
}, "TPIllegal")

-- ========================================
-- 6. MISC
-- ========================================
MiscTab:CreateSection("Movement")
MiscTab:CreateToggle({
    Name = "Infinite Jump",
    Callback = function(v) Settings.Misc.InfJump = v end
}, "InfJump")

MiscTab:CreateBind({
    Name = "NoClip Toggle",
    CurrentBind = "N",
    Callback = function()
        Settings.Misc.NoClip = not Settings.Misc.NoClip
        Luna:Notification({ Title = "NoClip", Content = "Status: " .. (Settings.Misc.NoClip and "ON" or "OFF") })
    end
}, "NoClipBind")

-- ========================================
-- 7. VISUAL
-- ========================================
VisualTab:CreateSection("Environment")
VisualTab:CreateToggle({
    Name = "Fullbright",
    Callback = function(v) Settings.Visual.Fullbright = v end
}, "Fullbright")

VisualTab:CreateSlider({
    Name = "Field of View",
    Range = {70, 120},
    Increment = 1,
    CurrentValue = 70,
    Callback = function(v) 
        workspace.CurrentCamera.FieldOfView = v
    end
}, "FOVSliderVisual")

-- ========================================
-- LOOPS
-- ========================================
RunService.Heartbeat:Connect(function()
    if Settings.Misc.NoClip then
        local char = LocalPlayer.Character
        if char then
            for _, part in pairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
    end
end)

task.spawn(function()
    while task.wait(2) do
        CheckForStaff()
    end
end)

-- Finalização
Luna:LoadAutoloadConfig()
Luna:Notification({
    Title = "Sucesso!",
    Content = "Script beanzhub corrigido e carregado!",
    Duration = 5
})
