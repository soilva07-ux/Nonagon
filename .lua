--[[
    ╔══════════════════════════════════════════════════╗
    ║       NONAGON INFINITY v8.0 — ULTIMATE          ║
    ║         Big Menu + Style + Aura + Visuals        ║
    ╚══════════════════════════════════════════════════╝
]]

local Players      = game:GetService("Players")
local RunService   = game:GetService("RunService")
local UIS          = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Lighting     = game:GetService("Lighting")

local LP     = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- ══════════════════════════════════════
-- THEME PRESETS
-- ══════════════════════════════════════
local Themes = {
    Arctic = {
        Name = "Arctic",
        BG = Color3.fromRGB(240, 244, 250),
        BG2 = Color3.fromRGB(228, 234, 245),
        BG3 = Color3.fromRGB(215, 225, 240),
        Card = Color3.fromRGB(255, 255, 255),
        Accent = Color3.fromRGB(60, 140, 255),
        AccentD = Color3.fromRGB(40, 110, 220),
        AccentL = Color3.fromRGB(100, 175, 255),
        Text = Color3.fromRGB(30, 35, 50),
        TextM = Color3.fromRGB(80, 90, 110),
        TextL = Color3.fromRGB(140, 150, 170),
        Green = Color3.fromRGB(40, 200, 100),
        Red = Color3.fromRGB(240, 70, 70),
        Border = Color3.fromRGB(200, 210, 225),
        Shadow = Color3.fromRGB(180, 190, 210),
        TogOff = Color3.fromRGB(190, 200, 215),
        Knob = Color3.fromRGB(255, 255, 255),
        IsDark = false,
    },
    Midnight = {
        Name = "Midnight",
        BG = Color3.fromRGB(16, 16, 22),
        BG2 = Color3.fromRGB(24, 24, 34),
        BG3 = Color3.fromRGB(34, 34, 48),
        Card = Color3.fromRGB(22, 22, 30),
        Accent = Color3.fromRGB(130, 60, 255),
        AccentD = Color3.fromRGB(100, 40, 210),
        AccentL = Color3.fromRGB(165, 100, 255),
        Text = Color3.fromRGB(255, 255, 255),
        TextM = Color3.fromRGB(160, 160, 180),
        TextL = Color3.fromRGB(110, 110, 130),
        Green = Color3.fromRGB(60, 255, 100),
        Red = Color3.fromRGB(255, 60, 60),
        Border = Color3.fromRGB(50, 50, 70),
        Shadow = Color3.fromRGB(0, 0, 0),
        TogOff = Color3.fromRGB(60, 60, 75),
        Knob = Color3.fromRGB(255, 255, 255),
        IsDark = true,
    },
    Rose = {
        Name = "Rose",
        BG = Color3.fromRGB(250, 240, 245),
        BG2 = Color3.fromRGB(245, 230, 238),
        BG3 = Color3.fromRGB(240, 220, 232),
        Card = Color3.fromRGB(255, 255, 255),
        Accent = Color3.fromRGB(230, 80, 130),
        AccentD = Color3.fromRGB(200, 60, 110),
        AccentL = Color3.fromRGB(255, 120, 165),
        Text = Color3.fromRGB(50, 30, 40),
        TextM = Color3.fromRGB(120, 90, 105),
        TextL = Color3.fromRGB(170, 145, 158),
        Green = Color3.fromRGB(60, 200, 120),
        Red = Color3.fromRGB(240, 60, 80),
        Border = Color3.fromRGB(225, 200, 212),
        Shadow = Color3.fromRGB(210, 190, 200),
        TogOff = Color3.fromRGB(215, 200, 208),
        Knob = Color3.fromRGB(255, 255, 255),
        IsDark = false,
    },
    Emerald = {
        Name = "Emerald",
        BG = Color3.fromRGB(238, 248, 242),
        BG2 = Color3.fromRGB(225, 242, 232),
        BG3 = Color3.fromRGB(210, 235, 220),
        Card = Color3.fromRGB(255, 255, 255),
        Accent = Color3.fromRGB(40, 180, 100),
        AccentD = Color3.fromRGB(30, 150, 80),
        AccentL = Color3.fromRGB(70, 210, 130),
        Text = Color3.fromRGB(25, 45, 35),
        TextM = Color3.fromRGB(70, 100, 85),
        TextL = Color3.fromRGB(130, 160, 145),
        Green = Color3.fromRGB(40, 200, 100),
        Red = Color3.fromRGB(240, 70, 70),
        Border = Color3.fromRGB(195, 220, 205),
        Shadow = Color3.fromRGB(180, 205, 190),
        TogOff = Color3.fromRGB(185, 210, 195),
        Knob = Color3.fromRGB(255, 255, 255),
        IsDark = false,
    },
    Sunset = {
        Name = "Sunset",
        BG = Color3.fromRGB(252, 242, 235),
        BG2 = Color3.fromRGB(248, 232, 222),
        BG3 = Color3.fromRGB(242, 220, 208),
        Card = Color3.fromRGB(255, 255, 255),
        Accent = Color3.fromRGB(255, 120, 50),
        AccentD = Color3.fromRGB(220, 95, 35),
        AccentL = Color3.fromRGB(255, 155, 90),
        Text = Color3.fromRGB(50, 35, 25),
        TextM = Color3.fromRGB(120, 95, 80),
        TextL = Color3.fromRGB(170, 150, 138),
        Green = Color3.fromRGB(60, 200, 100),
        Red = Color3.fromRGB(240, 60, 60),
        Border = Color3.fromRGB(228, 210, 198),
        Shadow = Color3.fromRGB(215, 195, 182),
        TogOff = Color3.fromRGB(218, 205, 195),
        Knob = Color3.fromRGB(255, 255, 255),
        IsDark = false,
    },
    Abyss = {
        Name = "Abyss",
        BG = Color3.fromRGB(10, 12, 20),
        BG2 = Color3.fromRGB(16, 20, 32),
        BG3 = Color3.fromRGB(24, 30, 48),
        Card = Color3.fromRGB(14, 16, 26),
        Accent = Color3.fromRGB(0, 180, 255),
        AccentD = Color3.fromRGB(0, 140, 210),
        AccentL = Color3.fromRGB(60, 210, 255),
        Text = Color3.fromRGB(220, 230, 255),
        TextM = Color3.fromRGB(140, 155, 190),
        TextL = Color3.fromRGB(90, 105, 140),
        Green = Color3.fromRGB(0, 255, 150),
        Red = Color3.fromRGB(255, 50, 80),
        Border = Color3.fromRGB(35, 45, 65),
        Shadow = Color3.fromRGB(0, 0, 10),
        TogOff = Color3.fromRGB(45, 55, 75),
        Knob = Color3.fromRGB(255, 255, 255),
        IsDark = true,
    },
    Blood = {
        Name = "Blood",
        BG = Color3.fromRGB(18, 12, 12),
        BG2 = Color3.fromRGB(28, 18, 18),
        BG3 = Color3.fromRGB(42, 25, 25),
        Card = Color3.fromRGB(22, 14, 14),
        Accent = Color3.fromRGB(220, 30, 30),
        AccentD = Color3.fromRGB(180, 20, 20),
        AccentL = Color3.fromRGB(255, 70, 70),
        Text = Color3.fromRGB(255, 230, 230),
        TextM = Color3.fromRGB(180, 150, 150),
        TextL = Color3.fromRGB(130, 105, 105),
        Green = Color3.fromRGB(100, 255, 100),
        Red = Color3.fromRGB(255, 40, 40),
        Border = Color3.fromRGB(60, 35, 35),
        Shadow = Color3.fromRGB(10, 0, 0),
        TogOff = Color3.fromRGB(65, 45, 45),
        Knob = Color3.fromRGB(255, 255, 255),
        IsDark = true,
    },
}

local T = Themes.Arctic

-- ══════════════════════════════════════
-- CONFIG
-- ══════════════════════════════════════
local CFG = {
    ESP = {
        On = false, Box = true, BoxType = "Corner", Names = true, Health = true, Distance = true,
        Tracers = false, TracerFrom = "Bottom", Skeleton = false, TeamCheck = true, MaxDist = 1500,
        EnemyClr = Color3.fromRGB(255, 55, 55), VisClr = Color3.fromRGB(55, 255, 55),
        HealthNum = false, Weapon = false,
    },
    Aim = {
        On = false, FOV = 150, ShowFOV = true, Smooth = 5, Part = "Head",
        TeamCheck = true, WallCheck = true, Predict = true, PredAmt = 0.12,
        StickyAim = false, AutoFire = false,
    },
    Trigger = { On = false, Delay = 50, TeamCheck = true, Holding = false, HeadOnly = false },
    Spin = {
        On = false, Speed = 15, Dir = "Right", AntiAim = false,
        TiltAngle = 180, Jitter = false, JitRange = 90,
    },
    Move = {
        Bhop = false, BhopSpd = 50, Fly = false, FlySp = 50,
        Noclip = false, Speed = false, SpeedAmt = 2, InfJump = false,
    },
    Vis = {
        Bright = false, NoFog = false, Cross = false, CrossSz = 10, CrossGap = 4,
        Chams = false, ChamsColor = Color3.fromRGB(255, 0, 100), ChamsTrans = 0.5,
        AmbientColor = Color3.fromRGB(255, 255, 255),
    },
    Aura = {
        On = false, Color1 = Color3.fromRGB(0, 180, 255), Color2 = Color3.fromRGB(130, 60, 255),
        Size = 8, Speed = 2, Particles = true, ParticleColor = Color3.fromRGB(255, 255, 255),
        Style = "Ring", Pulse = true, Trail = false, TrailColor = Color3.fromRGB(0, 200, 255),
        TrailLifetime = 0.5, Glow = true, GlowColor = Color3.fromRGB(0, 150, 255),
    },
    UI = {
        Theme = "Arctic",
        MenuSize = "Large",
        CornerRadius = 12,
        AnimSpeed = 0.15,
        Watermark = true,
        KeybindList = true,
        Transparency = 0,
    },
    Keys = {
        Menu = Enum.KeyCode.RightShift, ESP = Enum.KeyCode.E,
        Aim = Enum.KeyCode.Q, Trigger = Enum.KeyCode.T,
        Spin = Enum.KeyCode.X, Bhop = Enum.KeyCode.B,
        Fly = Enum.KeyCode.G, Noclip = Enum.KeyCode.N,
        Aura = Enum.KeyCode.H,
    },
}

local MenuSizes = {
    Normal = { W = 520, H = 380, SideW = 105, FontTitle = 15, FontSub = 10, FontElem = 11, ElemH = 30, SliderH = 42, TabH = 30 },
    Large  = { W = 780, H = 560, SideW = 155, FontTitle = 20, FontSub = 13, FontElem = 14, ElemH = 38, SliderH = 52, TabH = 38 },
    Huge   = { W = 1000, H = 700, SideW = 190, FontTitle = 24, FontSub = 15, FontElem = 16, ElemH = 44, SliderH = 58, TabH = 44 },
}

local MS = MenuSizes.Large

-- ══════════════════════════════════════
-- UTILS
-- ══════════════════════════════════════
local function W2S(p)
    local c = workspace.CurrentCamera
    if not c then return Vector2.zero, false, 0 end
    local s, o = c:WorldToViewportPoint(p)
    return Vector2.new(s.X, s.Y), o, s.Z
end

local function Alive(p)
    if not p then return false end
    local c = p.Character
    if not c then return false end
    local h = c:FindFirstChildOfClass("Humanoid")
    local r = c:FindFirstChild("HumanoidRootPart")
    return h and r and h.Health > 0
end

local function Dist(a, b) return (a - b).Magnitude end

local function RayVis(origin, part, ign)
    local d = (part.Position - origin)
    local p = RaycastParams.new()
    p.FilterType = Enum.RaycastFilterType.Blacklist
    p.FilterDescendantsInstances = ign or { LP.Character, workspace.CurrentCamera }
    local r = workspace:Raycast(origin, d.Unit * d.Magnitude, p)
    if r then
        local tc = part:FindFirstAncestorOfClass("Model")
        return tc and r.Instance:IsDescendantOf(tc)
    end
    return true
end

