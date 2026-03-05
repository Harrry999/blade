local p = game.Players.LocalPlayer
local core = game:GetService("CoreGui")
local ts = game:GetService("TweenService")
local workspace = game:GetService("Workspace")
local runService = game:GetService("RunService")
local uis = game:GetService("UserInputService")
local rs = game:GetService("ReplicatedStorage")

-- [ BỘ LỌC DIỆT MA - DỌN DẸP SẠCH SẼ ]
if _G.LeeParryLoop then _G.LeeParryLoop:Disconnect() _G.LeeParryLoop = nil end
if _G.LeeRadarMap then _G.LeeRadarMap:Disconnect() _G.LeeRadarMap = nil end
if _G.LeeTeleInput then _G.LeeTeleInput:Disconnect() _G.LeeTeleInput = nil end
if _G.LeeTeleLoop then _G.LeeTeleLoop:Disconnect() _G.LeeTeleLoop = nil end
if _G.KamuiConn then _G.KamuiConn:Disconnect() _G.KamuiConn = nil end

local portalRemote = rs:WaitForChild("Remotes"):WaitForChild("UseContinuityPortal")
local Correct_Key = "bl6583"
local Link_Get_Key_VN = "https://link4m.com/pGpZ3H"
local Link_Get_Key_EN = "https://loot-link.com/s?kQSRO40E"

if core:FindFirstChild("LeeHub_Official") then core.LeeHub_Official:Destroy() end
local sg = Instance.new("ScreenGui", core)
sg.Name = "LeeHub_Official"

local accent = Color3.fromRGB(255, 0, 0)
local bg = Color3.fromRGB(12, 12, 12)

-- ==========================================
-- GIAO DIỆN VÀ LOAD HUB (GIỮ NGUYÊN 100% CỦA SẾP)
-- ==========================================
local keyMain = Instance.new("Frame", sg)
keyMain.Size = UDim2.new(0, 350, 0, 240)
keyMain.Position = UDim2.new(0.5, -175, 0.5, -120)
keyMain.BackgroundColor3 = bg
Instance.new("UICorner", keyMain).CornerRadius = UDim.new(0, 10)
Instance.new("UIStroke", keyMain).Color = accent

local kTitle = Instance.new("TextLabel", keyMain)
kTitle.Size = UDim2.new(1, 0, 0, 50) kTitle.Text = "LEE HUB - KEY SYSTEM" kTitle.TextColor3 = accent kTitle.Font = Enum.Font.GothamBlack kTitle.TextSize = 20 kTitle.BackgroundTransparency = 1

local kInput = Instance.new("TextBox", keyMain)
kInput.Size = UDim2.new(0.8, 0, 0, 45) kInput.Position = UDim2.new(0.1, 0, 0.3, 0) kInput.PlaceholderText = "Nhập Key tại đây..." kInput.Text = "" kInput.BackgroundColor3 = Color3.fromRGB(25, 25, 25) kInput.TextColor3 = Color3.new(1, 1, 1) kInput.Font = Enum.Font.GothamBold Instance.new("UICorner", kInput)

local kGetVN = Instance.new("TextButton", keyMain)
kGetVN.Size = UDim2.new(0, 135, 0, 35) kGetVN.Position = UDim2.new(0.1, 0, 0.55, 0) kGetVN.Text = "LẤY KEY (VN)" kGetVN.BackgroundColor3 = Color3.fromRGB(40, 40, 40) kGetVN.TextColor3 = Color3.new(1, 1, 1) kGetVN.Font = Enum.Font.GothamBold kGetVN.TextSize = 13 Instance.new("UICorner", kGetVN)

local kGetEN = Instance.new("TextButton", keyMain)
kGetEN.Size = UDim2.new(0, 135, 0, 35) kGetEN.Position = UDim2.new(0.51, 5, 0.55, 0) kGetEN.Text = "GET KEY (EN)" kGetEN.BackgroundColor3 = Color3.fromRGB(40, 40, 40) kGetEN.TextColor3 = Color3.new(1, 1, 1) kGetEN.Font = Enum.Font.GothamBold kGetEN.TextSize = 13 Instance.new("UICorner", kGetEN)

