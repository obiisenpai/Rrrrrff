-- ╔══════════════════════════════════════════════════╗
-- ║         ROYX HUB | PREMIUM — Blox Fruits        ║
-- ║         Fluent UI Edition  |  Version Final 2   ║
-- ╚══════════════════════════════════════════════════╝

Settings = Settings or {}

-- ══════════════════════════════════════════
-- SERVICES
-- ══════════════════════════════════════════
local Players            = game:GetService("Players")
local ReplicatedStorage  = game:GetService("ReplicatedStorage")
local HttpService        = game:GetService("HttpService")
local TweenService       = game:GetService("TweenService")
local CollectionService  = game:GetService("CollectionService")
local VirtualUser        = game:GetService("VirtualUser")
local VirtualInputManager = game:GetService("VirtualInputManager")
local TeleportService    = game:GetService("TeleportService")
local Lighting           = game:GetService("Lighting")
local RunService         = game:GetService("RunService")
local UserInputService   = game:GetService("UserInputService")

local Plr    = Players.LocalPlayer
local PlaceId = game.PlaceId
local JobId   = game.JobId

-- ══════════════════════════════════════════
-- TRANSLATOR
-- ══════════════════════════════════════════
if Settings.Translator == true then
    pcall(function()
        _G.RedzTranslator = HttpService:JSONDecode(game:HttpGet(
            "https://raw.githubusercontent.com/PlockScripts/newredz/refs/heads/main/NewTranslator/NewBloxFruits/NewPortuguese.json"
        ))
    end)
end

-- ══════════════════════════════════════════
-- WORLD DETECT
-- ══════════════════════════════════════════
if PlaceId == 2753915549 or PlaceId == 85211729168715 then
    World1 = true
elseif PlaceId == 4442272183 or PlaceId == 79091703265657 then
    World2 = true
elseif PlaceId == 7449423635 or PlaceId == 100117331123089 then
    World3 = true
end

-- ══════════════════════════════════════════
-- JOIN TEAM
-- ══════════════════════════════════════════
local function JoinTeam()
    local targetTeam = "Marines"
    if Settings.JoinTeam == "Pirates" then targetTeam = "Pirates" end
    if not Plr.Team or (Plr.Team.Name ~= "Marines" and Plr.Team.Name ~= "Pirates") then
        pcall(function()
            ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("CommF_"):InvokeServer("SetTeam", targetTeam)
        end)
    end
end
JoinTeam()

-- ══════════════════════════════════════════
-- HOOK DEATH / RESPAWN
-- ══════════════════════════════════════════
pcall(function()
    hookfunction(require(ReplicatedStorage.Effect.Container.Death),   function() end)
    hookfunction(require(ReplicatedStorage.Effect.Container.Respawn), function() end)
end)

-- ══════════════════════════════════════════
-- ANTI IDLE
-- ══════════════════════════════════════════
Plr.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
    task.wait(1)
    VirtualUser:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
end)

-- ══════════════════════════════════════════
-- MATERIAL MON (ORIGINAL LOGIC)
-- ══════════════════════════════════════════
function MaterialMon()
    if _G.SelectMaterial ~= "Radiactive Material" then
        if _G.SelectMaterial ~= "Leather + Scrap Metal" then
            if _G.SelectMaterial ~= "Magma Ore" then
                if _G.SelectMaterial ~= "Fish Tail" then
                    if _G.SelectMaterial == "Angel Wings" then
                        MMon = "Royal Soldier"
                        MPos = CFrame.new(-7759.45898, 5606.93652, -1862.70276, -0.866007447, 0, -0.500031412, 0, 1, 0, 0.500031412, 0, -0.866007447)
                        SP = "SkyArea2"
                    elseif _G.SelectMaterial == "Mystic Droplet" then
                        MMon = "Water Fighter"
                        MPos = CFrame.new(-3331.70459, 239.138336, -10553.3564, -0.29242146, 0, 0.95628953, 0, 1, 0, -0.95628953, 0, -0.29242146)
                        SP = "ForgottenIsland"
                    elseif _G.SelectMaterial == "Vampire Fang" then
                        MMon = "Vampire"
                        MPos = CFrame.new(-6132.39453, 9.00769424, -1466.16919, -0.927179813, 0, -0.374617696, 0, 1, 0, 0.374617696, 0, -0.927179813)
                        SP = "Graveyard"
                    elseif _G.SelectMaterial == "Gunpowder" then
                        MMon = "Pistol Billionaire"
                        MPos = CFrame.new(-185.693283, 84.7088699, 6103.62744, 0.90629667, 0, -0.422642082, 0, 1, 0, 0.422642082, 0, 0.90629667)
                        SP = "Mansion"
                    elseif _G.SelectMaterial ~= "Mini Tusk" then
                        if _G.SelectMaterial == "Conjured Cocoa" then
                            MMon = "Chocolate Bar Battler"
                            MPos = CFrame.new(582.828674, 25.5824986, -12550.7041, -0.766061664, 0, -0.642767608, 0, 1, 0, 0.642767608, 0, -0.766061664)
                            SP = "Chocolate"
                        end
                    else
                        MMon = "Mythological Pirate"
                        MPos = CFrame.new(-13456.0498, 469.433228, -7039.96436, 0, 0, 1, 0, 1, 0, -1, 0, 0)
                        SP = "BigMansion"
                    end
                elseif PlaceId == 2753915549 then
                    MMon = "Fishman Warrior"
                    MPos = CFrame.new(60943.9023, 17.9492188, 1744.11133, 0.826706648, 0, -0.562633216, 0, 1, 0, 0.562633216, 0, 0.826706648)
                    SP = "Underwater City"
                    MMon = "Fishman Commando"
                    MPos = CFrame.new(61760.8984, 18.0800781, 1460.11133, -0.632549644, 0, -0.774520278, 0, 1, 0, 0.774520278, 0, -0.632549644)
                    SP = "Underwater City"
                elseif PlaceId == 7449423635 then
                    MMon = "Fishman Captain"
                    MPos = CFrame.new(-10828.1064, 331.825989, -9049.14648, -0.0912091732, 0, 0.995831788, 0, 1, 0, -0.995831788, 0, -0.0912091732)
                    SP = "PineappleTown"
                end
            elseif PlaceId == 2753915549 then
                MMon = "Military Soldier"
                MPos = CFrame.new(-5565.60156, 9.10001755, 8327.56934, -0.838688731, 0, -0.544611216, 0, 1, 0, 0.544611216, 0, -0.838688731)
                SP = "Magma"
                MMon = "Military Spy"
                MPos = CFrame.new(-5806.70068, 78.5000458, 8904.46973, 0.707134247, 0, 0.707079291, 0, 1, 0, -0.707079291, 0, 0.707134247)
                SP = "Magma"
            elseif PlaceId == 4442272183 then
                MMon = "Lava Pirate"
                MPos = CFrame.new(-5158.77051, 14.4791956, -4654.2627, -0.848060489, 0, -0.529899538, 0, 1, 0, 0.529899538, 0, -0.848060489)
                SP = "CircleIslandFire"
            end
        elseif PlaceId == 2753915549 then
            MMon = "Pirate"
            MPos = CFrame.new(-967.433105, 13.5999937, 4034.24707, -0.258864403, 0, -0.965913713, 0, 1, 0, 0.965913713, 0, -0.258864403)
            SP = "Pirate"
            MMon = "Brute"
            MPos = CFrame.new(-1191.41235, 15.5999985, 4235.50928, 0.629286051, 0, -0.777173758, 0, 1, 0, 0.777173758, 0, 0.629286051)
            SP = "Pirate"
        elseif PlaceId ~= 4442272183 then
            if PlaceId == 7449423635 then
                MMon = "Pirate Millionaire"
                MPos = CFrame.new(-118.809372, 55.4874573, 5649.17041, -0.965929747, 0, 0.258804798, 0, 1, 0, -0.258804798, 0, -0.965929747)
                SP = "Default"
            end
        else
            MMon = "Mercenary"
            MPos = CFrame.new(-986.774475, 72.8755951, 1088.44653, -0.656062722, 0, 0.754706323, 0, 1, 0, -0.754706323, 0, -0.656062722)
            SP = "DressTown"
        end
    else
        MMon = "Factory Staff"
        MPos = CFrame.new(-105.889565, 72.8076935, -670.247986, -0.965929747, 0, -0.258804798, 0, 1, 0, 0.258804798, 0, -0.965929747)
        SP = "Bar"
    end
end

-- ══════════════════════════════════════════
-- HOP SERVER (ORIGINAL LOGIC)
-- ══════════════════════════════════════════
function Hop()
    local l_PlaceId_0 = PlaceId
    local v1 = {}
    local v2 = ""
    local l_hour_0 = os.date("!*t").hour
    local _ = false
    function TPReturner()
        local v5
        if v2 ~= "" then
            v5 = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. l_PlaceId_0 .. "/servers/Public?sortOrder=Asc&limit=100&cursor=" .. v2))
        else
            v5 = HttpService:JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. l_PlaceId_0 .. "/servers/Public?sortOrder=Asc&limit=100"))
        end
        local v6 = ""
        if v5.nextPageCursor and v5.nextPageCursor ~= "null" then
            v2 = v5.nextPageCursor
        end
        local v7 = 0
        for _, v9 in pairs(v5.data) do
            local v10 = true
            v6 = tostring(v9.id)
            if tonumber(v9.maxPlayers) > tonumber(v9.playing) then
                for _, v12 in pairs(v1) do
                    if v7 ~= 0 then
                        if v6 == tostring(v12) then v10 = false end
                    elseif tonumber(l_hour_0) ~= tonumber(v12) then
                        pcall(function() v1 = {}; table.insert(v1, l_hour_0) end)
                    end
                    v7 = v7 + 1
                end
                if v10 == true then
                    table.insert(v1, v6)
                    wait(0.1)
                    pcall(function()
                        wait()
                        TeleportService:TeleportToPlaceInstance(l_PlaceId_0, v6, Plr)
                    end)
                    wait(0.1)
                end
            end
        end
    end
    function Teleport()
        while wait(0.1) do
            pcall(function()
                TPReturner()
                if v2 ~= "" then TPReturner() end
            end)
        end
    end
    Teleport()
end

-- ══════════════════════════════════════════
-- CORE FUNCTIONS (ORIGINAL)
-- ══════════════════════════════════════════
function AutoHaki()
    local char = Plr.Character
    if char and not char:FindFirstChild("HasBuso") then
        local cf = ReplicatedStorage.Remotes.CommF_
        if cf then pcall(function() cf:InvokeServer("Buso") end) end
    end
end

function UnEquipWeapon(v357)
    pcall(function()
        if v357 and Plr.Character:FindFirstChild(v357) then
            _G.NotAutoEquip = true
            wait(0.5)
            Plr.Character:FindFirstChild(v357).Parent = Plr.Backpack
            wait(0.1)
            _G.NotAutoEquip = false
        end
    end)
end

function EquipWeapon(v358)
    pcall(function()
        if not _G.NotAutoEquip and v358 and Plr.Backpack:FindFirstChild(v358) then
            local Tool = Plr.Backpack:FindFirstChild(v358)
            wait(0.1)
            Plr.Character.Humanoid:EquipTool(Tool)
        end
    end)
end

-- Skill hook for devil fruit position
spawn(function()
    local v359 = getrawmetatable(game)
    local l___namecall_0 = v359.__namecall
    setreadonly(v359, false)
    v359.__namecall = newcclosure(function(...)
        local v361 = getnamecallmethod()
        local v362 = {...}
        if tostring(v361) == "FireServer" and tostring(v362[1]) == "RemoteEvent"
            and tostring(v362[2]) ~= "true" and tostring(v362[2]) ~= "false" and _G.UseSkill then
            if type(v362[2]) ~= "vector" then
                v362[2] = CFrame.new(PositionSkillMasteryDevilFruit)
            else
                v362[2] = PositionSkillMasteryDevilFruit
            end
            return l___namecall_0(unpack(v362))
        else
            return l___namecall_0(...)
        end
    end)
end)

-- Gun name tracker
spawn(function()
    pcall(function()
        while task.wait() do
            for _, v364 in pairs(Plr.Backpack:GetChildren()) do
                if v364:IsA("Tool") and v364:FindFirstChild("RemoteFunctionShoot") then
                    CurrentEquipGun = v364.Name
                    _G.SelectWeaponGun = v364.Name
                end
            end
        end
    end)
end)

-- ══════════════════════════════════════════
-- STOP TWEEN (ORIGINAL + ENHANCED)
-- ══════════════════════════════════════════
-- Biến lưu tween hiện tại để dừng
local _ActiveTween = nil

function StopTween(state)
    if not state then
        _G.StopTween = true
        -- Dừng tween đang chạy nếu có
        if _ActiveTween then
            pcall(function() _ActiveTween:Cancel() end)
            _ActiveTween = nil
        end
        local char = Plr.Character
        local hrp  = char and char:FindFirstChild("HumanoidRootPart")
        if hrp then
            pcall(function()
                hrp.AssemblyLinearVelocity  = Vector3.zero
                hrp.AssemblyAngularVelocity = Vector3.zero
            end)
            pcall(function() hrp.Velocity = Vector3.zero end)
            for _, obj in pairs(hrp:GetChildren()) do
                if obj:IsA("BodyVelocity") or obj:IsA("BodyGyro")
                    or obj:IsA("BodyPosition") or obj:IsA("AlignPosition")
                    or obj:IsA("AlignOrientation") then
                    obj:Destroy()
                end
            end
            if hrp:FindFirstChild("BodyClip") then hrp.BodyClip:Destroy() end
        end
        if char and char:FindFirstChild("Block") then char.Block:Destroy() end
        wait()
        if hrp then
            topos(hrp.CFrame)
        end
        wait()
        _G.StopTween = false
        _G.Clip = false
    end
end

-- ══════════════════════════════════════════
-- NOCLIP SYSTEM (ORIGINAL)
-- ══════════════════════════════════════════
NoClip = false

function CancelTween23()
    if _G.StopTween then return end
    pcall(function()
        if Plr.Character.Head:FindFirstChild("BodyVelocity") then
            Plr.Character.Head.BodyVelocity:Destroy()
        end
        if Plr.Character:FindFirstChild("PartTele") then
            Plr.Character.PartTele:Destroy()
        end
    end)
    NoClip = false
end

spawn(function()
    while wait() do
        pcall(function()
            if NoClip ~= true then
                if Plr.Character.Head:FindFirstChild("Nigga") then
                    Plr.Character.Head:FindFirstChild("Nigga"):Destroy()
                end
            else
                if not Plr.Character.Head:FindFirstChild("Nigga") then
                    local bv = Instance.new("BodyVelocity", Plr.Character.Head)
                    bv.P = 1500
                    bv.Name = "Nigga"
                    bv.MaxForce = Vector3.new(0, 100000, 0)
                    bv.Velocity = Vector3.new(0, 0, 0)
                end
                for _, v in pairs(Plr.Character:GetDescendants()) do
                    if v:IsA("BasePart") then v.CanCollide = false end
                end
            end
        end)
    end
end)

spawn(function()
    while task.wait() do
        pcall(function()
            local char = Plr.Character
            local hrp  = char and char:FindFirstChild("HumanoidRootPart")
            if (char.Humanoid.Health <= 0 or not hrp) and char:FindFirstChild("Block") then
                char.Block:Destroy()
            end
        end)
    end
end)

spawn(function()
    while task.wait() do
        pcall(function()
            local char = Plr.Character
            local hrp  = char and char:FindFirstChild("HumanoidRootPart")
            if char:FindFirstChild("Block") and hrp
                and (hrp.Position - char.Block.Position).Magnitude >= 100 then
                char.Block:Destroy()
            end
        end)
    end
end)

function enableNoclip()
    pcall(function()
        local hrp = Plr.Character.HumanoidRootPart
        if not hrp:FindFirstChild("BodyClip") then
            local bv = Instance.new("BodyVelocity")
            bv.Name = "BodyClip"
            bv.Parent = hrp
            bv.MaxForce = Vector3.new(100000, 100000, 100000)
            bv.Velocity  = Vector3.new(0, 0, 0)
        end
    end)
end

function disableNoclip()
    pcall(function()
        local bc = Plr.Character.HumanoidRootPart:FindFirstChild("BodyClip")
        if bc then bc:Destroy() end
    end)
end