local function IsTeam(p)
    if not CFG.ESP.TeamCheck then return false end
    if not LP.Team or not p.Team then return false end
    return p.Team == LP.Team
end

local function MyRoot()
    local c = LP.Character
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function MyHum()
    local c = LP.Character
    return c and c:FindFirstChildOfClass("Humanoid")
end

local function KS(k)
    return tostring(k):gsub("Enum.KeyCode.", ""):gsub("Enum.UserInputType.", "")
end

-- ══════════════════════════════════════
-- AURA SYSTEM
-- ══════════════════════════════════════
local AuraParts = {}
local AuraFolder = nil
local AuraAngle = 0
local AuraPulseT = 0

local function CleanAura()
    if AuraFolder then
        pcall(function() AuraFolder:Destroy() end)
    end
    AuraFolder = nil
    AuraParts = {}
end

local function CreateAuraFolder()
    if AuraFolder then
        pcall(function() AuraFolder:Destroy() end)
    end
    AuraFolder = Instance.new("Folder")
    AuraFolder.Name = "NonagonAura"
    AuraFolder.Parent = workspace
    AuraParts = {}
end

local function MakeAuraOrb(idx, total)
    local part = Instance.new("Part")
    part.Anchored = true
    part.CanCollide = false
    part.Material = Enum.Material.Neon
    part.Shape = Enum.PartType.Ball
    part.Size = Vector3.new(0.6, 0.6, 0.6)
    part.Transparency = 0.3
    part.CastShadow = false
    part.Parent = AuraFolder

    if CFG.Aura.Glow then
        local light = Instance.new("PointLight")
        light.Brightness = 1.5
        light.Range = 6
        light.Color = CFG.Aura.GlowColor
        light.Parent = part
    end

    return part
end

local function MakeAuraRing(count)
    if not AuraFolder then CreateAuraFolder() end
    for _, p in pairs(AuraParts) do
        pcall(function() p:Destroy() end)
    end
    AuraParts = {}
    for i = 1, count do
        AuraParts[i] = MakeAuraOrb(i, count)
    end
end

local function GetAuraCount()
    if CFG.Aura.Style == "Ring" then return 12
    elseif CFG.Aura.Style == "Spiral" then return 18
    else return 8 end
end

local function UpdateAura(dt)
    if not CFG.Aura.On then
        if AuraFolder then CleanAura() end
        return
    end

    local root = MyRoot()
    if not root then
        if AuraFolder then CleanAura() end
        return
    end

    if not AuraFolder then
        CreateAuraFolder()
        MakeAuraRing(GetAuraCount())
    end

    local targetCount = GetAuraCount()
    if #AuraParts ~= targetCount then
        MakeAuraRing(targetCount)
    end

    AuraAngle = AuraAngle + dt * CFG.Aura.Speed * 2
    AuraPulseT = AuraPulseT + dt * 3

    local basePos = root.Position
    local radius = CFG.Aura.Size
    local pulseOffset = CFG.Aura.Pulse and math.sin(AuraPulseT) * 1.5 or 0
    local effectiveRadius = radius + pulseOffset

    for i, part in ipairs(AuraParts) do
        if not part or not part.Parent then
            AuraParts[i] = MakeAuraOrb(i, #AuraParts)
            part = AuraParts[i]
        end

        local frac = (i - 1) / #AuraParts
        local angle = AuraAngle + frac * math.pi * 2

        local x, y, z
        if CFG.Aura.Style == "Ring" then
            x = math.cos(angle) * effectiveRadius
            z = math.sin(angle) * effectiveRadius
            y = math.sin(AuraPulseT + frac * math.pi * 4) * 1.2
        elseif CFG.Aura.Style == "Spiral" then
            local h = (frac - 0.5) * effectiveRadius * 2
            local r = effectiveRadius * (1 - math.abs(frac - 0.5) * 0.8)
            x = math.cos(angle + frac * math.pi * 3) * r
            z = math.sin(angle + frac * math.pi * 3) * r
            y = h + math.sin(AuraPulseT * 1.5) * 0.5
        elseif CFG.Aura.Style == "Orbit" then
            x = math.cos(angle * (1 + frac * 0.5)) * effectiveRadius
            z = math.sin(angle * (1 + frac * 0.5)) * effectiveRadius
            y = math.sin(angle * 2 + frac * math.pi * 2) * effectiveRadius * 0.6
        elseif CFG.Aura.Style == "Shield" then
            local phi = frac * math.pi
            local theta = angle
            x = math.sin(phi) * math.cos(theta) * effectiveRadius
            z = math.sin(phi) * math.sin(theta) * effectiveRadius
            y = math.cos(phi) * effectiveRadius
        else
            x = math.cos(angle) * effectiveRadius
            z = math.sin(angle) * effectiveRadius
            y = 0
        end

        local targetPos = basePos + Vector3.new(x, y, z)
        part.Position = part.Position:Lerp(targetPos, math.min(dt * 15, 1))

        local colorT = (math.sin(AuraPulseT + frac * math.pi * 2) + 1) / 2
        local c1, c2 = CFG.Aura.Color1, CFG.Aura.Color2
        part.Color = Color3.new(
            c1.R + (c2.R - c1.R) * colorT,
            c1.G + (c2.G - c1.G) * colorT,
            c1.B + (c2.B - c1.B) * colorT
        )

        local sizePulse = 0.4 + math.sin(AuraPulseT * 2 + frac * math.pi * 4) * 0.2
        local sizeScale = math.max(CFG.Aura.Size / 6, 0.1)
        part.Size = Vector3.new(sizePulse, sizePulse, sizePulse) * sizeScale
        part.Transparency = 0.2 + math.sin(AuraPulseT + frac * math.pi) * 0.15

        local pl = part:FindFirstChildOfClass("PointLight")
        if pl then
            pl.Color = CFG.Aura.GlowColor
            pl.Brightness = 1 + math.sin(AuraPulseT + frac * math.pi) * 0.5
            pl.Enabled = CFG.Aura.Glow
        end
    end

    -- Particle effect
    if CFG.Aura.Particles and AuraFolder and math.random() < 0.3 then
        local pp = Instance.new("Part")
        pp.Anchored = true
        pp.CanCollide = false
        pp.Material = Enum.Material.Neon
        pp.Shape = Enum.PartType.Ball
        pp.Size = Vector3.new(0.15, 0.15, 0.15)
        pp.Transparency = 0.4
        pp.Color = CFG.Aura.ParticleColor
        pp.CastShadow = false
        local rAngle = math.random() * math.pi * 2
        local rRad = effectiveRadius * (0.5 + math.random() * 0.5)
        pp.Position = basePos + Vector3.new(math.cos(rAngle) * rRad, math.random() * 4 - 2, math.sin(rAngle) * rRad)
        pp.Parent = AuraFolder
        task.spawn(function()
            for t = 0, 1, 0.02 do
                if not pp or not pp.Parent then break end
                pp.Position = pp.Position + Vector3.new(0, 0.08, 0)
                pp.Transparency = 0.4 + t * 0.6
                pp.Size = pp.Size * 0.97
                task.wait(0.016)
            end
            pcall(function()
                if pp and pp.Parent then pp:Destroy() end
            end)
        end)
    end
end

-- ══════════════════════════════════════
-- TRAIL SYSTEM
-- ══════════════════════════════════════
local TrailAttachment0, TrailAttachment1, TrailObj

local function CleanTrail()
    pcall(function() if TrailObj then TrailObj:Destroy() end end)
    pcall(function() if TrailAttachment0 then TrailAttachment0:Destroy() end end)
    pcall(function() if TrailAttachment1 then TrailAttachment1:Destroy() end end)
    TrailObj = nil
    TrailAttachment0 = nil
    TrailAttachment1 = nil
end

local function UpdateTrail()
    if not CFG.Aura.Trail then
        CleanTrail()
        return
    end
    local root = MyRoot()
    if not root then
        CleanTrail()
        return
    end
    if not TrailObj or not TrailObj.Parent then
        CleanTrail()
        TrailAttachment0 = Instance.new("Attachment")
        TrailAttachment0.Position = Vector3.new(0, 1, 0)
        TrailAttachment0.Parent = root
        TrailAttachment1 = Instance.new("Attachment")
        TrailAttachment1.Position = Vector3.new(0, -2, 0)
        TrailAttachment1.Parent = root
        TrailObj = Instance.new("Trail")
        TrailObj.Attachment0 = TrailAttachment0
        TrailObj.Attachment1 = TrailAttachment1
        TrailObj.Lifetime = CFG.Aura.TrailLifetime
        TrailObj.MinLength = 0.05
        TrailObj.MaxWidth = 3
        TrailObj.LightEmission = 0.8
        TrailObj.LightInfluence = 0.2
        TrailObj.FaceCamera = true
        TrailObj.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, CFG.Aura.TrailColor),
            ColorSequenceKeypoint.new(1, CFG.Aura.Color1)
        })
        TrailObj.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.2),
            NumberSequenceKeypoint.new(1, 1)
        })
        TrailObj.Parent = root
    else
        TrailObj.Lifetime = CFG.Aura.TrailLifetime
        pcall(function()
            TrailObj.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, CFG.Aura.TrailColor),
                ColorSequenceKeypoint.new(1, CFG.Aura.Color1)
            })
        end)
    end
end

-- ══════════════════════════════════════
-- CHAMS SYSTEM
-- ══════════════════════════════════════
local ChamsCache = {}

local function CleanChams(player)
    if ChamsCache[player] then
        for _, h in pairs(ChamsCache[player]) do
            pcall(function() if h and h.Parent then h:Destroy() end end)
        end
        ChamsCache[player] = nil
    end
end

local function ApplyChams(player)
    if player == LP then return end
    if not Alive(player) then return end
    if IsTeam(player) then return end
    local ch = player.Character
    if not ch then return end

    CleanChams(player)

    if not CFG.Vis.Chams then return end

    ChamsCache[player] = {}
    for _, part in pairs(ch:GetDescendants()) do
        if part:IsA("BasePart") then
            pcall(function()
                local highlight = Instance.new("BoxHandleAdornment")
                highlight.Adornee = part
                highlight.AlwaysOnTop = true
                highlight.ZIndex = 5
                highlight.Size = part.Size + Vector3.new(0.05, 0.05, 0.05)
                highlight.Transparency = CFG.Vis.ChamsTrans
                highlight.Color3 = CFG.Vis.ChamsColor
                highlight.Parent = part
                table.insert(ChamsCache[player], highlight)
            end)
        end
    end
end

local function UpdateAllChams()
    for _, p in ipairs(Players:GetPlayers()) do
        if CFG.Vis.Chams then
            ApplyChams(p)
        else
            CleanChams(p)
        end
    end
end

-- ══════════════════════════════════════
-- ESP
-- ══════════════════════════════════════
local ESPs = {}
local B15 = {
    {"Head", "UpperTorso"}, {"UpperTorso", "LowerTorso"},
    {"UpperTorso", "LeftUpperArm"}, {"LeftUpperArm", "LeftLowerArm"}, {"LeftLowerArm", "LeftHand"},
    {"UpperTorso", "RightUpperArm"}, {"RightUpperArm", "RightLowerArm"}, {"RightLowerArm", "RightHand"},
    {"LowerTorso", "LeftUpperLeg"}, {"LeftUpperLeg", "LeftLowerLeg"}, {"LeftLowerLeg", "LeftFoot"},
    {"LowerTorso", "RightUpperLeg"}, {"RightUpperLeg", "RightLowerLeg"}, {"RightLowerLeg", "RightFoot"}
}
local B6 = {
    {"Head", "Torso"}, {"Torso", "Left Arm"}, {"Torso", "Right Arm"},
    {"Torso", "Left Leg"}, {"Torso", "Right Leg"}
}

local function SafeDrawing(dtype)
    local ok, obj = pcall(function() return Drawing.new(dtype) end)
    if ok then return obj end
    return nil
end