local kCheck = Instance.new("TextButton", keyMain)
kCheck.Size = UDim2.new(0, 280, 0, 40) kCheck.Position = UDim2.new(0.1, 0, 0.76, 0) kCheck.Text = "XÁC NHẬN KEY" kCheck.BackgroundColor3 = accent kCheck.TextColor3 = Color3.new(1, 1, 1) kCheck.Font = Enum.Font.GothamBold kCheck.TextSize = 16 Instance.new("UICorner", kCheck)

local function StartLeeHub()
    keyMain:Destroy()
    local sideBg = Color3.fromRGB(18, 18, 18)

    local toggleIcon = Instance.new("TextButton", sg)
    toggleIcon.Size = UDim2.new(0, 50, 0, 50) toggleIcon.Position = UDim2.new(0, 15, 0.5, -25) toggleIcon.BackgroundColor3 = bg toggleIcon.Text = "L" toggleIcon.TextColor3 = accent toggleIcon.Font = Enum.Font.GothamBlack toggleIcon.TextSize = 25 toggleIcon.Visible = false toggleIcon.Draggable = true Instance.new("UICorner", toggleIcon).CornerRadius = UDim.new(1, 0) Instance.new("UIStroke", toggleIcon).Color = accent

    local loadF = Instance.new("Frame", sg) loadF.Size = UDim2.new(0, 320, 0, 150) loadF.Position = UDim2.new(0.5, -160, 0.5, -75) loadF.BackgroundColor3 = bg Instance.new("UICorner", loadF).CornerRadius = UDim.new(0, 15)
    local lTitle = Instance.new("TextLabel", loadF) lTitle.Size = UDim2.new(1, 0, 1, -40) lTitle.Text = "LEE HUB" lTitle.TextColor3 = accent lTitle.Font = Enum.Font.GothamBlack lTitle.TextSize = 45 lTitle.BackgroundTransparency = 1 lTitle.TextTransparency = 1
    local barBG = Instance.new("Frame", loadF) barBG.Size = UDim2.new(0.8, 0, 0, 4) barBG.Position = UDim2.new(0.1, 0, 0.8, 0) barBG.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    local bar = Instance.new("Frame", barBG) bar.Size = UDim2.new(0, 0, 1, 0) bar.BackgroundColor3 = accent Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

    local main = Instance.new("Frame", sg) main.Size = UDim2.new(0, 520, 0, 340) main.Position = UDim2.new(0.5, -260, 0.5, -170) main.BackgroundColor3 = bg main.Visible = false main.ClipsDescendants = true Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12) local glow = Instance.new("UIStroke", main) glow.Color = accent glow.Thickness = 2 glow.Transparency = 0.5
    local side = Instance.new("Frame", main) side.Size = UDim2.new(0, 150, 1, 0) side.BackgroundColor3 = sideBg Instance.new("UICorner", side)
    local sTitle = Instance.new("TextLabel", side) sTitle.Size = UDim2.new(1, 0, 0, 60) sTitle.Text = "LEE HUB" sTitle.TextColor3 = accent sTitle.Font = Enum.Font.GothamBlack sTitle.TextSize = 22 sTitle.BackgroundTransparency = 1

    local pvpPage = Instance.new("ScrollingFrame", main) pvpPage.Size = UDim2.new(1, -170, 1, -80) pvpPage.Position = UDim2.new(0, 160, 0, 70) pvpPage.BackgroundTransparency = 1 pvpPage.ScrollBarThickness = 4 pvpPage.Visible = true
    local setPage = Instance.new("ScrollingFrame", main) setPage.Size = UDim2.new(1, -170, 1, -80) setPage.Position = UDim2.new(0, 160, 0, 70) setPage.BackgroundTransparency = 1 setPage.ScrollBarThickness = 4 setPage.Visible = false

    local listLayout1 = Instance.new("UIListLayout", pvpPage) listLayout1.Padding = UDim.new(0, 10)
    local listLayout2 = Instance.new("UIListLayout", setPage) listLayout2.Padding = UDim.new(0, 10)

    local function makeToggle(parent, text, iconId, isWhite, callback)
        local f = Instance.new("Frame", parent) f.Size = UDim2.new(1, 0, 0, 60) f.BackgroundColor3 = Color3.fromRGB(22, 22, 22) Instance.new("UICorner", f).CornerRadius = UDim.new(0, 8) 
        local icon = Instance.new("ImageLabel", f) icon.Size = UDim2.new(0, 22, 0, 22) icon.Position = UDim2.new(0, 12, 0.5, -11) icon.Image = "rbxassetid://"..iconId icon.ImageColor3 = accent icon.BackgroundTransparency = 1
        local lab = Instance.new("TextLabel", f) lab.Size = UDim2.new(0.5, 0, 1, 0) lab.Position = UDim2.new(0, 45, 0, 0) lab.Text = text lab.TextColor3 = isWhite and Color3.fromRGB(200, 200, 200) or Color3.fromRGB(255, 100, 100) lab.Font = Enum.Font.GothamBold lab.TextSize = 14 lab.TextXAlignment = Enum.TextXAlignment.Left lab.BackgroundTransparency = 1
        local sw = Instance.new("TextButton", f) sw.Size = UDim2.new(0, 46, 0, 22) sw.Position = UDim2.new(1, -55, 0.5, -11) sw.BackgroundColor3 = Color3.fromRGB(40, 40, 40) sw.Text = "" Instance.new("UICorner", sw).CornerRadius = UDim.new(1, 0)
        local circ = Instance.new("Frame", sw) circ.Size = UDim2.new(0, 16, 0, 16) circ.Position = UDim2.new(0, 3, 0.5, -8) circ.BackgroundColor3 = Color3.fromRGB(255, 255, 255) Instance.new("UICorner", circ).CornerRadius = UDim.new(1, 0)
        
        local active = false
        sw.MouseButton1Click:Connect(function()
            active = not active
            ts:Create(circ, TweenInfo.new(0.2), {Position = active and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)}):Play()
            ts:Create(sw, TweenInfo.new(0.2), {BackgroundColor3 = active and accent or Color3.fromRGB(40, 40, 40)}):Play()
            callback(active)
        end)
    end

    local function makeTab(name, pos, page)
        local btn = Instance.new("TextButton", side) btn.Size = UDim2.new(0.85, 0, 0, 40) btn.Position = UDim2.new(0.075, 0, 0, pos) btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25) btn.Text = "  "..name btn.TextColor3 = Color3.fromRGB(200, 200, 200) btn.Font = Enum.Font.GothamBold btn.TextSize = 13 btn.TextXAlignment = Enum.TextXAlignment.Left Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
        btn.MouseButton1Click:Connect(function()
            pvpPage.Visible = false setPage.Visible = false page.Visible = true
            for _, v in pairs(side:GetChildren()) do if v:IsA("TextButton") then v.BackgroundColor3 = Color3.fromRGB(25, 25, 25) end end
            btn.BackgroundColor3 = accent
        end)
        return btn
    end

    makeTab("PVP", 70, pvpPage).BackgroundColor3 = accent
    makeTab("SETTINGS", 115, setPage)

    local function getRealBall()
        local ballFolder = workspace:FindFirstChild("Balls")
        if not ballFolder then return nil end
        for _, v in pairs(ballFolder:GetChildren()) do
            if v:IsA("BasePart") and (v:GetAttribute("realBall") == true or v:GetAttribute("target") ~= nil) then
                return v
            end
        end
        return nil
    end

    -- ========================================================
    -- [ GOD MODE PARRY FIX - CHUẨN BLOX FRUIT (KHÔNG SPAM, 1 HIT CHÍ MẠNG) ]
    -- ========================================================
    _G.LeeAutoActive = false
    _G.HasParriedThisTurn = false -- Trả lại cái khóa để chống dính khiên đỏ!
    local Stats = game:GetService("Stats")

    local function executePCClick()
        task.spawn(function()
            if mouse1click then
                mouse1click()
            elseif keypress then
                keypress(0x46)
                task.wait(0.005)
                keyrelease(0x46)
            else
                local vim = game:GetService("VirtualInputManager")
                vim:SendKeyEvent(true, Enum.KeyCode.F, false, game)
                task.wait(0.005)
                vim:SendKeyEvent(false, Enum.KeyCode.F, false, game)
            end
        end)
    end

    makeToggle(pvpPage, "GOD MODE PARRY (VIP PC)", "10734950309", true, function(state)
        _G.LeeAutoActive = state
        if state then
            local lastBallVel = Vector3.zero
            
            _G.LeeParryLoop = runService.Heartbeat:Connect(function(deltaTime)
                if not _G.LeeAutoActive then return end
                
                local ball = getRealBall()
                if not ball then return end
                
                local target = ball:GetAttribute("target") or ball:GetAttribute("Target")
                local char = p.Character
                if not char or not char:FindFirstChild("HumanoidRootPart") then return end
                local root = char.HumanoidRootPart
                
                -- NẾU BÓNG KHÔNG NHẮM VÀO MÌNH -> TỰ ĐỘNG RESET KHÓA PARRY NGAY LẬP TỨC
                if target ~= p.Name then 
                    _G.HasParriedThisTurn = false
                    return 
                end
                
                local ballPos = ball.Position
                local ballVel = ball.Velocity
                local ballSpeed = ballVel.Magnitude

                -- Lấy Ping Server
                local ping = 0
                pcall(function() ping = Stats.Network.ServerStatsItem["Data Ping"]:GetValue() / 1000 end)
                ping = math.clamp(ping, 0, 0.2) -- Giới hạn ping tối đa 0.2s để tránh ảo giác

                -- Thuật toán dự đoán Blox Fruit: Tính vị trí thật sự của bóng (Bù Ping)
                local acceleration = (ballVel - lastBallVel) / deltaTime
                local realPos = ballPos + (ballVel * ping) + (0.5 * acceleration * (ping^2))
                lastBallVel = ballVel
                
                local distance = (realPos - root.Position).Magnitude
                local timeToImpact = distance / math.max(ballSpeed, 1)
                
                -- VÙNG KÍCH HOẠT (ĐỘNG): Bóng siêu nhanh -> Vùng to, Bóng chậm -> Vùng nhỏ
                local clashZone = math.max(12, ballSpeed / 4)
                local safeZone = 12 + math.clamp(ballSpeed / 10, 0, 25)
                local hitWindow = 0.14 + math.clamp(ballSpeed / 2000, 0, 0.05) -- Thời gian chém hoàn hảo
                
                -- CHỈ CHÉM KHI THỎA MÃN ĐIỀU KIỆN (Tránh bóp cò sớm bị Cooldown)
                if (distance <= clashZone and ballSpeed > 80) or (timeToImpact <= hitWindow or distance <= safeZone) then
                    -- NẾU CHƯA CHÉM LẦN NÀO TRONG NHỊP NÀY -> BÓP CÒ VÀ KHÓA LẠI
                    if not _G.HasParriedThisTurn then
                        _G.HasParriedThisTurn = true 
                        executePCClick()
                    end
                else
                    -- NẾU BÓNG CÒN XA -> MỞ KHÓA CHO NHỊP TIẾP THEO
                    _G.HasParriedThisTurn = false
                end
            end)
        else
            if _G.LeeParryLoop then _G.LeeParryLoop:Disconnect() _G.LeeParryLoop = nil end
        end
    end)
    -- ========================================================

    -- CÁC CHỨC NĂNG KHÁC (GIỮ NGUYÊN HOÀN TOÀN)
    _G.LeeAutoAbility = false
    if _G.LeeAbilityLoop then _G.LeeAbilityLoop:Disconnect() _G.LeeAbilityLoop = nil end
    makeToggle(pvpPage, "AUTO ABILITY (TỰ TUNG CHIÊU )", "10734950309", true, function(state)
        _G.LeeAutoAbility = state
        if state then
            _G.LeeAbilityLoop = runService.Heartbeat:Connect(function()
                if not _G.LeeAutoAbility then return end
                local ball = getRealBall()
                if not ball then return end
                local target = ball:GetAttribute("target") or ball:GetAttribute("Target")
                if target ~= p.Name then return end

                local char = p.Character
                if not char or not char:FindFirstChild("HumanoidRootPart") then return end
                
                local distance = (ball.Position - char.HumanoidRootPart.Position).Magnitude
                local speed = ball.Velocity.Magnitude
                
                if speed > 70 and distance < (30 + speed/10) then
                    pcall(function()
                        local vim = game:GetService("VirtualInputManager")
                        vim:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
                        task.wait(0.02)
                        vim:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
                    end)
                end
            end)
        else
            if _G.LeeAbilityLoop then _G.LeeAbilityLoop:Disconnect() _G.LeeAbilityLoop = nil end
        end
    end)

    local spamFrame = Instance.new("Frame", sg) spamFrame.Size = UDim2.new(0, 130, 0, 75) spamFrame.Position = UDim2.new(0.5, 200, 0.5, 50) spamFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15) spamFrame.Active = true spamFrame.Draggable = true Instance.new("UICorner", spamFrame).CornerRadius = UDim.new(0, 10) Instance.new("UIStroke", spamFrame).Color = accent
    local spamBtn = Instance.new("TextButton", spamFrame) spamBtn.Size = UDim2.new(1, 0, 0.65, 0) spamBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25) spamBtn.Text = "SPAM" spamBtn.Font = Enum.Font.GothamBlack spamBtn.TextSize = 22 spamBtn.TextColor3 = accent Instance.new("UICorner", spamBtn).CornerRadius = UDim.new(0, 10)
    local spamHint = Instance.new("TextLabel", spamFrame) spamHint.Size = UDim2.new(1, 0, 0.35, 0) spamHint.Position = UDim2.new(0, 0, 0.65, 0) spamHint.BackgroundTransparency = 1 spamHint.Text = "Bấm E để Spam" spamHint.Font = Enum.Font.GothamBold spamHint.TextSize = 11 spamHint.TextColor3 = Color3.fromRGB(150, 150, 150)

    _G.IsHoldingSpam = false local spamConnection = nil
    local function StartSpam()
        if _G.IsHoldingSpam then return end _G.IsHoldingSpam = true spamBtn.BackgroundColor3 = accent spamBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        spamConnection = runService.RenderStepped:Connect(function()
            pcall(function()
                local vim = game:GetService("VirtualInputManager")
                for i = 1, 5 do vim:SendMouseButtonEvent(0, 0, 0, true, game, 0) vim:SendMouseButtonEvent(0, 0, 0, false, game, 0) end
            end)
        end)
    end
    local function StopSpam()
        _G.IsHoldingSpam = false spamBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25) spamBtn.TextColor3 = accent
        if spamConnection then spamConnection:Disconnect() spamConnection = nil end
    end

    spamBtn.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then StartSpam() end end)
    spamBtn.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then StopSpam() end end)
    uis.InputBegan:Connect(function(input, gpe) if gpe then return end if input.KeyCode == Enum.KeyCode.E then StartSpam() end end)
    uis.InputEnded:Connect(function(input, gpe) if gpe then return end if input.KeyCode == Enum.KeyCode.E then StopSpam() end end)

    _G.LeeTeleBall = false
    _G.LeeTeleInput = uis.InputBegan:Connect(function(input, gpe)
        if gpe or not _G.LeeTeleBall then return end
        if input.KeyCode == Enum.KeyCode.G then
            local ball = getRealBall()
            if not ball then return end
            local targetName = ball:GetAttribute("target") or ball:GetAttribute("Target")
            if targetName and targetName ~= p.Name then
                local targetPlr = game.Players:FindFirstChild(targetName)
                if targetPlr and targetPlr.Character and targetPlr.Character:FindFirstChild("HumanoidRootPart") then
                    if _G.LeeTeleLoop then _G.LeeTeleLoop:Disconnect() end
                    local endTime = tick() + 1.5 
                    _G.LeeTeleLoop = runService.Heartbeat:Connect(function()
                        if tick() >= endTime or not targetPlr.Character or not targetPlr.Character:FindFirstChild("HumanoidRootPart") then
                            if _G.LeeTeleLoop then _G.LeeTeleLoop:Disconnect() _G.LeeTeleLoop = nil end return
                        end
                        pcall(function()
                            local deathPos = targetPlr.Character.HumanoidRootPart.CFrame
                            portalRemote:FireServer(deathPos) portalRemote:FireServer(deathPos)
                        end)
                    end)
                end
            end
        end
    end)

    makeToggle(pvpPage, "TELE BALL", "10734950020", true, function(state) _G.LeeTeleBall = state if state then game:GetService("StarterGui"):SetCore("SendNotification", {Title = "Lee Hub [TELE]", Text = "Nhấn phím G để Tele Ball!", Duration = 5}) else if _G.LeeTeleLoop then _G.LeeTeleLoop:Disconnect() _G.LeeTeleLoop = nil end end end)

    _G.LeeKamuiPC = false
    local function ExecuteKamui()
        if not p.Character then return end
        pcall(function()
            local root = p.Character.HumanoidRootPart
            portalRemote:FireServer(CFrame.new(root.Position.X, root.Position.Y + 5000, root.Position.Z))
            task.wait(1.4)
            local target = nil local minDist = math.huge
            for _, pl in pairs(game.Players:GetPlayers()) do
                if pl ~= p and pl.Character and pl.Character:FindFirstChild("HumanoidRootPart") then
                    local d = (root.Position - pl.Character.HumanoidRootPart.Position).Magnitude
                    if d < minDist then minDist = d target = pl end
                end
            end
            if target then portalRemote:FireServer(target.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -2)) end
        end)
    end
    _G.KamuiConn = uis.InputBegan:Connect(function(input, gpe) if gpe or not _G.LeeKamuiPC then return end if input.KeyCode == Enum.KeyCode.T then ExecuteKamui() end end)
    makeToggle(pvpPage, "GHOST BALL (PC)", "10734950020", true, function(state) _G.LeeKamuiPC = state if state then game:GetService("StarterGui"):SetCore("SendNotification", {Title = "Lee Hub [GHOST]", Text = "Nhấn phím T để Ghost Ball!", Duration = 5}) end end)
    makeToggle(pvpPage, "GHOST BALL (MOBILE)", "10734950020", true, function(state) if state then local m = Instance.new("ScreenGui", core) m.Name = "LeeMobile" local b = Instance.new("TextButton", m) b.Size = UDim2.new(0, 100, 0, 50) b.Position = UDim2.new(0.8, 0, 0.5, 0) b.Text = "KAMUI" b.BackgroundColor3 = bg Instance.new("UIStroke", b).Color = accent b.MouseButton1Click:Connect(ExecuteKamui) else if core:FindFirstChild("LeeMobile") then core.LeeMobile:Destroy() end end end)

    makeToggle(setPage, "INVISIBLE MAP (RADAR)", "10734950020", true, function(state)
        for _, v in pairs(workspace:GetDescendants()) do if v:IsA("BasePart") and v.Name ~= "Baseplate" and not v:IsDescendantOf(p.Character) then v.Transparency = state and 1 or 0 end end
    end)

    local fpsConnection = nil
    makeToggle(setPage, "BOOST FPS (GIẢM LAG)", "10734950020", true, function(state)
        local decalsyeeted = true
        local function optimizeObj(v)
            pcall(function()
                if v:IsA("Part") or v:IsA("Union") or v:IsA("CornerWedgePart") or v:IsA("TrussPart") then v.Material = "Plastic" v.Reflectance = 0
                elseif v:IsA("Decal") or v:IsA("Texture") and decalsyeeted then v.Transparency = 1
                elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then v.Lifetime = NumberRange.new(0)
                elseif v:IsA("Explosion") then v.BlastPressure = 1 v.BlastRadius = 1
                elseif v:IsA("Fire") or v:IsA("SpotLight") or v:IsA("Smoke") or v:IsA("Sparkles") then v.Enabled = false
                elseif v:IsA("MeshPart") then v.Material = "Plastic" v.Reflectance = 0 v.TextureID = 10385902758728957 end
            end)
        end
        if state then
            local g = game local w = g.Workspace local l = g.Lighting local t = w.Terrain
            t.WaterWaveSize = 0 t.WaterWaveSpeed = 0 t.WaterReflectance = 0 t.WaterTransparency = 0 l.GlobalShadows = false l.FogEnd = 9e9 l.Brightness = 0 settings().Rendering.QualityLevel = "Level01"
            for i, v in pairs(g:GetDescendants()) do optimizeObj(v) end
            for i, e in pairs(l:GetChildren()) do if e:IsA("BlurEffect") or e:IsA("SunRaysEffect") or e:IsA("ColorCorrectionEffect") or e:IsA("BloomEffect") or e:IsA("DepthOfFieldEffect") then e.Enabled = false end end
            if fpsConnection then fpsConnection:Disconnect() end fpsConnection = w.DescendantAdded:Connect(function(v) optimizeObj(v) end)
        else
            if fpsConnection then fpsConnection:Disconnect() fpsConnection = nil end
        end
    end)

    task.spawn(function()
        pvpPage.CanvasSize = UDim2.new(0,0,0, listLayout1.AbsoluteContentSize.Y + 20) setPage.CanvasSize = UDim2.new(0,0,0, listLayout2.AbsoluteContentSize.Y + 20)
        ts:Create(lTitle, TweenInfo.new(0.8), {TextTransparency = 0}):Play() ts:Create(bar, TweenInfo.new(1.2), {Size = UDim2.new(1, 0, 1, 0)}):Play() task.wait(1.4)
        ts:Create(loadF, TweenInfo.new(0.4, Enum.EasingStyle.Back), {Size = UDim2.new(0, 0, 0, 0)}):Play() task.wait(0.4) loadF:Destroy()
        toggleIcon.Visible = true main.Visible = true main.Size = UDim2.new(0, 0, 0, 0) ts:Create(main, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 520, 0, 340)}):Play() 
    end)

    local isToggling = false
    toggleIcon.MouseButton1Click:Connect(function()
        if isToggling then return end isToggling = true 
        if main.Visible then local closeTween = ts:Create(main, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Size = UDim2.new(0, 0, 0, 0)}) closeTween:Play() closeTween.Completed:Wait() main.Visible = false 
        else main.Visible = true local openTween = ts:Create(main, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 520, 0, 340)}) openTween:Play() openTween.Completed:Wait() end
        isToggling = false 
    end)
end 

kGetVN.MouseButton1Click:Connect(function() setclipboard(Link_Get_Key_VN) game:GetService("StarterGui"):SetCore("SendNotification", {Title = "Lee Hub", Text = "Đã copy link lấy Key (VN)!", Duration = 3}) end)
kGetEN.MouseButton1Click:Connect(function() setclipboard(Link_Get_Key_EN) game:GetService("StarterGui"):SetCore("SendNotification", {Title = "Lee Hub", Text = "Copied link to get Key (EN)!", Duration = 3}) end)
kCheck.MouseButton1Click:Connect(function() if kInput.Text == Correct_Key then game:GetService("StarterGui"):SetCore("SendNotification", {Title = "Lee Hub", Text = "Key chính xác! Đang tải Hub...", Duration = 3}) StartLeeHub() else game:GetService("StarterGui"):SetCore("SendNotification", {Title = "Lee Hub [LỖI]", Text = "Sai Key rồi ông nội, lấy lại đi!", Duration = 3}) end end)