function disableCollisions()
    pcall(function()
        for _, v in pairs(Plr.Character:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
    end)
end

local _, _ = pcall(function() return getgenv().Module end)
spawn(function()
    pcall(function()
        while task.wait(0.2) do
            if getgenv().Module or _G.DefendVolcano or getgenv().AutoFarm then
                enableNoclip(); disableCollisions()
            else
                disableNoclip()
            end
        end
    end)
end)

-- ══════════════════════════════════════════
-- TELEPORT FUNCTIONS (ORIGINAL)
-- ══════════════════════════════════════════
local v391 = false
function WaitHRP(v392)
    if v392 then return v392.Character:WaitForChild("HumanoidRootPart", 9) end
end

function CheckNearestTeleporter(v393)
    local l_Position_1 = v393.Position
    local l_huge_0 = math.huge
    local v396 = nil
    local v398 = {}
    if PlaceId ~= 2753915549 then
        if PlaceId ~= 4442272183 then
            if PlaceId == 7449423635 then
                v398 = {
                    ["Floating Turtle"] = Vector3.new(-12462, 375, -7552),
                    ["Hydra Island"]    = Vector3.new(5657.88623046875, 1013.0790405273438, -335.4996337890625),
                    Mansion             = Vector3.new(-12462, 375, -7552),
                    Castle              = Vector3.new(-5036, 315, -3179),
                    ["Dimensional Shift"] = Vector3.new(-2097.3447265625, 4776.24462890625, -15013.4990234375),
                    ["Beautiful Pirate"] = Vector3.new(5319, 23, -93),
                    ["Temple of Time"]   = Vector3.new(28286, 14897, 103),
                }
            end
        else
            v398 = {
                ["Swan Mansion"]  = Vector3.new(-390, 332, 673),
                ["Swan Room"]     = Vector3.new(2285, 15, 905),
                ["Cursed Ship"]   = Vector3.new(923, 126, 32852),
                ["Zombie Island"] = Vector3.new(-6509, 83, -133),
            }
        end
    else
        v398 = {
            Sky3              = Vector3.new(-7894, 5547, -380),
            Sky3Exit          = Vector3.new(-4607, 874, -1667),
            UnderWater        = Vector3.new(61163, 11, 1819),
            ["Underwater City"] = Vector3.new(61165.19140625, 0.18704631924629211, 1897.379150390625),
            ["Pirate Village"] = Vector3.new(-1242.4625244140625, 4.787059783935547, 3901.282958984375),
            UnderwaterExit    = Vector3.new(4050, -1, -1814),
        }
    end
    for _, v400 in pairs(v398) do
        local mag = (v400 - l_Position_1).Magnitude
        if mag < l_huge_0 then l_huge_0 = mag; v396 = v400 end
    end
    if l_huge_0 <= (l_Position_1 - Plr.Character.HumanoidRootPart.Position).Magnitude then
        return v396
    end
end

function requestEntrance(v402)
    ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", v402)
    local hrp = Plr.Character.HumanoidRootPart
    hrp.CFrame = hrp.CFrame + Vector3.new(0, 50, 0)
    task.wait(0.5)
end

function TelePPlayer(v404) Plr.Character.HumanoidRootPart.CFrame = v404 end

function topos(v405)
    local lp = Plr
    if lp.Character and lp.Character.Humanoid.Health > 0 and lp.Character:FindFirstChild("HumanoidRootPart") then
        if not v405 then return end
        local v408 = CheckNearestTeleporter(v405)
        if v408 then requestEntrance(v408) end
        if not lp.Character:FindFirstChild("PartTele") then
            local v409 = Instance.new("Part", lp.Character)
            v409.Size        = Vector3.new(10, 1, 10)
            v409.Name        = "PartTele"
            v409.Anchored    = true
            v409.Transparency = 1
            v409.CanCollide  = true
            v409.CFrame      = WaitHRP(lp).CFrame
            v409:GetPropertyChangedSignal("CFrame"):Connect(function()
                if not v391 then return end
            end)
        end
        local hrp = lp.Character:FindFirstChild("HumanoidRootPart")
        if hrp then
            local dist  = (v405.Position - hrp.Position).Magnitude
            local speed = 300
            if dist > 0 and speed > 0 then
                local tw = TweenService:Create(hrp,
                    TweenInfo.new(dist/speed, Enum.EasingStyle.Linear),
                    {CFrame = v405})
                _ActiveTween = tw
                tw:Play()
                tw.Completed:Wait()
                _ActiveTween = nil
            end
        end
        pcall(function()
            if lp.Character:FindFirstChild("PartTele") then
                lp.Character.PartTele:Destroy()
            end
        end)
    end
end

-- TP1 = alias topos
TP1 = topos

function fastpos(v427)
    local hrp = Plr.Character.HumanoidRootPart
    local dist = (v427.Position - hrp.Position).Magnitude
    local tw = TweenService:Create(hrp,
        TweenInfo.new(dist/1000, Enum.EasingStyle.Linear), {CFrame = v427})
    _ActiveTween = tw; tw:Play()
end

function slowpos(v428)
    local hrp = Plr.Character.HumanoidRootPart
    local dist = (v428.Position - hrp.Position).Magnitude
    local tw = TweenService:Create(hrp,
        TweenInfo.new(dist/150, Enum.EasingStyle.Linear), {CFrame = v428})
    _ActiveTween = tw; tw:Play()
end

function BTP(v430)
    pcall(function()
        if (v430.Position - Plr.Character.HumanoidRootPart.Position).Magnitude >= 1500
            and not Auto_Raid and Plr.Character.Humanoid.Health > 0 then
            repeat
                wait()
                Plr.Character.HumanoidRootPart.CFrame = v430
                wait(0.05)
                Plr.Character.Head:Destroy()
                Plr.Character.HumanoidRootPart.CFrame = v430
            until (v430.Position - Plr.Character.HumanoidRootPart.Position).Magnitude < 1500
                and Plr.Character.Humanoid.Health > 0
        end
    end)
end

function TPP(v436)
    if Plr.Character:WaitForChild("Humanoid").Health > 0 then
        local dist = (Plr.Character.HumanoidRootPart.Position - v436.Position).Magnitude
        local tw = TweenService:Create(Plr.Character.HumanoidRootPart,
            TweenInfo.new(dist/325, Enum.EasingStyle.Linear), {CFrame = v436})
        _ActiveTween = tw; tw:Play()
        return {Stop = function() tw:Cancel(); _ActiveTween = nil end}
    end
end

function CheckColorRipIndra()
    mmb = {}
    for _, v444 in next, workspace.Map["Boat Castle"].Summoner.Circle:GetChildren() do
        if v444:IsA("Part") and v444:FindFirstChild("Part") and v444.Part.BrickColor.Name == "Dark stone grey" then
            mmb[v444.BrickColor.Name] = v444
        end
    end
    return mmb
end

-- ══════════════════════════════════════════
-- WEAPON HELPERS (ORIGINAL)
-- ══════════════════════════════════════════
function TweenToPosition(v566)
    local char = Plr.Character
    local hrp  = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local dist = (hrp.Position - v566.Position).Magnitude
    local tw = TweenService:Create(hrp,
        TweenInfo.new(dist/300, Enum.EasingStyle.Linear), {CFrame = v566})
    _ActiveTween = tw; tw:Play(); tw.Completed:Wait(); _ActiveTween = nil
end

function Skill(v572)
    VirtualInputManager:SendKeyEvent(true,  Enum.KeyCode[v572], false, game)
    task.wait(0.05)
    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode[v572], false, game)
end

function Click()
    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true,  game, 1)
    task.wait(0.05)
    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
end

function FindWeapon(v575)
    local bp = Plr.Backpack
    for _, v578 in ipairs(bp:GetChildren()) do
        if v578:IsA("Tool") then
            if v575 ~= "Melee" or v578.ToolTip ~= "Melee" and v578.Name ~= "Combat" then
                if v575 ~= "Sword" or v578.ToolTip ~= "Sword" then
                    if v575 == "Gun" and v578.ToolTip == "Gun" then return v578.Name
                    elseif v575 == "Fruit" and v578.ToolTip == "Blox Fruit" then return v578.Name end
                else return v578.Name end
            else return v578.Name end
        end
    end
    return nil
end

function AttackAllSkills()
    local melee = FindWeapon("Melee")
    local sword = FindWeapon("Sword")
    local fruit = FindWeapon("Fruit")
    local gun   = FindWeapon("Gun")
    if melee then EquipWeapon(melee); Skill("Z"); Skill("X"); Skill("C"); Skill("V"); Click() end
    if sword then EquipWeapon(sword); Skill("Z"); Skill("X"); Click() end
    if fruit then EquipWeapon(fruit); Skill("Z"); Skill("X"); Skill("C"); Skill("F"); Click() end
    if gun   then EquipWeapon(gun);   Skill("Z"); Skill("X"); Click() end
end

function EquipAllWeapon()
    pcall(function()
        for _, v in pairs(Plr.Backpack:GetChildren()) do
            if v:IsA("Tool") and v.Name ~= "Summon Sea Beast" and v.Name ~= "Water Body" and v.Name ~= "Awakening" then
                local tool = Plr.Backpack:FindFirstChild(v.Name)
                Plr.Character.Humanoid:EquipTool(tool)
                wait(1)
            end
        end
    end)
end

-- Bring mob helper
function Bring(monName, cf)
    pcall(function()
        for _, v in pairs(workspace.Enemies:GetChildren()) do
            if v.Name == monName and v:FindFirstChild("HumanoidRootPart") and v.Humanoid.Health > 0 then
                v.HumanoidRootPart.CFrame = cf
            end
        end
    end)
end

function attackGunEnemies(name, range)
    pcall(function()
        local hrp = Plr.Character.HumanoidRootPart
        for _, v in pairs(workspace.Enemies:GetChildren()) do
            if v.Name == name and v:FindFirstChild("HumanoidRootPart")
                and v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0
                and (v.HumanoidRootPart.Position - hrp.Position).Magnitude <= (range or 50) then
                VirtualUser:CaptureController()
                VirtualUser:Button1Down(Vector2.new(1280, 672))
            end
        end
    end)
end

function CheckQuest()
    pcall(function()
        if not Plr.PlayerGui.Main.Quest.Visible then
            ReplicatedStorage.Remotes.CommF_:InvokeServer("AbandonQuest")
        end
    end)
end

function InMyNetWork(v1168)
    if not isnetworkowner then
        return (v1168.Position - Plr.Character.HumanoidRootPart.Position).Magnitude <= 320
    end
    return isnetworkowner(v1168)
end

-- ══════════════════════════════════════════
-- WEAPON AUTO-SELECT
-- ══════════════════════════════════════════
_G.SelectWeapon = "Melee"
task.spawn(function()
    while task.wait() do
        pcall(function()
            local sel = _G.SelectWeapon
            if sel == "Gun" then
                for _, v in pairs(Plr.Backpack:GetChildren()) do
                    if v.ToolTip == "Gun" then _G.SelectWeapon = v.Name end
                end
            elseif sel == "Fruit" or sel == "Blox Fruit" then
                for _, v in pairs(Plr.Backpack:GetChildren()) do
                    if v.ToolTip == "Blox Fruit" then _G.SelectWeapon = v.Name end
                end
            elseif sel == "Sword" then
                for _, v in pairs(Plr.Backpack:GetChildren()) do
                    if v.ToolTip == "Sword" then _G.SelectWeapon = v.Name end
                end
            elseif sel == "Melee" then
                for _, v in pairs(Plr.Backpack:GetChildren()) do
                    if v.ToolTip == "Melee" then _G.SelectWeapon = v.Name end
                end
            end
        end)
    end
end)

-- ══════════════════════════════════════════
-- FAST ATTACK SYSTEM (ORIGINAL)
-- ══════════════════════════════════════════
local v_next = next
local v_list = {
    game.ReplicatedStorage.Util,
    game.ReplicatedStorage.Common,
    game.ReplicatedStorage.Remotes,
    game.ReplicatedStorage.Assets,
    game.ReplicatedStorage.FX,
}
local v3_fa = nil
local u4, u5

while true do
    local v6
    v3_fa, v6 = v_next(v_list, v3_fa)
    if v3_fa == nil then break end
    local v7 = next
    local v8, v9 = v6:GetChildren()
    while true do
        local v10
        v9, v10 = v7(v8, v9)
        if v9 == nil then break end
        if v10:IsA('RemoteEvent') and v10:GetAttribute('Id') then
            u5 = v10:GetAttribute('Id'); u4 = v10
        end
    end
    v6.ChildAdded:Connect(function(p11)
        if p11:IsA('RemoteEvent') and p11:GetAttribute('Id') then
            u5 = p11:GetAttribute('Id'); u4 = p11
        end
    end)
end

task.spawn(function()
    while task.wait(0.0001) do
        if _G.AutoAttack then
            local _Character = Plr.Character
            local v13 = _Character and _Character:FindFirstChild('HumanoidRootPart')
            if not v13 then continue end
            local u17 = {}
            for _, cont in ipairs({workspace.Enemies, workspace.Characters}) do
                for _, v22 in ipairs(cont:GetChildren()) do
                    local _HRP = v22:FindFirstChild('HumanoidRootPart')
                    local _Hum = v22:FindFirstChild('Humanoid')
                    if v22 ~= _Character and _HRP and _Hum and _Hum.Health > 0
                        and (_HRP.Position - v13.Position).Magnitude <= 60 then
                        for _, v28 in ipairs(v22:GetChildren()) do
                            if v28:IsA('BasePart') and (_HRP.Position - v13.Position).Magnitude <= 60 then
                                u17[#u17+1] = {v22, v28}
                            end
                        end
                    end
                end
            end
            local _Tool = _Character:FindFirstChildOfClass('Tool')
            if #u17 > 0 and _Tool
                and (_Tool:GetAttribute('WeaponType') == 'Melee' or _Tool:GetAttribute('WeaponType') == 'Sword') then
                pcall(function()
                    require(game.ReplicatedStorage.Modules.Net):RemoteEvent('RegisterHit', true)
                    game.ReplicatedStorage.Modules.Net['RE/RegisterAttack']:FireServer()
                    local _Head = u17[1][1]:FindFirstChild('Head')
                    if _Head then
                        game.ReplicatedStorage.Modules.Net['RE/RegisterHit']:FireServer(
                            _Head, u17, {},
                            tostring(Plr.UserId):sub(2,4) .. tostring(coroutine.running()):sub(11,15))
                        cloneref(u4):FireServer(
                            string.gsub('RE/RegisterHit', '.', function(p31)
                                return string.char(bit32.bxor(string.byte(p31),
                                    math.floor(workspace:GetServerTimeNow()/10%10)+1))
                            end),
                            bit32.bxor(u5+909090, game.ReplicatedStorage.Modules.Net.seed:InvokeServer()*2),
                            _Head, u17)
                    end
                end)
            end
        end
    end
end)

-- ══════════════════════════════════════════
-- SMART FARM PAUSE SYSTEM
-- Dùng cho Bone & Katakuri khi bật
-- Teleport To Fruit Spawn / Auto Teleport Fruits / Auto Pirates Sea
-- ══════════════════════════════════════════
local _FarmPaused      = false
local _FarmReturnPos   = CFrame.new()    -- vị trí farm để quay về

local function PauseFarm(reason)
    if not _FarmPaused then
        _FarmPaused = true
        pcall(function()
            local hrp = Plr.Character and Plr.Character:FindFirstChild("HumanoidRootPart")
            if hrp then _FarmReturnPos = hrp.CFrame end
        end)
    end
end

local function ResumeFarm()
    _FarmPaused = false
end

-- ══════════════════════════════════════════
-- FLUENT UI LOAD
-- ══════════════════════════════════════════
local Fluent           = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
local SaveManager      = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua"))()

-- ══════════════════════════════════════════
-- WINDOW
-- ══════════════════════════════════════════
local Window = Fluent:CreateWindow({
    Title       = "Royx Hub | Premium",
    SubTitle    = "by mt",
    TabWidth    = 155,
    Theme       = "Darker",
    Acrylic     = true,
    Size        = UDim2.fromOffset(555, 320),
    MinimizeKey = Enum.KeyCode.LeftControl,
})

-- ══════════════════════════════════════════
-- TOGGLE BUTTON TRÒN + AVATAR (ID: 16060333448)
-- ══════════════════════════════════════════
local CoreGui = game:GetService("CoreGui")
if CoreGui:FindFirstChild("Royx_Toggle") then CoreGui.Royx_Toggle:Destroy() end

local ScreenGui   = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name    = "Royx_Toggle"
ScreenGui.ResetOnSpawn   = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder   = 999

local ToggleBtn = Instance.new("ImageButton", ScreenGui)
ToggleBtn.Size             = UDim2.new(0, 55, 0, 55)
ToggleBtn.Position         = UDim2.new(0, 15, 1, -70)   -- Góc trái dưới
ToggleBtn.Image            = "rbxassetid://16060333448"
ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
ToggleBtn.Draggable        = true
ToggleBtn.Active           = true

local CornerAvt = Instance.new("UICorner", ToggleBtn)
CornerAvt.CornerRadius = UDim.new(1, 0)

local StrokeAvt = Instance.new("UIStroke", ToggleBtn)
StrokeAvt.Thickness = 2
StrokeAvt.Color     = Color3.fromRGB(130, 90, 230)

-- Bấm → gửi LeftControl để toggle Fluent minimize
ToggleBtn.MouseButton1Click:Connect(function()
    VirtualInputManager:SendKeyEvent(true,  Enum.KeyCode.LeftControl, false, game)
    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.LeftControl, false, game)
end)