local function NewESP(p)
    if p == LP or ESPs[p] then return end

    -- Check if Drawing is available
    if not Drawing or not Drawing.new then return end

    local e = {}
    e.box = {}
    e.boxO = {}

    for i = 1, 8 do
        e.boxO[i] = SafeDrawing("Line")
        if e.boxO[i] then
            e.boxO[i].Visible = false
            e.boxO[i].Thickness = 3
            e.boxO[i].Color = Color3.new(0, 0, 0)
        end
        e.box[i] = SafeDrawing("Line")
        if e.box[i] then
            e.box[i].Visible = false
            e.box[i].Thickness = 1.5
        end
    end

    e.name = SafeDrawing("Text")
    if e.name then
        e.name.Visible = false; e.name.Center = true; e.name.Outline = true
        e.name.Font = Drawing.Fonts.Plex; e.name.Size = 13
    end

    e.dist = SafeDrawing("Text")
    if e.dist then
        e.dist.Visible = false; e.dist.Center = true; e.dist.Outline = true
        e.dist.Font = Drawing.Fonts.Plex; e.dist.Size = 12
        e.dist.Color = Color3.fromRGB(200, 200, 200)
    end

    e.hpBG = SafeDrawing("Line")
    if e.hpBG then
        e.hpBG.Visible = false; e.hpBG.Thickness = 5
        e.hpBG.Color = Color3.new(0, 0, 0)
    end

    e.hp = SafeDrawing("Line")
    if e.hp then e.hp.Visible = false; e.hp.Thickness = 3 end

    e.hpT = SafeDrawing("Text")
    if e.hpT then
        e.hpT.Visible = false; e.hpT.Center = true; e.hpT.Outline = true
        e.hpT.Font = Drawing.Fonts.Plex; e.hpT.Size = 10
    end

    e.trO = SafeDrawing("Line")
    if e.trO then
        e.trO.Visible = false; e.trO.Thickness = 3
        e.trO.Color = Color3.new(0, 0, 0)
    end

    e.tr = SafeDrawing("Line")
    if e.tr then e.tr.Visible = false; e.tr.Thickness = 1.5 end

    e.skel = {}
    for i = 1, 15 do
        e.skel[i] = SafeDrawing("Line")
        if e.skel[i] then
            e.skel[i].Visible = false; e.skel[i].Thickness = 1.5
        end
    end

    e.headDot = SafeDrawing("Circle")
    if e.headDot then
        e.headDot.Visible = false; e.headDot.Filled = true
        e.headDot.NumSides = 20; e.headDot.Radius = 3
    end

    e.weapon = SafeDrawing("Text")
    if e.weapon then
        e.weapon.Visible = false; e.weapon.Center = true; e.weapon.Outline = true
        e.weapon.Font = Drawing.Fonts.Plex; e.weapon.Size = 11
    end

    e.player = p
    ESPs[p] = e
end

local function SafeSetVisible(obj, vis)
    if obj then
        pcall(function() obj.Visible = vis end)
    end
end

local function HideESP(e)
    if not e then return end
    for i = 1, 8 do
        SafeSetVisible(e.box[i], false)
        SafeSetVisible(e.boxO[i], false)
    end
    SafeSetVisible(e.name, false)
    SafeSetVisible(e.dist, false)
    SafeSetVisible(e.hpBG, false)
    SafeSetVisible(e.hp, false)
    SafeSetVisible(e.hpT, false)
    SafeSetVisible(e.tr, false)
    SafeSetVisible(e.trO, false)
    SafeSetVisible(e.headDot, false)
    SafeSetVisible(e.weapon, false)
    for i = 1, 15 do
        SafeSetVisible(e.skel[i], false)
    end
end

local function KillESP(p)
    local e = ESPs[p]
    if not e then return end
    HideESP(e)
    for i = 1, 8 do
        pcall(function() if e.box[i] then e.box[i]:Remove() end end)
        pcall(function() if e.boxO[i] then e.boxO[i]:Remove() end end)
    end
    pcall(function() if e.name then e.name:Remove() end end)
    pcall(function() if e.dist then e.dist:Remove() end end)
    pcall(function() if e.hpBG then e.hpBG:Remove() end end)
    pcall(function() if e.hp then e.hp:Remove() end end)
    pcall(function() if e.hpT then e.hpT:Remove() end end)
    pcall(function() if e.tr then e.tr:Remove() end end)
    pcall(function() if e.trO then e.trO:Remove() end end)
    pcall(function() if e.headDot then e.headDot:Remove() end end)
    pcall(function() if e.weapon then e.weapon:Remove() end end)
    for i = 1, 15 do
        pcall(function() if e.skel[i] then e.skel[i]:Remove() end end)
    end
    ESPs[p] = nil
    CleanChams(p)
end

local function GetWeaponName(ch)
    if not ch then return nil end
    local tool = ch:FindFirstChildOfClass("Tool")
    if tool then return tool.Name end
    return nil
end

local function DoESP(e)
    if not e then return end
    if not CFG.ESP.On then HideESP(e); return end
    local p = e.player
    if not p or not p.Parent then HideESP(e); return end
    if not Alive(p) then HideESP(e); return end
    local ch = p.Character
    local hum = ch:FindFirstChildOfClass("Humanoid")
    local root = ch:FindFirstChild("HumanoidRootPart")
    local head = ch:FindFirstChild("Head")
    if not (hum and root and head) then HideESP(e); return end
    if IsTeam(p) then HideESP(e); return end
    local mr = MyRoot()
    if not mr then HideESP(e); return end
    local d = Dist(root.Position, mr.Position)
    if d > CFG.ESP.MaxDist then HideESP(e); return end
    local cam = workspace.CurrentCamera
    if not cam then HideESP(e); return end
    local rp, on, depth = W2S(root.Position)
    if not on or depth <= 0 then HideESP(e); return end
    local hp2 = W2S(head.Position + Vector3.new(0, 0.5, 0))
    local fp = W2S(root.Position - Vector3.new(0, 3, 0))
    local bH = math.abs(hp2.Y - fp.Y)
    local bW = bH / 2
    local bX = rp.X - bW / 2
    local bY = hp2.Y
    local vis = RayVis(cam.CFrame.Position, head, { LP.Character, cam })
    local clr = vis and CFG.ESP.VisClr or CFG.ESP.EnemyClr

    -- Box ESP
    if CFG.ESP.Box then
        local cs = math.floor(math.min(bW, bH) * 0.25)
        local pts
        if CFG.ESP.BoxType == "Corner" then
            pts = {
                { Vector2.new(bX, bY), Vector2.new(bX + cs, bY) },
                { Vector2.new(bX, bY), Vector2.new(bX, bY + cs) },
                { Vector2.new(bX + bW, bY), Vector2.new(bX + bW - cs, bY) },
                { Vector2.new(bX + bW, bY), Vector2.new(bX + bW, bY + cs) },
                { Vector2.new(bX, bY + bH), Vector2.new(bX + cs, bY + bH) },
                { Vector2.new(bX, bY + bH), Vector2.new(bX, bY + bH - cs) },
                { Vector2.new(bX + bW, bY + bH), Vector2.new(bX + bW - cs, bY + bH) },
                { Vector2.new(bX + bW, bY + bH), Vector2.new(bX + bW, bY + bH - cs) }
            }
        else
            pts = {
                { Vector2.new(bX, bY), Vector2.new(bX + bW, bY) },
                { Vector2.new(bX + bW, bY), Vector2.new(bX + bW, bY + bH) },
                { Vector2.new(bX + bW, bY + bH), Vector2.new(bX, bY + bH) },
                { Vector2.new(bX, bY + bH), Vector2.new(bX, bY) }
            }
        end
        for i = 1, 8 do
            if pts[i] and e.boxO[i] and e.box[i] then
                e.boxO[i].From = pts[i][1]; e.boxO[i].To = pts[i][2]; e.boxO[i].Visible = true
                e.box[i].From = pts[i][1]; e.box[i].To = pts[i][2]; e.box[i].Color = clr; e.box[i].Visible = true
            else
                SafeSetVisible(e.box[i], false)
                SafeSetVisible(e.boxO[i], false)
            end
        end
    else
        for i = 1, 8 do
            SafeSetVisible(e.box[i], false)
            SafeSetVisible(e.boxO[i], false)
        end
    end

    -- Head dot
    if e.headDot then
        local headSP, headOn = W2S(head.Position)
        if headOn and CFG.ESP.Box then
            e.headDot.Position = headSP
            e.headDot.Color = clr
            e.headDot.Visible = true
        else
            e.headDot.Visible = false
        end
    end

    -- Names
    if e.name then
        if CFG.ESP.Names then
            e.name.Text = p.Name
            e.name.Position = Vector2.new(rp.X, bY - 16)
            e.name.Color = Color3.new(1, 1, 1)
            e.name.Visible = true
        else
            e.name.Visible = false
        end
    end

    -- Health
    if e.hpBG and e.hp and e.hpT then
        if CFG.ESP.Health then
            local pct = math.clamp(hum.Health / hum.MaxHealth, 0, 1)
            local bx = bX - 6
            e.hpBG.From = Vector2.new(bx, bY)
            e.hpBG.To = Vector2.new(bx, bY + bH)
            e.hpBG.Visible = true
            local hc = Color3.fromRGB(255 * (1 - pct), 255 * pct, 0)
            e.hp.From = Vector2.new(bx, bY + bH - bH * pct)
            e.hp.To = Vector2.new(bx, bY + bH)
            e.hp.Color = hc
            e.hp.Visible = true
            if pct < 1 then
                e.hpT.Text = tostring(math.floor(hum.Health))
                e.hpT.Position = Vector2.new(bx, bY + bH - bH * pct - 10)
                e.hpT.Color = hc
                e.hpT.Visible = true
            else
                e.hpT.Visible = false
            end
        else
            e.hpBG.Visible = false
            e.hp.Visible = false
            e.hpT.Visible = false
        end
    end

    -- Distance
    if e.dist then
        if CFG.ESP.Distance then
            e.dist.Text = string.format("[%dm]", math.floor(d))
            e.dist.Position = Vector2.new(rp.X, bY + bH + 3)
            e.dist.Visible = true
        else
            e.dist.Visible = false
        end
    end

    -- Weapon name
    if e.weapon then
        if CFG.ESP.Weapon then
            local wname = GetWeaponName(ch)
            if wname then
                e.weapon.Text = "[" .. wname .. "]"
                e.weapon.Position = Vector2.new(rp.X, bY + bH + (CFG.ESP.Distance and 16 or 3))
                e.weapon.Color = Color3.fromRGB(255, 200, 100)
                e.weapon.Visible = true
            else
                e.weapon.Visible = false
            end
        else
            e.weapon.Visible = false
        end
    end

    -- Tracers
    if e.tr and e.trO then
        if CFG.ESP.Tracers then
            local scr = cam.ViewportSize
            local st
            if CFG.ESP.TracerFrom == "Bottom" then
                st = Vector2.new(scr.X / 2, scr.Y)
            elseif CFG.ESP.TracerFrom == "Center" then
                st = Vector2.new(scr.X / 2, scr.Y / 2)
            else
                st = UIS:GetMouseLocation()
            end
            local en = Vector2.new(rp.X, bY + bH)
            e.trO.From = st; e.trO.To = en; e.trO.Visible = true
            e.tr.From = st; e.tr.To = en; e.tr.Color = clr; e.tr.Visible = true
        else
            e.tr.Visible = false
            e.trO.Visible = false
        end
    end

    -- Skeleton
    if CFG.ESP.Skeleton then
        local bones = ch:FindFirstChild("Torso") and B6 or B15
        local idx = 1
        for _, b in ipairs(bones) do
            if idx > 15 then break end
            if e.skel[idx] then
                local p1, p2 = ch:FindFirstChild(b[1]), ch:FindFirstChild(b[2])
                if p1 and p2 then
                    local s1, o1 = W2S(p1.Position)
                    local s2, o2 = W2S(p2.Position)
                    if o1 and o2 then
                        e.skel[idx].From = s1
                        e.skel[idx].To = s2
                        e.skel[idx].Color = clr
                        e.skel[idx].Visible = true
                    else
                        e.skel[idx].Visible = false
                    end
                else
                    e.skel[idx].Visible = false
                end
            end
            idx = idx + 1
        end
        for i = idx, 15 do
            SafeSetVisible(e.skel[i], false)
        end
    else
        for i = 1, 15 do
            SafeSetVisible(e.skel[i], false)
        end
    end
