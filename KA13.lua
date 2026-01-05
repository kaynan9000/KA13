-- [[ KA HUB | V8 REBORN - ANTI-ERROR ]]
local function LoadRayfield()
    local success, result = pcall(function()
        return loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
    end)
    if success then return result else return nil end
end

local Rayfield = LoadRayfield()

if not Rayfield then
    warn("Falha ao carregar Rayfield. Tentando novamente...")
    return
end

-- SERVIÇOS
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local VIM = game:GetService("VirtualInputManager")
local LP = Players.LocalPlayer

-- CONFIGURAÇÕES
local Config = {
    Aimbot = false, FOV = 150, ESP = false, 
    Clicking = false, Speed = false, WalkSpeed = 16,
    Fly = false, FlySpeed = 50, NoClip = false, Jump = false
}

local SelectedIsland = "Ilha 1"

-- TABELA DE CFRAMES (Simplificada para evitar erro de leitura)
local Ilhas = {
    ["Ilha 1"] = Vector3.new(-235.18, 1217.64, 255.30),
    ["Ilha 2"] = Vector3.new(-250.63, 2536.77, 391.21),
    ["Ilha 3"] = Vector3.new(-88.39, 3496.33, 414.68),
    ["Ilha 4"] = Vector3.new(-305.20, 4415.58, 354.86),
    ["Ilha 6"] = Vector3.new(-258.91, 5828.99, 267.61),
    ["Ilha 7"] = Vector3.new(-46.87, 7479.93, 149.20),
    ["Ilha 8"] = Vector3.new(-257.61, 8978.34, 169.88),
    ["Ilha 9"] = Vector3.new(-196.20, 10588.84, 39.33),
    ["Ilha 10"] = Vector3.new(-232.81, 12310.99, 247.90),
    ["Última Ilha"] = Vector3.new(-277.39, 14332.96, 455.12)
}

-- JANELA
local Window = Rayfield:CreateWindow({
   Name = "KA HUB V8 FINAL",
   LoadingTitle = "Iniciando...",
   ConfigurationSaving = {Enabled = false}
})

-- ABA TELEPORT (REFEITA DO ZERO)
local TabTP = Window:CreateTab("Teleport")

TabTP:CreateDropdown({
   Name = "Escolher Ilha",
   Options = {"Ilha 1","Ilha 2","Ilha 3","Ilha 4","Ilha 6","Ilha 7","Ilha 8","Ilha 9","Ilha 10","Última Ilha"},
   CurrentOption = "Ilha 1",
   Callback = function(opt) SelectedIsland = opt end,
})

TabTP:CreateButton({
   Name = "Teleportar Agora",
   Callback = function()
       pcall(function()
           if LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") then
               LP.Character.HumanoidRootPart.CFrame = CFrame.new(Ilhas[SelectedIsland])
           end
       end)
   end,
})

-- ABA MOVIMENTO
local TabMove = Window:CreateTab("Movimento")
TabMove:CreateToggle({Name = "Speed Hack", Callback = function(v) Config.Speed = v end})
TabMove:CreateSlider({Name = "Velocidade", Range = {16, 250}, Increment = 1, CurrentValue = 16, Callback = function(v) Config.WalkSpeed = v end})
TabMove:CreateToggle({Name = "Ativar Fly", Callback = function(v) Config.Fly = v end})
TabMove:CreateToggle({Name = "NoClip", Callback = function(v) Config.NoClip = v end})
TabMove:CreateToggle({Name = "Pulo Infinito", Callback = function(v) Config.Jump = v end})

-- ABA AUTO CLICKER
local TabClick = Window:CreateTab("Auto Clicker")
TabClick:CreateToggle({
    Name = "V8 Clicker", 
    Callback = function(v) 
        Config.Clicking = v 
    end
})

-- LOOPS
RunService.Stepped:Connect(function()
    -- NoClip
    if Config.NoClip and LP.Character then
        for _, v in pairs(LP.Character:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
    end
end)

RunService.Heartbeat:Connect(function()
    -- Speed e Fly
    if LP.Character and LP.Character:FindFirstChild("Humanoid") then
        if Config.Speed then LP.Character.Humanoid.WalkSpeed = Config.WalkSpeed end
        if Config.Fly and LP.Character:FindFirstChild("HumanoidRootPart") then
            LP.Character.HumanoidRootPart.Velocity = LP.Character.Humanoid.MoveDirection * Config.FlySpeed
        end
    end
    -- Auto Clicker
    if Config.Clicking then
        VIM:SendMouseButtonEvent(500, 500, 0, true, game, 0)
        VIM:SendMouseButtonEvent(500, 500, 0, false, game, 0)
    end
end)

-- Pulo Infinito
UserInputService.JumpRequest:Connect(function()
    if Config.Jump and LP.Character and LP.Character:FindFirstChild("Humanoid") then
        LP.Character.Humanoid:ChangeState("Jumping")
    end
end)

Rayfield:Notify({Title = "KA HUB", Content = "Carregado!", Duration = 5})