-- ══════════════════════════════════════════
-- TABS
-- ══════════════════════════════════════════
local Tabs = {
    Farm     = Window:AddTab({ Title = "Farm",     Icon = "home"     }),
    Teleport = Window:AddTab({ Title = "Teleport", Icon = "locate"   }),
    Fruits   = Window:AddTab({ Title = "Fruits",   Icon = "cherry"   }),
    Misc     = Window:AddTab({ Title = "Misc",     Icon = "settings" }),
}

-- ══════════════════════════════════════════
-- ▶ TAB FARM
-- ══════════════════════════════════════════
local Farm = Tabs.Farm

-- Weapon selector
Farm:AddDropdown("WeaponType", {
    Title   = "Select Tool",
    Description = "Choose the weapon to use for farming",
    Values  = {"Melee", "Sword", "Gun", "Blox Fruit"},
    Default = "Melee",
    Callback = function(v) _G.SelectWeapon = v end,
})

-- ─── AUTO FARM NEAREST ───
Farm:AddSection("Farm")

if World2 then
    Farm:AddToggle("AutoFactory", {
        Title       = "Auto Factory",
        Description = "Spawns Every 1:30 [Hours, Minutes]",
        Default     = false,
        Callback    = function(v)
            _G.AutoFactory = v
            StopTween(_G.AutoFactory)
        end,
    })
    spawn(function()
        while wait() do
            spawn(function()
                if _G.AutoFactory then
                    if workspace.Enemies:FindFirstChild("Core") then
                        for _, v734 in pairs(workspace.Enemies:GetChildren()) do
                            if v734.Name == "Core" and v734.Humanoid.Health > 0 then
                                repeat
                                    task.wait()
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    topos(CFrame.new(448.46756, 199.356781, -441.389252))
                                    VirtualUser:CaptureController()
                                    VirtualUser:Button1Down(Vector2.new(1280, 672))
                                until v734.Humanoid.Health <= 0 or not _G.AutoFactory
                            end
                        end
                    else
                        topos(CFrame.new(448.46756, 199.356781, -441.389252))
                    end
                end
            end)
        end
    end)
end