end

-- ══════════════════════════════════════
-- AIMBOT
-- ══════════════════════════════════════
local FOVC
local AimTgt = nil
local StickyTarget = nil

-- Safe FOV circle creation
local function CreateFOVCircle()
    if not Drawing or not Drawing.new then return end
    pcall(function()
        FOVC = Drawing.new("Circle")
        FOVC.Visible = false
        FOVC.Thickness = 1.5
        FOVC.Filled = false
        FOVC.NumSides = 60
        FOVC.Transparency = 0.6
    end)
end
CreateFOVCircle()

local function GetTgt()
    if CFG.Aim.StickyAim and StickyTarget and Alive(StickyTarget) then
        if not (CFG.Aim.TeamCheck and IsTeam(StickyTarget)) then
            local c = StickyTarget.Character
            local pt = c and (c:FindFirstChild(CFG.Aim.Part) or c:FindFirstChild("Head"))
            if pt then
                local sp, on = W2S(pt.Position)
                if on then
                    local m = UIS:GetMouseLocation()
                    if (sp - m).Magnitude < CFG.Aim.FOV * 1.5 then
                        if not CFG.Aim.WallCheck or RayVis(workspace.CurrentCamera.CFrame.Position, pt, { LP.Character, workspace.CurrentCamera }) then
                            return StickyTarget
                        end
                    end
                end
            end
        end
    end

    local best, bd = nil, CFG.Aim.FOV
    local m = UIS:GetMouseLocation()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LP and Alive(p) and not (CFG.Aim.TeamCheck and IsTeam(p)) then
            local c = p.Character
            if c then
                local pt = c:FindFirstChild(CFG.Aim.Part) or c:FindFirstChild("Head")
                if pt then
                    local sp, on = W2S(pt.Position)
                    if on then
                        local dd = (sp - m).Magnitude
                        if dd < bd then
                            if CFG.Aim.WallCheck then
                                if RayVis(workspace.CurrentCamera.CFrame.Position, pt, { LP.Character, workspace.CurrentCamera }) then
                                    bd = dd; best = p
                                end
                            else
                                bd = dd; best = p
                            end
                        end
                    end
                end
            end
        end
    end
    StickyTarget = best
    return best
end

local function DoAim(p)
    if not p or not Alive(p) then return end
    local c = p.Character
    if not c then return end
    local pt = c:FindFirstChild(CFG.Aim.Part) or c:FindFirstChild("Head")
    if not pt then return end
    local pos = pt.Position
    if CFG.Aim.Predict then
        local r = c:FindFirstChild("HumanoidRootPart")
        if r then
            local vel = r.AssemblyLinearVelocity
            if vel then
                pos = pos + vel * CFG.Aim.PredAmt
            end
        end
    end
    local sp, on = W2S(pos)
    if not on then return end
    local m = UIS:GetMouseLocation()
    local sm = math.max(CFG.Aim.Smooth, 1)
    local dx, dy = (sp.X - m.X) / sm, (sp.Y - m.Y) / sm
    dx = math.clamp(dx, -50, 50)
    dy = math.clamp(dy, -50, 50)
    if mousemoverel then
        pcall(function() mousemoverel(dx, dy) end)
    end
end

-- ══════════════════════════════════════
-- TRIGGERBOT
-- ══════════════════════════════════════
local LT = 0
local function DoTrig()
    if not CFG.Trigger.On or not CFG.Trigger.Holding then return end
    local now = tick()
    if now - LT < CFG.Trigger.Delay / 1000 then return end
    local m = UIS:GetMouseLocation()
    local cam = workspace.CurrentCamera
    if not cam then return end
    local ok, ray = pcall(function() return cam:ViewportPointToRay(m.X, m.Y) end)
    if not ok or not ray then return end
    local par = RaycastParams.new()
    par.FilterType = Enum.RaycastFilterType.Blacklist
    par.FilterDescendantsInstances = { LP.Character, cam }
    local res = workspace:Raycast(ray.Origin, ray.Direction * 1000, par)
    if res and res.Instance then
        local ch = res.Instance:FindFirstAncestorOfClass("Model")
        if ch then
            local pl = Players:GetPlayerFromCharacter(ch)
            if pl and pl ~= LP and Alive(pl) then
                if CFG.Trigger.TeamCheck and IsTeam(pl) then return end
                if CFG.Trigger.HeadOnly then
                    local head = ch:FindFirstChild("Head")
                    if not head or res.Instance ~= head then return end
                end
                LT = now
                if mouse1click then
                    pcall(function() mouse1click() end)
                end
            end
        end
    end
end

-- ══════════════════════════════════════
-- SPINBOT
-- ══════════════════════════════════════
local SpA = 0
local function DoSpin(dt)
    if not CFG.Spin.On then return end
    local root = MyRoot()
    local hum = MyHum()
    if not root or not hum then return end
    local spd = CFG.Spin.Speed * 360
    if CFG.Spin.Jitter then
        SpA = SpA + (math.random() * CFG.Spin.JitRange * 2 - CFG.Spin.JitRange)
    else
        if CFG.Spin.Dir == "Right" then
            SpA = SpA + spd * dt
        elseif CFG.Spin.Dir == "Left" then
            SpA = SpA - spd * dt
        else
            SpA = math.random(0, 360)
        end
    end
    SpA = SpA % 360
    local rad = math.rad(SpA)
    local pos = root.Position
    pcall(function()
        if CFG.Spin.AntiAim then
            root.CFrame = CFrame.new(pos) * CFrame.Angles(math.rad(CFG.Spin.TiltAngle), rad, 0)
        else
            root.CFrame = CFrame.new(pos) * CFrame.Angles(0, rad, 0)
        end
    end)
end

-- ══════════════════════════════════════
-- MOVEMENT
-- ══════════════════════════════════════
local IsFlying = false
local FlyBV, FlyBG

local function CleanFly()
    pcall(function() if FlyBV then FlyBV:Destroy() end end)
    pcall(function() if FlyBG then FlyBG:Destroy() end end)
    FlyBV = nil
    FlyBG = nil
    local hum = MyHum()
    if hum then
        pcall(function() hum.PlatformStand = false end)
    end
    IsFlying = false
end

local function DoMove()
    local hum = MyHum()
    local root = MyRoot()

    -- Bunny Hop
    if CFG.Move.Bhop and hum and root then
        pcall(function()
            if UIS:IsKeyDown(Enum.KeyCode.Space) then
                local st = hum:GetState()
                if st == Enum.HumanoidStateType.Running or st == Enum.HumanoidStateType.Landed then
                    hum:ChangeState(Enum.HumanoidStateType.Jumping)
                    if CFG.Move.BhopSpd > 0 then
                        local dir = hum.MoveDirection
                        if dir.Magnitude > 0 then
                            root.AssemblyLinearVelocity = Vector3.new(
                                dir.X * CFG.Move.BhopSpd,
                                root.AssemblyLinearVelocity.Y,
                                dir.Z * CFG.Move.BhopSpd
                            )
                        end
                    end
                end
            end
        end)
    end

    -- Speed
    if CFG.Move.Speed and hum then
        pcall(function() hum.WalkSpeed = 16 * CFG.Move.SpeedAmt end)
    end

    -- Fly
    if CFG.Move.Fly and hum and root then
        if not IsFlying then
            IsFlying = true
            pcall(function()
                FlyBV = Instance.new("BodyVelocity")
                FlyBV.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                FlyBV.Velocity = Vector3.zero
                FlyBV.Parent = root

                FlyBG = Instance.new("BodyGyro")
                FlyBG.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
                FlyBG.D = 200
                FlyBG.P = 40000
                FlyBG.Parent = root
            end)
        end

        pcall(function()
            local cam = workspace.CurrentCamera
            if not cam then return end
            local dir = Vector3.zero
            if UIS:IsKeyDown(Enum.KeyCode.W) then dir = dir + cam.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.S) then dir = dir - cam.CFrame.LookVector end
            if UIS:IsKeyDown(Enum.KeyCode.A) then dir = dir - cam.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.D) then dir = dir + cam.CFrame.RightVector end
            if UIS:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0, 1, 0) end
            if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0, 1, 0) end

            if FlyBV and FlyBV.Parent then
                FlyBV.Velocity = (dir.Magnitude > 0 and dir.Unit or Vector3.zero) * CFG.Move.FlySp
            end
            if FlyBG and FlyBG.Parent then
                FlyBG.CFrame = cam.CFrame
            end

            hum.PlatformStand = true
        end)
    elseif not CFG.Move.Fly and IsFlying then
        CleanFly()
    end

    -- Noclip
    if CFG.Move.Noclip and LP.Character then
        pcall(function()
            for _, p in pairs(LP.Character:GetDescendants()) do
                if p:IsA("BasePart") then
                    p.CanCollide = false
                end
            end
        end)
    end

    -- Infinite Jump
    if CFG.Move.InfJump and hum then
        pcall(function()
            if UIS:IsKeyDown(Enum.KeyCode.Space) then
                hum:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end)
    end
end

-- ══════════════════════════════════════
-- VISUALS
-- ══════════════════════════════════════
local OL = {}
local CLines = {}
local CDot

local function CreateVisualDrawings()
    if not Drawing or not Drawing.new then return end
    for i = 1, 4 do
        pcall(function()
            CLines[i] = Drawing.new("Line")
            CLines[i].Visible = false
            CLines[i].Thickness = 2
        end)
    end
    pcall(function()
        CDot = Drawing.new("Circle")
        CDot.Visible = false
        CDot.Filled = true
        CDot.Radius = 2
        CDot.NumSides = 12
    end)
end
CreateVisualDrawings()

local function DoVis()
    if CFG.Vis.Bright then
        if not OL.A then
            OL.A = Lighting.Ambient
            OL.B = Lighting.Brightness
            OL.OC = Lighting.OutdoorAmbient
        end
        pcall(function()
            Lighting.Ambient = CFG.Vis.AmbientColor
            Lighting.Brightness = 2
            Lighting.OutdoorAmbient = CFG.Vis.AmbientColor
        end)
    else
        if OL.A then
            pcall(function()
                Lighting.Ambient = OL.A
                Lighting.Brightness = OL.B
                Lighting.OutdoorAmbient = OL.OC
            end)
        end
    end

    if CFG.Vis.NoFog then
        if not OL.F then
            OL.F = Lighting.FogEnd
            OL.FS = Lighting.FogStart
        end
        pcall(function()
            Lighting.FogEnd = 1e6
            Lighting.FogStart = 1e6
        end)
    else
        if OL.F then
            pcall(function()
                Lighting.FogEnd = OL.F
                Lighting.FogStart = OL.FS
            end)
        end
    end

    if CFG.Vis.Cross then
        local cam = workspace.CurrentCamera
        if not cam then return end
        local c = cam.ViewportSize / 2
        local s, g = CFG.Vis.CrossSz, CFG.Vis.CrossGap
        if CLines[1] then
            CLines[1].From = Vector2.new(c.X, c.Y - g); CLines[1].To = Vector2.new(c.X, c.Y - g - s)
            CLines[2].From = Vector2.new(c.X, c.Y + g); CLines[2].To = Vector2.new(c.X, c.Y + g + s)
            CLines[3].From = Vector2.new(c.X - g, c.Y); CLines[3].To = Vector2.new(c.X - g - s, c.Y)
            CLines[4].From = Vector2.new(c.X + g, c.Y); CLines[4].To = Vector2.new(c.X + g + s, c.Y)
            for i = 1, 4 do
                CLines[i].Visible = true
                CLines[i].Color = T.Accent
            end
        end
        if CDot then
            CDot.Position = c
            CDot.Color = T.Accent
            CDot.Visible = true
        end
    else
        for i = 1, 4 do
            SafeSetVisible(CLines[i], false)
        end
        SafeSetVisible(CDot, false)
    end
end

-- ══════════════════════════════════════
-- WATERMARK
-- ══════════════════════════════════════
local WBG, WBR, WAL, WTX

