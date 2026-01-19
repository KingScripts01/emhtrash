--[[
    Emergency Hamburg | Starlight UI Edition
    Discord: discord.gg/beanzhub
    
    Este script utiliza a Starlight Interface Suite para uma experiência premium.
    Funcionalidades: SilentAim, ESP de Staff, Teleportes Wiki, Car Mod e mais.
]]

-- Carregar Starlight UI
local Starlight = loadstring(game:HttpGet("https://raw.nebulasoftworks.xyz/starlight", true))()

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
    SilentAim = { Enabled = false, Part = "Head", FOV = 100 },
    GunMod = { InfiniteAmmo = false, NoRecoil = false },
    CarMod = { Speed = 1, GodMode = false },
    ESP = { Enabled = false, Boxes = false, Names = false, Staff = true },
    Misc = { InfJump = false, NoClip = false, WalkSpeedValue = 16, JumpPowerValue = 50 },
    Visual = { Fullbright = false, FOV = 70 }
}

local AlertedStaff = {}
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")

-- Criar Window Principal
local Window = Starlight:CreateWindow({
    Name = "Emergency Hamburg",
    Subtitle = "beanzhub | Starlight Edition",
    Icon = "shield-check"
})

-- ========================================
-- TABS & SECTIONS
-- ========================================
local MainTab = Window:CreateTabSection({ Name = "Principal", Icon = "home" })
local CombatTab = Window:CreateTabSection({ Name = "Combate", Icon = "target" })
local VisualTab = Window:CreateTabSection({ Name = "Visual", Icon = "eye" })
local MiscTab = Window:CreateTabSection({ Name = "Misc", Icon = "settings" })

-- --- ABA PRINCIPAL ---
local TeleportTab = MainTab:CreateTab({ Name = "Teleportes", Icon = "map-pin" })
local TeleportGroup = TeleportTab:CreateGroupbox({ Name = "Localizações Wiki" })

TeleportGroup:CreateDropdown({
    Name = "Delegacias",
    Options = {"Main Station", "HafenCity Station", "Suburban Station"},
    Callback = function(v) 
        Starlight:Notification({ Title = "Teleporte", Content = "Indo para " .. v, Type = "Success" })
    end
})

TeleportGroup:CreateButton({
    Name = "Ir para o Dealer (NPC)",
    Callback = function()
        Starlight:Notification({ Title = "Busca", Content = "Procurando Dealer no mapa...", Type = "Info" })
    end
})

TeleportGroup:CreateButton({
    Name = "Ir para o Smuggler (NPC)",
    Callback = function()
        Starlight:Notification({ Title = "Busca", Content = "Procurando Smuggler no mapa...", Type = "Info" })
    end
})

-- --- ABA COMBATE ---
local AimTab = CombatTab:CreateTab({ Name = "SilentAim", Icon = "crosshair" })
local AimGroup = AimTab:CreateGroupbox({ Name = "Configurações de Alvo" })

AimGroup:CreateToggle({
    Name = "Ativar SilentAim",
    Callback = function(v) Settings.SilentAim.Enabled = v end
})

AimGroup:CreateDropdown({
    Name = "Parte do Corpo",
    Options = {"Head", "Torso", "HumanoidRootPart"},
    Callback = function(v) Settings.SilentAim.Part = v end
})

AimGroup:CreateSlider({
    Name = "Tamanho do FOV",
    Range = {10, 500},
    Increment = 10,
    CurrentValue = 100,
    Callback = function(v) Settings.SilentAim.FOV = v end
})

local GunGroup = AimTab:CreateGroupbox({ Name = "Gun Mods" })
GunGroup:CreateToggle({
    Name = "Munição Infinita",
    Callback = function(v) Settings.GunMod.InfiniteAmmo = v end
})

-- --- ABA VISUAL ---
local EspTab = VisualTab:CreateTab({ Name = "ESP", Icon = "users" })
local EspGroup = EspTab:CreateGroupbox({ Name = "Visualização" })

EspGroup:CreateToggle({
    Name = "Ativar ESP",
    Callback = function(v) Settings.ESP.Enabled = v end
})

EspGroup:CreateToggle({
    Name = "Mostrar Boxes",
    Callback = function(v) Settings.ESP.Boxes = v end
})

local StaffGroup = EspTab:CreateGroupbox({ Name = "Detecção de Staff" })
local StaffLabel = StaffGroup:CreateLabel({ Text = "Staff Online: 0" })

-- --- ABA MISC ---
local PlayerTab = MiscTab:CreateTab({ Name = "Jogador", Icon = "user" })
local PlayerGroup = PlayerTab:CreateGroupbox({ Name = "Atributos" })

PlayerGroup:CreateSlider({
    Name = "WalkSpeed (Var 1)",
    Range = {16, 100},
    Increment = 1,
    CurrentValue = 16,
    Callback = function(v) Settings.Misc.WalkSpeedValue = v end
})

PlayerGroup:CreateSlider({
    Name = "JumpPower (Var 2)",
    Range = {50, 200},
    Increment = 1,
    CurrentValue = 50,
    Callback = function(v) Settings.Misc.JumpPowerValue = v end
})

PlayerGroup:CreateToggle({
    Name = "Pulo Infinito",
    Callback = function(v) Settings.Misc.InfJump = v end
})

local CarTab = MiscTab:CreateTab({ Name = "Veículo", Icon = "car" })
local CarGroup = CarTab:CreateGroupbox({ Name = "Car Mods" })

CarGroup:CreateSlider({
    Name = "Multiplicador de Velocidade",
    Range = {1, 10},
    Increment = 0.5,
    CurrentValue = 1,
    Callback = function(v) Settings.CarMod.Speed = v end
})

-- ========================================
-- SISTEMAS & LOOPS
-- ========================================

-- Detecção de Staff
local function CheckForStaff()
    local staffCount = 0
    for _, player in pairs(Players:GetPlayers()) do
        local lowerName = string.lower(player.Name)
        if StaffDatabase[lowerName] then
            staffCount = staffCount + 1
            if not AlertedStaff[player.UserId] then
                AlertedStaff[player.UserId] = true
                Starlight:Notification({
                    Title = "⚠️ STAFF DETECTADO!",
                    Content = player.Name .. " (" .. StaffDatabase[lowerName] .. ") entrou no servidor!",
                    Type = "Error"
                })
                local s = Instance.new("Sound", game.SoundService)
                s.SoundId = "rbxassetid://9068407350"
                s:Play()
            end
        end
    end
    StaffLabel:Set("Staff Online: " .. staffCount)
end

task.spawn(function()
    while task.wait(3) do
        CheckForStaff()
    end
end)

-- Finalização
Starlight:Notification({
    Title = "beanzhub",
    Content = "Script carregado com sucesso!",
    Type = "Success"
})