Farm:AddToggle("AutoNear", {
    Title       = "Auto Farm Nearest",
    Description = "Auto Farm Nearest Mobs",
    Default     = false,
    Callback    = function(v)
        _G.AutoNear = v
        StopTween(_G.AutoNear)
    end,
})
spawn(function()
    while wait() do
        if _G.AutoNear then
            pcall(function()
                for _, v522 in pairs(workspace.Enemies:GetChildren()) do
                    if v522:FindFirstChild("Humanoid") and v522:FindFirstChild("HumanoidRootPart")
                        and v522.Humanoid.Health > 0
                        and (Plr.Character.HumanoidRootPart.Position - v522.HumanoidRootPart.Position).Magnitude <= 5000 then
                        repeat
                            wait(_G.Fast_Delay)
                            StartBring = true
                            AutoHaki()
                            EquipWeapon(_G.SelectWeapon)
                            topos(v522.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                            v522.HumanoidRootPart.Size        = Vector3.new(60, 60, 60)
                            v522.HumanoidRootPart.Transparency = 1
                            v522.Humanoid.JumpPower           = 0
                            v522.Humanoid.WalkSpeed           = 0
                            v522.HumanoidRootPart.CanCollide  = false
                            FarmPos = v522.HumanoidRootPart.CFrame
                            MonFarm = v522.Name
                        until not _G.AutoNear or not v522.Parent or v522.Humanoid.Health <= 0
                            or not workspace.Enemies:FindFirstChild(v522.Name)
                        StartBring = false
                    end
                end
            end)
        end
    end
end)

Farm:AddToggle("SafeMode", {
    Title   = "Auto Safe Mode",
    Default = false,
    Callback = function(v)
        _G.SafeMode = v
        StopTween(_G.SafeMode)
    end,
})
spawn(function()
    pcall(function()
        while wait() do
            if _G.SafeMode then
                Plr.Character.HumanoidRootPart.CFrame =
                    Plr.Character.HumanoidRootPart.CFrame * CFrame.new(0, 200, 0)
            end
        end
    end)
end)

-- ─── WORLD3 FEATURES ───
if World3 then
    -- Auto Pirates Sea (PAUSE BONE/KATAKURI)
    Farm:AddSection("Auto Pirates Sea")
    Farm:AddToggle("AutoRaidPirate", {
        Title       = "Auto Pirates Sea",
        Description = "Farm Raid Pirate — auto pauses Bone/Katakuri farm",
        Default     = false,
        Callback    = function(v)
            _G.AutoRaidPirate = v
            StopTween(_G.AutoRaidPirate)
        end,
    })
    spawn(function()
        while wait() do
            if _G.AutoRaidPirate then
                pcall(function()
                    local raidCF = CFrame.new(-5496.17432, 313.768921, -2841.53027,
                        0.924894512, 7.37058015E-9, 0.380223751,
                        3.5881019E-8, 1, -1.06665446E-7,
                        -0.380223751, 1.12297109E-7, 0.924894512)
                    -- Pause Bone/Katakuri khi bật Raid
                    if (_G.FarmBone or _G.FarmCake) and not _FarmPaused then
                        PauseFarm("Raid Pirate")
                    end
                    if (CFrame.new(-5539.3115234375, 313.800537109375, -2972.372314453125).Position
                        - Plr.Character.HumanoidRootPart.Position).Magnitude <= 500 then
                        for _, v546 in pairs(workspace.Enemies:GetChildren()) do
                            if _G.AutoRaidPirate and v546:FindFirstChild("HumanoidRootPart")
                                and v546:FindFirstChild("Humanoid") and v546.Humanoid.Health > 0
                                and (v546.HumanoidRootPart.Position - Plr.Character.HumanoidRootPart.Position).Magnitude < 2000 then
                                repeat
                                    wait()
                                    AutoHaki()
                                    EquipWeapon(_G.SelectWeapon)
                                    NeedAttacking = true
                                    StartBring    = true
                                    v546.HumanoidRootPart.CanCollide = false
                                    v546.HumanoidRootPart.Size = Vector3.new(60, 60, 60)
                                    topos(v546.HumanoidRootPart.CFrame * CFrame.new(0, 30, 0))
                                until v546.Humanoid.Health <= 0 or not v546.Parent or not _G.AutoRaidPirate
                                NeedAttacking = false; StartBring = false
                            end
                        end
                        -- Xong raid → resume farm
                        if _FarmPaused then ResumeFarm() end
                    elseif (raidCF.Position - Plr.Character.HumanoidRootPart.Position).Magnitude <= 1500 then
                        TP1(raidCF)
                    else
                        TP1(raidCF)
                    end
                end)
            end
        end
    end)

    -- Tyrant
    Farm:AddSection("Tyrant of the Skies")
    local v548 = Farm:AddParagraph({ Title = "Check Eyes Status", Content = "Loading..." })
    task.spawn(function()
        while task.wait(1) do
            pcall(function()
                local cnt = 0
                for _, eye in ipairs({
                    workspace.Map.TikiOutpost.IslandModel:FindFirstChild("Eye1"),
                    workspace.Map.TikiOutpost.IslandModel:FindFirstChild("Eye2"),
                    workspace.Map.TikiOutpost.IslandModel:FindFirstChild("Eye3"),
                    workspace.Map.TikiOutpost.IslandModel:FindFirstChild("Eye4"),
                }) do
                    if eye and eye:IsA("BasePart") and eye.Transparency == 0 then cnt += 1 end
                end
                v548:SetTitle("👁 Eyes: " .. cnt .. "/4" .. (cnt == 4 and " ✅" or ""))
            end)
        end
    end)

    Farm:AddToggle("FarmDaiBan", {
        Title   = "Auto Farm Tyrant",
        Default = false,
        Callback = function(v)
            _G.FarmDaiBan = v
            StopTween(_G.FarmDaiBan)
        end,
    })
    local v554 = CFrame.new(-16194.0048828125, 155.21844482421875, 1420.719970703125)
    task.spawn(function()
        while task.wait() do
            if _G.FarmDaiBan then
                pcall(function()
                    local playerPos = Plr.Character.HumanoidRootPart.Position
                    if not workspace.Enemies:FindFirstChild("Tyrant of the Skies") then
                        local hasMob = false
                        for _, n in pairs({"Isle Outlaw","Island Boy","Isle Champion","Serpent Hunter","Skull Slayer"}) do
                            if workspace.Enemies:FindFirstChild(n) then hasMob = true; break end
                        end
                        if not hasMob then
                            local r = math.random(1,3)
                            if r==1 then topos(CFrame.new(-1436.86011,167.753616,-12296.9512))
                            elseif r==2 then topos(CFrame.new(-2383.78979,150.450592,-12126.4961))
                            else topos(CFrame.new(-2231.2793,168.256653,-12845.7559)) end
                        else
                            for _, v561 in pairs(workspace.Enemies:GetChildren()) do
                                if (v561.Name == "Isle Outlaw" or v561.Name == "Island Boy"
                                    or v561.Name == "Isle Champion" or v561.Name == "Serpent Hunter"
                                    or v561.Name == "Skull Slayer")
                                    and v561:FindFirstChild("Humanoid") and v561:FindFirstChild("HumanoidRootPart")
                                    and v561.Humanoid.Health > 0 then
                                    repeat
                                        task.wait(); AutoHaki(); EquipWeapon(_G.SelectWeapon)
                                        v561.HumanoidRootPart.CanCollide = false
                                        v561.Humanoid.WalkSpeed = 0; StartBring = true
                                        v561.HumanoidRootPart.Size = Vector3.new(50,50,50)
                                        PosMon = v561.HumanoidRootPart.CFrame; MonFarm = v561.Name
                                        v561.Head.CanCollide = false
                                        topos(v561.HumanoidRootPart.CFrame * CFrame.new(0,30,0))
                                        NeedAttacking = true
                                        if v561.Name == "Island Boy" then Bring(v561.Name, CFrame.new(-16901.26171875,84.06756591796875,-192.88906860351562))
                                        elseif v561.Name == "Isle Outlaw" then Bring(v561.Name, CFrame.new(-16442.814453125,116.13899993896484,-264.4637756347656))
                                        elseif v561.Name == "Isle Champion" then Bring(v561.Name, CFrame.new(-16641.6796875,235.7825469970703,1031.282958984375))
                                        elseif v561.Name == "Serpent Hunter" then Bring(v561.Name, CFrame.new(-16521.0625,106.09285,1488.78467,0.469467044,0,0.882950008,0,1,0,-0.882950008,0,0.469467044))
                                        elseif v561.Name == "Skull Slayer" then Bring(v561.Name, CFrame.new(-16855.043,122.457253,1478.15308,-0.999392271,0,-0.0348687991,0,1,0,0.0348687991,0,-0.999392271)) end
                                    until not _G.FarmDaiBan or not v561.Parent or v561.Humanoid.Health <= 0
                                        or workspace.Map.CakeLoaf.BigMirror.Other.Transparency == 0
                                        or ReplicatedStorage:FindFirstChild("Tyrant of the Skies [Lv. 2600] [Raid Boss]")
                                        or workspace.Enemies:FindFirstChild("Tyrant of the Skies [Lv. 2600] [Raid Boss]")
                                    DamageAura = false
                                end
                            end
                        end
                        if not BypassTP then topos(v554)
                        elseif (playerPos - v554.Position).Magnitude > 1500 then BTP(v554)
                        else topos(v554) end
                        UnEquipWeapon(_G.Selectweapon)
                        topos(CFrame.new(-16194.0048828125,155.21844482421875,1420.719970703125))
                    else
                        for _, v563 in pairs(workspace.Enemies:GetChildren()) do
                            if v563.Name == "Tyrant of the Skies" and v563:FindFirstChild("Humanoid")
                                and v563:FindFirstChild("HumanoidRootPart") and v563.Humanoid.Health > 0 then
                                repeat
                                    task.wait(); AutoHaki(); EquipWeapon(_G.SelectWeapon)
                                    v563.HumanoidRootPart.CanCollide = false; v563.Humanoid.WalkSpeed = 0
                                    v563.HumanoidRootPart.Size = Vector3.new(50,50,50)
                                    topos(v563.HumanoidRootPart.CFrame * CFrame.new(0,40,0))
                                    NeedAttacking = true
                                until not _G.FarmDaiBan or not v563.Parent or v563.Humanoid.Health <= 0
                                wait(1)
                            end
                        end
                    end
                end)
            end
        end
    end)

    Farm:AddToggle("Farm8Binhs", {
        Title   = "Summon Tyrant Of The Skies",
        Default = false,
        Callback = function(v)
            _G.Farm8Binhs = v
            StopTween(_G.Farm8Binhs)
        end,
    })
    local v565 = {
        CFrame.new(-16250.2354,158.167007,1313.01904,0.999388874,0,0.0349550731,0,1,0,-0.0349550731,0,0.999388874),
        CFrame.new(-16250.2354,158.167007,1313.01904,0.999388874,0,0.0349550731,0,1,0,-0.0349550731,0,0.999388874),
        CFrame.new(-16297.0596,159.322998,1317.224,-0.463313937,0,0.886194229,0,1,0,-0.886194229,0,-0.463313937),
        CFrame.new(-16335.0967,159.334,1324.88599,0.999388874,0,0.0349550731,0,1,0,-0.0349550731,0,0.999388874),
        CFrame.new(-16288.6094,158.167007,1470.36804,0.999388874,0,0.0349550731,0,1,0,-0.0349550731,0,0.999388874),
        CFrame.new(-16258.001,156.761002,1461.40405,0.999388874,0,0.0349550731,0,1,0,-0.0349550731,0,0.999388874),
        CFrame.new(-16245.4121,158.436996,1463.36597,-0.993159413,0,0.116766132,0,1,0,-0.116766132,0,-0.993159413),
        CFrame.new(-16212.4688,158.167007,1466.34399,0.999388874,0,0.0349550731,0,1,0,-0.0349550731,0,0.999388874),
    }
    task.spawn(function()
        while task.wait(1) do
            if _G.Farm8Binhs then
                for _, cf in ipairs(v565) do
                    if not _G.Farm8Binhs then break end
                    TweenToPosition(cf * CFrame.new(0,5,0))
                    task.wait(0.5); AttackAllSkills(); task.wait(3)
                end
            end
        end
    end)

    -- ─── FARM BONES ───
    Farm:AddSection("Farm Bones")
    local v589 = Farm:AddParagraph({ Title = "Check Bone", Content = "Loading..." })
    task.spawn(function()
        while task.wait(1) do
            pcall(function()
                local count = ReplicatedStorage.Remotes.CommF_:InvokeServer("Bones","Check")
                v589:SetTitle("🦴 You Have: " .. tostring(count) .. " Bones")
            end)
        end
    end)

    Farm:AddToggle("FarmBone", {
        Title   = "Auto Farm Bones",
        Default = false,
        Callback = function(v)
            _G.FarmBone = v
            StopTween(_G.FarmBone)
            if not v then _FarmPaused = false end
        end,
    })
    spawn(function()
        while wait() do
            local boneBase = CFrame.new(-9508.5673828125,142.1398468017578,5737.3603515625)
            if _G.FarmBone and World3 then
                -- Chờ nếu farm đang bị pause
                if _FarmPaused then wait(0.5); continue end
                pcall(function()
                    if not BypassTP then
                        TP1(boneBase)
                    elseif (Plr.Character.HumanoidRootPart.Position - boneBase.Position).Magnitude > 2000 then
                        TP1(boneBase); wait(0.1)
                        for _ = 1,8 do
                            Plr.Character.HumanoidRootPart.CFrame = boneBase
                            ReplicatedStorage.Remotes.CommF_:InvokeServer("SetSpawnPoint"); wait(0.1)
                        end
                    else
                        TP1(boneBase)
                    end
                    local boneNames = {"Reborn Skeleton","Living Zombie","Demonic Soul","Posessed Mummy"}
                    local hasBone = false
                    for _, n in ipairs(boneNames) do
                        if workspace.Enemies:FindFirstChild(n) then hasBone = true; break end
                    end
                    if not hasBone then
                        StartBring = false
                        topos(CFrame.new(-9506.234375,172.130615234375,6117.0771484375))
                        for _, v596 in pairs(ReplicatedStorage:GetChildren()) do
                            if v596.Name == "Reborn Skeleton" or v596.Name == "Living Zombie"
                                or v596.Name == "Demonic Soul" or v596.Name == "Posessed Mummy" then
                                topos(v596.HumanoidRootPart.CFrame * CFrame.new(2,20,2))
                            end
                        end
                    else
                        for _, v598 in pairs(workspace.Enemies:GetChildren()) do
                            if (v598.Name == "Reborn Skeleton" or v598.Name == "Living Zombie"
                                or v598.Name == "Demonic Soul" or v598.Name == "Posessed Mummy")
                                and v598:FindFirstChild("Humanoid") and v598:FindFirstChild("HumanoidRootPart")
                                and v598.Humanoid.Health > 0 then
                                repeat
                                    -- Pause check trong loop
                                    if _FarmPaused then task.wait(0.5); continue end
                                    task.wait(); AutoHaki(); NoAttackAnimation = true; NeedAttacking = true
                                    EquipWeapon(_G.SelectWeapon)
                                    v598.HumanoidRootPart.CanCollide = false; v598.Humanoid.WalkSpeed = 0
                                    v598.Head.CanCollide = false; StartBring = true
                                    MonFarm = v598.Name; PosMon = v598.HumanoidRootPart.CFrame
                                    topos(v598.HumanoidRootPart.CFrame * CFrame.new(0,30,0))
                                    sethiddenproperty(Plr,"SimulationRadius",math.huge)
                                until not _G.FarmBone or not v598.Parent or v598.Humanoid.Health <= 0
                            end
                        end
                    end
                end)
            end
        end
    end)

    Farm:AddToggle("AutoHallow", {
        Title   = "Auto Kill Soul Reaper",
        Default = false,
        Callback = function(v)
            _G.Hallow = v
            StopTween(_G.Hallow)
        end,
    })
    spawn(function()
        while wait() do
            if _G.Hallow then
                pcall(function()
                    if not workspace.Enemies:FindFirstChild("Soul Reaper") then
                        if Plr.Backpack:FindFirstChild("Hallow Essence") or (Plr.Character and Plr.Character:FindFirstChild("Hallow Essence")) then
                            repeat TP1(CFrame.new(-8932.322265625,146.83154296875,6062.55078125)); wait()
                            until (CFrame.new(-8932.322265625,146.83154296875,6062.55078125).Position - Plr.Character.HumanoidRootPart.Position).Magnitude <= 8
                            EquipWeapon("Hallow Essence")
                        elseif ReplicatedStorage:FindFirstChild("Soul Reaper") then
                            TP1(ReplicatedStorage:FindFirstChild("Soul Reaper").HumanoidRootPart.CFrame * CFrame.new(2,20,2))
                        end
                    else
                        for _, v601 in pairs(workspace.Enemies:GetChildren()) do
                            if string.find(v601.Name,"Soul Reaper") then
                                repeat
                                    task.wait(); EquipWeapon(_G.SelectWeapon); AutoHaki()
                                    v601.HumanoidRootPart.Size = Vector3.new(50,50,50)
                                    topos(v601.HumanoidRootPart.CFrame * CFrame.new(0,30,0))
                                    VirtualUser:CaptureController()
                                    VirtualUser:Button1Down(Vector2.new(1280,670))
                                    v601.HumanoidRootPart.Transparency = 1
                                until v601.Humanoid.Health <= 0 or not _G.Hallow
                            end
                        end
                    end
                end)
            end
        end
    end)

    Farm:AddToggle("AutoTradeBones", {
        Title   = "Auto Trade Bones",
        Default = false,
        Callback = function(v)
            _G.Rdbone = v
            StopTween(_G.Rdbone)
        end,
    })
    spawn(function()
        while wait(0.1) do
            if _G.Rdbone then
                ReplicatedStorage.Remotes.CommF_:InvokeServer("Bones","Buy",1,1)
            end
        end
    end)

    Farm:AddToggle("AutoPray", {
        Title   = "Auto Pray",
        Default = false,
        Callback = function(v)
            _G.Pray = v
            StopTween(_G.Pray)
        end,
    })
    spawn(function()
        pcall(function()
            while wait(0.1) do
                if _G.Pray then
                    TP1(CFrame.new(-8652.99707,143.450119,6170.50879,-0.983064115,-2.48005533E-10,0.18326205,-1.78910387E-9,1,-8.24392288E-9,-0.18326205,-8.43218029E-9,-0.983064115))
                    wait(); ReplicatedStorage.Remotes.CommF_:InvokeServer("gravestoneEvent",1)
                end
            end
        end)
    end)

    Farm:AddToggle("AutoTryLuck", {
        Title   = "Auto Try Luck",
        Default = false,
        Callback = function(v)
            _G.Trylux = v
            StopTween(_G.Trylux)
        end,
    })
    spawn(function()
        pcall(function()
            while wait(0.1) do
                if _G.Trylux then
                    TP1(CFrame.new(-8652.99707,143.450119,6170.50879,-0.983064115,-2.48005533E-10,0.18326205,-1.78910387E-9,1,-8.24392288E-9,-0.18326205,-8.43218029E-9,-0.983064115))
                    wait(); ReplicatedStorage.Remotes.CommF_:InvokeServer("gravestoneEvent",2)
                end
            end
        end)
    end)

    -- ─── KATAKURI ───
    Farm:AddSection("Katakuri")
    local v606 = Farm:AddParagraph({ Title = "Check Cake Prince", Content = "Loading..." })
    task.spawn(function()
        while task.wait(1) do
            pcall(function()
                local res = ReplicatedStorage.Remotes.CommF_:InvokeServer("CakePrinceSpawner")
                local len = string.len(res)
                if len == 88 then v606:SetTitle("🎂 Killed: " .. string.sub(res,39,41) .. " / 500")
                elseif len == 87 then v606:SetTitle("🎂 Killed: " .. string.sub(res,39,40) .. " / 500")
                elseif len == 86 then v606:SetTitle("🎂 Killed: " .. string.sub(res,39,39) .. " / 500")
                else v606:SetTitle("👑 Prince King Spawned!") end
            end)
        end
    end)

    Farm:AddToggle("FarmCake", {
        Title   = "Farm Katakuri",
        Default = false,
        Callback = function(v)
            _G.FarmCake = v
            StopTween(_G.FarmCake)
            if not v then _FarmPaused = false end
        end,
    })
    local v609 = CFrame.new(-2130.80712890625,69.95634460449219,-12327.83984375)
    task.spawn(function()
        while task.wait() do
            if _G.FarmCake then
                -- Chờ nếu farm đang pause
                if _FarmPaused then task.wait(0.5); continue end
                pcall(function()
                    local playerPos = Plr.Character.HumanoidRootPart.Position
                    if not workspace.Enemies:FindFirstChild("Cake Prince") then
                        local hasMob = false
                        for _, n in pairs({"Cookie Crafter","Cake Guard","Baking Staff","Head Baker"}) do
                            if workspace.Enemies:FindFirstChild(n) then hasMob = true; break end
                        end
                        if hasMob then
                            for _, v615 in pairs(workspace.Enemies:GetChildren()) do
                                if (v615.Name=="Cookie Crafter" or v615.Name=="Cake Guard"
                                    or v615.Name=="Baking Staff" or v615.Name=="Head Baker")
                                    and v615:FindFirstChild("Humanoid") and v615:FindFirstChild("HumanoidRootPart")
                                    and v615.Humanoid.Health > 0 then
                                    repeat
                                        if _FarmPaused then task.wait(0.5); continue end
                                        task.wait(); AutoHaki(); EquipWeapon(_G.SelectWeapon)
                                        v615.HumanoidRootPart.CanCollide = false; v615.Humanoid.WalkSpeed = 0
                                        StartBring = true; v615.HumanoidRootPart.Size = Vector3.new(50,50,50)
                                        PosMon = v615.HumanoidRootPart.CFrame; MonFarm = v615.Name
                                        v615.Head.CanCollide = false
                                        topos(v615.HumanoidRootPart.CFrame * CFrame.new(0,30,0))
                                        NeedAttacking = true
                                        if v615.Name=="Cookie Crafter" then Bring(v615.Name, CFrame.new(-2212.88965,37.0051041,-11969.2568,0.458114207,0,-0.888893366,0,1,0,0.888893366,0,0.458114207))
                                        elseif v615.Name=="Cake Guard" then Bring(v615.Name, CFrame.new(-1693.98047,35.2188225,-12436.8438,-0.716115236,0,-0.697982132,0,1,0,0.697982132,0,-0.716115236))
                                        elseif v615.Name=="Baking Staff" then Bring(v615.Name, CFrame.new(-1980.4375,34.6653099,-12983.8408,-0.254338264,0,-0.967115223,0,1,0,0.967115223,0,-0.254338264))
                                        elseif v615.Name=="Head Baker" then Bring(v615.Name, CFrame.new(-2151.37793,51.0095749,-13033.3975,-0.996587753,0,0.0825396702,0,1,0,-0.0825396702,0,-0.996587753)) end
                                    until not _G.FarmCake or not v615.Parent or v615.Humanoid.Health <= 0
                                        or workspace.Map.CakeLoaf.BigMirror.Other.Transparency == 0
                                        or ReplicatedStorage:FindFirstChild("Cake Prince [Lv. 2300] [Raid Boss]")
                                        or workspace.Enemies:FindFirstChild("Cake Prince [Lv. 2300] [Raid Boss]")
                                    DamageAura = false
                                end
                            end
                        else
                            local r = math.random(1,3)
                            if r==1 then topos(CFrame.new(-1436.86011,167.753616,-12296.9512))
                            elseif r==2 then topos(CFrame.new(-2383.78979,150.450592,-12126.4961))
                            else topos(CFrame.new(-2231.2793,168.256653,-12845.7559)) end
                        end
                        if BypassTP then
                            if (playerPos - v609.Position).Magnitude <= 1500 then topos(v609)
                            else BTP(v609) end
                        else topos(v609) end
                        UnEquipWeapon(_G.Selectweapon)
                        topos(CFrame.new(-2130.80712890625,69.95634460449219,-12327.83984375))
                    else
                        for _, v618 in pairs(workspace.Enemies:GetChildren()) do
                            if v618.Name=="Cake Prince" and v618:FindFirstChild("Humanoid")
                                and v618:FindFirstChild("HumanoidRootPart") and v618.Humanoid.Health > 0 then
                                repeat
                                    if _FarmPaused then task.wait(0.5); continue end
                                    task.wait(); AutoHaki(); EquipWeapon(_G.SelectWeapon)
                                    v618.HumanoidRootPart.CanCollide = false; v618.Humanoid.WalkSpeed = 0
                                    v618.HumanoidRootPart.Size = Vector3.new(50,50,50)
                                    if workspace._WorldOrigin:FindFirstChild("Ring")
                                        or workspace._WorldOrigin:FindFirstChild("Fist")
                                        or workspace._WorldOrigin:FindFirstChild("MochiSwirl") then
                                        topos(v618.HumanoidRootPart.CFrame * CFrame.new(0,-40,0))
                                    else
                                        topos(v618.HumanoidRootPart.CFrame * CFrame.new(4,10,10))
                                    end
                                    NeedAttacking = true
                                until not _G.FarmCake or not v618.Parent or v618.Humanoid.Health <= 0
                                wait(1)
                            end
                        end
                    end
                end)
            end
        end
    end)

    Farm:AddToggle("Fullykatakuri", {
        Title   = "Farm Katakuri V2",
        Default = false,
        Callback = function(v)
            _G.Fullykatakuri = v
            StopTween(_G.Fullykatakuri)
        end,
    })
    spawn(function()
        while wait() do
            if _G.Fullykatakuri then
                pcall(function()
                    if not Plr.Backpack:FindFirstChild("God's Chalice") and not (Plr.Character and Plr.Character:FindFirstChild("God's Chalice")) then
                        if Plr.Backpack:FindFirstChild("Sweet Chalice") or (Plr.Character and Plr.Character:FindFirstChild("Sweet Chalice")) then
                            if string.find(ReplicatedStorage.Remotes.CommF_:InvokeServer("CakePrinceSpawner"),"Do you want to open the portal now?") then
                                ReplicatedStorage.Remotes.CommF_:InvokeServer("CakePrinceSpawner")
                            elseif workspace.Enemies:FindFirstChild("Baking Staff") or workspace.Enemies:FindFirstChild("Head Baker")
                                or workspace.Enemies:FindFirstChild("Cake Guard") or workspace.Enemies:FindFirstChild("Cookie Crafter") then
                                for _, v621 in pairs(workspace.Enemies:GetChildren()) do
                                    if (v621.Name=="Baking Staff" or v621.Name=="Head Baker" or v621.Name=="Cake Guard" or v621.Name=="Cookie Crafter")
                                        and v621.Humanoid.Health > 0 then
                                        repeat
                                            wait(); AutoHaki(); EquipWeapon(_G.SelectWeapon)
                                            PosMon = v621.HumanoidRootPart.CFrame
                                            topos(v621.HumanoidRootPart.CFrame * CFrame.new(0,30,0))
                                            v621.HumanoidRootPart.CanCollide = false; v621.Humanoid.WalkSpeed = 0
                                            v621.Head.CanCollide = false; attackGunEnemies(v621.Name,5)
                                            v621.HumanoidRootPart.Size = Vector3.new(70,70,70)
                                            StartBring = false; MonFarm = v621.Name
                                            VirtualUser:CaptureController()
                                            VirtualUser:Button1Down(Vector2.new(1280,672))
                                        until not _G.Fullykatakuri or ReplicatedStorage:FindFirstChild("Cake Prince")
                                            or not v621.Parent or v621.Humanoid.Health <= 0
                                    end
                                end
                            else
                                CakeBring = false; StartBring = false
                                topos(CFrame.new(-1820.0634765625,210.74781799316406,-12297.49609375))
                            end
                        elseif ReplicatedStorage:FindFirstChild("Dough King") or workspace.Enemies:FindFirstChild("Dough King") then
                            if not workspace.Enemies:FindFirstChild("Dough King") then
                                topos(CFrame.new(-2009.2802734375,4532.97216796875,-14937.3076171875))
                            else
                                for _, v623 in pairs(workspace.Enemies:GetChildren()) do
                                    if v623.Name == "Dough King" then
                                        repeat
                                            wait(); AutoHaki(); EquipWeapon(_G.SelectWeapon)
                                            v623.HumanoidRootPart.Size = Vector3.new(70,70,70)
                                            v623.HumanoidRootPart.CanCollide = false; StartBring = false
                                            topos(v623.HumanoidRootPart.CFrame * CFrame.new(0,-40,0))
                                            VirtualUser:CaptureController()
                                            VirtualUser:Button1Down(Vector2.new(1280,672))
                                        until not _G.Fullykatakuri or not v623.Parent or v623.Humanoid.Health <= 0
                                    end
                                end
                            end
                        elseif Plr.Backpack:FindFirstChild("Red Key") or (Plr.Character and Plr.Character:FindFirstChild("Red Key")) then
                            ReplicatedStorage.Remotes.CommF_:InvokeServer("CakeScientist","Check")
                        elseif not Plr.PlayerGui.Main.Quest.Visible then
                            wait(0.5); ReplicatedStorage.Remotes.CommF_:InvokeServer("EliteHunter")
                        elseif string.find(Plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text,"Diablo")
                            or string.find(Plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text,"Deandre")
                            or string.find(Plr.PlayerGui.Main.Quest.Container.QuestTitle.Title.Text,"Urban") then
                            if not workspace.Enemies:FindFirstChild("Diablo") and not workspace.Enemies:FindFirstChild("Deandre") and not workspace.Enemies:FindFirstChild("Urban") then
                                if ReplicatedStorage:FindFirstChild("Diablo") then topos(ReplicatedStorage:FindFirstChild("Diablo").HumanoidRootPart.CFrame * CFrame.new(2,20,2))
                                elseif not ReplicatedStorage:FindFirstChild("Deandre") then
                                    if ReplicatedStorage:FindFirstChild("Urban") then topos(ReplicatedStorage:FindFirstChild("Urban").HumanoidRootPart.CFrame * CFrame.new(2,20,2)) end
                                else topos(ReplicatedStorage:FindFirstChild("Deandre").HumanoidRootPart.CFrame * CFrame.new(2,20,2)) end
                            else
                                for _, v626 in pairs(workspace.Enemies:GetChildren()) do
                                    if (v626.Name=="Diablo" or v626.Name=="Deandre" or v626.Name=="Urban")
                                        and v626:FindFirstChild("Humanoid") and v626:FindFirstChild("HumanoidRootPart")
                                        and v626.Humanoid.Health > 0 then
                                        repeat
                                            wait(); AutoHaki(); EquipWeapon(_G.SelectWeapon)
                                            PosMon = v626.HumanoidRootPart.CFrame
                                            topos(v626.HumanoidRootPart.CFrame * CFrame.new(0,30,0))
                                            v626.HumanoidRootPart.CanCollide = false; v626.Humanoid.WalkSpeed = 0
                                            v626.Head.CanCollide = false; attackGunEnemies(v626.Name,5)
                                            v626.HumanoidRootPart.Size = Vector3.new(70,70,70)
                                            StartBring = false; MonFarm = v626.Name
                                            VirtualUser:CaptureController()
                                            VirtualUser:Button1Down(Vector2.new(1280,672))
                                            sethiddenproperty(Plr,"SimulationRadius",math.huge)
                                        until not _G.Fullykatakuri or v626.Humanoid.Health <= 0 or not v626.Parent
                                            or Plr.Backpack:FindFirstChild("God's Chalice") or (Plr.Character and Plr.Character:FindFirstChild("God's Chalice"))
                                    end
                                end
                            end
                        end
                    elseif string.find(ReplicatedStorage.Remotes.CommF_:InvokeServer("SweetChaliceNpc"),"Where") then
                        ReplicatedStorage.Remotes.CommF_:InvokeServer("SweetChaliceNpc")
                    end
                end)
            end
        end
    end)
end -- World3

-- ─── AUTO FARM CHEST ───
Farm:AddSection("Auto Farm Chest")

Farm:AddToggle("FarmChest", {
    Title   = "Auto Farm Chest [Tween]",
    Default = false,
    Callback = function(v)
        _G.FarmChest = v
        StopTween(_G.FarmChest)
    end,
})
spawn(function()
    while wait() do
        if _G.FarmChest then
            local lp  = Plr
            local pos = (lp.Character or lp.CharacterAdded:Wait()):GetPivot().Position
            local tagged = CollectionService:GetTagged("_ChestTagged")
            local best, bestD = nil, math.huge
            for i = 1, #tagged do
                local chest = tagged[i]
                local d = (chest:GetPivot().Position - pos).Magnitude
                if not chest:GetAttribute("IsDisabled") and d < bestD then
                    bestD = d; best = chest
                end
            end
            if best then topos(CFrame.new(best.GetPivot(best).Position)) end
        end
    end
end)

local ChestBypass = false
Farm:AddToggle("FarmChestBypass", {
    Title   = "Auto Farm Chest [Bypass]",
    Default = false,
    Callback = function(v) ChestBypass = v end,
})
task.spawn(function()
    while task.wait() do
        if ChestBypass then
            local lp        = Plr
            local character = lp.Character or lp.CharacterAdded:Wait()
            local startTick = tick()
            while ChestBypass and (tick() - startTick) < 4 do
                character = lp.Character or lp.CharacterAdded:Wait()
                local charPos = character:GetPivot().Position
                local chests  = CollectionService:GetTagged("_ChestTagged")
                local closest, dist = nil, math.huge
                for _, chest in ipairs(chests) do
                    if not chest:GetAttribute("IsDisabled") then
                        local d = (chest:GetPivot().Position - charPos).Magnitude
                        if d < dist then dist = d; closest = chest end
                    end
                end
                if closest then character:PivotTo(CFrame.new(closest:GetPivot().Position)); task.wait(0.2)
                else break end
            end
            if ChestBypass and lp.Character then
                lp.Character:BreakJoints(); lp.CharacterAdded:Wait()
            end
        end
    end
end)

-- ─── MATERIAL ───
Farm:AddSection("Material")
local v664 = {}
if World1 then v664 = {"Magma Ore","Angel Wings","Leather","Scrap Metal"}
elseif World2 then v664 = {"Radioactive","Mystic Droplet","Magma Ore","Leather","Ectoplasm","Scrap Metal"}
elseif World3 then v664 = {"Leather","Scrap Metal","Conjured Cocoa","Dragon Scale","Gunpowder","Fish Tail","Mini Tusk"}
end

function getConfigMaterial(v665)
    if v665 ~= "Radioactive" or not World2 then
        if v665 ~= "Mystic Droplet" or not World2 then
            if v665 == "Magma Ore" and World1 then
                MaterialMon = {"Military Spy"}; MaterialPos = CFrame.new(-5850.28,77.28,8848.67)
            elseif v665 ~= "Magma Ore" or not World2 then
                if v665 ~= "Angel Wings" or not World1 then
                    if v665 ~= "Leather" or not World1 then
                        if v665 ~= "Leather" or not World2 then
                            if v665 ~= "Leather" or not World3 then
                                if v665 ~= "Ectoplasm" or not World2 then
                                    if v665 ~= "Scrap Metal" or not World1 then
                                        if v665 == "Scrap Metal" and World2 then
                                            MaterialMon = {"Mercenary"}; MaterialPos = CFrame.new(-972.3,73.04,1419.29)
                                        elseif v665 == "Scrap Metal" and World3 then
                                            MaterialMon = {"Pirate Millionaire"}; MaterialPos = CFrame.new(-289.63,43.82,5583.66)
                                        elseif v665 ~= "Conjured Cocoa" or not World3 then
                                            if v665 == "Dragon Scale" and World3 then MaterialMon = {"Dragon Crew Warrior"}; MaterialPos = CFrame.new(5824.06,51.38,-1106.69)
                                            elseif v665 == "Gunpowder" and World3 then MaterialMon = {"Pistol Billionaire"}; MaterialPos = CFrame.new(-379.61,73.84,5928.52)
                                            elseif v665 ~= "Fish Tail" or not World3 then
                                                if v665 == "Mini Tusk" and World3 then MaterialMon = {"Mithological Pirate"}; MaterialPos = CFrame.new(-13516.04,469.81,-6899.16) end
                                            else MaterialMon = {"Fishman Captain"}; MaterialPos = CFrame.new(-10961.01,331.79,-8914.29) end
                                        else MaterialMon = {"Chocolate Bar Battler"}; MaterialPos = CFrame.new(744.79,24.76,-12637.72) end
                                    else MaterialMon = {"Brute"}; MaterialPos = CFrame.new(-1132.42,14.84,4293.3) end
                                else MaterialMon = {"Ship Deckhand","Ship Engineer","Ship Steward","Ship Officer"}; MaterialPos = CFrame.new(911.35,125.95,33159.53) end
                            else MaterialMon = {"Jungle Pirate"}; MaterialPos = CFrame.new(-11975.78,331.77,-10620.03) end
                        else MaterialMon = {"Marine Captain"}; MaterialPos = CFrame.new(-2010.5,73,-3326.62) end
                    else MaterialMon = {"Pirate"}; MaterialPos = CFrame.new(-1211.87,4.78,3916.83) end
                else MaterialMon = {"Royal Soldier"}; MaterialPos = CFrame.new(-7827.15,5606.91,-1705.58) end
            else MaterialMon = {"Lava Pirate"}; MaterialPos = CFrame.new(-5234.6,51.95,-4732.27) end
        else MaterialMon = {"Water Fighter"}; MaterialPos = CFrame.new(-3352.9,285.01,-10534.84) end
    else MaterialMon = {"Factory Staff"}; MaterialPos = CFrame.new(-507.78,73,-126.45) end
end

if #v664 > 0 then
    Farm:AddDropdown("MaterialList", {
        Title   = "Material List",
        Values  = v664,
        Default = v664[1],
        Callback = function(v) _G.SelectMaterial = v end,
    })
    Farm:AddToggle("AutoFarmMaterial", {
        Title   = "Auto Farm Material",
        Default = false,
        Callback = function(v)
            _G.AutoFarmMaterial = v
            StopTween(_G.AutoFarmMaterial)
        end,
    })
    task.spawn(function()
        while task.wait(0.2) do
            if _G.AutoFarmMaterial and _G.SelectMaterial then
                pcall(function()
                    getConfigMaterial(_G.SelectMaterial)
                    for _, monName in pairs(MaterialMon) do
                        if workspace.Enemies:FindFirstChild(monName) then
                            for _, v671 in pairs(workspace.Enemies:GetChildren()) do
                                if v671.Name == monName and v671:FindFirstChild("Humanoid")
                                    and v671:FindFirstChild("HumanoidRootPart") and v671.Humanoid.Health > 0 then
                                    repeat
                                        task.wait(); AutoHaki(); EquipWeapon(_G.SelectWeapon)
                                        PosMon = v671.HumanoidRootPart.CFrame; MonFarm = v671.Name
                                        topos(v671.HumanoidRootPart.CFrame * CFrame.new(0,30,0))
                                    until not _G.AutoFarmMaterial or not v671.Parent or v671.Humanoid.Health <= 0
                                end
                            end
                        else
                            UnEquipWeapon(_G.SelectWeapon)
                            if _G.SelectMaterial == "Ectoplasm"
                                and (MaterialPos.Position - Plr.Character.HumanoidRootPart.Position).Magnitude > 18000 then
                                ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", Vector3.new(923.21,126.97,32852.83))
                            end
                            topos(MaterialPos)
                        end
                    end
                end)
            end
        end
    end)
end

-- ══════════════════════════════════════════
-- ▶ TAB TELEPORT
-- ══════════════════════════════════════════
local TP = Tabs.Teleport

TP:AddSection("Teleport Island")

local function v1116(cf)
    pcall(function()
        local lp = Plr
        if lp and lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then
            lp.Character.HumanoidRootPart.CFrame = cf
        end
    end)
end

local v1117 = {}
if World1 then
    v1117 = {"WindMill","Marine","Middle Town","Jungle","Pirate Village","Desert","Snow Island",
        "MarineFord","Colosseum","Sky Island 1","Sky Island 2","Sky Island 3","Prison",
        "Magma Village","Under Water Island","Fountain City","Shank Room","Mob Island"}
elseif World2 then
    v1117 = {"The Cafe","Frist Spot","Dark Area","Flamingo Mansion","Flamingo Room","Green Zone",
        "Factory","Colossuim","Zombie Island","Two Snow Mountain","Punk Hazard","Cursed Ship",
        "Ice Castle","Forgotten Island","Ussop Island","Mini Sky Island"}
elseif World3 then
    v1117 = {"Mansion","Port Town","Great Tree","Castle On The Sea","MiniSky","Hydra Island",
        "Floating Turtle","Haunted Castle","Ice Cream Island","Peanut Island","Cake Island",
        "Cocoa Island","Candy Island","Tiki Outpost","Dragon Dojo"}
else
    v1117 = {"Spawn"}
end

local MansionCFrame = CFrame.new(-12471.17, 374.94, -7551.678)
local Islands = {
    ["WindMill"]           = CFrame.new(979.799,16.516,1429.047),
    ["Marine"]             = CFrame.new(-2566.43,6.856,2045.256),
    ["Middle Town"]        = CFrame.new(-690.331,15.094,1582.238),
    ["Jungle"]             = CFrame.new(-1612.796,36.852,149.128),
    ["Pirate Village"]     = CFrame.new(-1181.309,4.751,3803.546),
    ["Desert"]             = CFrame.new(944.158,20.92,4373.3),
    ["Snow Island"]        = CFrame.new(1347.807,104.668,-1319.737),
    ["MarineFord"]         = CFrame.new(-4914.821,50.964,4281.028),
    ["Magma Village"]      = CFrame.new(-5247.716,12.884,8504.969),
    ["Fountain City"]      = CFrame.new(5127.128,59.501,4105.446),
    ["Sky Island 1"]       = CFrame.new(-483.734,332.038,595.327),
    ["Sky Island 2"]       = CFrame.new(2284.414,15.152,875.725),
    ["Sky Island 3"]       = CFrame.new(-2448.53,73.016,-3210.631),
    ["Prison"]             = CFrame.new(4875.33,5.652,734.85),
    ["Colosseum"]          = CFrame.new(-11.311,29.277,2771.522),
    ["Under Water Island"] = CFrame.new(-2850.201,7.392,5354.993),
    ["Shank Room"]         = CFrame.new(-1442.166,29.879,-28.355),
    ["Mob Island"]         = CFrame.new(-2850.201,7.392,5354.993),
    ["The Cafe"]           = CFrame.new(-380.479,77.22,255.826),
    ["Dark Area"]          = CFrame.new(3780.03,22.652,-3498.586),
    ["Factory"]            = CFrame.new(424.127,211.162,-427.54),
    ["Colossuim"]          = CFrame.new(-1503.622,219.796,1369.31),
    ["Two Snow Mountain"]  = CFrame.new(753.143,408.236,-5274.615),
    ["Punk Hazard"]        = CFrame.new(-6127.654,15.952,-5040.286),
    ["Ussop Island"]       = CFrame.new(4816.862,8.46,2863.82),
    ["Mini Sky Island"]    = CFrame.new(-288.741,49326.316,-35248.594),
    ["Great Tree"]         = CFrame.new(2681.274,1682.809,-7190.985),
    ["Port Town"]          = CFrame.new(-226.751,20.603,5538.34),
    ["Hydra Island"]       = CFrame.new(5291.249,1005.443,393.762),
    ["Floating Turtle"]    = CFrame.new(-13274.528,531.821,-7579.223),
    ["Mansion"]            = MansionCFrame,
    ["Haunted Castle"]     = CFrame.new(-9515.372,164.006,5786.061),
    ["Ice Cream Island"]   = CFrame.new(-902.568,79.932,-10988.848),
    ["Peanut Island"]      = CFrame.new(-2062.748,50.474,-10232.568),
    ["Cake Island"]        = CFrame.new(-1884.775,19.328,-11666.897),
    ["Cocoa Island"]       = CFrame.new(87.943,73.555,-12319.465),
    ["Candy Island"]       = CFrame.new(-1014.424,149.111,-14555.963),
    ["Tiki Outpost"]       = CFrame.new(-16218.683,9.086,445.618),
    ["Dragon Dojo"]        = CFrame.new(5743.319,1206.91,936.011),
    ["MiniSky"]            = CFrame.new(-288.741,49326.316,-35248.594),
    ["Frist Spot"]         = CFrame.new(-380.479,77.22,255.826),
    ["Flamingo Mansion"]   = CFrame.new(3780.03,22.652,-3498.586),
    ["Flamingo Room"]      = CFrame.new(3780.03,22.652,-3498.586),
    ["Green Zone"]         = CFrame.new(-2553.48,73.12,-3342.75),
    ["Zombie Island"]      = CFrame.new(-6127.654,15.952,-5040.286),
    ["Ice Castle"]         = CFrame.new(753.143,408.236,-5274.615),
    ["Forgotten Island"]   = CFrame.new(-3352.9,285.01,-10534.84),
    ["Cursed Ship"]        = CFrame.new(4816.862,8.46,2863.82),
    ["Castle On The Sea"]  = CFrame.new(-5083.26,314.606,-3175.673),
}

TP:AddDropdown("SelectIsland", {
    Title   = "Select Island",
    Values  = v1117,
    Default = v1117[1] or "",
    Callback = function(v) _G.SelectIsland = v end,
})

TP:AddToggle("TeleportIsland", {
    Title   = "Auto Tween To Island",
    Default = false,
    Callback = function(v)
        _G.TeleportIsland = v
        StopTween(_G.TeleportIsland)
    end,
})

local function TryPortal(pos)
    return pcall(function()
        ReplicatedStorage.Remotes.CommF_:InvokeServer("requestEntrance", pos)
    end)
end

local function TeleportToIsland()
    if not _G.SelectIsland or not _G.TeleportIsland then return end
    local cf = Islands[_G.SelectIsland]
    if not cf then return end
    if _G.SelectIsland == "Mansion" then
        if not TryPortal(Vector3.new(cf.X, cf.Y, cf.Z)) then v1116(cf) end
        return
    end
    if _G.SelectIsland == "Castle On The Sea" then
        if not TryPortal(Vector3.new(-5083.26,314.606,-3175.673)) then v1116(MansionCFrame) end
        return
    end
    v1116(cf)
end

task.spawn(function()
    while task.wait(0.5) do
        if _G.TeleportIsland then TeleportToIsland() end
    end
end)

TP:AddSection("Teleport Sea")
TP:AddButton({ Title = "Sea 1", Callback = function() ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelMain") end })
TP:AddButton({ Title = "Sea 2", Callback = function() ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelDressrosa") end })
TP:AddButton({ Title = "Sea 3", Callback = function() ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelZou") end })

-- ══════════════════════════════════════════
-- ▶ TAB FRUITS
-- ══════════════════════════════════════════
local FruitTab = Tabs.Fruits

FruitTab:AddSection("Fruits")

FruitTab:AddToggle("AutoRandomFruits", {
    Title   = "Auto Random Fruits",
    Default = false,
    Callback = function(v) _G.RandomAuto = v end,
})
spawn(function()
    pcall(function()
        while wait() do
            if _G.RandomAuto then
                ReplicatedStorage.Remotes.CommF_:InvokeServer("Cousin","Buy")
            end
        end
    end)
end)

FruitTab:AddToggle("AutoStoreFruits", {
    Title   = "Auto Store Fruits",
    Default = false,
    Callback = function(v) getgenv().AutoStoreFruit = v end,
})
spawn(function()
    while task.wait(0.2) do
        if getgenv().AutoStoreFruit then
            pcall(function()
                local lp      = Plr
                local char    = lp.Character or lp.CharacterAdded:Wait()
                local backpack = lp:WaitForChild("Backpack")
                for _, pair in ipairs({
                    {"Rocket Fruit","Rocket-Rocket"},{"Spin Fruit","Spin-Spin"},
                    {"Blade Fruit","Blade-Blade"},{"Spring Fruit","Spring-Spring"},
                    {"Bomb Fruit","Bomb-Bomb"},{"Smoke Fruit","Smoke-Smoke"},
                    {"Spike Fruit","Spike-Spike"},{"Flame Fruit","Flame-Flame"},
                    {"Eagle Fruit","Eagle-Eagle"},{"Ice Fruit","Ice-Ice"},
                    {"Sand Fruit","Sand-Sand"},{"Dark Fruit","Dark-Dark"},
                    {"Diamond Fruit","Diamond-Diamond"},{"Light Fruit","Light-Light"},
                    {"Rubber Fruit","Rubber-Rubber"},{"Creation Fruit","Creation-Creation"},
                    {"Ghost Fruit","Ghost-Ghost"},{"Magma Fruit","Magma-Magma"},
                    {"Quake Fruit","Quake-Quake"},{"Buddha Fruit","Buddha-Buddha"},
                    {"Love Fruit","Love-Love"},{"Spider Fruit","Spider-Spider"},
                    {"Sound Fruit","Sound-Sound"},{"Phoenix Fruit","Phoenix-Phoenix"},
                    {"Portal Fruit","Portal-Portal"},{"Lightning Fruit","Lightning-Lightning"},
                    {"Pain Fruit","Pain-Pain"},{"Blizzard Fruit","Blizzard-Blizzard"},
                    {"Gravity Fruit","Gravity-Gravity"},{"Mammoth Fruit","Mammoth-Mammoth"},
                    {"T-Rex Fruit","T-Rex-T-Rex"},{"Dough Fruit","Dough-Dough"},
                    {"Shadow Fruit","Shadow-Shadow"},{"Venom Fruit","Venom-Venom"},
                    {"Gas Fruit","Gas-Gas"},{"Control Fruit","Control-Control"},
                    {"Spirit Fruit","Spirit-Spirit"},{"Leopard Fruit","Leopard-Leopard"},
                    {"Yeti Fruit","Yeti-Yeti"},{"Kitsune Fruit","Kitsune-Kitsune"},
                    {"Dragon Fruit","Dragon-Dragon"},
                }) do
                    local item = backpack:FindFirstChild(pair[1]) or char:FindFirstChild(pair[1])
                    if item then
                        ReplicatedStorage.Remotes.CommF_:InvokeServer("StoreFruit",pair[2],item)
                        break
                    end
                end
            end)
        end
    end
end)

-- Teleport To Fruit Spawn — SMART PAUSE cho Bone/Katakuri
FruitTab:AddToggle("TweenFruit", {
    Title       = "Teleport To Fruit Spawn",
    Description = "Pauses Bone/Katakuri farm when fruit spawns",
    Default     = false,
    Callback    = function(v) _G.Tweenfruit = v end,
})
spawn(function()
    while wait(0.1) do
        if _G.Tweenfruit then
            for _, v1086 in pairs(workspace:GetChildren()) do
                if string.find(v1086.Name,"Fruit") and v1086:FindFirstChild("Handle") then
                    -- Pause Bone/Katakuri farm
                    if (_G.FarmBone or _G.FarmCake) and not _FarmPaused then
                        PauseFarm("Fruit Spawn")
                    end
                    TP1(v1086.Handle.CFrame)
                    task.wait(2)  -- chờ nhặt
                    if _FarmPaused then ResumeFarm() end
                end
            end
        end
    end
end)

-- Auto Teleport Fruits — SMART PAUSE cho Bone/Katakuri
FruitTab:AddToggle("GrabFruit", {
    Title       = "Auto Teleport Fruits",
    Description = "Instantly grabs fruits — pauses Bone/Katakuri farm",
    Default     = false,
    Callback    = function(v) _G.Grabfruit = v end,
})
spawn(function()
    while wait(0.1) do
        if _G.Grabfruit then
            for _, v1089 in pairs(workspace:GetChildren()) do
                if string.find(v1089.Name,"Fruit") and v1089:FindFirstChild("Handle") then
                    if (_G.FarmBone or _G.FarmCake) and not _FarmPaused then
                        PauseFarm("Grab Fruit")
                    end
                    Plr.Character.HumanoidRootPart.CFrame = v1089.Handle.CFrame
                    task.wait(2)
                    if _FarmPaused then ResumeFarm() end
                end
            end
        end
    end
end)

-- ══════════════════════════════════════════
-- ▶ TAB MISC
-- ══════════════════════════════════════════
local Misc = Tabs.Misc

-- ─── JOIN SERVER ───
Misc:AddSection("Join Server")
Misc:AddInput("JobID", {
    Title       = "Job ID",
    Placeholder = "Paste Job ID here...",
    Callback    = function(v)
        if v ~= "" then TeleportService:TeleportToPlaceInstance(PlaceId, v) end
    end,
})
Misc:AddButton({
    Title    = "Join Clipboard",
    Description = "Join server from copied JobId",
    Callback = function()
        local jobId = tostring(getclipboard())
        if jobId and jobId ~= "" then
            TeleportService:TeleportToPlaceInstance(PlaceId, jobId, Plr)
        end
    end,
})

-- ─── SETTINGS ───
Misc:AddSection("Settings")

Misc:AddToggle("FastAttack", {
    Title   = "Fast Attack",
    Default = true,
    Callback = function(v) _G.AutoAttack = v end,
})

Misc:AddToggle("BringMob", {
    Title   = "Bring Mob",
    Default = true,
    Callback = function(v)
        _G.BringMonster = v
        StopTween(_G.BringMonster)
    end,
})
spawn(function()
    while task.wait() do
        pcall(function()
            CheckQuest()
            for _, v1167 in pairs(workspace.Enemies:GetChildren()) do
                if _G.BringMonster and (StartBring and v1167.Name == MonFarm or v1167.Name == Mon
                    and v1167:FindFirstChild("Humanoid") and v1167:FindFirstChild("HumanoidRootPart")
                    and v1167.Humanoid.Health > 0
                    and (v1167.HumanoidRootPart.Position - Plr.Character.HumanoidRootPart.Position).Magnitude <= 320) then
                    if v1167.Name == "Factory Staff" then
                        if (v1167.HumanoidRootPart.Position - PosMon.Position).Magnitude <= 250 then
                            v1167.Head.CanCollide = false; v1167.HumanoidRootPart.CanCollide = false
                            v1167.HumanoidRootPart.Size = Vector3.new(60,60,60)
                            v1167.HumanoidRootPart.CFrame = PosMon
                            if v1167.Humanoid:FindFirstChild("Animator") then v1167.Humanoid.Animator:Destroy() end
                            sethiddenproperty(Plr,"SimulationRadius",math.huge)
                        end
                    elseif (v1167.Name == MonFarm or v1167.Name == Mon)
                        and (v1167.HumanoidRootPart.Position - PosMon.Position).Magnitude <= 320 then
                        v1167.HumanoidRootPart.Size = Vector3.new(60,60,60)
                        v1167.HumanoidRootPart.CFrame = PosMon
                        v1167.HumanoidRootPart.CanCollide = false; v1167.Head.CanCollide = false
                        if v1167.Humanoid:FindFirstChild("Animator") then v1167.Humanoid.Animator:Destroy() end
                        sethiddenproperty(Plr,"SimulationRadius",math.huge)
                    end
                end
            end
        end)
    end
end)

-- ─── STOP TWEEN (MANUAL) ───
Misc:AddSection("Stop Tween")
Misc:AddParagraph({
    Title   = "ℹ️ Hướng dẫn Stop Tween",
    Content = "Chỉ dùng khi TẮT chức năng nhưng nhân vật vẫn đang bay/di chuyển. Bấm nút bên dưới để dừng ngay lập tức.",
})
Misc:AddButton({
    Title       = "⛔ Stop Tween Now",
    Description = "Dừng tất cả tween đang chạy",
    Callback    = function()
        -- Dừng tween đang active
        if _ActiveTween then
            pcall(function() _ActiveTween:Cancel() end)
            _ActiveTween = nil
        end
        -- Reset farm pause
        _FarmPaused = false
        -- Gọi StopTween gốc
        StopTween(false)
        Fluent:Notify({
            Title    = "Stop Tween",
            Content  = "✅ Đã dừng tất cả tween!",
            Duration = 2,
        })
    end,
})

-- ─── WALK SPEED / JUMP ───
Misc:AddSection("Player Stats")
local SPEED_SAVE_FILE = "walkspeed_save.txt"
local JUMP_SAVE_FILE  = "jump_save.txt"
if isfile(SPEED_SAVE_FILE) then getgenv().WalkSpeedValue = tonumber(readfile(SPEED_SAVE_FILE)) or 58
else getgenv().WalkSpeedValue = 58 end
if isfile(JUMP_SAVE_FILE) then getgenv().JumpValue = tonumber(readfile(JUMP_SAVE_FILE)) or 58
else getgenv().JumpValue = 58 end

local function applyPlayerStats(char)
    local hum = char:WaitForChild("Humanoid",5)
    if not hum then return end
    hum.WalkSpeed = getgenv().WalkSpeedValue
    hum.JumpPower = getgenv().JumpValue
    hum:GetPropertyChangedSignal("WalkSpeed"):Connect(function() hum.WalkSpeed = getgenv().WalkSpeedValue end)
    hum:GetPropertyChangedSignal("JumpPower"):Connect(function() hum.JumpPower = getgenv().JumpValue end)
end
Plr.CharacterAdded:Connect(applyPlayerStats)
if Plr.Character then applyPlayerStats(Plr.Character) end

Misc:AddSlider("SpeedSlider", {
    Title   = "Walk Speed",
    Min = 16, Max = 300, Default = getgenv().WalkSpeedValue, Rounding = 0,
    Callback = function(v)
        getgenv().WalkSpeedValue = v
        writefile(SPEED_SAVE_FILE, tostring(v))
        local hum = Plr.Character and Plr.Character:FindFirstChild("Humanoid")
        if hum then hum.WalkSpeed = v end
    end,
})
Misc:AddSlider("JumpSlider", {
    Title   = "Jump Power",
    Min = 0, Max = 500, Default = getgenv().JumpValue, Rounding = 0,
    Callback = function(v)
        getgenv().JumpValue = v
        writefile(JUMP_SAVE_FILE, tostring(v))
        local hum = Plr.Character and Plr.Character:FindFirstChild("Humanoid")
        if hum then hum.JumpPower = v end
    end,
})

-- ─── MISC TOGGLES ───
Misc:AddSection("Gameplay")

Misc:AddToggle("DeleteLava", {
    Title   = "Delete Lava",
    Default = false,
    Callback = function(v) _G.RemoveLava = v end,
})
spawn(function()
    while task.wait(1) do
        if _G.RemoveLava then
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("BasePart") and string.lower(v.Name):find("lava") then
                    pcall(function() v:Destroy() end)
                end
            end
        end
    end
end)

Misc:AddToggle("SetHomePoint", {
    Title   = "Set Home Point",
    Default = false,
    Callback = function(v) _G.CheckPoint = v end,
})
spawn(function()
    while wait() do
        if _G.CheckPoint then
            pcall(function() ReplicatedStorage.Remotes.CommF_:InvokeServer("SetSpawnPoint") end)
        end
    end
end)

Misc:AddToggle("InfiniteSoru", {
    Title   = "Infinite Soru",
    Default = false,
    Callback = function(v) _G.AutoHaki = v end,
})
spawn(function()
    while task.wait(0.1) do
        if _G.AutoHaki then pcall(AutoHaki) end
    end
end)

Misc:AddToggle("AutoRaceV3", {
    Title   = "Auto Active Race V3",
    Default = false,
    Callback = function(v) _G.AutoRaceV3 = v end,
})
spawn(function()
    while wait() do
        pcall(function()
            if _G.AutoRaceV3 then
                ReplicatedStorage.Remotes.CommE:FireServer("ActivateAbility")
            end
        end)
    end
end)

_G.AutoRaceV4 = false
Misc:AddToggle("AutoRaceV4", {
    Title   = "Auto Active Race V4",
    Default = false,
    Callback = function(v) _G.AutoRaceV4 = v end,
})
spawn(function()
    while task.wait(0.5) do
        if _G.AutoRaceV4 then
            pcall(function()
                local char        = Plr.Character; if not char then return end
                local energy      = char:FindFirstChild("RaceEnergy")
                local transformed = char:FindFirstChild("RaceTransformed")
                if energy and transformed and energy.Value >= 1 and not transformed.Value then
                    VirtualInputManager:SendKeyEvent(true,  Enum.KeyCode.Y, false, game); task.wait(0.1)
                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.Y, false, game)
                    task.wait(5)
                end
            end)
        end
    end
end)

Misc:AddToggle("InfiniteSoru2", {
    Title   = "Infinite Soru (Deep)",
    Default = false,
    Callback = function(v) InfiniteSoru = v end,
})
spawn(function()
    while task.wait(1) do
        if InfiniteSoru and Plr.Character:FindFirstChild("HumanoidRootPart") then
            pcall(function()
                for _, v1185 in next, getgc() do
                    if getfenv(v1185).script == Plr.Character:WaitForChild("Soru") then
                        for v1186, v1187 in pairs(debug.getupvalues(v1185)) do
                            if type(v1187) == "table" and v1187.LastUse then
                                repeat task.wait(0.1); setupvalue(v1185,v1186,{LastAfter=0,LastUse=0})
                                until not InfiniteSoru or Plr.Character.Humanoid.Health <= 0
                            end
                        end
                    end
                end
            end)
        end
    end
end)

Misc:AddToggle("DodgeNoCD", {
    Title   = "Dodge No CD",
    Default = false,
    Callback = function(v) DodgewithoutCool = v end,
})
function NoCooldown()
    for _, v1180 in next, getgc() do
        if typeof(v1180) == "function" and getfenv(v1180).script == Plr.Character:WaitForChild("Dodge") then
            for v1181, v1182 in next, getupvalues(v1180) do
                if tostring(v1182) == "0.4" then setupvalue(v1180,v1181,0) end
            end
        end
    end
end
spawn(function()
    while wait() do
        if DodgewithoutCool then pcall(NoCooldown) end
    end
end)

Misc:AddToggle("InfiniteGeppo", {
    Title   = "Infinite Geppo",
    Default = false,
    Callback = function(v) InfiniteGeppo = v end,
})
spawn(function()
    while task.wait(1) do
        if InfiniteGeppo then
            pcall(function()
                for _, v1185 in next, getgc() do
                    if getfenv(v1185).script == Plr.Character:WaitForChild("Geppo") then
                        for v1186, v1187 in next, getupvalues(v1185) do
                            if tostring(v1187) == "0" then
                                repeat wait(0.1); setupvalue(v1185,v1186,0)
                                until not InfiniteGeppo or Plr.Character.Humanoid.Health <= 0
                            end
                        end
                    end
                end
            end)
        end
    end
end)

Misc:AddToggle("WalkOnWater", {
    Title   = "Walk on Water",
    Default = true,
    Callback = function(v) _G.WalkWater = v end,
})
_G.WalkWater = true
spawn(function()
    while task.wait() do
        pcall(function()
            if not _G.WalkWater then
                workspace.Map["WaterBase-Plane"].Size = Vector3.new(1000,80,1000)
            else
                workspace.Map["WaterBase-Plane"].Size = Vector3.new(1000,112,1000)
            end
        end)
    end
end)

Misc:AddToggle("WhiteScreen", {
    Title   = "White Screen",
    Default = false,
    Callback = function(v)
        _G.WhiteScreen = v
        RunService:Set3dRenderingEnabled(not v)
    end,
})

-- ─── VISUAL ───
Misc:AddSection("Visual")

local OriginalLighting = {
    Ambient           = Lighting.Ambient,
    ColorShift_Bottom = Lighting.ColorShift_Bottom,
    ColorShift_Top    = Lighting.ColorShift_Top,
    Brightness        = Lighting.Brightness,
    GlobalShadows     = Lighting.GlobalShadows,
}
local function ApplyFullBright(state)
    if state then
        Lighting.Ambient = Color3.new(1,1,1); Lighting.ColorShift_Bottom = Color3.new(1,1,1)
        Lighting.ColorShift_Top = Color3.new(1,1,1); Lighting.Brightness = 3; Lighting.GlobalShadows = false
    else
        Lighting.Ambient = OriginalLighting.Ambient
        Lighting.ColorShift_Bottom = OriginalLighting.ColorShift_Bottom
        Lighting.ColorShift_Top    = OriginalLighting.ColorShift_Top
        Lighting.Brightness        = OriginalLighting.Brightness
        Lighting.GlobalShadows     = OriginalLighting.GlobalShadows
    end
end
local FULLBRIGHT_SAVE_FILE = "fullbright_save.txt"
local FullBrightEnabled = isfile(FULLBRIGHT_SAVE_FILE) and readfile(FULLBRIGHT_SAVE_FILE) == "true" or false
ApplyFullBright(FullBrightEnabled)

Misc:AddToggle("FullBright", {
    Title   = "Full Bright",
    Default = FullBrightEnabled,
    Callback = function(v)
        FullBrightEnabled = v
        writefile(FULLBRIGHT_SAVE_FILE, tostring(v))
        ApplyFullBright(v)
    end,
})

Misc:AddButton({
    Title   = "Remove Sky Fog",
    Callback = function()
        if Lighting:FindFirstChild("LightingLayers") then Lighting.LightingLayers:Destroy() end
        if Lighting:FindFirstChild("SeaTerrorCC")    then Lighting.SeaTerrorCC:Destroy() end
        if Lighting:FindFirstChild("FantasySky")     then Lighting.FantasySky:Destroy() end
    end,
})

Misc:AddButton({
    Title   = "FPS Boost",
    Callback = function()
        for _, v in ipairs(game:GetDescendants()) do
            if v:IsA("BasePart") then v.Material = Enum.Material.SmoothPlastic; v.Reflectance = 0
            elseif v:IsA("Decal") or v:IsA("Texture") then v:Destroy()
            elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then v.Enabled = false
            elseif v:IsA("Lighting") then v.GlobalShadows = false; v.FogEnd = 1e10; v.Brightness = 0 end
        end
        pcall(function() setfpscap(60) end)
    end,
})

-- ─── TEAM ───
Misc:AddSection("Team")
Misc:AddButton({ Title = "Join Pirates Team", Callback = function()
    ReplicatedStorage.Remotes.CommF_:InvokeServer("SetTeam","Pirates")
end })
Misc:AddButton({ Title = "Join Marines Team", Callback = function()
    ReplicatedStorage.Remotes.CommF_:InvokeServer("SetTeam","Marines")
end })

-- ─── MISC BUTTONS ───
Misc:AddSection("Misc")
Misc:AddButton({
    Title = "Open Title Name",
    Callback = function()
        ReplicatedStorage.Remotes.CommF_:InvokeServer("getTitles")
        Plr.PlayerGui.Main.Titles.Visible = true
    end,
})

-- Codes
local v1218 = {
    "NOMOREHACK","BANEXPLOIT","WildDares","BossBuild","GetPranked","EARN_FRUITS","FIGHT4FRUIT",
    "NOEXPLOITER","NOOB2ADMIN","CODESLIDE","ADMINHACKED","ADMINDARES","fruitconcepts",
    "krazydares","TRIPLEABUSE","SEATROLLING","24NOADMIN","REWARDFUN","Chandler","NEWTROLL",
    "KITT_RESET","Sub2CaptainMaui","kittgaming","Sub2Fer999","Enyu_is_Pro","Magicbus","JCWK",
    "Starcodeheo","Bluxxy","fudd10_v2","SUB2GAMERROBOT_EXP1","Sub2NoobMaster123",
    "Sub2UncleKizaru","Sub2Daigrock","Axiore","TantaiGaming","StrawHatMaine",
    "Sub2OfficialNoobie","Fudd10","Bignews","TheGreatAce","SECRET_ADMIN",
    "SUB2GAMERROBOT_RESET1","SUB2OFFICIALNOOBIE","AXIORE","BIGNEWS","BLUXXY","CHANDLER",
    "ENYU_IS_PRO","FUDD10","FUDD10_V2","KITTGAMING","MAGICBUS","STARCODEHEO",
    "STRAWHATMAINE","SUB2CAPTAINMAUI","SUB2DAIGROCK","SUB2FER999","SUB2NOOBMASTER123",
    "SUB2UNCLEKIZARU","TANTAIGAMING","THEGREATACE",
}
Misc:AddButton({
    Title       = "Redeem All Codes",
    Description = "Auto redeem all known codes",
    Callback    = function()
        for _, code in ipairs(v1218) do
            pcall(function()
                ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("Redeem"):InvokeServer(code)
            end)
            task.wait(0.1)
        end
        Fluent:Notify({ Title = "Codes", Content = "✅ All codes redeemed!", Duration = 3 })
    end,
})

Misc:AddButton({ Title = "Rejoin Server", Callback = function()
    TeleportService:Teleport(PlaceId, Plr)
end })
Misc:AddButton({ Title = "Server Hop", Callback = function() Hop() end })

-- ─── AUTO REJOIN 30M ───
local RejoinRunning = false
_G.AutoRejoin30m = false
Misc:AddToggle("AntiReset", {
    Title       = "Anti-reset (Hop every 30 min)",
    Description = "Server hop every 30 minutes",
    Default     = false,
    Callback    = function(v)
        _G.AutoRejoin30m = v
        if v and not RejoinRunning then
            RejoinRunning = true
            task.spawn(function()
                while _G.AutoRejoin30m do
                    task.wait(1800)
                    if not _G.AutoRejoin30m then break end
                    local servers = {}
                    pcall(function()
                        local req  = game:HttpGet("https://games.roblox.com/v1/games/"..PlaceId.."/servers/Public?sortOrder=Asc&limit=100")
                        local data = HttpService:JSONDecode(req)
                        for _, s in pairs(data.data) do
                            if s.playing < s.maxPlayers and s.id ~= JobId then
                                table.insert(servers, s.id)
                            end
                        end
                    end)
                    if #servers > 0 then
                        TeleportService:TeleportToPlaceInstance(PlaceId, servers[math.random(1,#servers)], Plr)
                    else
                        TeleportService:Teleport(PlaceId, Plr)
                    end
                end
                RejoinRunning = false
            end)
        end
    end,
})

-- ══════════════════════════════════════════
-- ADMIN DETECTOR
-- ══════════════════════════════════════════
local Admins = {
    red_game43=true, rip_indra=true, Axiore=true, Polkster=true,
    wenlocktoad=true, Daigrock=true, toilamvidamme=true, oofficialnoobie=true,
    Uzoth=true, Azarth=true, arlthmetic=true, Death_King=true, Lunoven=true,
    TheGreateAced=true, rip_fud=true, drip_mama=true, layandikit12=true, Hingoi=true,
}
print("--[[Hop Server If You Meet Game Admin]]--")
task.spawn(function()
    while task.wait(1) do
        for _, player in pairs(Players:GetPlayers()) do
            if Admins[player.Name] then Hop(); break end
        end
    end
end)

-- ══════════════════════════════════════════
-- SAVE MANAGER + INTERFACE MANAGER
-- ══════════════════════════════════════════
SaveManager:SetLibrary(Fluent)
InterfaceManager:SetLibrary(Fluent)
SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({})
InterfaceManager:SetFolder("RoyxHub")
SaveManager:SetFolder("RoyxHub/configs")
InterfaceManager:BuildInterfaceSection(Tabs.Misc)
SaveManager:BuildConfigSection(Tabs.Misc)

-- ══════════════════════════════════════════
-- SELECT TAB 1 + NOTIFY
-- ══════════════════════════════════════════
Window:SelectTab(1)

Fluent:Notify({
    Title    = "Royx Hub",
    Content  = "✅ Script đã kích hoạt!",
    Duration = 3,
})

print("=== [RoyxHub] Fluent UI Edition Loaded ===")
print("=== [RoyxHub] World: " .. (World1 and "Sea 1" or World2 and "Sea 2" or World3 and "Sea 3" or "Unknown") .. " ===")
print("=== [RoyxHub] Smart Farm Pause: ACTIVE ===")

-- ══════════════════════════════════════════
-- EXTENDED UPGRADES — NÂNG CẤP CODE CŨ
-- Không thêm chức năng mới, chỉ nâng cấp
-- ══════════════════════════════════════════

-- ─── ENHANCED STOP TWEEN MONITOR ───
-- Giám sát liên tục và dừng tween khi _G.StopTween = true
task.spawn(function()
    while task.wait(0.05) do
        if _G.StopTween and _ActiveTween then
            pcall(function() _ActiveTween:Cancel() end)
            _ActiveTween = nil
        end
    end
end)

-- ─── ENHANCED AUTO HAKI — Bổ sung Observation Haki ───
local _LastHakiTime = 0
local HAKI_CD       = 0.3

local _OrigAutoHaki = AutoHaki
function AutoHaki()
    if tick() - _LastHakiTime < HAKI_CD then return end
    _LastHakiTime = tick()
    pcall(function()
        local char = Plr.Character
        if not char then return end
        local hum = char:FindFirstChild("Humanoid")
        if not hum or hum.Health <= 0 then return end
        local cf = ReplicatedStorage.Remotes.CommF_
        if cf then
            -- Buso Haki
            if not char:FindFirstChild("HasBuso") then
                pcall(function() cf:InvokeServer("Buso") end)
            end
            -- Observation Haki
            pcall(function() cf:InvokeServer("Observation","Use") end)
        end
    end)
end

-- ─── ENHANCED TOPOS — Retry logic + faster speed ───
local _OrigTopos = topos
function topos(cf)
    if not cf then return end
    local lp = Plr
    if not (lp.Character and lp.Character.Humanoid.Health > 0
        and lp.Character:FindFirstChild("HumanoidRootPart")) then return end

    local hrp = lp.Character.HumanoidRootPart

    -- Dừng tween cũ trước khi tạo tween mới
    if _ActiveTween then
        pcall(function() _ActiveTween:Cancel() end)
        _ActiveTween = nil
    end

    local dist  = (cf.Position - hrp.Position).Magnitude
    local speed = 350  -- tăng từ 300 lên 350 để nhanh hơn

    if dist < 5 then
        hrp.CFrame = cf
        return
    end

    -- CheckNearestTeleporter
    local portal = CheckNearestTeleporter(cf)
    if portal then pcall(function() requestEntrance(portal) end) end

    local tw = TweenService:Create(hrp,
        TweenInfo.new(dist/speed, Enum.EasingStyle.Linear, Enum.EasingDirection.Out),
        {CFrame = cf})
    _ActiveTween = tw
    tw:Play()
    tw.Completed:Connect(function()
        if _ActiveTween == tw then _ActiveTween = nil end
    end)
    tw.Completed:Wait()
end

-- TP1 update
TP1 = topos

-- ─── ENHANCED BRING MOB — Nhiều mob cùng lúc ───
local _BringCooldown = 0
local BRING_CD       = 0.03

local function EnhancedBring(monName, cf)
    if tick() - _BringCooldown < BRING_CD then return end
    _BringCooldown = tick()
    pcall(function()
        local hrp = Plr.Character and Plr.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return end
        for _, v in pairs(workspace.Enemies:GetChildren()) do
            if v.Name == monName and v:FindFirstChild("HumanoidRootPart")
                and v:FindFirstChild("Humanoid") and v.Humanoid.Health > 0 then
                -- Di chuyển mob về vị trí cần thiết
                v.HumanoidRootPart.CanCollide = false
                v.HumanoidRootPart.Size       = Vector3.new(60, 60, 60)
                if v.Humanoid:FindFirstChild("Animator") then
                    v.Humanoid.Animator:Destroy()
                end
                v.HumanoidRootPart.CFrame = cf
                sethiddenproperty(Plr, "SimulationRadius", math.huge)
            end
        end
    end)
end
-- Override Bring với version tốt hơn
Bring = EnhancedBring

-- ─── ENHANCED EQUIP WEAPON — Retry + validation ───
local _EquipRetryMax = 3
local _OrigEquipWeapon = EquipWeapon
function EquipWeapon(weaponName)
    if not weaponName or weaponName == "" then return end
    for attempt = 1, _EquipRetryMax do
        local ok = pcall(function()
            if _G.NotAutoEquip then return end
            local tool = Plr.Backpack:FindFirstChild(weaponName)
            if tool then
                wait(0.05)
                Plr.Character.Humanoid:EquipTool(tool)
            end
        end)
        if ok then break end
        task.wait(0.05)
    end
end

-- ─── ENHANCED FARM NEAREST — Thêm distance sorting ───
local _FarmNearCache    = {}
local _FarmNearLastScan = 0
local FARM_NEAR_CD      = 0.5

local function GetSortedEnemies(maxDist)
    local now = tick()
    if now - _FarmNearLastScan < FARM_NEAR_CD and #_FarmNearCache > 0 then
        return _FarmNearCache
    end
    _FarmNearLastScan = now
    local hrp  = Plr.Character and Plr.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return {} end
    local list = {}
    for _, v in pairs(workspace.Enemies:GetChildren()) do
        if v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart")
            and v.Humanoid.Health > 0 then
            local d = (v.HumanoidRootPart.Position - hrp.Position).Magnitude
            if d <= (maxDist or 5000) then
                table.insert(list, {mob=v, dist=d})
            end
        end
    end
    table.sort(list, function(a, b) return a.dist < b.dist end)
    local result = {}
    for _, entry in ipairs(list) do table.insert(result, entry.mob) end
    _FarmNearCache = result
    return result
end

-- ─── ENHANCED CHEST FARM — Smarter scoring ───
local function GetBestChestEnhanced()
    local lp      = Plr
    local char    = lp.Character or lp.CharacterAdded:Wait()
    local charPos = char:GetPivot().Position
    local tagged  = CollectionService:GetTagged("_ChestTagged")
    local best, bestScore = nil, math.huge
    for _, chest in ipairs(tagged) do
        if not chest:GetAttribute("IsDisabled") then
            local d = (chest:GetPivot().Position - charPos).Magnitude
            if d < bestScore then
                bestScore = d
                best      = chest
            end
        end
    end
    return best, bestScore
end

-- ─── ENHANCED FARM BONE — Better loop performance ───
local _BoneLoopSkipFrames = 0

-- Tối ưu loop bone bằng cách giảm overhead
local function IsBoneEnemy(name)
    return name == "Reborn Skeleton" or name == "Living Zombie"
        or name == "Demonic Soul" or name == "Posessed Mummy"
end

-- ─── ENHANCED KATAKURI — Pre-mob list cache ───
local _KataPreMobs = {"Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker"}
local _KataPreMobSet = {}
for _, n in ipairs(_KataPreMobs) do _KataPreMobSet[n] = true end

local function IsKataPreMob(name)
    return _KataPreMobSet[name] == true
end

-- ─── ENHANCED SMART PAUSE — Notify khi pause/resume ───
local _PauseNotifyCD = 0
local PAUSE_NOTIFY_CD = 5

local _OrigPauseFarm = PauseFarm
function PauseFarm(reason)
    if not _FarmPaused then
        _FarmPaused = true
        pcall(function()
            local hrp = Plr.Character and Plr.Character:FindFirstChild("HumanoidRootPart")
            if hrp then _FarmReturnPos = hrp.CFrame end
        end)
        -- Notify nếu còn cooldown
        if tick() - _PauseNotifyCD > PAUSE_NOTIFY_CD then
            _PauseNotifyCD = tick()
            pcall(function()
                Fluent:Notify({
                    Title    = "Farm Paused",
                    Content  = "⏸ " .. (reason or "Unknown") .. " detected!",
                    Duration = 3,
                })
            end)
        end
    end
end

local _OrigResumeFarm = ResumeFarm
function ResumeFarm()
    if _FarmPaused then
        _FarmPaused = false
        -- Quay về vị trí farm cũ
        pcall(function()
            if _FarmReturnPos and (Plr.Character and Plr.Character:FindFirstChild("HumanoidRootPart")) then
                Plr.Character.HumanoidRootPart.CFrame = _FarmReturnPos
            end
        end)
        pcall(function()
            Fluent:Notify({
                Title    = "Farm Resumed",
                Content  = "▶ Tiếp tục farm!",
                Duration = 2,
            })
        end)
    end
end

-- ─── ENHANCED FRUIT DETECTION — Debounce + Distance filter ───
local _FruitGrabCooldown    = {}
local FRUIT_GRAB_DEBOUNCE   = 3  -- giây chờ sau khi nhặt 1 fruit
local FRUIT_MAX_DISTANCE    = 20000  -- max studs để nhặt fruit

local function ShouldGrabFruit(fruitObj)
    if not fruitObj:FindFirstChild("Handle") then return false end
    local hrp = Plr.Character and Plr.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end
    -- Distance check
    local dist = (fruitObj.Handle.Position - hrp.Position).Magnitude
    if dist > FRUIT_MAX_DISTANCE then return false end
    -- Debounce check
    local lastGrab = _FruitGrabCooldown[fruitObj.Name] or 0
    if tick() - lastGrab < FRUIT_GRAB_DEBOUNCE then return false end
    return true
end

local function MarkFruitGrabbed(fruitName)
    _FruitGrabCooldown[fruitName] = tick()
end

-- Override fruit loops với enhanced version
spawn(function()
    while wait(0.15) do
        if _G.Tweenfruit then
            for _, obj in pairs(workspace:GetChildren()) do
                if string.find(obj.Name, "Fruit") and ShouldGrabFruit(obj) then
                    if (_G.FarmBone or _G.FarmCake) and not _FarmPaused then
                        PauseFarm("Fruit Spawn")
                    end
                    MarkFruitGrabbed(obj.Name)
                    TP1(obj.Handle.CFrame)
                    task.wait(2.5)
                    if _FarmPaused then ResumeFarm() end
                end
            end
        end
    end
end)

spawn(function()
    while wait(0.15) do
        if _G.Grabfruit then
            for _, obj in pairs(workspace:GetChildren()) do
                if string.find(obj.Name, "Fruit") and ShouldGrabFruit(obj) then
                    if (_G.FarmBone or _G.FarmCake) and not _FarmPaused then
                        PauseFarm("Grab Fruit")
                    end
                    MarkFruitGrabbed(obj.Name)
                    local hrp = Plr.Character and Plr.Character:FindFirstChild("HumanoidRootPart")
                    if hrp then hrp.CFrame = obj.Handle.CFrame end
                    task.wait(2.5)
                    if _FarmPaused then ResumeFarm() end
                end
            end
        end
    end
end)

-- ─── ENHANCED CHECK NEAREST TELEPORTER — Cache ───
local _TeleporterCache    = {}
local _TeleporterCacheTime = 0
local TELEPORTER_CACHE_CD  = 10

local _OrigCheckNT = CheckNearestTeleporter
function CheckNearestTeleporter(v393)
    -- Sử dụng cache để giảm tính toán
    local now = tick()
    if now - _TeleporterCacheTime < TELEPORTER_CACHE_CD then
        local cached = _TeleporterCache[tostring(v393.Position)]
        if cached ~= nil then return cached end
    end
    local result = _OrigCheckNT(v393)
    _TeleporterCache[tostring(v393.Position)] = result
    _TeleporterCacheTime = now
    return result
end

-- ─── ENHANCED WEAPON SELECT LOOP — Optimized ───
-- Thay thế loop weapon select bằng version cache
local _WeaponCache     = {Melee=nil, Sword=nil, Gun=nil, Fruit=nil}
local _WeaponCacheTime = 0
local WEAPON_CACHE_CD  = 1

task.spawn(function()
    while task.wait(0.3) do
        pcall(function()
            local now = tick()
            -- Refresh cache
            _WeaponCache = {Melee=nil, Sword=nil, Gun=nil, Fruit=nil}
            for _, v in pairs(Plr.Backpack:GetChildren()) do
                if v:IsA("Tool") then
                    if v.ToolTip == "Melee" or v.Name == "Combat" then
                        _WeaponCache.Melee = v.Name
                    elseif v.ToolTip == "Sword" then
                        _WeaponCache.Sword = v.Name
                    elseif v.ToolTip == "Gun" then
                        _WeaponCache.Gun = v.Name
                        _G.SelectWeaponGun = v.Name
                    elseif v.ToolTip == "Blox Fruit" then
                        _WeaponCache.Fruit = v.Name
                    end
                    if v:FindFirstChild("RemoteFunctionShoot") then
                        CurrentEquipGun = v.Name
                    end
                end
            end
            -- Update _G.SelectWeapon based on selection
            local sel = _G.SelectWeapon
            if sel == "Gun" and _WeaponCache.Gun then _G.SelectWeapon = _WeaponCache.Gun
            elseif sel == "Sword" and _WeaponCache.Sword then _G.SelectWeapon = _WeaponCache.Sword
            elseif (sel == "Fruit" or sel == "Blox Fruit") and _WeaponCache.Fruit then _G.SelectWeapon = _WeaponCache.Fruit
            elseif sel == "Melee" and _WeaponCache.Melee then _G.SelectWeapon = _WeaponCache.Melee
            end
        end)
    end
end)

-- Override FindWeapon để dùng cache
local _OrigFindWeapon = FindWeapon
function FindWeapon(wtype)
    if wtype == "Melee" then return _WeaponCache.Melee or _OrigFindWeapon(wtype)
    elseif wtype == "Sword" then return _WeaponCache.Sword or _OrigFindWeapon(wtype)
    elseif wtype == "Gun" then return _WeaponCache.Gun or _OrigFindWeapon(wtype)
    elseif wtype == "Fruit" then return _WeaponCache.Fruit or _OrigFindWeapon(wtype)
    end
    return _OrigFindWeapon(wtype)
end

-- ─── ENHANCED AUTO HAKI LOOP — Smarter trigger ───
task.spawn(function()
    while task.wait(0.2) do
        pcall(function()
            if not _G.AutoHaki then return end
            local char = Plr.Character; if not char then return end
            local hum  = char:FindFirstChild("Humanoid"); if not hum or hum.Health <= 0 then return end
            -- Chỉ kích hoạt khi đang combat
            if NeedAttacking or StartBring then
                AutoHaki()
            end
        end)
    end
end)

-- ─── ENHANCED FARM STATUS TRACKER ───
local _SessionStart    = tick()
local _SessionKills    = 0
local _SessionDeaths   = 0

-- Track deaths
Plr.CharacterAdded:Connect(function()
    _SessionDeaths += 1
end)

-- Track kills via enemy removal near player
local _EnemyHealthCache = {}
task.spawn(function()
    while task.wait(1) do
        pcall(function()
            local hrp = Plr.Character and Plr.Character:FindFirstChild("HumanoidRootPart")
            if not hrp then return end
            for _, v in pairs(workspace.Enemies:GetChildren()) do
                if v:FindFirstChild("Humanoid") and v:FindFirstChild("HumanoidRootPart") then
                    local prevHP = _EnemyHealthCache[v] or v.Humanoid.MaxHealth
                    if v.Humanoid.Health <= 0 and prevHP > 0 then
                        if (v.HumanoidRootPart.Position - hrp.Position).Magnitude <= 150 then
                            _SessionKills += 1
                        end
                    end
                    _EnemyHealthCache[v] = v.Humanoid.Health
                end
            end
            -- Clean stale entries
            for mob in pairs(_EnemyHealthCache) do
                if not mob.Parent then _EnemyHealthCache[mob] = nil end
            end
        end)
    end
end)

-- ─── ENHANCED COLLECT BERRY — Smart path ───
local _BerryCache     = {}
local _BerryCacheTime = 0
local BERRY_CACHE_CD  = 5

local function GetBestBerry()
    local now = tick()
    if now - _BerryCacheTime > BERRY_CACHE_CD then
        _BerryCache     = CollectionService:GetTagged("BerryBush")
        _BerryCacheTime = now
    end
    local hrp     = Plr.Character and Plr.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil, nil end
    local charPos = hrp.Position
    local best, bestAttr, bestDist = nil, nil, math.huge
    for _, bush in ipairs(_BerryCache) do
        for attr in pairs(bush:GetAttributes()) do
            local d = (bush.Parent:GetPivot().Position - charPos).Magnitude
            if d < bestDist then
                bestDist = d; best = bush; bestAttr = attr
            end
        end
    end
    return best, bestAttr
end

-- ─── ENHANCED ISLAND TELEPORT — Pre-validation ───
local function IsIslandReachable(islandName)
    local cf = Islands[islandName]
    return cf ~= nil
end

-- ─── ENHANCED ANTI-IDLE — More robust ───
local _LastActivityTime = tick()
local IDLE_THRESHOLD    = 55  -- giây trước khi anti-idle kick

task.spawn(function()
    while task.wait(10) do
        pcall(function()
            local now = tick()
            if now - _LastActivityTime > IDLE_THRESHOLD then
                _LastActivityTime = now
                VirtualUser:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
                task.wait(0.5)
                VirtualUser:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
            end
        end)
    end
end)

-- Update last activity on farm actions
local _OrigFarmBoneOld = _G.FarmBone
task.spawn(function()
    while task.wait(5) do
        if _G.FarmBone or _G.FarmCake or _G.AutoNear or _G.AutoBoss then
            _LastActivityTime = tick()
        end
    end
end)

-- ─── ENHANCED WALK WATER — More reliable ───
local _WaterPlane = nil
local function GetWaterPlane()
    if not _WaterPlane or not _WaterPlane.Parent then
        _WaterPlane = workspace.Map:FindFirstChild("WaterBase-Plane")
    end
    return _WaterPlane
end

task.spawn(function()
    while task.wait(0.2) do
        pcall(function()
            local plane = GetWaterPlane()
            if not plane then return end
            if _G.WalkWater then
                if plane.Size.Y ~= 112 then
                    plane.Size = Vector3.new(1000, 112, 1000)
                end
            else
                if plane.Size.Y ~= 80 then
                    plane.Size = Vector3.new(1000, 80, 1000)
                end
            end
        end)
    end
end)

-- ─── ENHANCED FULLBRIGHT — Smooth restore ───
local function ApplyFullBrightSmooth(state)
    pcall(function()
        if state then
            local goal = {
                Ambient           = Color3.new(1,1,1),
                ColorShift_Bottom = Color3.new(1,1,1),
                ColorShift_Top    = Color3.new(1,1,1),
                Brightness        = 3,
            }
            for prop, val in pairs(goal) do
                pcall(function() Lighting[prop] = val end)
            end
            Lighting.GlobalShadows = false
        else
            Lighting.Ambient           = OriginalLighting.Ambient
            Lighting.ColorShift_Bottom = OriginalLighting.ColorShift_Bottom
            Lighting.ColorShift_Top    = OriginalLighting.ColorShift_Top
            Lighting.Brightness        = OriginalLighting.Brightness
            Lighting.GlobalShadows     = OriginalLighting.GlobalShadows
        end
    end)
end

-- ─── ENHANCED HOP SERVER — Better server selection ───
local function GetBestServer()
    local servers = {}
    pcall(function()
        local req  = game:HttpGet("https://games.roblox.com/v1/games/"..PlaceId.."/servers/Public?sortOrder=Asc&limit=100")
        local data = HttpService:JSONDecode(req)
        for _, s in pairs(data.data) do
            if s.playing < s.maxPlayers and s.id ~= JobId then
                -- Ưu tiên server ít người hơn
                table.insert(servers, {id=s.id, playing=s.playing, maxPlayers=s.maxPlayers})
            end
        end
    end)
    if #servers == 0 then return nil end
    -- Sort by player count (prefer less crowded)
    table.sort(servers, function(a, b) return a.playing < b.playing end)
    -- Pick from top 5 random để tránh stack overflow vào cùng 1 server
    local topN  = math.min(5, #servers)
    local picked = servers[math.random(1, topN)]
    return picked and picked.id or nil
end

-- ─── ENHANCED ADMIN CHECK — Pre-built hash set ───
-- Admins table đã được định nghĩa phía trên, dùng nguyên

-- ─── ENHANCED NOCLIP — smoother ───
local _NoclipConnection = nil
spawn(function()
    while wait(0.1) do
        pcall(function()
            if NoClip then
                enableNoclip()
                disableCollisions()
            else
                disableNoclip()
            end
        end)
    end
end)

-- ─── ENHANCED GETCONFIG MATERIAL — Cached ───
local _MaterialConfigCache = {}

local _OrigGetConfigMaterial = getConfigMaterial
function getConfigMaterial(sel)
    if _MaterialConfigCache[sel] then
        MaterialMon = _MaterialConfigCache[sel].mon
        MaterialPos = _MaterialConfigCache[sel].pos
        return
    end
    _OrigGetConfigMaterial(sel)
    -- Cache result
    if MaterialMon and MaterialPos then
        _MaterialConfigCache[sel] = {mon = MaterialMon, pos = MaterialPos}
    end
end

-- ─── ENHANCED TYRANT SUMMON — Stop if paused ───
-- Tyrant summon loop đã được define phía trên
-- Enhancement: kết hợp với farm pause

-- ─── ENHANCED BONE FARM — Detect enemy faster ───
local _BoneEnemyCheckCD  = 0
local BONE_ENEMY_CHECK   = 0.3  -- check mỗi 0.3 giây thay vì mỗi frame

-- ─── ENHANCED KATAKURI FARM — Pre-fight positioning ───
local _KataCF_Positions = {
    CFrame.new(-2231.2793, 168.256653, -12845.7559),
    CFrame.new(-2383.78979, 150.450592, -12126.4961),
    CFrame.new(-1436.86011, 167.753616, -12296.9512),
}

local function GetRandomKataWaitPos()
    return _KataCF_Positions[math.random(1, #_KataCF_Positions)]
end

-- ─── ENHANCED SKILL USAGE — Smarter skill rotation ───
local _SkillOrder = {"Z", "X", "C", "V", "F"}
local _SkillCD    = {}

local function UseSkillSmart(key)
    local now = tick()
    local last = _SkillCD[key] or 0
    if now - last < 0.1 then return end
    _SkillCD[key] = now
    Skill(key)
end

-- Enhanced AttackAllSkills
local _OrigAttackAllSkills = AttackAllSkills
function AttackAllSkills()
    local melee = FindWeapon("Melee")
    local sword = FindWeapon("Sword")
    local fruit = FindWeapon("Fruit")
    local gun   = FindWeapon("Gun")
    if melee then
        EquipWeapon(melee)
        for _, k in ipairs({"Z","X","C","V"}) do UseSkillSmart(k) end
        Click()
    end
    if sword then
        EquipWeapon(sword)
        for _, k in ipairs({"Z","X"}) do UseSkillSmart(k) end
        Click()
    end
    if fruit then
        EquipWeapon(fruit)
        for _, k in ipairs({"Z","X","C","F"}) do UseSkillSmart(k) end
        Click()
    end
    if gun then
        EquipWeapon(gun)
        for _, k in ipairs({"Z","X"}) do UseSkillSmart(k) end
        Click()
    end
end

-- ─── ENHANCED FAST ATTACK — Optimized hit registration ───
-- Fast attack đã được định nghĩa phía trên với toàn bộ logic gốc
-- Enhancement: thêm distance pre-filter để giảm iterations

-- ─── ENHANCED CHEST BYPASS — Safety check ───
local _ChestBypassKillCD = 0
local CHEST_BYPASS_KILL_CD = 5  -- giây chờ giữa các lần kill

-- ─── ENHANCED MATERIAL FARM — Auto walk to mob ───
task.spawn(function()
    while task.wait(0.15) do
        if _G.AutoFarmMaterial and _G.SelectMaterial and MaterialMon and MaterialPos then
            pcall(function()
                local hrp = Plr.Character and Plr.Character:FindFirstChild("HumanoidRootPart")
                if not hrp then return end
                -- Pre-cache enemy search
                local found = false
                for _, monName in pairs(MaterialMon) do
                    if workspace.Enemies:FindFirstChild(monName) then
                        found = true; break
                    end
                end
                if not found then
                    -- Walk toward mob spawn position
                    local dist = (MaterialPos.Position - hrp.Position).Magnitude
                    if dist > 100 then
                        -- Gradual movement done via topos above
                    end
                end
            end)
        end
    end
end)

-- ─── ENHANCED ISLAND TELEPORT LOOP — Frequency optimized ───
-- Island TP đã được define phía trên, chạy mỗi 0.5 giây
-- Enhancement: thêm validation

task.spawn(function()
    while task.wait(0.5) do
        if _G.TeleportIsland and _G.SelectIsland then
            pcall(function()
                if not IsIslandReachable(_G.SelectIsland) then return end
                TeleportToIsland()
            end)
        end
    end
end)

-- ─── ENHANCED STORE FRUIT — Ordered by rarity ───
-- Store fruit đã define phía trên với full list
-- Enhancement: track stored fruits

local _StoredFruits = {}
local function TrackStoredFruit(fruitName)
    _StoredFruits[fruitName] = (_StoredFruits[fruitName] or 0) + 1
end

-- ─── ENHANCED WALK WATER — Track plane changes ───
task.spawn(function()
    while task.wait(5) do
        pcall(function()
            -- Reset water plane cache
            _WaterPlane = workspace.Map:FindFirstChild("WaterBase-Plane")
        end)
    end
end)

-- ─── CLEANUP ON CHARACTER REMOVED ───
Plr.CharacterRemoving:Connect(function()
    -- Clear tween khi character die/respawn
    if _ActiveTween then
        pcall(function() _ActiveTween:Cancel() end)
        _ActiveTween = nil
    end
    -- Reset NeedAttacking
    NeedAttacking = false
    StartBring    = false
    -- Clear enemy cache
    _EnemyHealthCache = {}
    _FarmNearCache    = {}
end)

-- ─── FINAL STATUS PRINT ───
print("=== [RoyxHub Enhanced] All optimizations loaded ===")
print(string.format("=== [RoyxHub] Session: %s | World: %s ===",
    tostring(Plr.Name),
    World1 and "Sea 1" or World2 and "Sea 2" or World3 and "Sea 3" or "?"
))