local function CreateWatermark()
    if not Drawing or not Drawing.new then return end
    pcall(function()
        WBG = Drawing.new("Square"); WBG.Filled = true; WBG.Visible = false
        WBG.Position = Vector2.new(10, 10); WBG.Size = Vector2.new(310, 26)
        WBR = Drawing.new("Square"); WBR.Filled = false; WBR.Thickness = 1.5; WBR.Visible = false
        WBR.Position = Vector2.new(10, 10); WBR.Size = Vector2.new(310, 26)
        WAL = Drawing.new("Line"); WAL.Thickness = 2; WAL.Visible = false
        WAL.From = Vector2.new(10, 10); WAL.To = Vector2.new(320, 10)
        WTX = Drawing.new("Text"); WTX.Size = 13; WTX.Font = Drawing.Fonts.Plex
        WTX.Center = true; WTX.Outline = true; WTX.Visible = false
    end)
end
CreateWatermark()

local lastFPS, fpsAccum, fpsCount = 60, 0, 0

-- ══════════════════════════════════════
-- KEYBIND LIST
-- ══════════════════════════════════════
local KB = { lines = {} }

local function CreateKBDrawings()
    if not Drawing or not Drawing.new then return end
    pcall(function()
        KB.bg = Drawing.new("Square"); KB.bg.Filled = true; KB.bg.Visible = false
        KB.border = Drawing.new("Square"); KB.border.Filled = false; KB.border.Thickness = 1.5; KB.border.Visible = false
        KB.accent = Drawing.new("Line"); KB.accent.Thickness = 2; KB.accent.Visible = false
        KB.title = Drawing.new("Text"); KB.title.Size = 12; KB.title.Font = Drawing.Fonts.Plex
        KB.title.Outline = true; KB.title.Text = "ACTIVE"; KB.title.Visible = false
        for i = 1, 12 do
            KB.lines[i] = Drawing.new("Text")
            KB.lines[i].Size = 11; KB.lines[i].Font = Drawing.Fonts.Plex
            KB.lines[i].Outline = true; KB.lines[i].Visible = false
        end
    end)
end
CreateKBDrawings()

local function UpdateDrawingTheme()
    pcall(function()
        if WBG then WBG.Color = T.IsDark and T.BG or Color3.fromRGB(255, 255, 255) end
        if WBR then WBR.Color = T.Accent end
        if WAL then WAL.Color = T.Accent end
        if WTX then WTX.Color = T.IsDark and Color3.new(1, 1, 1) or T.Text end
        if KB.bg then KB.bg.Color = T.IsDark and T.BG or Color3.fromRGB(255, 255, 255) end
        if KB.border then KB.border.Color = T.Accent end
        if KB.accent then KB.accent.Color = T.Accent end
        if KB.title then KB.title.Color = T.IsDark and Color3.new(1, 1, 1) or T.Text end
        if FOVC then FOVC.Color = T.Accent end
        for i = 1, 12 do
            if KB.lines[i] then KB.lines[i].Color = T.IsDark and Color3.fromRGB(200, 210, 230) or T.TextM end
        end
        for i = 1, 4 do
            if CLines[i] then CLines[i].Color = T.Accent end
        end
        if CDot then CDot.Color = T.Accent end
    end)
end

local function UpdKB()
    if not KB.bg then return end
    if not CFG.UI.KeybindList then
        SafeSetVisible(KB.bg, false)
        SafeSetVisible(KB.border, false)
        SafeSetVisible(KB.accent, false)
        SafeSetVisible(KB.title, false)
        for i = 1, 12 do SafeSetVisible(KB.lines[i], false) end
        return
    end
    local ent = {}
    if CFG.ESP.On then table.insert(ent, "ESP [" .. KS(CFG.Keys.ESP) .. "]") end
    if CFG.Aim.On then table.insert(ent, "Aimbot [" .. KS(CFG.Keys.Aim) .. "]") end
    if CFG.Trigger.On then table.insert(ent, "Trigger [" .. KS(CFG.Keys.Trigger) .. "]") end
    if CFG.Spin.On then table.insert(ent, "Spinbot [" .. KS(CFG.Keys.Spin) .. "]") end
    if CFG.Move.Bhop then table.insert(ent, "Bhop [" .. KS(CFG.Keys.Bhop) .. "]") end
    if CFG.Move.Fly then table.insert(ent, "Fly [" .. KS(CFG.Keys.Fly) .. "]") end
    if CFG.Move.Noclip then table.insert(ent, "Noclip [" .. KS(CFG.Keys.Noclip) .. "]") end
    if CFG.Aura.On then table.insert(ent, "Aura [" .. KS(CFG.Keys.Aura) .. "]") end
    if #ent == 0 then
        SafeSetVisible(KB.bg, false)
        SafeSetVisible(KB.border, false)
        SafeSetVisible(KB.accent, false)
        SafeSetVisible(KB.title, false)
        for i = 1, 12 do SafeSetVisible(KB.lines[i], false) end
        return
    end
    local cam = workspace.CurrentCamera
    if not cam then return end
    local x = cam.ViewportSize.X - 155
    local y = 10
    local h = 20 + #ent * 15
    pcall(function()
        KB.bg.Position = Vector2.new(x, y); KB.bg.Size = Vector2.new(145, h); KB.bg.Visible = true
        KB.border.Position = Vector2.new(x, y); KB.border.Size = Vector2.new(145, h); KB.border.Visible = true
        KB.accent.From = Vector2.new(x, y); KB.accent.To = Vector2.new(x + 145, y); KB.accent.Visible = true
        KB.title.Position = Vector2.new(x + 5, y + 3); KB.title.Visible = true
        for i, t in ipairs(ent) do
            KB.lines[i].Text = t
            KB.lines[i].Position = Vector2.new(x + 5, y + 16 + (i - 1) * 15)
            KB.lines[i].Visible = true
        end
        for i = #ent + 1, 12 do KB.lines[i].Visible = false end
    end)
end

-- ══════════════════════════════════════
-- UI BUILDER
-- ══════════════════════════════════════
local Toggles = {}
local RebuildUI

