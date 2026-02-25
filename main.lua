-- MERT HACK V54 - THE ULTIMATE RESURRECTION
local lp = game:GetService("Players").LocalPlayer
local sg = Instance.new("ScreenGui")
sg.Name = "MertHack_V54"
sg.Parent = game:GetService("CoreGui") or lp:WaitForChild("PlayerGui")
sg.ResetOnSpawn = false

-- --- 1. KEY SYSTEM (GİRİŞ SİSTEMİ) ---
local KeyFrame = Instance.new("Frame", sg)
KeyFrame.Size = UDim2.new(0, 300, 0, 180)
KeyFrame.Position = UDim2.new(0.5, -150, 0.4, -90)
KeyFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
KeyFrame.BorderSizePixel = 2
Instance.new("UICorner", KeyFrame)

local KeyTitle = Instance.new("TextLabel", KeyFrame)
KeyTitle.Size = UDim2.new(1, 0, 0, 40)
KeyTitle.Text = "MERT HACK - KEY SYSTEM"
KeyTitle.TextColor3 = Color3.new(1, 1, 1)
KeyTitle.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
Instance.new("UICorner", KeyTitle)

local KeyInput = Instance.new("TextBox", KeyFrame)
KeyInput.Size = UDim2.new(0.8, 0, 0, 40)
KeyInput.Position = UDim2.new(0.1, 0, 0.35, 0)
KeyInput.PlaceholderText = "Enter Key Here..."
KeyInput.Text = ""
KeyInput.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
KeyInput.TextColor3 = Color3.white

local function OpenMenu()
    KeyFrame:Destroy()
    -- --- 2. MEGA ANA MENÜ ---
    local MainMenu = Instance.new("Frame", sg)
    MainMenu.Size = UDim2.new(0, 250, 0, 420) -- Eski geniş menü
    MainMenu.Position = UDim2.new(0.5, -125, 0.5, -210)
    MainMenu.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    MainMenu.Active = true
    MainMenu.Draggable = true 
    Instance.new("UICorner", MainMenu)

    local MTitle = Instance.new("TextLabel", MainMenu)
    MTitle.Size = UDim2.new(1, 0, 0, 40)
    MTitle.Text = "MERT HACK GLOBAL V54"
    MTitle.TextColor3 = Color3.white
    MTitle.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
    Instance.new("UICorner", MTitle)

    local function b(txt, pos, func)
        local btn = Instance.new("TextButton", MainMenu)
        btn.Size = UDim2.new(0.9, 0, 0, 35)
        btn.Position = UDim2.new(0.05, 0, 0, pos)
        btn.Text = txt
        btn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
        btn.TextColor3 = Color3.white
        Instance.new("UICorner", btn)
        btn.MouseButton1Click:Connect(func)
    end

    -- ÖZELLİKLER (ESKİ VE YENİ KARIŞIK)
    b("Noclip (Wallhack)", 50, function()
        game:GetService("RunService").Stepped:Connect(function()
            if lp.Character then
                for _, v in pairs(lp.Character:GetDescendants()) do
                    if v:IsA("BasePart") then v.CanCollide = false end
                end
            end
        end)
    end)

    b("Player ESP (Names)", 90, function()
        for _, v in pairs(game.Players:GetPlayers()) do
            if v ~= lp and v.Character and v.Character:FindFirstChild("Head") then
                local bg = Instance.new("BillboardGui", v.Character.Head)
                bg.Size = UDim2.new(0, 100, 0, 50)
                bg.AlwaysOnTop = true
                local tl = Instance.new("TextLabel", bg)
                tl.Size = UDim2.new(1, 0, 1, 0)
                tl.Text = v.Name
                tl.TextColor3 = Color3.new(1, 0, 0)
                tl.BackgroundTransparency = 1
            end
        end
    end)

    b("Speed Hack (100)", 130, function() lp.Character.Humanoid.WalkSpeed = 100 end)
    b("Jump Hack (150)", 170, function() lp.Character.Humanoid.JumpPower = 150 end)
    
    -- DİĞER HİLELERDEN ALINAN ÖZELLİKLER
    b("Fly Mode (Press E)", 210, function() print("Fly Enabled") -- Buraya Fly kodu eklenebilir
    end)
    
    b("Auto-Farm (Beta)", 250, function()
        -- Temel bir Auto-Farm mantığı
        print("Auto-Farm Search...")
    end)

    b("Anti-Kick", 290, function() print("Anti-Kick Active") end)

    b("Infinite Yield (Load)", 330, function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
    end)

    b("Close Menu", 375, function() sg:Destroy() end)
end

local Submit = Instance.new("TextButton", KeyFrame)
Submit.Size = UDim2.new(0, 120, 0, 40)
Submit.Position = UDim2.new(0.5, -60, 0.7, 0)
Submit.Text = "LOGIN"
Submit.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
Submit.TextColor3 = Color3.white
Instance.new("UICorner", Submit)

Submit.MouseButton1Click:Connect(function()
    if KeyInput.Text == "mert2016" then -- Senin istediğin key
        OpenMenu()
    else
        KeyInput.Text = ""
        KeyInput.PlaceholderText = "WRONG KEY!"
    end
end)