local function BuildUI()
    -- Clean old UI
    pcall(function()
        if game:GetService("CoreGui"):FindFirstChild("NonagonUI") then
            game:GetService("CoreGui"):FindFirstChild("NonagonUI"):Destroy()
        end
    end)

    local gui = Instance.new("ScreenGui")
    gui.Name = "NonagonUI"
    gui.ResetOnSpawn = false

    -- Try CoreGui first, fallback to PlayerGui
    local ok = pcall(function() gui.Parent = game:GetService("CoreGui") end)
    if not ok then
        pcall(function() gui.Parent = LP:WaitForChild("PlayerGui") end)
    end

    local main = Instance.new("Frame")
    main.Size = UDim2.new(0, MS.W, 0, MS.H)
    main.Position = UDim2.new(0.5, -MS.W / 2, 0.5, -MS.H / 2)
    main.BackgroundColor3 = T.BG
    main.BackgroundTransparency = CFG.UI.Transparency / 100
    main.BorderSizePixel = 0
    main.Parent = gui
    local mainCorner = Instance.new("UICorner", main)
    mainCorner.CornerRadius = UDim.new(0, CFG.UI.CornerRadius)

    -- Shadow
    local sh = Instance.new("ImageLabel")
    sh.AnchorPoint = Vector2.new(0.5, 0.5)
    sh.BackgroundTransparency = 1
    sh.Position = UDim2.new(0.5, 0, 0.5, 4)
    sh.Size = UDim2.new(1, 60, 1, 60)
    sh.ZIndex = 0
    sh.Image = "rbxassetid://5554236805"
    sh.ImageColor3 = T.Shadow
    sh.ImageTransparency = 0.5
    sh.ScaleType = Enum.ScaleType.Slice
    sh.SliceCenter = Rect.new(23, 23, 277, 277)
    sh.Parent = main

    local mainStroke = Instance.new("UIStroke", main)
    mainStroke.Color = T.Border

    -- Top accent line
    local tl = Instance.new("Frame")
    tl.Size = UDim2.new(1, 0, 0, 3)
    tl.BackgroundColor3 = T.Accent
    tl.BorderSizePixel = 0
    tl.Parent = main
    local tg = Instance.new("UIGradient")
    tg.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, T.AccentD),
        ColorSequenceKeypoint.new(0.5, T.AccentL),
        ColorSequenceKeypoint.new(1, T.AccentD)
    })
    tg.Parent = tl
    task.spawn(function()
        local o = 0
        while gui and gui.Parent do
            o = (o + 0.003) % 1
            pcall(function() tg.Offset = Vector2.new(o, 0) end)
            task.wait(0.016)
        end
    end)

    -- Top bar
    local tb = Instance.new("Frame")
    tb.Size = UDim2.new(1, 0, 0, MS.TabH + 12)
    tb.Position = UDim2.new(0, 0, 0, 3)
    tb.BackgroundColor3 = T.Card
    tb.BorderSizePixel = 0
    tb.Parent = main

    -- Logo
    local logo = Instance.new("Frame")
    logo.Size = UDim2.new(0, MS.TabH, 0, MS.TabH)
    logo.Position = UDim2.new(0, 10, 0.5, -MS.TabH / 2)
    logo.BackgroundColor3 = T.Accent
    logo.Parent = tb
    Instance.new("UICorner", logo).CornerRadius = UDim.new(0, 8)
    local lt = Instance.new("TextLabel")
    lt.Size = UDim2.new(1, 0, 1, 0)
    lt.BackgroundTransparency = 1
    lt.Text = "N"
    lt.TextColor3 = Color3.new(1, 1, 1)
    lt.TextSize = MS.FontTitle
    lt.Font = Enum.Font.GothamBold
    lt.Parent = logo

    -- Title
    local ttl = Instance.new("TextLabel")
    ttl.Size = UDim2.new(0, 300, 0, MS.FontTitle + 4)
    ttl.Position = UDim2.new(0, MS.TabH + 20, 0, 8)
    ttl.BackgroundTransparency = 1
    ttl.Text = "NONAGON INFINITY"
    ttl.TextColor3 = T.Text
    ttl.TextSize = MS.FontTitle
    ttl.Font = Enum.Font.GothamBold
    ttl.TextXAlignment = Enum.TextXAlignment.Left
    ttl.Parent = tb

    -- Subtitle
    local sub = Instance.new("TextLabel")
    sub.Size = UDim2.new(0, 300, 0, MS.FontSub + 2)
    sub.Position = UDim2.new(0, MS.TabH + 20, 0, MS.FontTitle + 10)
    sub.BackgroundTransparency = 1
    sub.Text = "v8.0 | Theme: " .. T.Name
    sub.TextColor3 = T.TextL
    sub.TextSize = MS.FontSub
    sub.Font = Enum.Font.Gotham
    sub.TextXAlignment = Enum.TextXAlignment.Left
    sub.Parent = tb

    -- Close button
    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, MS.TabH - 4, 0, MS.TabH - 4)
    closeBtn.Position = UDim2.new(1, -MS.TabH - 4, 0.5, -(MS.TabH - 4) / 2)
    closeBtn.BackgroundColor3 = T.Red
    closeBtn.BackgroundTransparency = 0.85
    closeBtn.Text = "X"
    closeBtn.TextColor3 = T.Red
    closeBtn.TextSize = MS.FontTitle
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.Parent = tb
    Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)
    closeBtn.MouseButton1Click:Connect(function() main.Visible = false end)

    -- Minimize button
    local minBtn = Instance.new("TextButton")
    minBtn.Size = UDim2.new(0, MS.TabH - 4, 0, MS.TabH - 4)
    minBtn.Position = UDim2.new(1, -MS.TabH * 2 - 2, 0.5, -(MS.TabH - 4) / 2)
    minBtn.BackgroundColor3 = T.BG3
    minBtn.Text = "-"
    minBtn.TextColor3 = T.TextM
    minBtn.TextSize = MS.FontElem + 2
    minBtn.Font = Enum.Font.GothamBold
    minBtn.Parent = tb
    Instance.new("UICorner", minBtn).CornerRadius = UDim.new(0, 6)
    local mini = false
    minBtn.MouseButton1Click:Connect(function()
        mini = not mini
        TweenService:Create(main, TweenInfo.new(CFG.UI.AnimSpeed), {
            Size = mini and UDim2.new(0, MS.W, 0, MS.TabH + 15) or UDim2.new(0, MS.W, 0, MS.H)
        }):Play()
        minBtn.Text = mini and "+" or "-"
    end)

    -- Drag
    local drag, ds, sp = false, nil, nil
    tb.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then
            drag = true; ds = i.Position; sp = main.Position
        end
    end)
    tb.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then drag = false end
    end)
    UIS.InputChanged:Connect(function(i)
        if drag and i.UserInputType == Enum.UserInputType.MouseMovement then
            local d = i.Position - ds
            main.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
        end
    end)

    local topBarH = MS.TabH + 15

    -- Sidebar
    local sidebar = Instance.new("Frame")
    sidebar.Size = UDim2.new(0, MS.SideW, 1, -topBarH - 10)
    sidebar.Position = UDim2.new(0, 8, 0, topBarH + 5)
    sidebar.BackgroundColor3 = T.Card
    sidebar.BorderSizePixel = 0
    sidebar.Parent = main
    Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0, CFG.UI.CornerRadius - 2)
    Instance.new("UIStroke", sidebar).Color = T.Border
    local sLay = Instance.new("UIListLayout", sidebar)
    sLay.Padding = UDim.new(0, 3)
    local sPad = Instance.new("UIPadding", sidebar)
    sPad.PaddingTop = UDim.new(0, 8)
    sPad.PaddingLeft = UDim.new(0, 8)
    sPad.PaddingRight = UDim.new(0, 8)

    -- Content area
    local content = Instance.new("Frame")
    content.Size = UDim2.new(1, -MS.SideW - 24, 1, -topBarH - 10)
    content.Position = UDim2.new(0, MS.SideW + 16, 0, topBarH + 5)
    content.BackgroundColor3 = T.Card
    content.BorderSizePixel = 0
    content.ClipsDescendants = true
    content.Parent = main
    Instance.new("UICorner", content).CornerRadius = UDim.new(0, CFG.UI.CornerRadius - 2)
    Instance.new("UIStroke", content).Color = T.Border

    local tabs = {}
    local curTab = nil

    local function MakeTab(name, icon)
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(1, 0, 0, MS.TabH)
        btn.BackgroundColor3 = T.Accent
        btn.BackgroundTransparency = 1
        btn.Text = ""
        btn.Parent = sidebar
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)

        local ic = Instance.new("TextLabel")
        ic.Size = UDim2.new(0, MS.TabH - 6, 1, 0)
        ic.Position = UDim2.new(0, 4, 0, 0)
        ic.BackgroundTransparency = 1
        ic.Text = icon or ">"
        ic.TextColor3 = T.TextL
        ic.TextSize = MS.FontElem + 2
        ic.Font = Enum.Font.GothamBold
        ic.Parent = btn

        local tx = Instance.new("TextLabel")
        tx.Size = UDim2.new(1, -MS.TabH, 1, 0)
        tx.Position = UDim2.new(0, MS.TabH - 2, 0, 0)
        tx.BackgroundTransparency = 1
        tx.Text = name
        tx.TextColor3 = T.TextM
        tx.TextSize = MS.FontElem
        tx.Font = Enum.Font.GothamSemibold
        tx.TextXAlignment = Enum.TextXAlignment.Left
        tx.Parent = btn

        local ind = Instance.new("Frame")
        ind.Size = UDim2.new(0, 3, 0.55, 0)
        ind.Position = UDim2.new(0, 0, 0.225, 0)
        ind.BackgroundColor3 = T.Accent
        ind.BorderSizePixel = 0
        ind.Visible = false
        ind.Parent = btn
        Instance.new("UICorner", ind).CornerRadius = UDim.new(1, 0)

        local scr = Instance.new("ScrollingFrame")
        scr.Size = UDim2.new(1, -16, 1, -16)
        scr.Position = UDim2.new(0, 8, 0, 8)
        scr.BackgroundTransparency = 1
        scr.BorderSizePixel = 0
        scr.ScrollBarThickness = 4
        scr.ScrollBarImageColor3 = T.Accent
        scr.Visible = false
        scr.CanvasSize = UDim2.new(0, 0, 0, 0)
        scr.Parent = content

        local lay = Instance.new("UIListLayout", scr)
        lay.Padding = UDim.new(0, 5)
        lay:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            scr.CanvasSize = UDim2.new(0, 0, 0, lay.AbsoluteContentSize.Y + 10)
        end)

        local tab = { Btn = btn, Scr = scr, Ic = ic, Tx = tx, Ind = ind }

        function tab:Sel()
            for _, t in pairs(tabs) do
                t.Scr.Visible = false
                t.Btn.BackgroundTransparency = 1
                t.Ic.TextColor3 = T.TextL
                t.Tx.TextColor3 = T.TextM
                t.Ind.Visible = false
            end
            scr.Visible = true
            btn.BackgroundTransparency = 0.9
            ic.TextColor3 = T.Accent
            tx.TextColor3 = T.Text
            ind.Visible = true
            curTab = tab
        end

        btn.MouseButton1Click:Connect(function() tab:Sel() end)
        btn.MouseEnter:Connect(function()
            if curTab ~= tab then
                TweenService:Create(btn, TweenInfo.new(0.1), { BackgroundTransparency = 0.95 }):Play()
            end
        end)
        btn.MouseLeave:Connect(function()
            if curTab ~= tab then
                TweenService:Create(btn, TweenInfo.new(0.1), { BackgroundTransparency = 1 }):Play()
            end
        end)

        function tab:Sep(text)
            local f = Instance.new("Frame")
            f.Size = UDim2.new(1, 0, 0, MS.ElemH * 0.65)
            f.BackgroundTransparency = 1
            f.Parent = scr
            local l = Instance.new("TextLabel")
            l.Size = UDim2.new(1, 0, 1, 0)
            l.BackgroundTransparency = 1
            l.Text = "-- " .. text .. " --"
            l.TextColor3 = T.Accent
            l.TextSize = MS.FontElem - 1
            l.Font = Enum.Font.GothamBold
            l.Parent = f
        end

        function tab:Toggle(text, def, cb)
            local f = Instance.new("Frame")
            f.Size = UDim2.new(1, 0, 0, MS.ElemH)
            f.BackgroundColor3 = T.BG2
            f.BorderSizePixel = 0
            f.Parent = scr
            Instance.new("UICorner", f).CornerRadius = UDim.new(0, 8)
            Instance.new("UIStroke", f).Color = T.Border

            local l = Instance.new("TextLabel")
            l.Size = UDim2.new(1, -60, 1, 0)
            l.Position = UDim2.new(0, 12, 0, 0)
            l.BackgroundTransparency = 1
            l.Text = text
            l.TextColor3 = T.Text
            l.TextSize = MS.FontElem
            l.Font = Enum.Font.Gotham
            l.TextXAlignment = Enum.TextXAlignment.Left
            l.Parent = f

            local tbtn = Instance.new("TextButton")
            tbtn.Size = UDim2.new(0, 44, 0, 24)
            tbtn.Position = UDim2.new(1, -54, 0.5, -12)
            tbtn.BackgroundColor3 = def and T.Accent or T.TogOff
            tbtn.Text = ""
            tbtn.Parent = f
            Instance.new("UICorner", tbtn).CornerRadius = UDim.new(1, 0)

            local circ = Instance.new("Frame")
            circ.Size = UDim2.new(0, 18, 0, 18)
            circ.Position = def and UDim2.new(1, -20, 0.5, -9) or UDim2.new(0, 2, 0.5, -9)
            circ.BackgroundColor3 = T.Knob
            circ.Parent = tbtn
            Instance.new("UICorner", circ).CornerRadius = UDim.new(1, 0)
            Instance.new("UIStroke", circ).Color = T.Border

            local val = def
            local function upd()
                TweenService:Create(tbtn, TweenInfo.new(CFG.UI.AnimSpeed), {
                    BackgroundColor3 = val and T.Accent or T.TogOff
                }):Play()
                TweenService:Create(circ, TweenInfo.new(CFG.UI.AnimSpeed, Enum.EasingStyle.Back), {
                    Position = val and UDim2.new(1, -20, 0.5, -9) or UDim2.new(0, 2, 0.5, -9)
                }):Play()
            end
            tbtn.MouseButton1Click:Connect(function()
                val = not val
                upd()
                if cb then cb(val) end
            end)
            local obj = {
                Set = function(_, v)
                    val = v
                    upd()
                    if cb then cb(v) end
                end,
                Get = function() return val end
            }
            Toggles[text] = obj
            return obj
        end

        function tab:Slider(text, mn, mx, def, cb)
            local f = Instance.new("Frame")
            f.Size = UDim2.new(1, 0, 0, MS.SliderH)
            f.BackgroundColor3 = T.BG2
            f.BorderSizePixel = 0
            f.Parent = scr
            Instance.new("UICorner", f).CornerRadius = UDim.new(0, 8)
            Instance.new("UIStroke", f).Color = T.Border

            local l = Instance.new("TextLabel")
            l.Size = UDim2.new(1, -60, 0, MS.FontElem + 4)
            l.Position = UDim2.new(0, 12, 0, 4)
            l.BackgroundTransparency = 1
            l.Text = text
            l.TextColor3 = T.Text
            l.TextSize = MS.FontElem
            l.Font = Enum.Font.Gotham
            l.TextXAlignment = Enum.TextXAlignment.Left
            l.Parent = f

            local vl = Instance.new("TextLabel")
            vl.Size = UDim2.new(0, 48, 0, MS.FontElem + 4)
            vl.Position = UDim2.new(1, -58, 0, 4)
            vl.BackgroundTransparency = 1
            vl.Text = tostring(def)
            vl.TextColor3 = T.Accent
            vl.TextSize = MS.FontElem
            vl.Font = Enum.Font.GothamBold
            vl.TextXAlignment = Enum.TextXAlignment.Right
            vl.Parent = f

            local bg = Instance.new("Frame")
            bg.Size = UDim2.new(1, -24, 0, 8)
            bg.Position = UDim2.new(0, 12, 0, MS.SliderH - 18)
            bg.BackgroundColor3 = T.BG3
            bg.BorderSizePixel = 0
            bg.Parent = f
            Instance.new("UICorner", bg).CornerRadius = UDim.new(1, 0)

            local fill = Instance.new("Frame")
            fill.Size = UDim2.new(math.clamp((def - mn) / (mx - mn), 0, 1), 0, 1, 0)
            fill.BackgroundColor3 = T.Accent
            fill.BorderSizePixel = 0
            fill.Parent = bg
            Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

            local knob = Instance.new("Frame")
            knob.Size = UDim2.new(0, 16, 0, 16)
            knob.Position = UDim2.new(math.clamp((def - mn) / (mx - mn), 0, 1), -8, 0.5, -8)
            knob.BackgroundColor3 = T.Knob
            knob.Parent = bg
            Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
            Instance.new("UIStroke", knob).Color = T.Accent

            local sbtn = Instance.new("TextButton")
            sbtn.Size = UDim2.new(1, 0, 1, 14)
            sbtn.Position = UDim2.new(0, 0, 0, -7)
            sbtn.BackgroundTransparency = 1
            sbtn.Text = ""
            sbtn.Parent = bg

            local cur, isDrag = def, false
            local function upd(ix)
                if bg.AbsoluteSize.X == 0 then return end
                local r = math.clamp((ix - bg.AbsolutePosition.X) / bg.AbsoluteSize.X, 0, 1)
                cur = math.floor(mn + (mx - mn) * r + 0.5)
                fill.Size = UDim2.new(r, 0, 1, 0)
                knob.Position = UDim2.new(r, -8, 0.5, -8)
                vl.Text = tostring(cur)
                if cb then cb(cur) end
            end
            sbtn.InputBegan:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 then
                    isDrag = true; upd(i.Position.X)
                end
            end)
            sbtn.InputEnded:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 then isDrag = false end
            end)
            UIS.InputChanged:Connect(function(i)
                if isDrag and i.UserInputType == Enum.UserInputType.MouseMovement then upd(i.Position.X) end
            end)
        end

        function tab:Dropdown(text, opts, def, cb)
            local f = Instance.new("Frame")
            f.Size = UDim2.new(1, 0, 0, MS.ElemH)
            f.BackgroundColor3 = T.BG2
            f.BorderSizePixel = 0
            f.ClipsDescendants = true
            f.Parent = scr
            Instance.new("UICorner", f).CornerRadius = UDim.new(0, 8)
            Instance.new("UIStroke", f).Color = T.Border

            local l = Instance.new("TextLabel")
            l.Size = UDim2.new(0.5, 0, 0, MS.ElemH)
            l.Position = UDim2.new(0, 12, 0, 0)
            l.BackgroundTransparency = 1
            l.Text = text
            l.TextColor3 = T.Text
            l.TextSize = MS.FontElem
            l.Font = Enum.Font.Gotham
            l.TextXAlignment = Enum.TextXAlignment.Left
            l.Parent = f

            local db = Instance.new("TextButton")
            db.Size = UDim2.new(0.4, 0, 0, MS.ElemH - 10)
            db.Position = UDim2.new(0.57, 0, 0, 5)
            db.BackgroundColor3 = T.Card
            db.Text = def or opts[1]
            db.TextColor3 = T.Accent
            db.TextSize = MS.FontElem - 1
            db.Font = Enum.Font.GothamBold
            db.Parent = f
            Instance.new("UICorner", db).CornerRadius = UDim.new(0, 6)
            Instance.new("UIStroke", db).Color = T.Border

            local open = false
            local obs = {}
            for i, o in ipairs(opts) do
                local ob = Instance.new("TextButton")
                ob.Size = UDim2.new(0.4, 0, 0, MS.ElemH - 12)
                ob.Position = UDim2.new(0.57, 0, 0, 5 + i * (MS.ElemH - 6))
                ob.BackgroundColor3 = T.BG3
                ob.Text = o
                ob.TextColor3 = T.TextM
                ob.TextSize = MS.FontElem - 1
                ob.Font = Enum.Font.Gotham
                ob.Visible = false
                ob.Parent = f
                Instance.new("UICorner", ob).CornerRadius = UDim.new(0, 6)
                ob.MouseButton1Click:Connect(function()
                    db.Text = o
                    open = false
                    TweenService:Create(f, TweenInfo.new(CFG.UI.AnimSpeed), {
                        Size = UDim2.new(1, 0, 0, MS.ElemH)
                    }):Play()
                    for _, b in pairs(obs) do b.Visible = false end
                    if cb then cb(o) end
                end)
                table.insert(obs, ob)
            end
            db.MouseButton1Click:Connect(function()
                open = not open
                if open then
                    TweenService:Create(f, TweenInfo.new(CFG.UI.AnimSpeed), {
                        Size = UDim2.new(1, 0, 0, MS.ElemH + 4 + #opts * (MS.ElemH - 6))
                    }):Play()
                    task.wait(0.06)
                    for _, b in pairs(obs) do b.Visible = true end
                else
                    for _, b in pairs(obs) do b.Visible = false end
                    TweenService:Create(f, TweenInfo.new(CFG.UI.AnimSpeed), {
                        Size = UDim2.new(1, 0, 0, MS.ElemH)
                    }):Play()
                end
            end)
        end

        function tab:Label(text)
            local l = Instance.new("TextLabel")
            l.Size = UDim2.new(1, 0, 0, MS.FontElem + 6)
            l.BackgroundTransparency = 1
            l.Text = "  " .. text
            l.TextColor3 = T.TextL
            l.TextSize = MS.FontElem - 1
            l.Font = Enum.Font.Gotham
            l.TextXAlignment = Enum.TextXAlignment.Left
            l.Parent = scr
        end

        function tab:Button(text, cb)
            local b = Instance.new("TextButton")
            b.Size = UDim2.new(1, 0, 0, MS.ElemH)
            b.BackgroundColor3 = T.Accent
            b.Text = text
            b.TextColor3 = Color3.new(1, 1, 1)
            b.TextSize = MS.FontElem
            b.Font = Enum.Font.GothamSemibold
            b.Parent = scr
            Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
            b.MouseEnter:Connect(function()
                TweenService:Create(b, TweenInfo.new(0.1), { BackgroundColor3 = T.AccentD }):Play()
            end)
            b.MouseLeave:Connect(function()
                TweenService:Create(b, TweenInfo.new(0.1), { BackgroundColor3 = T.Accent }):Play()
            end)
            b.MouseButton1Click:Connect(function() if cb then cb() end end)
        end

        table.insert(tabs, tab)
        if #tabs == 1 then tab:Sel() end
        return tab
    end

    return { GUI = gui, Main = main, Tab = MakeTab }
end

-- ══════════════════════════════════════
-- BUILD FULL UI
-- ══════════════════════════════════════
local W

local function FullBuild()
    MS = MenuSizes[CFG.UI.MenuSize] or MenuSizes.Large
    Toggles = {}
    W = BuildUI()
    UpdateDrawingTheme()

    -- ── ESP ──
    local tE = W.Tab("ESP", ">")
    tE:Sep("Main")
    tE:Toggle("Enable ESP", CFG.ESP.On, function(v) CFG.ESP.On = v end)
    tE:Toggle("Team Check", CFG.ESP.TeamCheck, function(v) CFG.ESP.TeamCheck = v end)
    tE:Slider("Max Distance", 100, 3000, CFG.ESP.MaxDist, function(v) CFG.ESP.MaxDist = v end)
    tE:Sep("Box")
    tE:Toggle("Box ESP", CFG.ESP.Box, function(v) CFG.ESP.Box = v end)
    tE:Dropdown("Box Type", { "Corner", "Full" }, CFG.ESP.BoxType, function(v) CFG.ESP.BoxType = v end)
    tE:Sep("Info")
    tE:Toggle("Names", CFG.ESP.Names, function(v) CFG.ESP.Names = v end)
    tE:Toggle("Health Bar", CFG.ESP.Health, function(v) CFG.ESP.Health = v end)
    tE:Toggle("Distance", CFG.ESP.Distance, function(v) CFG.ESP.Distance = v end)
    tE:Toggle("Weapon Name", CFG.ESP.Weapon, function(v) CFG.ESP.Weapon = v end)
    tE:Sep("Extra")
    tE:Toggle("Tracers", CFG.ESP.Tracers, function(v) CFG.ESP.Tracers = v end)
    tE:Dropdown("Tracer Origin", { "Bottom", "Center", "Mouse" }, CFG.ESP.TracerFrom, function(v) CFG.ESP.TracerFrom = v end)
    tE:Toggle("Skeleton", CFG.ESP.Skeleton, function(v) CFG.ESP.Skeleton = v end)

    -- ── Combat ──
    local tA = W.Tab("Combat", ">")
    tA:Sep("Aimbot")
    tA:Label("Hold RMB to aim")
    tA:Toggle("Enable Aimbot", CFG.Aim.On, function(v) CFG.Aim.On = v end)
    tA:Toggle("Show FOV", CFG.Aim.ShowFOV, function(v) CFG.Aim.ShowFOV = v end)
    tA:Slider("FOV", 30, 400, CFG.Aim.FOV, function(v) CFG.Aim.FOV = v end)
    tA:Slider("Smoothness", 1, 20, CFG.Aim.Smooth, function(v) CFG.Aim.Smooth = v end)
    tA:Dropdown("Target", { "Head", "UpperTorso", "HumanoidRootPart" }, CFG.Aim.Part, function(v) CFG.Aim.Part = v end)
    tA:Toggle("Wall Check", CFG.Aim.WallCheck, function(v) CFG.Aim.WallCheck = v end)
    tA:Toggle("Prediction", CFG.Aim.Predict, function(v) CFG.Aim.Predict = v end)
    tA:Toggle("Sticky Aim", CFG.Aim.StickyAim, function(v) CFG.Aim.StickyAim = v end)
    tA:Sep("Triggerbot")
    tA:Label("Hold RMB to trigger")
    tA:Toggle("Enable Triggerbot", CFG.Trigger.On, function(v) CFG.Trigger.On = v end)
    tA:Slider("Delay (ms)", 0, 200, CFG.Trigger.Delay, function(v) CFG.Trigger.Delay = v end)
    tA:Toggle("Head Only", CFG.Trigger.HeadOnly, function(v) CFG.Trigger.HeadOnly = v end)

    -- ── Spinbot ──
    local tS = W.Tab("Spinbot", ">")
    tS:Sep("Spinbot")
    tS:Label("Press X to toggle")
    tS:Toggle("Enable Spinbot", CFG.Spin.On, function(v) CFG.Spin.On = v end)
    tS:Slider("Speed", 1, 50, CFG.Spin.Speed, function(v) CFG.Spin.Speed = v end)
    tS:Dropdown("Direction", { "Right", "Left", "Random" }, CFG.Spin.Dir, function(v) CFG.Spin.Dir = v end)
    tS:Sep("Anti-Aim")
    tS:Toggle("Anti-Aim Tilt", CFG.Spin.AntiAim, function(v) CFG.Spin.AntiAim = v end)
    tS:Slider("Tilt Angle", 0, 180, CFG.Spin.TiltAngle, function(v) CFG.Spin.TiltAngle = v end)
    tS:Sep("Jitter")
    tS:Toggle("Jitter Mode", CFG.Spin.Jitter, function(v) CFG.Spin.Jitter = v end)
    tS:Slider("Jitter Range", 10, 180, CFG.Spin.JitRange, function(v) CFG.Spin.JitRange = v end)

    -- ── Movement ──
    local tM = W.Tab("Move", ">")
    tM:Sep("Bunny Hop")
    tM:Toggle("Bunny Hop", CFG.Move.Bhop, function(v) CFG.Move.Bhop = v end)
    tM:Slider("Bhop Speed", 0, 150, CFG.Move.BhopSpd, function(v) CFG.Move.BhopSpd = v end)
    tM:Sep("Speed")
    tM:Toggle("Speed Hack", CFG.Move.Speed, function(v) CFG.Move.Speed = v end)
    tM:Slider("Multiplier", 1, 10, CFG.Move.SpeedAmt, function(v) CFG.Move.SpeedAmt = v end)
    tM:Sep("Flight")
    tM:Toggle("Fly", CFG.Move.Fly, function(v)
        CFG.Move.Fly = v
        if not v then CleanFly() end
    end)
    tM:Slider("Fly Speed", 10, 200, CFG.Move.FlySp, function(v) CFG.Move.FlySp = v end)
    tM:Sep("Other")
    tM:Toggle("Noclip", CFG.Move.Noclip, function(v) CFG.Move.Noclip = v end)
    tM:Toggle("Infinite Jump", CFG.Move.InfJump, function(v) CFG.Move.InfJump = v end)

    -- ── Aura & Visuals ──
    local tV = W.Tab("Visuals", ">")
    tV:Sep("Player Aura")
    tV:Toggle("Enable Aura", CFG.Aura.On, function(v)
        CFG.Aura.On = v
        if not v then CleanAura() end
    end)
    tV:Dropdown("Aura Style", { "Ring", "Spiral", "Orbit", "Shield" }, CFG.Aura.Style, function(v)
        CFG.Aura.Style = v
        CleanAura()
    end)
    tV:Slider("Aura Size", 3, 20, CFG.Aura.Size, function(v) CFG.Aura.Size = v end)
    tV:Slider("Aura Speed", 1, 10, CFG.Aura.Speed, function(v) CFG.Aura.Speed = v end)
    tV:Toggle("Pulse Effect", CFG.Aura.Pulse, function(v) CFG.Aura.Pulse = v end)
    tV:Toggle("Particles", CFG.Aura.Particles, function(v) CFG.Aura.Particles = v end)
    tV:Toggle("Glow Light", CFG.Aura.Glow, function(v) CFG.Aura.Glow = v; CleanAura() end)

    tV:Sep("Aura Colors")
    local colorMap = {
        Blue = Color3.fromRGB(0, 180, 255), Purple = Color3.fromRGB(130, 60, 255),
        Red = Color3.fromRGB(255, 50, 50), Green = Color3.fromRGB(50, 255, 100),
        Pink = Color3.fromRGB(255, 80, 180), Cyan = Color3.fromRGB(0, 255, 220),
        Gold = Color3.fromRGB(255, 200, 50), White = Color3.fromRGB(255, 255, 255)
    }
    tV:Dropdown("Color 1", { "Blue", "Purple", "Red", "Green", "Pink", "Cyan", "Gold", "White" }, "Blue", function(v)
        CFG.Aura.Color1 = colorMap[v] or CFG.Aura.Color1
    end)
    tV:Dropdown("Color 2", { "Purple", "Blue", "Red", "Green", "Pink", "Cyan", "Gold", "White" }, "Purple", function(v)
        CFG.Aura.Color2 = colorMap[v] or CFG.Aura.Color2
    end)
    tV:Dropdown("Glow Color", { "Blue", "Purple", "Red", "Green", "Pink", "Cyan", "Gold", "White" }, "Blue", function(v)
        CFG.Aura.GlowColor = colorMap[v] or CFG.Aura.GlowColor
    end)
    tV:Dropdown("Particle Color", { "White", "Blue", "Purple", "Red", "Green", "Pink", "Cyan", "Gold" }, "White", function(v)
        CFG.Aura.ParticleColor = colorMap[v] or CFG.Aura.ParticleColor
    end)

    tV:Sep("Trail")
    tV:Toggle("Player Trail", CFG.Aura.Trail, function(v) CFG.Aura.Trail = v end)
    tV:Dropdown("Trail Color", { "Cyan", "Blue", "Purple", "Red", "Green", "Pink", "Gold", "White" }, "Cyan", function(v)
        CFG.Aura.TrailColor = colorMap[v] or CFG.Aura.TrailColor
        CleanTrail()
    end)

    tV:Sep("Enemy Chams")
    tV:Toggle("Chams", CFG.Vis.Chams, function(v)
        CFG.Vis.Chams = v
        UpdateAllChams()
    end)
    tV:Dropdown("Chams Color", { "Red", "Pink", "Blue", "Green", "Purple", "Cyan", "Gold", "White" }, "Red", function(v)
        local chamsMap = {
            Red = Color3.fromRGB(255, 0, 50), Pink = Color3.fromRGB(255, 0, 100),
            Blue = Color3.fromRGB(0, 100, 255), Green = Color3.fromRGB(0, 255, 100),
            Purple = Color3.fromRGB(130, 0, 255), Cyan = Color3.fromRGB(0, 255, 255),
            Gold = Color3.fromRGB(255, 200, 0), White = Color3.fromRGB(255, 255, 255)
        }
        CFG.Vis.ChamsColor = chamsMap[v] or CFG.Vis.ChamsColor
        UpdateAllChams()
    end)

    tV:Sep("World")
    tV:Toggle("Fullbright", CFG.Vis.Bright, function(v) CFG.Vis.Bright = v end)
    tV:Toggle("No Fog", CFG.Vis.NoFog, function(v) CFG.Vis.NoFog = v end)
    tV:Toggle("Crosshair", CFG.Vis.Cross, function(v) CFG.Vis.Cross = v end)
    tV:Slider("Cross Size", 3, 30, CFG.Vis.CrossSz, function(v) CFG.Vis.CrossSz = v end)
    tV:Slider("Cross Gap", 0, 15, CFG.Vis.CrossGap, function(v) CFG.Vis.CrossGap = v end)

    -- ── Settings ──
    local tSet = W.Tab("Settings", ">")
    tSet:Sep("Theme / Style")
    tSet:Label("Pick a theme and click Apply")
    tSet:Dropdown("Theme", { "Arctic", "Midnight", "Rose", "Emerald", "Sunset", "Abyss", "Blood" }, CFG.UI.Theme, function(v)
        CFG.UI.Theme = v
    end)
    tSet:Dropdown("Menu Size", { "Normal", "Large", "Huge" }, CFG.UI.MenuSize, function(v)
        CFG.UI.MenuSize = v
    end)
    tSet:Slider("Corner Radius", 0, 24, CFG.UI.CornerRadius, function(v) CFG.UI.CornerRadius = v end)
    tSet:Slider("Animation Speed", 5, 40, math.floor(CFG.UI.AnimSpeed * 100), function(v) CFG.UI.AnimSpeed = v / 100 end)
    tSet:Slider("Menu Transparency", 0, 50, CFG.UI.Transparency, function(v) CFG.UI.Transparency = v end)

    tSet:Button("Apply Theme & Size", function()
        T = Themes[CFG.UI.Theme] or Themes.Arctic
        MS = MenuSizes[CFG.UI.MenuSize] or MenuSizes.Large
        pcall(function() W.GUI:Destroy() end)
        FullBuild()
    end)

    tSet:Sep("UI Elements")
    tSet:Toggle("Watermark", CFG.UI.Watermark, function(v) CFG.UI.Watermark = v end)
    tSet:Toggle("Keybind List", CFG.UI.KeybindList, function(v) CFG.UI.KeybindList = v end)

    tSet:Sep("Keybinds Info")
    tSet:Label("RightShift - Menu")
    tSet:Label("E-ESP  Q-Aim  T-Trigger  X-Spin")
    tSet:Label("B-Bhop  G-Fly  N-Noclip  H-Aura")
    tSet:Label("RMB - Aim/Trigger")

    tSet:Sep("Danger Zone")
    tSet:Button("Destroy Cheat", function()
        pcall(function()
            for _, e in pairs(ESPs) do KillESP(e.player) end
            CleanAura()
            CleanFly()
            CleanTrail()
            for p, _ in pairs(ChamsCache) do CleanChams(p) end
            if FOVC then pcall(function() FOVC:Remove() end) end
            if WBG then pcall(function() WBG:Remove() end) end
            if WBR then pcall(function() WBR:Remove() end) end
            if WAL then pcall(function() WAL:Remove() end) end
            if WTX then pcall(function() WTX:Remove() end) end
            if KB.bg then pcall(function() KB.bg:Remove() end) end
            if KB.border then pcall(function() KB.border:Remove() end) end
            if KB.accent then pcall(function() KB.accent:Remove() end) end
            if KB.title then pcall(function() KB.title:Remove() end) end
            for _, l in ipairs(KB.lines) do pcall(function() l:Remove() end) end
            for i = 1, 4 do if CLines[i] then pcall(function() CLines[i]:Remove() end) end end
            if CDot then pcall(function() CDot:Remove() end) end
            W.GUI:Destroy()
        end)
    end)

    RebuildUI = FullBuild
end

-- ══════════════════════════════════════
-- INIT
-- ══════════════════════════════════════
T = Themes[CFG.UI.Theme] or Themes.Arctic
FullBuild()

for _, p in ipairs(Players:GetPlayers()) do NewESP(p) end
Players.PlayerAdded:Connect(function(p) NewESP(p) end)
Players.PlayerRemoving:Connect(function(p) KillESP(p) end)

-- ══════════════════════════════════════
-- MAIN LOOP
-- ══════════════════════════════════════
local chamsTimer = 0
local lastHeartbeatDT = 0

RunService.RenderStepped:Connect(function(dt)
    Camera = workspace.CurrentCamera

    -- ESP update
    for _, e in pairs(ESPs) do
        pcall(function() DoESP(e) end)
    end

    -- FOV Circle
    if FOVC then
        pcall(function()
            local m = UIS:GetMouseLocation()
            FOVC.Position = m
            FOVC.Radius = CFG.Aim.FOV
            FOVC.Color = T.Accent
            FOVC.Visible = CFG.Aim.ShowFOV and CFG.Aim.On
        end)
    end

    -- Aimbot
    if CFG.Aim.On then
        pcall(function()
            if UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
                local t = GetTgt()
                if t then
                    DoAim(t)
                    AimTgt = t
                    if CFG.Aim.AutoFire and mouse1click then
                        pcall(function() mouse1click() end)
                    end
                end
            else
                AimTgt = nil
            end
        end)
    end

    -- Triggerbot
    pcall(function() DoTrig() end)

    -- Visuals
    pcall(function() DoVis() end)

    -- Aura
    pcall(function() UpdateAura(dt) end)
    pcall(function() UpdateTrail() end)

    -- Chams refresh
    chamsTimer = chamsTimer + dt
    if chamsTimer >= 2 then
        chamsTimer = 0
        if CFG.Vis.Chams then
            pcall(function() UpdateAllChams() end)
        end
    end

    -- Watermark
    if CFG.UI.Watermark and WTX and WBG and WBR and WAL then
        fpsAccum = fpsAccum + dt
        fpsCount = fpsCount + 1
        if fpsAccum >= 0.5 then
            lastFPS = math.floor(fpsCount / fpsAccum)
            fpsAccum = 0
            fpsCount = 0
        end
        pcall(function()
            WTX.Text = string.format("NONAGON v8.0 | %s | %d FPS | %s", T.Name, lastFPS, os.date("%H:%M:%S"))
            WTX.Position = Vector2.new(165, 14)
            WBG.Visible = true; WBR.Visible = true; WAL.Visible = true; WTX.Visible = true
        end)
    else
        pcall(function()
            if WBG then WBG.Visible = false end
            if WBR then WBR.Visible = false end
            if WAL then WAL.Visible = false end
            if WTX then WTX.Visible = false end
        end)
    end

    pcall(function() UpdKB() end)
end)

RunService.Heartbeat:Connect(function(dt)
    lastHeartbeatDT = dt
    pcall(function() DoSpin(dt) end)
    pcall(function() DoMove() end)
end)

-- ══════════════════════════════════════
-- INPUT
-- ══════════════════════════════════════
UIS.InputBegan:Connect(function(i, gp)
    if gp then return end
    if i.KeyCode == CFG.Keys.Menu then
        if W and W.Main then W.Main.Visible = not W.Main.Visible end
    end
    if i.KeyCode == CFG.Keys.ESP then
        CFG.ESP.On = not CFG.ESP.On
        if Toggles["Enable ESP"] then Toggles["Enable ESP"]:Set(CFG.ESP.On) end
    end
    if i.KeyCode == CFG.Keys.Aim then
        CFG.Aim.On = not CFG.Aim.On
        if Toggles["Enable Aimbot"] then Toggles["Enable Aimbot"]:Set(CFG.Aim.On) end
    end
    if i.KeyCode == CFG.Keys.Trigger then
        CFG.Trigger.On = not CFG.Trigger.On
        if Toggles["Enable Triggerbot"] then Toggles["Enable Triggerbot"]:Set(CFG.Trigger.On) end
    end
    if i.KeyCode == CFG.Keys.Spin then
        CFG.Spin.On = not CFG.Spin.On
        if Toggles["Enable Spinbot"] then Toggles["Enable Spinbot"]:Set(CFG.Spin.On) end
    end
    if i.KeyCode == CFG.Keys.Bhop then
        CFG.Move.Bhop = not CFG.Move.Bhop
        if Toggles["Bunny Hop"] then Toggles["Bunny Hop"]:Set(CFG.Move.Bhop) end
    end
    if i.KeyCode == CFG.Keys.Fly then
        CFG.Move.Fly = not CFG.Move.Fly
        if not CFG.Move.Fly then CleanFly() end
        if Toggles["Fly"] then Toggles["Fly"]:Set(CFG.Move.Fly) end
    end
    if i.KeyCode == CFG.Keys.Noclip then
        CFG.Move.Noclip = not CFG.Move.Noclip
        if Toggles["Noclip"] then Toggles["Noclip"]:Set(CFG.Move.Noclip) end
    end
    if i.KeyCode == CFG.Keys.Aura then
        CFG.Aura.On = not CFG.Aura.On
        if not CFG.Aura.On then CleanAura() end
        if Toggles["Enable Aura"] then Toggles["Enable Aura"]:Set(CFG.Aura.On) end
    end
    if i.UserInputType == Enum.UserInputType.MouseButton2 then
        CFG.Trigger.Holding = true
    end
end)

UIS.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton2 then
        CFG.Trigger.Holding = false
    end
end)

-- Clean on respawn
LP.CharacterAdded:Connect(function()
    CleanFly()
    CleanTrail()
end)

print("NONAGON INFINITY v8.0 LOADED")
print("RightShift-Menu | E-ESP | Q-Aim | T-Trigger | X-Spin")
print("B-Bhop | G-Fly | N-Noclip | H-Aura | RMB-Aim/Trigger")
