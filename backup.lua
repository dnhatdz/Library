local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local MarketplaceService = game:GetService("MarketplaceService")
local TeleportService = game:GetService("TeleportService")
local StatsService = game:GetService("Stats")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

local GOLDMAN_ASSET = "rbxassetid://115884882777577"
local FontRegular = Font.new(GOLDMAN_ASSET, Enum.FontWeight.Regular, Enum.FontStyle.Normal)
local FontBold = Font.new(GOLDMAN_ASSET, Enum.FontWeight.Bold, Enum.FontStyle.Normal)

local LucideIcons = {
    ["home"] = "rbxassetid://98755624629571",
    ["layers"] = "rbxassetid://81973586053257",
    ["zap"] = "rbxassetid://130551565616516",
    ["swords"] = "rbxassetid://81872698913435",
    ["sword"] = "rbxassetid://124448418211665",
    ["tag"] = "rbxassetid://129104970103940",
    ["sliders"] = "rbxassetid://85538382643347",
    ["settings"] = "rbxassetid://80758916183665",
    ["info"] = "rbxassetid://124560466474914",
    ["check"] = "rbxassetid://93898873302694",
    ["x"] = "rbxassetid://110786993356448",
    ["bell"] = "rbxassetid://97392696311902",
    ["search"] = "rbxassetid://121018724060431",
    ["chevron-right"] = "rbxassetid://92473583511724",
    ["chevron-left"] = "rbxassetid://73780377692148",
    ["chevron-down"] = "rbxassetid://134243273101015",
    ["sparkles"] = "rbxassetid://138635884129147",
    ["palette"] = "rbxassetid://86350350950064",
    ["key"] = "rbxassetid://96510194465420",
    ["user"] = "rbxassetid://81589895647169",
    ["users"] = "rbxassetid://115398113982385",
    ["shield"] = "rbxassetid://110987169760162",
    ["flame"] = "rbxassetid://98218034436456",
    ["compass"] = "rbxassetid://115123411028382",
    ["cpu"] = "rbxassetid://77549309870247",
    ["terminal"] = "rbxassetid://106783148545356",
    ["eye"] = "rbxassetid://100033680381365",
    ["save"] = "rbxassetid://126116963775616",
    ["folder"] = "rbxassetid://80846616596607",
    ["server"] = "rbxassetid://92188766517878",
    ["refresh-cw"] = "rbxassetid://138133190015277",
    ["copy"] = "rbxassetid://78979572434545",
    ["activity"] = "rbxassetid://94212016861936",
    ["rocket"] = "rbxassetid://87412317685854",
    ["crown"] = "rbxassetid://127843403295538",
    ["star"] = "rbxassetid://136141469398409",
    ["globe"] = "rbxassetid://114238209622913",
    ["link"] = "rbxassetid://131607023382430"
}

local Themes = {
    ["Dynex Amber"] = {
        Name = "Dynex Amber",
        Desc = "Warm obsidian carbon with molten amber accent",
        Bg = Color3.fromRGB(10, 8, 8),
        Sidebar = Color3.fromRGB(15, 12, 11),
        Card = Color3.fromRGB(22, 17, 15),
        Glass = Color3.fromRGB(32, 24, 20),
        GlassHover = Color3.fromRGB(46, 33, 26),
        Input = Color3.fromRGB(14, 11, 10),
        Accent = Color3.fromRGB(234, 88, 12),
        AccentDark = Color3.fromRGB(92, 34, 8),
        AccentLight = Color3.fromRGB(251, 146, 60),
        Text = Color3.fromRGB(245, 242, 240),
        SubText = Color3.fromRGB(163, 150, 145),
        Stroke = Color3.fromRGB(78, 46, 32)
    },
    ["Midnight Indigo"] = {
        Name = "Midnight Indigo",
        Desc = "Deep slate space with electric indigo highlights",
        Bg = Color3.fromRGB(10, 11, 18),
        Sidebar = Color3.fromRGB(15, 17, 26),
        Card = Color3.fromRGB(21, 24, 36),
        Glass = Color3.fromRGB(29, 34, 52),
        GlassHover = Color3.fromRGB(40, 46, 68),
        Input = Color3.fromRGB(13, 15, 23),
        Accent = Color3.fromRGB(106, 87, 242),
        AccentDark = Color3.fromRGB(46, 36, 110),
        AccentLight = Color3.fromRGB(165, 148, 255),
        Text = Color3.fromRGB(244, 246, 255),
        SubText = Color3.fromRGB(150, 158, 184),
        Stroke = Color3.fromRGB(52, 58, 86)
    },
    ["Emerald Mint"] = {
        Name = "Emerald Mint",
        Desc = "Forest graphite paired with vivid mint green",
        Bg = Color3.fromRGB(8, 13, 12),
        Sidebar = Color3.fromRGB(12, 20, 18),
        Card = Color3.fromRGB(17, 28, 25),
        Glass = Color3.fromRGB(23, 39, 34),
        GlassHover = Color3.fromRGB(32, 54, 47),
        Input = Color3.fromRGB(10, 16, 15),
        Accent = Color3.fromRGB(16, 185, 129),
        AccentDark = Color3.fromRGB(12, 78, 56),
        AccentLight = Color3.fromRGB(110, 231, 183),
        Text = Color3.fromRGB(240, 253, 248),
        SubText = Color3.fromRGB(145, 180, 168),
        Stroke = Color3.fromRGB(34, 72, 58)
    },
    ["Crimson Rose"] = {
        Name = "Crimson Rose",
        Desc = "Velvet dark ruby with neon rose energy",
        Bg = Color3.fromRGB(14, 8, 11),
        Sidebar = Color3.fromRGB(22, 12, 17),
        Card = Color3.fromRGB(31, 17, 24),
        Glass = Color3.fromRGB(44, 23, 33),
        GlassHover = Color3.fromRGB(58, 30, 44),
        Input = Color3.fromRGB(18, 10, 14),
        Accent = Color3.fromRGB(244, 63, 94),
        AccentDark = Color3.fromRGB(108, 20, 40),
        AccentLight = Color3.fromRGB(253, 132, 154),
        Text = Color3.fromRGB(255, 242, 245),
        SubText = Color3.fromRGB(190, 150, 162),
        Stroke = Color3.fromRGB(88, 36, 52)
    },
    ["Cyber Cyan"] = {
        Name = "Cyber Cyan",
        Desc = "Abyssal ocean dark with sharp turquoise glow",
        Bg = Color3.fromRGB(7, 13, 17),
        Sidebar = Color3.fromRGB(11, 20, 26),
        Card = Color3.fromRGB(16, 29, 38),
        Glass = Color3.fromRGB(22, 41, 52),
        GlassHover = Color3.fromRGB(30, 56, 70),
        Input = Color3.fromRGB(9, 17, 22),
        Accent = Color3.fromRGB(14, 206, 230),
        AccentDark = Color3.fromRGB(14, 82, 98),
        AccentLight = Color3.fromRGB(103, 238, 252),
        Text = Color3.fromRGB(238, 252, 255),
        SubText = Color3.fromRGB(145, 186, 198),
        Stroke = Color3.fromRGB(32, 74, 92)
    },
    ["Obsidian Gold"] = {
        Name = "Obsidian Gold",
        Desc = "Matte pitch black with luxury champagne gold",
        Bg = Color3.fromRGB(10, 10, 9),
        Sidebar = Color3.fromRGB(16, 15, 13),
        Card = Color3.fromRGB(24, 22, 18),
        Glass = Color3.fromRGB(35, 31, 24),
        GlassHover = Color3.fromRGB(48, 42, 32),
        Input = Color3.fromRGB(14, 13, 11),
        Accent = Color3.fromRGB(234, 179, 8),
        AccentDark = Color3.fromRGB(98, 72, 8),
        AccentLight = Color3.fromRGB(253, 224, 71),
        Text = Color3.fromRGB(252, 250, 242),
        SubText = Color3.fromRGB(178, 170, 148),
        Stroke = Color3.fromRGB(82, 68, 36)
    }
}

local ThemeOrder = {"Dynex Amber", "Midnight Indigo", "Emerald Mint", "Crimson Rose", "Cyber Cyan", "Obsidian Gold"}
local StatusColors = {
    Mint = Color3.fromRGB(34, 197, 94),
    Warn = Color3.fromRGB(234, 179, 8),
    Danger = Color3.fromRGB(239, 68, 68)
}

local DEFAULT_SIZE = UDim2.new(0, 740, 0, 480)
local DEFAULT_KEY = Enum.KeyCode.RightControl

local function ApplyIcon(imageLabel, iconName)
    if not imageLabel or not iconName or iconName == "" then return end
    if string.find(iconName, "rbxassetid://") or string.find(iconName, "rbxthumb://") then
        imageLabel.Image = iconName
        return
    end
    local clean = string.lower(string.gsub(tostring(iconName), "^lucide%-", ""))
    imageLabel.Image = LucideIcons[clean] or LucideIcons["sparkles"]
end

local function ApplyCustomLogo(imageLabel, source, fallbackIcon)
    if not imageLabel then return end
    if not source or source == "" then
        ApplyIcon(imageLabel, fallbackIcon or "sparkles")
        return
    end
    local src = tostring(source)
    if tonumber(src) then
        imageLabel.Image = string.format("rbxthumb://type=Asset&id=%s&w=420&h=420", src)
        return
    elseif string.find(src, "rbxassetid://") or string.find(src, "rbxthumb://") then
        imageLabel.Image = src
        return
    elseif string.find(src, "^https?://") then
        task.spawn(function()
            local ok, asset = pcall(function()
                local getAsset = getcustomasset or getsynasset
                if getAsset and writefile then
                    local fileName = "DynexHub_LogoCache.png"
                    writefile(fileName, game:HttpGet(src))
                    return getAsset(fileName)
                end
                return nil
            end)
            if ok and asset and imageLabel and imageLabel.Parent then
                imageLabel.Image = asset
            else
                ApplyIcon(imageLabel, fallbackIcon or "sparkles")
            end
        end)
        return
    end
    ApplyIcon(imageLabel, fallbackIcon or "sparkles")
end

local function Tween(obj, t, style, dir, props)
    if not obj then return nil end
    local tw = TweenService:Create(obj, TweenInfo.new(t or 0.24, style or Enum.EasingStyle.Quart, dir or Enum.EasingDirection.Out), props)
    tw:Play()
    return tw
end

local function Create(cls, props, children)
    local inst = Instance.new(cls)
    if cls == "TextLabel" or cls == "TextButton" or cls == "TextBox" then
        inst.FontFace = FontRegular
    end
    for k, v in pairs(props or {}) do
        if k ~= "Parent" then inst[k] = v end
    end
    for _, ch in ipairs(children or {}) do ch.Parent = inst end
    if props and props.Parent then inst.Parent = props.Parent end
    return inst
end

local function ApplyLiquidGlass(frame, radius, strokeColor, strokeTrans)
    local corner = Create("UICorner", {CornerRadius = UDim.new(0, radius or 12), Parent = frame})
    local stroke = Create("UIStroke", {
        Color = strokeColor or Color3.fromRGB(235, 235, 245),
        Thickness = 1.2,
        Transparency = strokeTrans or 0.58,
        Parent = frame
    }, {
        Create("UIGradient", {
            Rotation = 115,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.08),
                NumberSequenceKeypoint.new(0.45, 0.72),
                NumberSequenceKeypoint.new(1, 0.25)
            })
        })
    })
    Create("Frame", {
        Size = UDim2.new(1, 0, 0.48, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 0.88,
        BorderSizePixel = 0,
        ZIndex = frame.ZIndex,
        Parent = frame
    }, {
        Create("UICorner", {CornerRadius = UDim.new(0, radius or 12)}),
        Create("UIGradient", {
            Rotation = 90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.8),
                NumberSequenceKeypoint.new(1, 1)
            })
        })
    })
    return corner, stroke
end

local function MakeDraggable(handle, target, scaleObj, connectFn)
    local bind = connectFn or function(sig, fn) return sig:Connect(fn) end
    local dragging, dragInput, dragStart, startPos = false, nil, nil, nil
    bind(handle.InputBegan, function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragInput = inp
            dragStart = inp.Position
            startPos = target.Position
            inp.Changed:Connect(function()
                if inp.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    bind(handle.InputChanged, function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
            dragInput = inp
        end
    end)
    bind(UserInputService.InputChanged, function(inp)
        if dragging and (inp == dragInput or inp.UserInputType == Enum.UserInputType.MouseMovement) then
            local delta = inp.Position - dragStart
            local s = (scaleObj and scaleObj.Scale) or 1
            Tween(target, 0.06, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, {
                Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X / s, startPos.Y.Scale, startPos.Y.Offset + delta.Y / s)
            })
        end
    end)
end

local function GenerateQRMatrix(text)
    local EC = {{10, 1, 16}, {16, 1, 28}, {26, 1, 44}, {18, 2, 32}, {24, 2, 43}, {16, 4, 27}}
    local AL = {{}, {6, 18}, {6, 22}, {6, 26}, {6, 30}, {6, 34}}
    local function mul(x, y)
        local z = 0
        for i = 7, 0, -1 do
            z = bit32.bxor(bit32.lshift(z, 1), bit32.rshift(z, 7) * 0x11D)
            z = bit32.bxor(z, bit32.band(bit32.rshift(y, i), 1) * x)
        end
        return z
    end
    local function rsDiv(n)
        local r = table.create(n, 0)
        r[n] = 1
        local g = 1
        for _ = 1, n do
            for j = 1, n do
                r[j] = mul(r[j], g)
                if j < n then r[j] = bit32.bxor(r[j], r[j + 1]) end
            end
            g = mul(g, 2)
        end
        return r
    end
    local function rsRem(data, div)
        local n = #div
        local r = table.create(n, 0)
        for _, b in ipairs(data) do
            local f = bit32.bxor(b, r[1])
            table.remove(r, 1)
            r[n] = 0
            for i = 1, n do r[i] = bit32.bxor(r[i], mul(div[i], f)) end
        end
        return r
    end
    local bytes = {}
    for i = 1, #text do bytes[i] = string.byte(text, i) end
    local v = 1
    while v < 6 and (12 + #bytes * 8) > (EC[v][2] * EC[v][3] * 8) do v += 1 end
    local ecn, nb, dpb = EC[v][1], EC[v][2], EC[v][3]
    local cap = nb * dpb * 8
    local bits = {}
    local function put(val, len)
        for i = len - 1, 0, -1 do
            table.insert(bits, bit32.band(bit32.rshift(val, i), 1))
        end
    end
    put(4, 4)
    put(#bytes, 8)
    for _, b in ipairs(bytes) do put(b, 8) end
    put(0, math.min(4, cap - #bits))
    while #bits % 8 ~= 0 do table.insert(bits, 0) end
    local pad = 0xEC
    while #bits < cap do
        put(pad, 8)
        pad = bit32.bxor(pad, bit32.bxor(0xEC, 0x11))
    end
    local data = {}
    for i = 1, #bits, 8 do
        local b = 0
        for k = 0, 7 do b = bit32.bor(bit32.lshift(b, 1), bits[i + k]) end
        table.insert(data, b)
    end
    local div = rsDiv(ecn)
    local blocks, ecs = {}, {}
    for i = 0, nb - 1 do
        local blk = {}
        for k = 1, dpb do blk[k] = data[i * dpb + k] end
        table.insert(blocks, blk)
        table.insert(ecs, rsRem(blk, div))
    end
    local all = {}
    for i = 1, dpb do
        for _, bk in ipairs(blocks) do table.insert(all, bk[i]) end
    end
    for i = 1, ecn do
        for _, e in ipairs(ecs) do table.insert(all, e[i]) end
    end
    local n = 17 + 4 * v
    local M, F = {}, {}
    for y = 0, n - 1 do
        M[y], F[y] = {}, {}
        for x = 0, n - 1 do M[y][x], F[y][x] = false, false end
    end
    local function set(x, y, d)
        M[y][x] = d
        F[y][x] = true
    end
    for i = 0, n - 1 do
        set(6, i, i % 2 == 0)
        set(i, 6, i % 2 == 0)
    end
    for _, c in ipairs({{3, 3}, {n - 4, 3}, {3, n - 4}}) do
        for dy = -4, 4 do
            for dx = -4, 4 do
                local x, y = c[1] + dx, c[2] + dy
                local d = math.max(math.abs(dx), math.abs(dy))
                if x >= 0 and x < n and y >= 0 and y < n then
                    set(x, y, d ~= 2 and d ~= 4)
                end
            end
        end
    end
    local al = AL[v]
    local last = #al
    for ii, ax in ipairs(al) do
        for jj, ay in ipairs(al) do
            if not ((ii == 1 and jj == 1) or (ii == 1 and jj == last) or (ii == last and jj == 1)) then
                for dy = -2, 2 do
                    for dx = -2, 2 do
                        set(ax + dx, ay + dy, math.max(math.abs(dx), math.abs(dy)) ~= 1)
                    end
                end
            end
        end
    end
    local function format(mask)
        local d = mask
        local r = d
        for _ = 1, 10 do
            r = bit32.bxor(bit32.lshift(r, 1), bit32.rshift(r, 9) * 0x537)
        end
        local fb = bit32.bxor(bit32.bor(bit32.lshift(d, 10), r), 0x5412)
        local function bitAt(i) return bit32.band(bit32.rshift(fb, i), 1) == 1 end
        for i = 0, 5 do set(8, i, bitAt(i)) end
        set(8, 7, bitAt(6)); set(8, 8, bitAt(7)); set(7, 8, bitAt(8))
        for i = 9, 14 do set(14 - i, 8, bitAt(i)) end
        for i = 0, 7 do set(n - 1 - i, 8, bitAt(i)) end
        for i = 8, 14 do set(8, n - 15 + i, bitAt(i)) end
        set(8, n - 8, true)
    end
    format(0)
    local bi, total = 0, #all * 8
    local right = n - 1
    while right >= 1 do
        if right == 6 then right = 5 end
        for vert = 0, n - 1 do
            for j = 0, 1 do
                local x = right - j
                local up = bit32.band(right + 1, 2) == 0
                local y = up and (n - 1 - vert) or vert
                if not F[y][x] and bi < total then
                    local byteVal = all[bit32.rshift(bi, 3) + 1]
                    M[y][x] = bit32.band(bit32.rshift(byteVal, 7 - bit32.band(bi, 7)), 1) == 1
                    bi += 1
                end
            end
        end
        right -= 2
    end
    local MASKS = {
        [0] = function(x, y) return (x + y) % 2 == 0 end,
        [1] = function(_, y) return y % 2 == 0 end,
        [2] = function(x, _) return x % 3 == 0 end,
        [3] = function(x, y) return (x + y) % 3 == 0 end,
        [4] = function(x, y) return (math.floor(x / 3) + math.floor(y / 2)) % 2 == 0 end,
        [5] = function(x, y) return (x * y) % 2 + (x * y) % 3 == 0 end,
        [6] = function(x, y) return ((x * y) % 2 + (x * y) % 3) % 2 == 0 end,
        [7] = function(x, y) return ((x + y) % 2 + (x * y) % 3) % 2 == 0 end
    }
    local function applyMask(m)
        local fn = MASKS[m]
        for y = 0, n - 1 do
            for x = 0, n - 1 do
                if not F[y][x] and fn(x, y) then M[y][x] = not M[y][x] end
            end
        end
    end
    local function penalty()
        local p, dark = 0, 0
        for y = 0, n - 1 do
            local rRun, cRun = 1, 1
            for x = 0, n - 1 do
                if M[y][x] then dark += 1 end
                if x > 0 then
                    if M[y][x] == M[y][x - 1] then rRun += 1 else
                        if rRun >= 5 then p += rRun - 2 end
                        rRun = 1
                    end
                    if M[x][y] == M[x - 1][y] then cRun += 1 else
                        if cRun >= 5 then p += cRun - 2 end
                        cRun = 1
                    end
                end
                if y < n - 1 and x < n - 1 then
                    local c = M[y][x]
                    if c == M[y][x + 1] and c == M[y + 1][x] and c == M[y + 1][x + 1] then p += 3 end
                end
            end
            if rRun >= 5 then p += rRun - 2 end
            if cRun >= 5 then p += cRun - 2 end
        end
        return p + 10 * math.floor(math.abs(dark * 20 / (n * n) - 10))
    end
    local best, bestP = 0, math.huge
    for m = 0, 7 do
        applyMask(m); format(m)
        local sc = penalty()
        if sc < bestP then bestP, best = sc, m end
        applyMask(m)
    end
    applyMask(best); format(best)
    return n, M
end

local DynexHub = {}
DynexHub.__index = DynexHub
DynexHub.Themes = ThemeOrder

function DynexHub:CreateWindow(cfg)
    cfg = cfg or {}
    local TitleText = tostring(cfg.Title or "DYNEX HUB")
    local startThemeName = (cfg.Theme and Themes[cfg.Theme]) and cfg.Theme or "Dynex Amber"
    local WinSize = cfg.Size or DEFAULT_SIZE
    local MinimizeKey = cfg.MinimizeKey or DEFAULT_KEY
    local ConfigFolder = tostring(cfg.ConfigFolder or "DynexHubConfigs")
    local LogoSource = (cfg.Logo and cfg.Logo ~= "") and cfg.Logo or "https://dynexprotector.vercel.app/logo.png"
    local WebsiteUrl = tostring(cfg.Website or "https://dynexprotector.vercel.app/")
    local DevName = tostring(cfg.DevName or "DYNEX HUB")
    local DevRole = tostring(cfg.DevRole or "Dynex Hub  •  Best Script Roblox 2026")
    local BioContent = tostring(cfg.Bio or "DEV: Đức Nhật — Best Script Roblox 2026.\nDynex Hub sinh ra để giúp bạn cày game dễ dàng hơn: tốc độ xử lý siêu mượt, giao diện Liquid Glass sắc nét, tối ưu FPS không tụt khung hình. Hỗ trợ chuyên sâu Blox Fruit, Heavyweight Fishing — bật lên là càn quét server!")
    local SupportedGames = cfg.Games or {"Blox Fruit", "Heavyweight Fishing", "More Soon..."}
    local MobileBubbleEnabled = cfg.MobileBubble ~= false
    local BubbleAlwaysVisible = cfg.BubbleAlwaysVisible
    if BubbleAlwaysVisible == nil then BubbleAlwaysVisible = UserInputService.TouchEnabled end
    local BubbleSize = math.clamp(tonumber(cfg.BubbleSize) or 52, 38, 80)
    local BubbleInitPos = cfg.BubblePosition or UDim2.new(0, 18, 0.5, -math.floor(BubbleSize / 2))
    local parentGui = (gethui and gethui()) or CoreGui

    pcall(function()
        if parentGui:FindFirstChild("DN_DynexCommandUI") then parentGui.DN_DynexCommandUI:Destroy() end
    end)

    local ScreenGui = Create("ScreenGui", {
        Name = "DN_DynexCommandUI",
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        ResetOnSpawn = false
    })
    if not pcall(function() ScreenGui.Parent = parentGui end) then
        ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    end

    local connections = {}
    local function Connect(sig, fn)
        local conn = sig:Connect(fn)
        table.insert(connections, conn)
        return conn
    end
    ScreenGui.Destroying:Connect(function()
        for _, conn in ipairs(connections) do
            if conn and conn.Connected then conn:Disconnect() end
        end
        table.clear(connections)
    end)

    local Window = {
        _themeName = startThemeName,
        _theme = Themes[startThemeName],
        _themeListeners = {},
        _tabs = {},
        _activeTab = nil,
        _activeView = "Home",
        _minimized = false,
        _railMode = false,
        _flags = {},
        _flagSetters = {},
        _keybinds = {},
        _configFolder = ConfigFolder,
        _refreshHome = nil,
        _playQrEntrance = nil
    }

    function Window:OnThemeChange(fn)
        table.insert(self._themeListeners, fn)
        fn(self._theme, self._themeName)
    end

    function Window:SetTheme(themeName)
        if not Themes[themeName] then return end
        self._themeName = themeName
        self._theme = Themes[themeName]
        for _, fn in ipairs(self._themeListeners) do
            task.spawn(fn, self._theme, themeName)
        end
    end

    function Window:SaveConfig(profileName)
        local name = tostring(profileName or "default")
        pcall(function()
            if isfolder and makefolder and writefile then
                if not isfolder(self._configFolder) then makefolder(self._configFolder) end
                writefile(self._configFolder .. "/" .. name .. ".json", HttpService:JSONEncode(self._flags))
            end
        end)
    end

    function Window:LoadConfig(profileName)
        local name = tostring(profileName or "default")
        pcall(function()
            if isfile and readfile then
                local path = self._configFolder .. "/" .. name .. ".json"
                if isfile(path) then
                    local data = HttpService:JSONDecode(readfile(path))
                    if type(data) == "table" then
                        for k, v in pairs(data) do
                            self._flags[k] = v
                            if self._flagSetters[k] then pcall(self._flagSetters[k], v) end
                        end
                    end
                end
            end
        end)
    end

    local MainFrame = Create("Frame", {
        Name = "MainWindow",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = WinSize,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        BackgroundColor3 = Window._theme.Bg,
        ClipsDescendants = true,
        Visible = false,
        Parent = ScreenGui
    }, {Create("UICorner", {CornerRadius = UDim.new(0, 18)})})
    local MainStroke = Create("UIStroke", {Color = Window._theme.Stroke, Thickness = 1.4, Transparency = 0.25, Parent = MainFrame})
    local WindowScale = Create("UIScale", {Scale = 1, Parent = MainFrame})
    local targetScale = 1
    local onViewportResize = nil

    local function UpdateResponsiveScale()
        local cam = workspace.CurrentCamera
        if not cam then return end
        local vp = cam.ViewportSize
        if vp.X <= 0 or vp.Y <= 0 then return end
        local scaleX = (vp.X * 0.86) / WinSize.X.Offset
        local scaleY = (vp.Y * 0.84) / WinSize.Y.Offset
        targetScale = math.clamp(math.min(scaleX, scaleY), 0.45, 1)
        if MainFrame.Visible then WindowScale.Scale = targetScale end
        if onViewportResize then onViewportResize(vp) end
    end
    if workspace.CurrentCamera then
        Connect(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"), UpdateResponsiveScale)
        UpdateResponsiveScale()
    end

    task.spawn(function()
        local th = Window._theme
        local Intro = Create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.new(0, 360, 0, 118),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            BackgroundColor3 = th.Bg,
            ClipsDescendants = true,
            ZIndex = 50,
            Parent = ScreenGui
        }, {
            Create("UICorner", {CornerRadius = UDim.new(0, 16)}),
            Create("UIStroke", {Color = th.Accent, Thickness = 1.4, Transparency = 0.25})
        })
        local IntroScale = Create("UIScale", {Scale = 0.9, Parent = Intro})
        Create("TextLabel", {
            Size = UDim2.new(1, -32, 0, 30), Position = UDim2.new(0, 16, 0, 24),
            BackgroundTransparency = 1, FontFace = FontBold, Text = string.upper(TitleText),
            TextSize = 24, TextColor3 = th.Text, ZIndex = 52, Parent = Intro
        })
        Create("TextLabel", {
            Size = UDim2.new(1, -32, 0, 16), Position = UDim2.new(0, 16, 0, 56),
            BackgroundTransparency = 1, FontFace = FontRegular, Text = "BEST SCRIPT ROBLOX 2026  •  DEV: " .. string.upper(DevName),
            TextSize = 12, TextColor3 = th.SubText, ZIndex = 52, Parent = Intro
        })
        local LoadRail = Create("Frame", {
            Size = UDim2.new(1, -48, 0, 4), Position = UDim2.new(0, 24, 1, -24),
            BackgroundColor3 = th.Card, ZIndex = 52, Parent = Intro
        }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
        local LoadFill = Create("Frame", {
            Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = th.Accent, ZIndex = 53, Parent = LoadRail
        }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
        Tween(IntroScale, 0.26, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {Scale = 1})
        Tween(LoadFill, 0.65, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {Size = UDim2.new(1, 0, 1, 0)})
        task.wait(0.75)
        Tween(IntroScale, 0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.In, {Scale = 0.92})
        Tween(Intro, 0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.In, {BackgroundTransparency = 1})
        task.wait(0.22)
        Intro:Destroy()
        WindowScale.Scale = targetScale * 0.95
        MainFrame.Visible = true
        Tween(WindowScale, 0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {Scale = targetScale})
    end)

    local Topbar = Create("Frame", {Size = UDim2.new(1, 0, 0, 62), BackgroundTransparency = 1, ZIndex = 5, Parent = MainFrame})
    MakeDraggable(Topbar, MainFrame, WindowScale, Connect)

    local LogoBadge = Create("Frame", {
        Size = UDim2.new(0, 36, 0, 36), Position = UDim2.new(0, 20, 0.5, -18),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0), ClipsDescendants = true, Parent = Topbar
    }, {Create("UICorner", {CornerRadius = UDim.new(0, 10)})})
    local LogoStroke = Create("UIStroke", {Color = Window._theme.Accent, Thickness = 1.2, Transparency = 0.3, Parent = LogoBadge})
    local LogoIcon = Create("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = LogoSource ~= "" and UDim2.new(1, 0, 1, 0) or UDim2.new(0, 18, 0, 18),
        Position = UDim2.new(0.5, 0, 0.5, 0), BackgroundTransparency = 1,
        ImageColor3 = LogoSource ~= "" and Color3.fromRGB(255, 255, 255) or Window._theme.Accent,
        ScaleType = Enum.ScaleType.Fit, Parent = LogoBadge
    })
    ApplyCustomLogo(LogoIcon, LogoSource, "sparkles")

    local TitleLbl = Create("TextLabel", {
        Size = UDim2.new(0, 135, 0, 20), Position = UDim2.new(0, 66, 0, 13),
        BackgroundTransparency = 1, FontFace = FontBold, Text = string.upper(TitleText),
        TextSize = 17, TextColor3 = Window._theme.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = Topbar
    })
    local SubTitleLbl = Create("TextLabel", {
        Size = UDim2.new(0, 135, 0, 14), Position = UDim2.new(0, 66, 0, 33),
        BackgroundTransparency = 1, FontFace = FontBold, Text = string.upper(Window._themeName),
        TextSize = 12, TextColor3 = Window._theme.Accent, TextXAlignment = Enum.TextXAlignment.Left, Parent = Topbar
    })

    -- HIDE PROFILE SLIDING TOGGLE (NEXT TO TITLE)
    Window._hideProfile = (cfg.HideProfile == true)
    local HideProfileBtn = Create("TextButton", {
        Name = "HideProfileToggle",
        AnchorPoint = Vector2.new(0, 0.5),
        Size = UDim2.new(0, 72, 0, 26),
        Position = UDim2.new(0, 232, 0.5, 0),
        BackgroundColor3 = Window._theme.Sidebar,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 6,
        Parent = Topbar
    }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
    local HideProfileStroke = Create("UIStroke", {
        Color = Window._hideProfile and Window._theme.Accent or Window._theme.Stroke,
        Thickness = 1,
        Transparency = 0.3,
        Parent = HideProfileBtn
    })
    local HideIcon = Create("ImageLabel", {
        AnchorPoint = Vector2.new(0, 0.5),
        Size = UDim2.new(0, 13, 0, 13),
        Position = UDim2.new(0, 9, 0.5, 0),
        BackgroundTransparency = 1,
        ImageColor3 = Window._hideProfile and Window._theme.Accent or Window._theme.SubText,
        ZIndex = 7,
        Parent = HideProfileBtn
    })
    ApplyIcon(HideIcon, Window._hideProfile and "shield" or "eye")
    local HideTrack = Create("Frame", {
        AnchorPoint = Vector2.new(1, 0.5),
        Size = UDim2.new(0, 34, 0, 16),
        Position = UDim2.new(1, -7, 0.5, 0),
        BackgroundColor3 = Window._hideProfile and Window._theme.Accent or Window._theme.Input,
        ZIndex = 7,
        Parent = HideProfileBtn
    }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
    local HideKnob = Create("Frame", {
        AnchorPoint = Vector2.new(0, 0.5),
        Size = UDim2.new(0, 12, 0, 12),
        Position = Window._hideProfile and UDim2.new(0, 20, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        ZIndex = 8,
        Parent = HideTrack
    }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})

    -- AUTO TRANSLATE SLIDING TOGGLE (GOOGLE TRANSLATE API -> ROBLOX EXPERIENCE LOCALE)
    Window._autoTranslate = false
    Window._translateCache = Window._translateCache or {}
    local LocService = game:GetService("LocalizationService")
    local HttpSvc = game:GetService("HttpService")
    local PlayersSvc = game:GetService("Players")
    local TR_CACHE_FILE = "dynex_translate_cache.json"
    do
        if type(readfile) == "function" then
            local okR, raw = pcall(readfile, TR_CACHE_FILE)
            if okR and type(raw) == "string" and raw ~= "" then
                local okJ, decoded = pcall(function() return HttpSvc:JSONDecode(raw) end)
                if okJ and type(decoded) == "table" then
                    Window._translateCache = decoded
                end
            end
        end
    end
    local function saveTranslateCache()
        if type(writefile) == "function" then
            pcall(function()
                writefile(TR_CACHE_FILE, HttpSvc:JSONEncode(Window._translateCache))
            end)
        end
    end
    local function normalizeLocaleCode(raw)
        raw = string.lower(tostring(raw or ""))
        if raw == "" then return "" end
        if string.sub(raw, 1, 2) == "zh" then
            if string.find(raw, "tw", 1, true) or string.find(raw, "hant", 1, true) or string.find(raw, "hk", 1, true) then
                return "zh-TW"
            end
            return "zh-CN"
        end
        return string.match(raw, "^([a-z]+)") or ""
    end
    local function getTargetLocale()
        local candidates = {}
        pcall(function()
            local lp = PlayersSvc.LocalPlayer
            if lp then
                local tr = LocService:GetTranslatorForPlayer(lp)
                if tr and tr.LocaleId and tr.LocaleId ~= "" then
                    table.insert(candidates, tr.LocaleId)
                end
            end
        end)
        pcall(function() table.insert(candidates, LocService.RobloxLocaleId) end)
        pcall(function()
            if PlayersSvc.LocalPlayer then
                table.insert(candidates, PlayersSvc.LocalPlayer.LocaleId)
            end
        end)
        pcall(function() table.insert(candidates, LocService.SystemLocaleId) end)
        local fallback = "en"
        for _, raw in ipairs(candidates) do
            local code = normalizeLocaleCode(raw)
            if code ~= "" then
                if code ~= "en" then
                    return code
                end
                fallback = code
            end
        end
        return fallback
    end
    local TranslateBtn = Create("TextButton", {
        Name = "AutoTranslateToggle",
        AnchorPoint = Vector2.new(0, 0.5),
        Size = UDim2.new(0, 72, 0, 26),
        Position = UDim2.new(0, 312, 0.5, 0),
        BackgroundColor3 = Window._theme.Sidebar,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 6,
        Parent = Topbar
    }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
    local TrStroke = Create("UIStroke", {
        Color = Window._theme.Stroke,
        Thickness = 1,
        Transparency = 0.3,
        Parent = TranslateBtn
    })
    local TrIcon = Create("ImageLabel", {
        AnchorPoint = Vector2.new(0, 0.5),
        Size = UDim2.new(0, 13, 0, 13),
        Position = UDim2.new(0, 9, 0.5, 0),
        BackgroundTransparency = 1,
        ImageColor3 = Window._theme.SubText,
        ZIndex = 7,
        Parent = TranslateBtn
    })
    ApplyIcon(TrIcon, "globe")
    local TrTrack = Create("Frame", {
        AnchorPoint = Vector2.new(1, 0.5),
        Size = UDim2.new(0, 34, 0, 16),
        Position = UDim2.new(1, -7, 0.5, 0),
        BackgroundColor3 = Window._theme.Input,
        ZIndex = 7,
        Parent = TranslateBtn
    }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
    local TrKnob = Create("Frame", {
        AnchorPoint = Vector2.new(0, 0.5),
        Size = UDim2.new(0, 12, 0, 12),
        Position = UDim2.new(0, 2, 0.5, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        ZIndex = 8,
        Parent = TrTrack
    }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
    local VERCEL_TRANSLATE_URL = "https://dynexprotector.vercel.app/api/translate"
    local function requestTranslateUrl(url)
        local req = (syn and syn.request) or (http and http.request) or http_request or request or fluxus_request
        if type(req) == "function" then
            local okR, res = pcall(req, {Url = url, Method = "GET"})
            if okR and type(res) == "table" then
                local status = tonumber(res.StatusCode or res.Status or 0) or 0
                if status == 429 or status >= 500 then
                    return nil, true
                end
                if (status == 0 or status == 200) and type(res.Body) == "string" and res.Body ~= "" then
                    return res.Body, false
                end
            end
        end
        local ok, body = pcall(function() return game:HttpGet(url) end)
        if ok and type(body) == "string" and body ~= "" then
            return body, false
        end
        return nil, true
    end
    local function translateBatchViaVercel(texts, tl)
        local req = (syn and syn.request) or (http and http.request) or http_request or request or fluxus_request
        if type(req) ~= "function" then return nil end
        local okEnc, payload = pcall(function()
            return HttpSvc:JSONEncode({ tl = tl, texts = texts })
        end)
        if not okEnc or type(payload) ~= "string" then return nil end
        local okR, res = pcall(req, {
            Url = VERCEL_TRANSLATE_URL,
            Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = payload
        })
        if not okR or type(res) ~= "table" then return nil end
        local status = tonumber(res.StatusCode or res.Status or 0) or 0
        if (status == 0 or status == 200) and type(res.Body) == "string" and res.Body ~= "" then
            local okJ, parsed = pcall(HttpSvc.JSONDecode, HttpSvc, res.Body)
            if okJ and type(parsed) == "table" and parsed.ok == true and type(parsed.results) == "table" then
                return parsed.results
            end
        end
        return nil
    end
    local function translateViaGoogle(text, tl)
        Window._translateCache[tl] = Window._translateCache[tl] or {}
        if Window._translateCache[tl][text] then return Window._translateCache[tl][text] end
        local url = "https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&tl=" .. HttpSvc:UrlEncode(tl) .. "&dt=t&q=" .. HttpSvc:UrlEncode(text)
        for attempt = 1, 3 do
            local body, shouldRetry = requestTranslateUrl(url)
            if body then
                local okJ, parsed = pcall(function() return HttpSvc:JSONDecode(body) end)
                if okJ and type(parsed) == "table" and type(parsed[1]) == "table" then
                    local out = {}
                    for _, seg in ipairs(parsed[1]) do
                        if type(seg) == "table" and type(seg[1]) == "string" then
                            table.insert(out, seg[1])
                        end
                    end
                    local joined = table.concat(out, "")
                    if joined ~= "" then
                        Window._translateCache[tl][text] = joined
                        return joined
                    end
                    return nil
                end
            end
            if not shouldRetry then break end
            task.wait(0.45 * attempt)
        end
        return nil
    end
    local function shouldTranslateObj(obj)
        if not obj or not obj.Parent then return false end
        if not (obj:IsA("TextLabel") or obj:IsA("TextButton")) then return false end
        if obj == TranslateBtn or obj == HideProfileBtn or obj == TitleLbl or obj == SubTitleLbl then return false end
        if obj:IsDescendantOf(TranslateBtn) or obj:IsDescendantOf(HideProfileBtn) then return false end
        return true
    end
    local trQueue = {}
    local trPendingByKey = {}
    local trWorkerRunning = false
    local trActive = 0
    local TR_MAX_PARALLEL = 3
    local function ensureTranslateWorker()
        if trWorkerRunning then return end
        trWorkerRunning = true
        task.spawn(function()
            local dirtyCount = 0
            local failCount = 0
            while #trQueue > 0 and Window._autoTranslate do
                local batch = {}
                local batchTexts = {}
                local batchTl = trQueue[1] and trQueue[1].tl or getTargetLocale()
                while #batch < 30 and #trQueue > 0 and trQueue[1].tl == batchTl do
                    local item = table.remove(trQueue, 1)
                    table.insert(batch, item)
                    table.insert(batchTexts, item.orig)
                end

                local okBatch, batchRes = pcall(translateBatchViaVercel, batchTexts, batchTl)
                if okBatch and type(batchRes) == "table" and #batchRes == #batch then
                    Window._translateCache[batchTl] = Window._translateCache[batchTl] or {}
                    for idx, item in ipairs(batch) do
                        local res = batchRes[idx]
                        local targets = trPendingByKey[item.key]
                        trPendingByKey[item.key] = nil
                        if type(res) == "string" and res ~= "" then
                            Window._translateCache[batchTl][item.orig] = res
                            dirtyCount = dirtyCount + 1
                            if Window._autoTranslate and targets then
                                for _, targetObj in ipairs(targets) do
                                    if targetObj and targetObj.Parent then
                                        targetObj.Text = res
                                    end
                                end
                            end
                        else
                            failCount = failCount + 1
                        end
                    end
                else
                    for _, item in ipairs(batch) do
                        if not Window._autoTranslate then break end
                        local okCall, res = pcall(translateViaGoogle, item.orig, item.tl)
                        local targets = trPendingByKey[item.key]
                        trPendingByKey[item.key] = nil
                        if okCall and res and Window._autoTranslate and targets then
                            dirtyCount = dirtyCount + 1
                            for _, targetObj in ipairs(targets) do
                                if targetObj and targetObj.Parent then
                                    targetObj.Text = res
                                end
                            end
                        else
                            failCount = failCount + 1
                        end
                    end
                end
                task.wait(0.05)
            end
            trWorkerRunning = false
            if dirtyCount > 0 then
                saveTranslateCache()
            end
            if Window._autoTranslate and Window.Notify then
                Window:Notify({
                    Title = "Auto Translate",
                    Content = string.format("Done (%s): %d OK, %d failed", tostring(getTargetLocale()), dirtyCount, failCount),
                    Type = (dirtyCount > 0) and "success" or "warning",
                    Duration = 4
                })
            end
        end)
    end
    local function translateOneObj(obj, enable, tl)
        if not shouldTranslateObj(obj) then return end
        if enable then
            local attrOrig = obj:GetAttribute("OrigText")
            if attrOrig == nil or (attrOrig == "" and obj.Text ~= "") then
                obj:SetAttribute("OrigText", obj.Text)
            end
            local orig = obj:GetAttribute("OrigText")
            if type(orig) == "string" and #orig > 1 and tonumber(orig) == nil then
                Window._translateCache[tl] = Window._translateCache[tl] or {}
                local cached = Window._translateCache[tl][orig]
                if cached then
                    obj.Text = cached
                else
                    local key = tl .. "\0" .. orig
                    if not trPendingByKey[key] then
                        trPendingByKey[key] = { obj }
                        table.insert(trQueue, { key = key, orig = orig, tl = tl })
                        ensureTranslateWorker()
                    else
                        table.insert(trPendingByKey[key], obj)
                    end
                end
            end
        else
            local orig = obj:GetAttribute("OrigText")
            if type(orig) == "string" then
                obj.Text = orig
            end
        end
    end
    local function applyAutoTranslate(enable)
        local root = ScreenGui or MainFrame or Topbar.Parent
        if not root then return nil end
        if not enable then
            table.clear(trQueue)
            table.clear(trPendingByKey)
        end
        local tl = getTargetLocale()
        for _, obj in ipairs(root:GetDescendants()) do
            translateOneObj(obj, enable, tl)
        end
        return tl
    end
    do
        local root = ScreenGui or MainFrame or Topbar.Parent
        if root then
            root.DescendantAdded:Connect(function(obj)
                if Window._autoTranslate then
                    task.defer(function()
                        if Window._autoTranslate then
                            translateOneObj(obj, true, getTargetLocale())
                        end
                    end)
                end
            end)
        end
    end
    TranslateBtn.MouseButton1Click:Connect(function()
        Window._autoTranslate = not Window._autoTranslate
        local on = Window._autoTranslate
        Tween(TrKnob, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {
            Position = on and UDim2.new(0, 20, 0.5, 0) or UDim2.new(0, 2, 0.5, 0)
        })
        Tween(TrTrack, 0.22, nil, nil, {BackgroundColor3 = on and Window._theme.Accent or Window._theme.Input})
        Tween(TrIcon, 0.22, nil, nil, {ImageColor3 = on and Window._theme.Accent or Window._theme.SubText})
        Tween(TrStroke, 0.22, nil, nil, {Color = on and Window._theme.Accent or Window._theme.Stroke})
        local tl = applyAutoTranslate(on)
        if Window.Notify then
            if on then
                if tl == "en" then
                    Window:Notify({Title = "Auto Translate", Content = "Detected locale is English (en). Change Roblox language to translate.", Type = "warning", Duration = 4})
                else
                    Window:Notify({Title = "Auto Translate", Content = string.format("Translating %d text(s) to: %s", #trQueue, tostring(tl)), Type = "info", Duration = 3})
                end
            else
                Window:Notify({Title = "Auto Translate", Content = "Restored original English UI.", Type = "info", Duration = 2.5})
            end
        end
    end)
    task.defer(function()
        if TitleLbl and TitleLbl.Parent and HideProfileBtn and HideProfileBtn.Parent then
            local titleW = math.max(TitleLbl.TextBounds.X, SubTitleLbl.TextBounds.X, 145)
            local xOff = 66 + math.clamp(titleW, 145, 220) + 16
            HideProfileBtn.Position = UDim2.new(0, xOff, 0.5, 0)
            if TranslateBtn and TranslateBtn.Parent then
                TranslateBtn.Position = UDim2.new(0, xOff + 80, 0.5, 0)
            end
        end
    end)

    local PillBar = Create("Frame", {
        AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.new(0, 276, 0, 36),
        Position = UDim2.new(1, -56, 0.5, 0), BackgroundColor3 = Window._theme.Sidebar, Parent = Topbar
    }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
    local PillBarStroke = Create("UIStroke", {Color = Window._theme.Stroke, Thickness = 1, Transparency = 0.35, Parent = PillBar})
    local PillHighlight = Create("Frame", {
        Size = UDim2.new(0, 88, 1, -6), Position = UDim2.new(0, 3, 0, 3),
        BackgroundColor3 = Window._theme.Accent, ZIndex = 1, Parent = PillBar
    }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})

    local CloseBtn = Create("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.new(0, 34, 0, 34),
        Position = UDim2.new(1, -16, 0.5, 0), BackgroundColor3 = Window._theme.Glass,
        Text = "", AutoButtonColor = false, Parent = Topbar
    })
    local _, CloseStroke = ApplyLiquidGlass(CloseBtn, 17)
    local CloseIcon = Create("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(0, 14, 0, 14),
        Position = UDim2.new(0.5, 0, 0.5, 0), BackgroundTransparency = 1,
        ImageColor3 = Window._theme.Text, Parent = CloseBtn
    })
    ApplyIcon(CloseIcon, "x")

    local ViewsHolder = Create("Frame", {Size = UDim2.new(1, 0, 1, -62), Position = UDim2.new(0, 0, 0, 62), BackgroundTransparency = 1, ZIndex = 2, Parent = MainFrame})
    local HomeView = Create("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Visible = true, Parent = ViewsHolder})
    local PagesView = Create("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Visible = false, Parent = ViewsHolder})
    local AboutView = Create("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Visible = false, Parent = ViewsHolder})

    local NavButtons = {}
    local navDefs = {{Id = "Home", Label = "Home", X = 3}, {Id = "Pages", Label = "Pages", X = 94}, {Id = "About", Label = "About", X = 185}}
    local curTopX = 3

    local function SwitchView(viewId)
        if Window._activeView == viewId then return end
        Window._activeView = viewId
        HomeView.Visible = (viewId == "Home")
        PagesView.Visible = (viewId == "Pages")
        AboutView.Visible = (viewId == "About")
        if viewId == "About" and Window._playQrEntrance then
            Window._playQrEntrance()
        end
        for _, def in ipairs(navDefs) do
            local btn = NavButtons[def.Id]
            if def.Id == viewId then
                local dist = math.abs(def.X - curTopX)
                local stretchW = math.min(130, 88 + dist * 0.28)
                local midX = math.min(curTopX, def.X)
                Tween(PillHighlight, 0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {
                    Position = UDim2.new(0, midX, 0, 3),
                    Size = UDim2.new(0, stretchW, 1, -6)
                })
                task.delay(0.11, function()
                    Tween(PillHighlight, 0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {
                        Position = UDim2.new(0, def.X, 0, 3),
                        Size = UDim2.new(0, 88, 1, -6)
                    })
                end)
                curTopX = def.X
                Tween(btn, 0.18, nil, nil, {TextColor3 = Color3.fromRGB(255, 255, 255)})
            else
                Tween(btn, 0.18, nil, nil, {TextColor3 = Window._theme.SubText})
            end
        end
    end

    for _, def in ipairs(navDefs) do
        local b = Create("TextButton", {
            Size = UDim2.new(0, 88, 1, 0), Position = UDim2.new(0, def.X, 0, 0),
            BackgroundTransparency = 1, FontFace = FontBold, Text = def.Label,
            TextSize = 13, TextColor3 = def.Id == "Home" and Color3.fromRGB(255, 255, 255) or Window._theme.SubText,
            ZIndex = 2, Parent = PillBar
        })
        b.MouseButton1Click:Connect(function() SwitchView(def.Id) end)
        NavButtons[def.Id] = b
    end

    -- HOME VIEW
    local HeroRow = Create("Frame", {
        Size = UDim2.new(1, -40, 0, 108), Position = UDim2.new(0, 20, 0, 6),
        BackgroundTransparency = 1, Parent = HomeView
    })

    local ProfileCard = Create("Frame", {
        Size = UDim2.new(0.6, -6, 1, 0), BackgroundColor3 = Window._theme.Card,
        ClipsDescendants = true, Parent = HeroRow
    }, {Create("UICorner", {CornerRadius = UDim.new(0, 16)})})
    local ProfileStroke = Create("UIStroke", {Color = Window._theme.Stroke, Thickness = 1.1, Transparency = 0.3, Parent = ProfileCard})
    local ProfileAccentGlow = Create("Frame", {
        Size = UDim2.new(0, 160, 0, 160), Position = UDim2.new(1, -90, 0, -70),
        BackgroundColor3 = Window._theme.Accent, BackgroundTransparency = 0.88, ZIndex = 0, Parent = ProfileCard
    }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})

    local AvatarFrame = Create("ImageLabel", {
        Size = UDim2.new(0, 62, 0, 62), Position = UDim2.new(0, 18, 0.5, -31),
        BackgroundColor3 = Window._theme.Input,
        Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", LocalPlayer.UserId),
        ZIndex = 2, Parent = ProfileCard
    }, {Create("UICorner", {CornerRadius = UDim.new(0, 14)})})
    local AvatarStroke = Create("UIStroke", {Color = Window._theme.Accent, Thickness = 1.6, Parent = AvatarFrame})

    local WelcomeSub = Create("TextLabel", {
        Size = UDim2.new(1, -106, 0, 14), Position = UDim2.new(0, 94, 0, 22),
        BackgroundTransparency = 1, FontFace = FontBold, Text = "WELCOME BACK",
        TextSize = 12, TextColor3 = Window._theme.Accent, TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 2, Parent = ProfileCard
    })
    local PlayerNameLbl = Create("TextLabel", {
        Size = UDim2.new(1, -106, 0, 24), Position = UDim2.new(0, 94, 0, 38),
        BackgroundTransparency = 1, FontFace = FontBold, Text = LocalPlayer.DisplayName,
        TextSize = 18, TextColor3 = Window._theme.Text, TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 2, Parent = ProfileCard
    })
    local placeNameStr = "Place " .. tostring(game.PlaceId)
    local GameMetaLbl = Create("TextLabel", {
        Size = UDim2.new(1, -106, 0, 16), Position = UDim2.new(0, 94, 0, 66),
        BackgroundTransparency = 1, FontFace = FontRegular,
        Text = string.format("@%s  •  %s", LocalPlayer.Name, placeNameStr),
        TextSize = 13, TextColor3 = Window._theme.SubText, TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 2, Parent = ProfileCard
    })
    task.spawn(function()
        local ok, info = pcall(function() return MarketplaceService:GetProductInfo(game.PlaceId) end)
        if ok and info and info.Name then
            placeNameStr = info.Name
            if Window._hideProfile then
                GameMetaLbl.Text = string.format("@••••••  •  %s", placeNameStr)
            else
                GameMetaLbl.Text = string.format("@%s  •  %s", LocalPlayer.Name, placeNameStr)
            end
        end
    end)

    local ProfileBlurOverlay = Create("Frame", {
        Name = "ProfileBlurOverlay",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Window._theme.Card,
        BackgroundTransparency = Window._hideProfile and 0.08 or 1,
        Visible = Window._hideProfile,
        ZIndex = 6,
        Parent = ProfileCard
    }, {
        Create("UICorner", {CornerRadius = UDim.new(0, 16)}),
        Create("UIGradient", {
            Rotation = 135,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(185, 185, 195))
            }),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.04),
                NumberSequenceKeypoint.new(0.5, 0.12),
                NumberSequenceKeypoint.new(1, 0.04)
            })
        })
    })
    local BlurBadge = Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.new(0, 184, 0, 44),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        BackgroundColor3 = Window._theme.Glass,
        BackgroundTransparency = Window._hideProfile and 0.15 or 1,
        ZIndex = 7,
        Parent = ProfileBlurOverlay
    }, {Create("UICorner", {CornerRadius = UDim.new(0, 12)})})
    local BlurBadgeStroke = Create("UIStroke", {
        Color = Window._theme.Accent,
        Thickness = 1.1,
        Transparency = Window._hideProfile and 0.35 or 1,
        Parent = BlurBadge
    })
    local BlurBadgeIcon = Create("ImageLabel", {
        AnchorPoint = Vector2.new(0, 0.5),
        Size = UDim2.new(0, 18, 0, 18),
        Position = UDim2.new(0, 14, 0.5, 0),
        BackgroundTransparency = 1,
        ImageColor3 = Window._theme.Accent,
        ImageTransparency = Window._hideProfile and 0 or 1,
        ZIndex = 8,
        Parent = BlurBadge
    })
    ApplyIcon(BlurBadgeIcon, "shield")
    local BlurBadgeTitle = Create("TextLabel", {
        Size = UDim2.new(1, -44, 0, 16),
        Position = UDim2.new(0, 40, 0, 7),
        BackgroundTransparency = 1,
        FontFace = FontBold,
        Text = "PROFILE HIDDEN",
        TextSize = 13,
        TextColor3 = Window._theme.Text,
        TextTransparency = Window._hideProfile and 0 or 1,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 8,
        Parent = BlurBadge
    })
    local BlurBadgeSub = Create("TextLabel", {
        Size = UDim2.new(1, -44, 0, 12),
        Position = UDim2.new(0, 40, 0, 24),
        BackgroundTransparency = 1,
        FontFace = FontRegular,
        Text = "Streamer mode active",
        TextSize = 11,
        TextColor3 = Window._theme.SubText,
        TextTransparency = Window._hideProfile and 0 or 1,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 8,
        Parent = BlurBadge
    })

    local hideToken = 0
    function Window:SetHideProfile(hidden)
        hidden = (hidden == true)
        Window._hideProfile = hidden
        hideToken += 1
        local myTok = hideToken
        local th = Window._theme

        Tween(HideKnob, 0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {
            Position = hidden and UDim2.new(0, 20, 0.5, 0) or UDim2.new(0, 2, 0.5, 0)
        })
        Tween(HideTrack, 0.2, nil, nil, {BackgroundColor3 = hidden and th.Accent or th.Input})
        Tween(HideProfileStroke, 0.2, nil, nil, {Color = hidden and th.Accent or th.Stroke})
        Tween(HideIcon, 0.2, nil, nil, {ImageColor3 = hidden and th.Accent or th.SubText})
        ApplyIcon(HideIcon, hidden and "shield" or "eye")

        if hidden then
            ProfileBlurOverlay.Visible = true
            AvatarFrame.ImageTransparency = 0.9
            AvatarStroke.Transparency = 0.78
            WelcomeSub.TextTransparency = 0.78
            PlayerNameLbl.Text = "••••••••"
            GameMetaLbl.Text = string.format("@••••••  •  %s", placeNameStr)
            Tween(ProfileBlurOverlay, 0.22, nil, nil, {BackgroundTransparency = 0.08})
            Tween(BlurBadge, 0.22, nil, nil, {BackgroundTransparency = 0.15})
            Tween(BlurBadgeStroke, 0.22, nil, nil, {Transparency = 0.35})
            Tween(BlurBadgeIcon, 0.22, nil, nil, {ImageTransparency = 0})
            Tween(BlurBadgeTitle, 0.22, nil, nil, {TextTransparency = 0})
            Tween(BlurBadgeSub, 0.22, nil, nil, {TextTransparency = 0})
        else
            AvatarFrame.ImageTransparency = 0
            AvatarStroke.Transparency = 0
            WelcomeSub.TextTransparency = 0
            PlayerNameLbl.Text = LocalPlayer.DisplayName
            GameMetaLbl.Text = string.format("@%s  •  %s", LocalPlayer.Name, placeNameStr)
            Tween(ProfileBlurOverlay, 0.2, nil, nil, {BackgroundTransparency = 1})
            Tween(BlurBadge, 0.18, nil, nil, {BackgroundTransparency = 1})
            Tween(BlurBadgeStroke, 0.18, nil, nil, {Transparency = 1})
            Tween(BlurBadgeIcon, 0.18, nil, nil, {ImageTransparency = 1})
            Tween(BlurBadgeTitle, 0.18, nil, nil, {TextTransparency = 1})
            Tween(BlurBadgeSub, 0.18, nil, nil, {TextTransparency = 1})
            task.delay(0.21, function()
                if hideToken == myTok and ProfileBlurOverlay.Parent then
                    ProfileBlurOverlay.Visible = false
                end
            end)
        end
    end

    if Window._hideProfile then
        AvatarFrame.ImageTransparency = 0.9
        AvatarStroke.Transparency = 0.78
        WelcomeSub.TextTransparency = 0.78
        PlayerNameLbl.Text = "••••••••"
        GameMetaLbl.Text = string.format("@••••••  •  %s", placeNameStr)
    end

    HideProfileBtn.MouseButton1Click:Connect(function()
        Window:SetHideProfile(not Window._hideProfile)
    end)

    local StatsCard = Create("Frame", {
        Size = UDim2.new(0.4, -6, 1, 0), Position = UDim2.new(0.6, 6, 0, 0),
        BackgroundColor3 = Window._theme.Card, Parent = HeroRow
    }, {Create("UICorner", {CornerRadius = UDim.new(0, 16)})})
    local StatsStroke = Create("UIStroke", {Color = Window._theme.Stroke, Thickness = 1.1, Transparency = 0.3, Parent = StatsCard})

    local StatsHeader = Create("TextLabel", {
        Size = UDim2.new(1, -28, 0, 16), Position = UDim2.new(0, 14, 0, 12),
        BackgroundTransparency = 1, FontFace = FontBold, Text = "LIVE TELEMETRY",
        TextSize = 12, TextColor3 = Window._theme.SubText, TextXAlignment = Enum.TextXAlignment.Left, Parent = StatsCard
    })
    local UptimeBadge = Create("TextLabel", {
        Size = UDim2.new(0, 64, 0, 18), Position = UDim2.new(1, -76, 0, 11),
        BackgroundColor3 = Window._theme.Input, FontFace = FontBold, Text = "00:00",
        TextSize = 12, TextColor3 = Window._theme.Accent, Parent = StatsCard
    }, {Create("UICorner", {CornerRadius = UDim.new(0, 6)})})

    local TelemetryGrid = Create("Frame", {
        Size = UDim2.new(1, -24, 0, 56), Position = UDim2.new(0, 12, 0, 38),
        BackgroundTransparency = 1, Parent = StatsCard
    }, {Create("UIGridLayout", {CellSize = UDim2.new(1 / 3, -5, 1, 0), CellPadding = UDim2.new(0, 7, 0, 0)})})

    local statBoxes = {}
    local function CreateMiniStat(label, initVal)
        local box = Create("Frame", {BackgroundColor3 = Window._theme.Input, Parent = TelemetryGrid}, {
            Create("UICorner", {CornerRadius = UDim.new(0, 10)})
        })
        local st = Create("UIStroke", {Color = Window._theme.Stroke, Thickness = 1, Transparency = 0.55, Parent = box})
        local vLbl = Create("TextLabel", {
            Size = UDim2.new(1, -8, 0, 22), Position = UDim2.new(0, 4, 0, 10),
            BackgroundTransparency = 1, FontFace = FontBold, Text = initVal,
            TextSize = 17, TextColor3 = Window._theme.Text, Parent = box
        })
        local kLbl = Create("TextLabel", {
            Size = UDim2.new(1, -8, 0, 14), Position = UDim2.new(0, 4, 0, 34),
            BackgroundTransparency = 1, FontFace = FontRegular, Text = label,
            TextSize = 11, TextColor3 = Window._theme.SubText, Parent = box
        })
        table.insert(statBoxes, {box = box, stroke = st, v = vLbl, k = kLbl})
        return vLbl
    end
    local FpsVal = CreateMiniStat("FPS", "60")
    local PingVal = CreateMiniStat("PING", "32ms")
    local PlrVal = CreateMiniStat("PLAYERS", tostring(#Players:GetPlayers()))

    local startClock = os.clock()
    task.spawn(function()
        while ScreenGui.Parent do
            local dt = RunService.RenderStepped:Wait()
            local fps = math.clamp(math.floor(1 / math.max(0.001, dt)), 1, 999)
            local elapsed = math.floor(os.clock() - startClock)
            FpsVal.Text = tostring(fps)
            UptimeBadge.Text = string.format("%02d:%02d", math.floor(elapsed / 60), elapsed % 60)
            PlrVal.Text = tostring(#Players:GetPlayers())
            local ok, ping = pcall(function() return math.floor(StatsService.Network.ServerStatsItem["Data Ping"]:GetValue()) end)
            if ok and ping then PingVal.Text = tostring(ping) .. "ms" end
            task.wait(0.75)
        end
    end)

    local HomeTabsBar = Create("Frame", {
        Size = UDim2.new(1, -40, 0, 44), Position = UDim2.new(0, 20, 0, 126),
        BackgroundColor3 = Window._theme.Sidebar, Parent = HomeView
    }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
    local HomeTabsStroke = Create("UIStroke", {Color = Window._theme.Stroke, Thickness = 1, Transparency = 0.35, Parent = HomeTabsBar})

    local HomePill = Create("Frame", {
        Size = UDim2.new(0.25, -8, 1, -8), Position = UDim2.new(0, 4, 0, 4),
        BackgroundColor3 = Window._theme.Accent, ZIndex = 1, Parent = HomeTabsBar
    }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})

    local HomePanel = Create("Frame", {
        Size = UDim2.new(1, -40, 1, -196), Position = UDim2.new(0, 20, 0, 180),
        BackgroundTransparency = 1, ClipsDescendants = true, Parent = HomeView
    })

    local homeTabDefs = {"Quick Launch", "Themes", "Server", "Updates"}
    local homeTabBtns = {}
    local curHomeIdx = 1
    local curHomeList = nil

    local function GetHomeTabData(idx)
        if idx == 1 then
            local rows = {}
            for _, tab in ipairs(Window._tabs) do
                table.insert(rows, {
                    Title = tab._title,
                    Sub = tab._desc,
                    Meta = "Open →",
                    Icon = tab._iconName,
                    Badge = tab._index == 1 and "Active" or nil,
                    Action = function()
                        tab._select()
                        SwitchView("Pages")
                    end
                })
            end
            if #rows == 0 then
                table.insert(rows, {Title = "No Tabs Added Yet", Sub = "Add tabs using Window:AddTab()", Meta = "Empty", Icon = "layers"})
            end
            return rows
        elseif idx == 2 then
            local rows = {}
            for _, tName in ipairs(ThemeOrder) do
                local th = Themes[tName]
                table.insert(rows, {
                    Title = th.Name,
                    Sub = th.Desc,
                    Meta = (Window._themeName == tName) and "Selected" or "Apply",
                    Icon = "palette",
                    TileColor = th.Accent,
                    TileColor2 = th.AccentLight,
                    Badge = (Window._themeName == tName) and "Current" or nil,
                    Action = function()
                        Window:SetTheme(tName)
                        Window:Notify({Title = "Theme Applied", Content = "Switched theme to " .. tName, Type = "success", Duration = 2.5})
                    end
                })
            end
            return rows
        elseif idx == 3 then
            return {
                {
                    Title = "Rejoin Current Server",
                    Sub = "Reconnect to this exact place instance immediately",
                    Meta = "Action",
                    Icon = "refresh-cw",
                    Action = function()
                        Window:Notify({Title = "Server", Content = "Rejoining server...", Type = "info"})
                        pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer) end)
                    end
                },
                {
                    Title = "Copy Server Job ID",
                    Sub = tostring(game.JobId ~= "" and game.JobId or "Local Studio Session"),
                    Meta = "Copy",
                    Icon = "copy",
                    Action = function()
                        pcall(function() if setclipboard then setclipboard(tostring(game.JobId)) end end)
                        Window:Notify({Title = "Copied", Content = "Server Job ID copied to clipboard!", Type = "success"})
                    end
                },
                {
                    Title = "Server Status",
                    Sub = string.format("Place ID: %d  •  Active Players: %d", game.PlaceId, #Players:GetPlayers()),
                    Meta = "Online",
                    Icon = "server",
                    Badge = "LIVE"
                }
            }
        else
            return {
                {Title = TitleText .. " 2026", Sub = "DEV: " .. DevName .. " — Blox Fruit & Heavyweight Fishing Engine", Meta = "Latest", Icon = "rocket", Badge = "NEW"},
                {Title = "Real QR Code Share", Sub = "Scannable QR card for " .. string.gsub(WebsiteUrl, "^https?://", ""), Meta = "About", Icon = "globe"},
                {Title = "Liquid Glass Controls", Sub = "Polished morphing slider (circle → pill) and Goldman font", Meta = "Core", Icon = "sparkles"}
            }
        end
    end

    local function BuildHomeList(idx)
        local th = Window._theme
        local scroll = Create("ScrollingFrame", {
            Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0,
            ScrollBarThickness = 2, ScrollBarImageColor3 = th.Accent,
            AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(0, 0, 0, 0)
        }, {
            Create("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}),
            Create("UIPadding", {PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 6)})
        })

        local rows = GetHomeTabData(idx)
        local rowWrappers = {}
        for k, item in ipairs(rows) do
            local slot = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 62), BackgroundTransparency = 1,
                LayoutOrder = k, Parent = scroll
            })
            local row = Create("TextButton", {
                Size = UDim2.new(1, 0, 1, 0), Position = UDim2.new(0, 0, 0, 0),
                BackgroundColor3 = th.Card, Text = "", AutoButtonColor = false, Parent = slot
            })
            ApplyLiquidGlass(row, 14, th.Stroke, 0.38)

            local tile = Create("Frame", {
                AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.new(0, 42, 0, 42),
                Position = UDim2.new(0, 10, 0.5, 0), BackgroundColor3 = item.TileColor or th.Accent,
                Parent = row
            }, {
                Create("UICorner", {CornerRadius = UDim.new(0, 11)}),
                Create("UIGradient", {Rotation = 135, Color = ColorSequence.new(item.TileColor or th.Accent, item.TileColor2 or th.AccentLight)})
            })
            local tileIc = Create("ImageLabel", {
                AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(0, 20, 0, 20),
                Position = UDim2.new(0.5, 0, 0.5, 0), BackgroundTransparency = 1,
                ImageColor3 = Color3.fromRGB(255, 255, 255), Parent = tile
            })
            ApplyIcon(tileIc, item.Icon or "sparkles")

            local titleText = item.Title
            if item.Badge then
                titleText = string.format('%s  <font color="#%s">[%s]</font>', item.Title, th.Accent:ToHex(), item.Badge)
            end
            Create("TextLabel", {
                Size = UDim2.new(1, -146, 0, 20), Position = UDim2.new(0, 64, 0, 12),
                BackgroundTransparency = 1, FontFace = FontBold, RichText = true,
                Text = titleText, TextSize = 15, TextColor3 = th.Text,
                TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = row
            })
            Create("TextLabel", {
                Size = UDim2.new(1, -146, 0, 16), Position = UDim2.new(0, 64, 0, 34),
                BackgroundTransparency = 1, FontFace = FontRegular, Text = item.Sub or "",
                TextSize = 12, TextColor3 = th.SubText, TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd, Parent = row
            })
            Create("TextLabel", {
                Size = UDim2.new(0, 74, 1, 0), Position = UDim2.new(1, -86, 0, 0),
                BackgroundTransparency = 1, FontFace = FontBold, Text = item.Meta or "",
                TextSize = 13, TextColor3 = th.Accent, TextXAlignment = Enum.TextXAlignment.Right, Parent = row
            })

            row.MouseEnter:Connect(function() Tween(row, 0.14, nil, nil, {BackgroundColor3 = Window._theme.GlassHover}) end)
            row.MouseLeave:Connect(function() Tween(row, 0.14, nil, nil, {BackgroundColor3 = Window._theme.Card}) end)
            if item.Action then
                row.MouseButton1Click:Connect(function() task.spawn(item.Action) end)
            end
            table.insert(rowWrappers, row)
        end
        return scroll, rowWrappers
    end

    local function SelectHomeTab(idx, instant)
        if idx == curHomeIdx and curHomeList and not instant then return end
        local dir = (idx >= curHomeIdx) and 1 or -1
        local prevIdx = curHomeIdx
        curHomeIdx = idx

        local nTabs = #homeTabDefs
        local targetScaleX = (idx - 1) / nTabs
        local prevScaleX = (prevIdx - 1) / nTabs
        local pillWidthScale = 1 / nTabs

        if instant then
            HomePill.Position = UDim2.new(targetScaleX, 4, 0, 4)
            HomePill.Size = UDim2.new(pillWidthScale, -8, 1, -8)
        else
            local spanScale = math.abs(targetScaleX - prevScaleX) + pillWidthScale
            local stretchScale = math.min(spanScale, pillWidthScale * 1.65)
            local stretchPos = (dir == 1) and prevScaleX or targetScaleX
            Tween(HomePill, 0.13, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {
                Position = UDim2.new(stretchPos, 4, 0, 4),
                Size = UDim2.new(stretchScale, -8, 1, -8)
            })
            task.delay(0.12, function()
                Tween(HomePill, 0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {
                    Position = UDim2.new(targetScaleX, 4, 0, 4),
                    Size = UDim2.new(pillWidthScale, -8, 1, -8)
                })
            end)
        end

        for i, btn in ipairs(homeTabBtns) do
            Tween(btn, 0.2, nil, nil, {TextColor3 = (i == idx) and Color3.fromRGB(255, 255, 255) or Window._theme.SubText})
        end

        local oldList = curHomeList
        local nextList, nextRows = BuildHomeList(idx)
        curHomeList = nextList
        nextList.Parent = HomePanel

        if not oldList or instant then
            if oldList then oldList:Destroy() end
            return
        end

        for k, row in ipairs(nextRows) do
            row.Position = UDim2.new(0, dir * 180, 0, 0)
            row.BackgroundTransparency = 1
            task.delay((k - 1) * 0.045, function()
                if row and row.Parent then
                    Tween(row, 0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {
                        Position = UDim2.new(0, 0, 0, 0),
                        BackgroundTransparency = 0
                    })
                end
            end)
        end

        for _, slot in ipairs(oldList:GetChildren()) do
            if slot:IsA("Frame") then
                local r = slot:FindFirstChildOfClass("TextButton")
                if r then
                    Tween(r, 0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.In, {
                        Position = UDim2.new(0, -dir * 140, 0, 0),
                        BackgroundTransparency = 1
                    })
                end
            end
        end
        task.delay(0.28, function()
            if oldList and oldList.Parent then oldList:Destroy() end
        end)
    end

    for i, label in ipairs(homeTabDefs) do
        local btn = Create("TextButton", {
            Size = UDim2.new(1 / #homeTabDefs, 0, 1, 0),
            Position = UDim2.new((i - 1) / #homeTabDefs, 0, 0, 0),
            BackgroundTransparency = 1, FontFace = FontBold, Text = label,
            TextSize = 13, TextColor3 = (i == 1) and Color3.fromRGB(255, 255, 255) or Window._theme.SubText,
            ZIndex = 2, Parent = HomeTabsBar
        })
        btn.MouseButton1Click:Connect(function() SelectHomeTab(i, false) end)
        table.insert(homeTabBtns, btn)
    end

    Window._refreshHome = function()
        SelectHomeTab(curHomeIdx, true)
    end

    -- PAGES VIEW
    local Sidebar = Create("Frame", {
        Size = UDim2.new(0, 170, 1, -24), Position = UDim2.new(0, 18, 0, 8),
        BackgroundColor3 = Window._theme.Sidebar, ClipsDescendants = false, ZIndex = 4, Parent = PagesView
    }, {Create("UICorner", {CornerRadius = UDim.new(0, 14)})})
    local SidebarStroke = Create("UIStroke", {Color = Window._theme.Stroke, Thickness = 1, Transparency = 0.35, Parent = Sidebar})

    local CollapseBtn = Create("TextButton", {
        AnchorPoint = Vector2.new(0.5, 0), Size = UDim2.new(0, 24, 0, 24),
        Position = UDim2.new(1, 0, 0, 16), BackgroundColor3 = Window._theme.Glass,
        Text = "", AutoButtonColor = false, ZIndex = 8, Parent = Sidebar
    })
    ApplyLiquidGlass(CollapseBtn, 12)
    local CollapseIcon = Create("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(0, 12, 0, 12),
        Position = UDim2.new(0.5, 0, 0.5, 0), BackgroundTransparency = 1,
        ImageColor3 = Window._theme.Text, ZIndex = 9, Parent = CollapseBtn
    })
    ApplyIcon(CollapseIcon, "chevron-left")

    local TabScroll = Create("ScrollingFrame", {
        Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0,
        ScrollBarThickness = 0, ClipsDescendants = true, AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(0, 0, 0, 0), Parent = Sidebar
    })
    local ActivePill = Create("Frame", {
        Size = UDim2.new(1, -16, 0, 38), Position = UDim2.new(0, 8, 0, 10),
        BackgroundColor3 = Window._theme.AccentDark, BackgroundTransparency = 0.25, ZIndex = 1, Parent = TabScroll
    }, {Create("UICorner", {CornerRadius = UDim.new(0, 10)})})
    local ActivePillStroke = Create("UIStroke", {Color = Window._theme.Accent, Thickness = 1, Transparency = 0.45, Parent = ActivePill})

    local TabList = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1, ZIndex = 2, Parent = TabScroll
    }, {
        Create("UIListLayout", {Padding = UDim.new(0, 6), HorizontalAlignment = Enum.HorizontalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder}),
        Create("UIPadding", {PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10)})
    })

    local SearchBar = Create("Frame", {
        Size = UDim2.new(1, -222, 0, 34), Position = UDim2.new(0, 206, 0, 8),
        BackgroundColor3 = Window._theme.Input, Parent = PagesView
    }, {Create("UICorner", {CornerRadius = UDim.new(0, 10)})})
    local SearchStroke = Create("UIStroke", {Color = Window._theme.Stroke, Thickness = 1, Transparency = 0.4, Parent = SearchBar})
    local SearchIcon = Create("ImageLabel", {
        Size = UDim2.new(0, 14, 0, 14), Position = UDim2.new(0, 10, 0.5, -7),
        BackgroundTransparency = 1, ImageColor3 = Window._theme.SubText, Parent = SearchBar
    })
    ApplyIcon(SearchIcon, "search")
    local SearchInput = Create("TextBox", {
        Size = UDim2.new(1, -34, 1, 0), Position = UDim2.new(0, 30, 0, 0),
        BackgroundTransparency = 1, FontFace = FontRegular, PlaceholderText = "Search features...",
        PlaceholderColor3 = Window._theme.SubText, Text = "", TextSize = 13, TextColor3 = Window._theme.Text,
        TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false, Parent = SearchBar
    })

    local PageHolder = Create("Frame", {
        Size = UDim2.new(1, -216, 1, -66), Position = UDim2.new(0, 202, 0, 50),
        BackgroundTransparency = 1, ClipsDescendants = true, Parent = PagesView
    })

    CollapseBtn.MouseButton1Click:Connect(function()
        Window._railMode = not Window._railMode
        local rail = Window._railMode
        Tween(Sidebar, 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {Size = UDim2.new(0, rail and 58 or 170, 1, -24)})
        Tween(CollapseIcon, 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {Rotation = rail and 180 or 0})
        Tween(SearchBar, 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {
            Position = UDim2.new(0, rail and 94 or 206, 0, 8),
            Size = UDim2.new(1, rail and -110 or -222, 0, 34)
        })
        Tween(PageHolder, 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {
            Position = UDim2.new(0, rail and 90 or 202, 0, 50),
            Size = UDim2.new(1, rail and -104 or -216, 1, -66)
        })
        for _, tab in ipairs(Window._tabs) do
            Tween(tab._lbl, 0.2, nil, nil, {TextTransparency = rail and 1 or 0})
        end
    end)

    -- ABOUT VIEW: PROFILE CARD + REAL QR CODE (#478)
    local AboutCard = Create("Frame", {
        Size = UDim2.new(0.59, -24, 1, -24),
        Position = UDim2.new(0, 20, 0, 8),
        BackgroundColor3 = Window._theme.Card,
        ClipsDescendants = true,
        Parent = AboutView
    }, {Create("UICorner", {CornerRadius = UDim.new(0, 18)})})
    local AboutStroke = Create("UIStroke", {Color = Window._theme.Stroke, Thickness = 1.2, Transparency = 0.25, Parent = AboutCard})

    local AboutBanner = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 82),
        BackgroundColor3 = Window._theme.Accent,
        BorderSizePixel = 0,
        Parent = AboutCard
    })
    local AboutBannerGrad = Create("UIGradient", {
        Rotation = 90,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Window._theme.Accent),
            ColorSequenceKeypoint.new(1, Window._theme.Card)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.45),
            NumberSequenceKeypoint.new(1, 0)
        }),
        Parent = AboutBanner
    })

    local AboutLogoWrap = Create("Frame", {
        Size = UDim2.new(0, 74, 0, 74),
        Position = UDim2.new(0, 18, 0, 34),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        ClipsDescendants = true,
        ZIndex = 3,
        Parent = AboutCard
    }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
    local AboutLogoRing = Create("UIStroke", {Color = Window._theme.Card, Thickness = 4, Parent = AboutLogoWrap})
    local AboutLogoImg = Create("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = LogoSource ~= "" and UDim2.new(0.92, 0, 0.92, 0) or UDim2.new(0, 34, 0, 34),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        BackgroundTransparency = 1,
        ImageColor3 = LogoSource ~= "" and Color3.fromRGB(255, 255, 255) or Window._theme.Accent,
        ScaleType = Enum.ScaleType.Fit,
        ZIndex = 4,
        Parent = AboutLogoWrap
    })
    ApplyCustomLogo(AboutLogoImg, LogoSource, "sparkles")

    local DevNameLbl = Create("TextLabel", {
        Size = UDim2.new(1, -36, 0, 26),
        Position = UDim2.new(0, 18, 0, 114),
        BackgroundTransparency = 1, FontFace = FontBold,
        Text = DevName, TextSize = 22, TextColor3 = Window._theme.Text,
        TextXAlignment = Enum.TextXAlignment.Left, Parent = AboutCard
    })
    local DevRoleLbl = Create("TextLabel", {
        Size = UDim2.new(1, -36, 0, 16),
        Position = UDim2.new(0, 18, 0, 141),
        BackgroundTransparency = 1, FontFace = FontRegular,
        Text = DevRole,
        TextSize = 13, TextColor3 = Window._theme.SubText,
        TextXAlignment = Enum.TextXAlignment.Left, Parent = AboutCard
    })

    local GameTagsRow = Create("Frame", {
        Size = UDim2.new(1, -36, 0, 28),
        Position = UDim2.new(0, 18, 0, 166),
        BackgroundTransparency = 1,
        Parent = AboutCard
    }, {Create("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 7), VerticalAlignment = Enum.VerticalAlignment.Center})})

    local gameTagPills = {}
    for _, gName in ipairs(SupportedGames) do
        local isComing = string.find(string.lower(gName), "soon") ~= nil
        local pill = Create("TextButton", {
            Size = UDim2.new(0, 0, 0, 26),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = isComing and Window._theme.Input or Window._theme.Glass,
            FontFace = FontBold,
            Text = gName,
            TextSize = 12,
            TextColor3 = isComing and Window._theme.SubText or Window._theme.Text,
            AutoButtonColor = false,
            Parent = GameTagsRow
        }, {
            Create("UICorner", {CornerRadius = UDim.new(1, 0)}),
            Create("UIPadding", {PaddingLeft = UDim.new(0, 11), PaddingRight = UDim.new(0, 11)})
        })
        local st = Create("UIStroke", {
            Color = isComing and Window._theme.Stroke or Window._theme.Accent,
            Thickness = 1,
            Transparency = isComing and 0.55 or 0.45,
            Parent = pill
        })
        pill.MouseButton1Click:Connect(function()
            Window:Notify({
                Title = gName,
                Content = isComing and "Các tựa game tiếp theo sẽ sớm được cập nhật!" or (TitleText .. " hỗ trợ full tính năng mượt mà cho " .. gName .. "!"),
                Type = isComing and "info" or "success",
                Duration = 2.5
            })
        end)
        table.insert(gameTagPills, {btn = pill, stroke = st, isComing = isComing})
    end

    local BioBox = Create("Frame", {
        Size = UDim2.new(1, -36, 0, 94),
        Position = UDim2.new(0, 18, 0, 204),
        BackgroundColor3 = Window._theme.Input,
        Parent = AboutCard
    }, {Create("UICorner", {CornerRadius = UDim.new(0, 14)})})
    local BioStroke = Create("UIStroke", {Color = Window._theme.Stroke, Thickness = 1, Transparency = 0.45, Parent = BioBox})

    local BioHeader = Create("TextLabel", {
        Size = UDim2.new(1, -24, 0, 16),
        Position = UDim2.new(0, 14, 0, 10),
        BackgroundTransparency = 1, FontFace = FontBold,
        Text = "GIỚI THIỆU", TextSize = 12, TextColor3 = Window._theme.Accent,
        TextXAlignment = Enum.TextXAlignment.Left, Parent = BioBox
    })
    local BioText = Create("TextLabel", {
        Size = UDim2.new(1, -28, 1, -34),
        Position = UDim2.new(0, 14, 0, 28),
        BackgroundTransparency = 1, FontFace = FontRegular,
        Text = BioContent,
        TextSize = 13, TextColor3 = Window._theme.Text,
        TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top, Parent = BioBox
    })

    local DiscordUrl = "https://discord.gg/BWME8cwypr"
    local DiscordRow = Create("TextButton", {
        Size = UDim2.new(1, -36, 0, 40),
        Position = UDim2.new(0, 18, 1, -100),
        BackgroundColor3 = Window._theme.Glass,
        Text = "", AutoButtonColor = false, Parent = AboutCard
    })
    local _, DiscordRowStroke = ApplyLiquidGlass(DiscordRow, 12, Window._theme.AccentLight, 0.55)
    local DiscordIcon = Create("ImageLabel", {
        Size = UDim2.new(0, 18, 0, 18), Position = UDim2.new(0, 14, 0.5, -9),
        BackgroundTransparency = 1, ImageColor3 = Window._theme.Accent, Parent = DiscordRow
    })
    ApplyIcon(DiscordIcon, "message-circle")
    local DiscordLbl = Create("TextLabel", {
        Size = UDim2.new(0, 90, 1, 0), Position = UDim2.new(0, 40, 0, 0),
        BackgroundTransparency = 1, FontFace = FontBold, Text = "Discord",
        TextSize = 14, TextColor3 = Window._theme.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = DiscordRow
    })
    local DiscordUrlLbl = Create("TextLabel", {
        Size = UDim2.new(1, -142, 1, 0), Position = UDim2.new(0, 128, 0, 0),
        BackgroundTransparency = 1, FontFace = FontRegular,
        Text = "discord.gg/BWME8cwypr",
        TextSize = 13, TextColor3 = Window._theme.SubText,
        TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd, Parent = DiscordRow
    })
    DiscordRow.MouseEnter:Connect(function() Tween(DiscordRow, 0.14, nil, nil, {BackgroundColor3 = Window._theme.GlassHover}) end)
    DiscordRow.MouseLeave:Connect(function() Tween(DiscordRow, 0.14, nil, nil, {BackgroundColor3 = Window._theme.Glass}) end)
    DiscordRow.MouseButton1Click:Connect(function()
        pcall(function() if setclipboard then setclipboard(DiscordUrl) end end)
        Window:Notify({Title = "Discord Copied", Content = DiscordUrl, Type = "success", Duration = 2.5})
    end)

    local WebRow = Create("TextButton", {
        Size = UDim2.new(1, -36, 0, 40),
        Position = UDim2.new(0, 18, 1, -54),
        BackgroundColor3 = Window._theme.Glass,
        Text = "", AutoButtonColor = false, Parent = AboutCard
    })
    local _, WebRowStroke = ApplyLiquidGlass(WebRow, 12, Window._theme.AccentLight, 0.55)
    local WebIcon = Create("ImageLabel", {
        Size = UDim2.new(0, 18, 0, 18), Position = UDim2.new(0, 14, 0.5, -9),
        BackgroundTransparency = 1, ImageColor3 = Window._theme.Accent, Parent = WebRow
    })
    ApplyIcon(WebIcon, "globe")
    local WebLbl = Create("TextLabel", {
        Size = UDim2.new(0, 90, 1, 0), Position = UDim2.new(0, 40, 0, 0),
        BackgroundTransparency = 1, FontFace = FontBold, Text = "Website",
        TextSize = 14, TextColor3 = Window._theme.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = WebRow
    })
    local WebUrlLbl = Create("TextLabel", {
        Size = UDim2.new(1, -142, 1, 0), Position = UDim2.new(0, 128, 0, 0),
        BackgroundTransparency = 1, FontFace = FontRegular,
        Text = string.gsub(WebsiteUrl, "^https?://", ""),
        TextSize = 13, TextColor3 = Window._theme.SubText,
        TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd, Parent = WebRow
    })
    WebRow.MouseEnter:Connect(function() Tween(WebRow, 0.14, nil, nil, {BackgroundColor3 = Window._theme.GlassHover}) end)
    WebRow.MouseLeave:Connect(function() Tween(WebRow, 0.14, nil, nil, {BackgroundColor3 = Window._theme.Glass}) end)
    WebRow.MouseButton1Click:Connect(function()
        pcall(function() if setclipboard then setclipboard(WebsiteUrl) end end)
        Window:Notify({Title = "Website Copied", Content = WebsiteUrl, Type = "success", Duration = 2.5})
    end)

    -- QR CODE SHARE CARD (#478)
    local QrCard = Create("Frame", {
        Size = UDim2.new(0.41, -24, 1, -24),
        Position = UDim2.new(0.59, 4, 0, 8),
        BackgroundColor3 = Window._theme.Card,
        Parent = AboutView
    }, {Create("UICorner", {CornerRadius = UDim.new(0, 18)})})
    local QrCardStroke = Create("UIStroke", {Color = Window._theme.Stroke, Thickness = 1.2, Transparency = 0.25, Parent = QrCard})

    local QrHeaderLbl = Create("TextLabel", {
        Size = UDim2.new(1, -24, 0, 18), Position = UDim2.new(0, 12, 0, 18),
        BackgroundTransparency = 1, FontFace = FontBold, Text = "QR CODE SHARE",
        TextSize = 13, TextColor3 = Window._theme.Accent, Parent = QrCard
    })
    local QrSubLbl = Create("TextLabel", {
        Size = UDim2.new(1, -24, 0, 14), Position = UDim2.new(0, 12, 0, 36),
        BackgroundTransparency = 1, FontFace = FontRegular, Text = "Scan with phone camera to open",
        TextSize = 12, TextColor3 = Window._theme.SubText, Parent = QrCard
    })

    local QrStage = Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0),
        Size = UDim2.new(0, 178, 0, 178),
        Position = UDim2.new(0.5, 0, 0, 68),
        BackgroundTransparency = 1,
        Parent = QrCard
    })

    local BracketHolder = Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        BackgroundTransparency = 1,
        ZIndex = 4,
        Parent = QrStage
    })
    local BracketScale = Create("UIScale", {Scale = 1.14, Parent = BracketHolder})
    local bracketBars = {}
    local function MakeCornerBracket(xScale, yScale, xOff, yOff, hDir, vDir)
        local hBar = Create("Frame", {
            Size = UDim2.new(0, 20, 0, 3),
            Position = UDim2.new(xScale, xOff, yScale, yOff),
            AnchorPoint = Vector2.new(hDir, vDir),
            BackgroundColor3 = Window._theme.Accent,
            BackgroundTransparency = 1,
            BorderSizePixel = 0, ZIndex = 5, Parent = BracketHolder
        }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
        local vBar = Create("Frame", {
            Size = UDim2.new(0, 3, 0, 20),
            Position = UDim2.new(xScale, xOff, yScale, yOff),
            AnchorPoint = Vector2.new(hDir, vDir),
            BackgroundColor3 = Window._theme.Accent,
            BackgroundTransparency = 1,
            BorderSizePixel = 0, ZIndex = 5, Parent = BracketHolder
        }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
        table.insert(bracketBars, hBar)
        table.insert(bracketBars, vBar)
    end
    MakeCornerBracket(0, 0, 0, 0, 0, 0)
    MakeCornerBracket(1, 0, 0, 0, 1, 0)
    MakeCornerBracket(0, 1, 0, 0, 0, 1)
    MakeCornerBracket(1, 1, 0, 0, 1, 1)

    local QrWhiteBox = Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.new(0, 158, 0, 158),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        ClipsDescendants = true,
        ZIndex = 2,
        Parent = QrStage
    }, {Create("UICorner", {CornerRadius = UDim.new(0, 14)})})

    local qrEyes = {}
    task.spawn(function()
        local ok, n, M = pcall(GenerateQRMatrix, WebsiteUrl)
        if not ok or not n then return end
        local pad = 2
        local W = n + pad * 2
        local function inFinder(x, y)
            return (x < 7 and y < 7) or (x >= n - 7 and y < 7) or (x < 7 and y >= n - 7)
        end
        local darkCol = Color3.fromRGB(20, 20, 26)
        for y = 0, n - 1 do
            local x = 0
            while x < n do
                if M[y][x] and not inFinder(x, y) then
                    local xStart = x
                    while x < n and M[y][x] and not inFinder(x, y) do x += 1 end
                    local runLen = x - xStart
                    Create("Frame", {
                        Position = UDim2.fromScale((xStart + pad) / W, (y + pad) / W),
                        Size = UDim2.fromScale(runLen / W + 0.002, 1 / W + 0.002),
                        BackgroundColor3 = darkCol,
                        BorderSizePixel = 0,
                        ZIndex = 3,
                        Parent = QrWhiteBox
                    })
                else
                    x += 1
                end
            end
        end
        for _, c in ipairs({{0, 0}, {n - 7, 0}, {0, n - 7}}) do
            local fx, fy = c[1] + pad, c[2] + pad
            local outer = Create("Frame", {
                Position = UDim2.fromScale(fx / W, fy / W),
                Size = UDim2.fromScale(7 / W, 7 / W),
                BackgroundColor3 = darkCol, BorderSizePixel = 0, ZIndex = 3, Parent = QrWhiteBox
            }, {Create("UICorner", {CornerRadius = UDim.new(0, 5)})})
            local mid = Create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(5 / 7, 5 / 7),
                BackgroundColor3 = Color3.fromRGB(255, 255, 255), BorderSizePixel = 0, ZIndex = 4, Parent = outer
            }, {Create("UICorner", {CornerRadius = UDim.new(0, 3)})})
            local eye = Create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(3 / 5, 3 / 5),
                BackgroundColor3 = Window._theme.Accent, BorderSizePixel = 0, ZIndex = 5, Parent = mid
            }, {Create("UICorner", {CornerRadius = UDim.new(0, 2)})})
            table.insert(qrEyes, eye)
        end
    end)

    local ScanBeam = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 36),
        Position = UDim2.new(0, 0, 0, -36),
        BackgroundColor3 = Window._theme.Accent,
        BackgroundTransparency = 0.65,
        BorderSizePixel = 0,
        ZIndex = 6,
        Parent = QrWhiteBox
    }, {
        Create("UIGradient", {
            Rotation = 90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.75, 0.55),
                NumberSequenceKeypoint.new(1, 0.1)
            })
        })
    })
    local ScanLine = Create("Frame", {
        Size = UDim2.new(0.88, 0, 0, 2),
        Position = UDim2.new(0.06, 0, 1, -2),
        BackgroundColor3 = Window._theme.Accent,
        BorderSizePixel = 0,
        ZIndex = 7,
        Parent = ScanBeam
    }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})

    task.spawn(function()
        while ScreenGui.Parent do
            if AboutView.Visible and not Window._minimized then
                ScanBeam.Position = UDim2.new(0, 0, 0, -36)
                Tween(ScanBeam, 1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, {Position = UDim2.new(0, 0, 1, 0)})
            end
            task.wait(3.2)
        end
    end)

    Window._playQrEntrance = function()
        BracketScale.Scale = 1.14
        for _, bar in ipairs(bracketBars) do bar.BackgroundTransparency = 1 end
        Tween(BracketScale, 0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Scale = 1})
        for _, bar in ipairs(bracketBars) do
            Tween(bar, 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {BackgroundTransparency = 0})
        end
    end

    local QrUrlLbl = Create("TextLabel", {
        Size = UDim2.new(1, -28, 0, 18), Position = UDim2.new(0, 14, 0, 264),
        BackgroundTransparency = 1, FontFace = FontRegular,
        Text = string.gsub(WebsiteUrl, "^https?://", ""),
        TextSize = 13, TextColor3 = Window._theme.SubText,
        TextTruncate = Enum.TextTruncate.AtEnd, Parent = QrCard
    })

    local CopyBtn = Create("TextButton", {
        Size = UDim2.new(1, -32, 0, 42),
        Position = UDim2.new(0, 16, 1, -58),
        BackgroundColor3 = Window._theme.Glass,
        Text = "", AutoButtonColor = false, Parent = QrCard
    })
    local _, CopyBtnStroke = ApplyLiquidGlass(CopyBtn, 12, Window._theme.Accent, 0.4)
    local CopyBtnScale = Create("UIScale", {Scale = 1, Parent = CopyBtn})

    local CopyIcon = Create("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(0, 15, 0, 15),
        Position = UDim2.new(0.5, -38, 0.5, 0), BackgroundTransparency = 1,
        ImageColor3 = Window._theme.Text, Parent = CopyBtn
    })
    ApplyIcon(CopyIcon, "link")
    local CopyLbl = Create("TextLabel", {
        Size = UDim2.new(1, 0, 1, 0), Position = UDim2.new(0, 10, 0, 0),
        BackgroundTransparency = 1, FontFace = FontBold, Text = "Copy link",
        TextSize = 14, TextColor3 = Window._theme.Text, Parent = CopyBtn
    })

    local copyResetToken = 0
    CopyBtn.MouseButton1Click:Connect(function()
        pcall(function() if setclipboard then setclipboard(WebsiteUrl) end end)
        copyResetToken += 1
        local myTok = copyResetToken
        Tween(CopyBtnScale, 0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {Scale = 0.95})
        task.delay(0.12, function()
            Tween(CopyBtnScale, 0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Scale = 1})
        end)
        Tween(CopyBtn, 0.25, nil, nil, {BackgroundColor3 = StatusColors.Mint})
        Tween(CopyBtnStroke, 0.25, nil, nil, {Color = StatusColors.Mint})
        ApplyIcon(CopyIcon, "check")
        CopyIcon.ImageColor3 = Color3.fromRGB(10, 12, 16)
        CopyLbl.TextColor3 = Color3.fromRGB(10, 12, 16)
        CopyLbl.Text = "Copied"
        Window:Notify({Title = "Link Copied", Content = "Copied " .. WebsiteUrl, Type = "success", Duration = 2.2})
        task.delay(2.2, function()
            if copyResetToken == myTok and CopyBtn.Parent then
                Tween(CopyBtn, 0.25, nil, nil, {BackgroundColor3 = Window._theme.Glass})
                Tween(CopyBtnStroke, 0.25, nil, nil, {Color = Window._theme.Accent})
                ApplyIcon(CopyIcon, "link")
                CopyIcon.ImageColor3 = Window._theme.Text
                CopyLbl.TextColor3 = Window._theme.Text
                CopyLbl.Text = "Copy link"
            end
        end)
    end)

    local function ApplySearchFilter()
        local query = string.lower(SearchInput.Text or "")
        local tab = Window._activeTab
        if not tab then return end
        for _, child in ipairs(tab._page:GetChildren()) do
            if child:IsA("GuiObject") and child:GetAttribute("SearchKey") then
                child.Visible = (query == "") or (string.find(string.lower(child:GetAttribute("SearchKey")), query, 1, true) ~= nil)
            end
        end
    end
    SearchInput:GetPropertyChangedSignal("Text"):Connect(ApplySearchFilter)

    -- MOBILE / FLOATING TOGGLE BUBBLE
    local ToggleBubble = Create("TextButton", {
        Name = "MobileToggleBubble",
        Size = UDim2.fromOffset(BubbleSize, BubbleSize),
        Position = BubbleInitPos,
        BackgroundColor3 = Window._theme.Card,
        Text = "",
        AutoButtonColor = false,
        Visible = MobileBubbleEnabled and BubbleAlwaysVisible,
        ZIndex = 40,
        Parent = ScreenGui
    })
    local _, BubbleStroke = ApplyLiquidGlass(ToggleBubble, math.floor(BubbleSize / 2), Window._theme.Accent, 0.2)
    local BubbleScale = Create("UIScale", {Scale = 1, Parent = ToggleBubble})
    local BubbleIcon = Create("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = LogoSource ~= "" and UDim2.new(0.68, 0, 0.68, 0) or UDim2.new(0, math.floor(BubbleSize * 0.44), 0, math.floor(BubbleSize * 0.44)),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        BackgroundTransparency = 1,
        ImageColor3 = LogoSource ~= "" and Color3.fromRGB(255, 255, 255) or Window._theme.Accent,
        ScaleType = Enum.ScaleType.Fit,
        ZIndex = 42,
        Parent = ToggleBubble
    })
    ApplyCustomLogo(BubbleIcon, LogoSource, "sparkles")

    local BubbleDot = Create("Frame", {
        AnchorPoint = Vector2.new(1, 1),
        Size = UDim2.fromOffset(11, 11),
        Position = UDim2.new(1, -2, 1, -2),
        BackgroundColor3 = StatusColors.Mint,
        ZIndex = 43,
        Parent = ToggleBubble
    }, {
        Create("UICorner", {CornerRadius = UDim.new(1, 0)})
    })
    local BubbleDotStroke = Create("UIStroke", {Color = Window._theme.Bg, Thickness = 2, Parent = BubbleDot})

    local function ClampBubblePosition()
        local cam = workspace.CurrentCamera
        if not cam or not ToggleBubble.Parent then return end
        local vp = cam.ViewportSize
        if vp.X <= 0 or vp.Y <= 0 then return end
        local abs = ToggleBubble.AbsolutePosition
        local maxX = math.max(8, vp.X - BubbleSize - 8)
        local maxY = math.max(8, vp.Y - BubbleSize - 8)
        ToggleBubble.Position = UDim2.fromOffset(math.clamp(abs.X, 8, maxX), math.clamp(abs.Y, 8, maxY))
    end

    local function UpdateBubbleState()
        if not ToggleBubble or not ToggleBubble.Parent then return end
        ToggleBubble.Visible = MobileBubbleEnabled and (BubbleAlwaysVisible or Window._minimized)
        local th = Window._theme
        Tween(BubbleDot, 0.2, nil, nil, {BackgroundColor3 = Window._minimized and th.SubText or StatusColors.Mint})
        Tween(BubbleStroke, 0.2, nil, nil, {Color = Window._minimized and th.Stroke or th.Accent})
    end

    local toggleToken = 0
    local function SetMinimized(minimized)
        minimized = (minimized == true)
        if Window._minimized == minimized then return end
        Window._minimized = minimized
        toggleToken += 1
        local myTok = toggleToken
        if minimized then
            Tween(WindowScale, 0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.In, {Scale = targetScale * 0.9})
            task.delay(0.18, function()
                if toggleToken == myTok and MainFrame.Parent then
                    MainFrame.Visible = false
                end
            end)
            UpdateBubbleState()
            if ToggleBubble.Visible then
                BubbleScale.Scale = 1.15
                Tween(BubbleScale, 0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Scale = 1})
            end
        else
            WindowScale.Scale = targetScale * 0.9
            MainFrame.Visible = true
            Tween(WindowScale, 0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Scale = targetScale})
            UpdateBubbleState()
        end
    end

    local function ToggleUI()
        SetMinimized(not Window._minimized)
    end

    function Window:Toggle()
        ToggleUI()
    end

    function Window:SetMinimized(state)
        SetMinimized(state)
    end

    function Window:Destroy()
        if ScreenGui and ScreenGui.Parent then
            ScreenGui:Destroy()
        end
    end

    do
        local bDragging, bDragInput, bDragStart, bStartAbs, bMoved = false, nil, nil, nil, false
        Connect(ToggleBubble.InputBegan, function(inp)
            if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                bDragging = true
                bDragInput = inp
                bDragStart = inp.Position
                bStartAbs = ToggleBubble.AbsolutePosition
                bMoved = false
                Tween(BubbleScale, 0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {Scale = 0.9})
            end
        end)
        Connect(UserInputService.InputChanged, function(inp)
            if bDragging and (inp == bDragInput or inp.UserInputType == Enum.UserInputType.MouseMovement) then
                local delta = inp.Position - bDragStart
                if delta.Magnitude >= 8 then bMoved = true end
                if bMoved then
                    local cam = workspace.CurrentCamera
                    local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
                    local maxX = math.max(8, vp.X - BubbleSize - 8)
                    local maxY = math.max(8, vp.Y - BubbleSize - 8)
                    local nx = math.clamp(bStartAbs.X + delta.X, 8, maxX)
                    local ny = math.clamp(bStartAbs.Y + delta.Y, 8, maxY)
                    ToggleBubble.Position = UDim2.fromOffset(nx, ny)
                end
            end
        end)
        Connect(UserInputService.InputEnded, function(inp)
            if bDragging and (inp == bDragInput or inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
                bDragging = false
                bDragInput = nil
                Tween(BubbleScale, 0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Scale = 1})
                if not bMoved then
                    ToggleUI()
                end
            end
        end)
    end

    CloseBtn.MouseButton1Click:Connect(ToggleUI)

    Connect(UserInputService.InputBegan, function(inp, gpe)
        if not gpe and not UserInputService:GetFocusedTextBox() then
            if inp.KeyCode == MinimizeKey then
                ToggleUI()
            elseif HomeView.Visible and not Window._minimized then
                if inp.KeyCode == Enum.KeyCode.Right then
                    SelectHomeTab((curHomeIdx % #homeTabDefs) + 1, false)
                elseif inp.KeyCode == Enum.KeyCode.Left then
                    SelectHomeTab(((curHomeIdx - 2) % #homeTabDefs) + 1, false)
                end
            end
            for _, kb in ipairs(Window._keybinds) do
                if kb.Key and inp.KeyCode == kb.Key then task.spawn(kb.Trigger) end
            end
        end
    end)

    Window:OnThemeChange(function(th, tName)
        Tween(ToggleBubble, 0.25, nil, nil, {BackgroundColor3 = th.Card})
        Tween(BubbleStroke, 0.25, nil, nil, {Color = Window._minimized and th.Stroke or th.Accent})
        if LogoSource == "" then BubbleIcon.ImageColor3 = th.Accent end
        BubbleDotStroke.Color = th.Bg
        BubbleDot.BackgroundColor3 = Window._minimized and th.SubText or StatusColors.Mint
        Tween(MainFrame, 0.25, nil, nil, {BackgroundColor3 = th.Bg})
        Tween(MainStroke, 0.25, nil, nil, {Color = th.Stroke})
        Tween(LogoStroke, 0.25, nil, nil, {Color = th.Accent})
        if LogoSource == "" then LogoIcon.ImageColor3 = th.Accent end
        TitleLbl.TextColor3 = th.Text
        SubTitleLbl.TextColor3 = th.Accent
        SubTitleLbl.Text = string.upper(tName)
        Tween(HideProfileBtn, 0.25, nil, nil, {BackgroundColor3 = th.Sidebar})
        Tween(HideProfileStroke, 0.25, nil, nil, {Color = Window._hideProfile and th.Accent or th.Stroke})
        Tween(HideIcon, 0.25, nil, nil, {ImageColor3 = Window._hideProfile and th.Accent or th.SubText})
        Tween(HideTrack, 0.25, nil, nil, {BackgroundColor3 = Window._hideProfile and th.Accent or th.Input})
        Tween(PillBar, 0.25, nil, nil, {BackgroundColor3 = th.Sidebar})
        Tween(PillBarStroke, 0.25, nil, nil, {Color = th.Stroke})
        Tween(PillHighlight, 0.25, nil, nil, {BackgroundColor3 = th.Accent})
        Tween(CloseBtn, 0.25, nil, nil, {BackgroundColor3 = th.Glass})
        Tween(CloseStroke, 0.25, nil, nil, {Color = th.Stroke})
        CloseIcon.ImageColor3 = th.Text
        for _, def in ipairs(navDefs) do
            NavButtons[def.Id].TextColor3 = (Window._activeView == def.Id) and Color3.fromRGB(255, 255, 255) or th.SubText
        end
        Tween(ProfileCard, 0.25, nil, nil, {BackgroundColor3 = th.Card})
        Tween(ProfileStroke, 0.25, nil, nil, {Color = th.Stroke})
        Tween(ProfileAccentGlow, 0.25, nil, nil, {BackgroundColor3 = th.Accent})
        Tween(AvatarStroke, 0.25, nil, nil, {Color = th.Accent})
        WelcomeSub.TextColor3 = th.Accent
        PlayerNameLbl.TextColor3 = th.Text
        GameMetaLbl.TextColor3 = th.SubText
        ProfileBlurOverlay.BackgroundColor3 = th.Card
        BlurBadge.BackgroundColor3 = th.Glass
        BlurBadgeStroke.Color = th.Accent
        BlurBadgeIcon.ImageColor3 = th.Accent
        BlurBadgeTitle.TextColor3 = th.Text
        BlurBadgeSub.TextColor3 = th.SubText
        Tween(StatsCard, 0.25, nil, nil, {BackgroundColor3 = th.Card})
        Tween(StatsStroke, 0.25, nil, nil, {Color = th.Stroke})
        StatsHeader.TextColor3 = th.SubText
        UptimeBadge.BackgroundColor3 = th.Input
        UptimeBadge.TextColor3 = th.Accent
        for _, sb in ipairs(statBoxes) do
            sb.box.BackgroundColor3 = th.Input
            sb.stroke.Color = th.Stroke
            sb.v.TextColor3 = th.Text
            sb.k.TextColor3 = th.SubText
        end
        Tween(HomeTabsBar, 0.25, nil, nil, {BackgroundColor3 = th.Sidebar})
        Tween(HomeTabsStroke, 0.25, nil, nil, {Color = th.Stroke})
        Tween(HomePill, 0.25, nil, nil, {BackgroundColor3 = th.Accent})
        for i, b in ipairs(homeTabBtns) do
            b.TextColor3 = (i == curHomeIdx) and Color3.fromRGB(255, 255, 255) or th.SubText
        end
        Tween(Sidebar, 0.25, nil, nil, {BackgroundColor3 = th.Sidebar})
        Tween(SidebarStroke, 0.25, nil, nil, {Color = th.Stroke})
        Tween(CollapseBtn, 0.25, nil, nil, {BackgroundColor3 = th.Glass})
        CollapseIcon.ImageColor3 = th.Text
        Tween(ActivePill, 0.25, nil, nil, {BackgroundColor3 = th.AccentDark})
        Tween(ActivePillStroke, 0.25, nil, nil, {Color = th.Accent})
        Tween(SearchBar, 0.25, nil, nil, {BackgroundColor3 = th.Input})
        Tween(SearchStroke, 0.25, nil, nil, {Color = th.Stroke})
        SearchIcon.ImageColor3 = th.SubText
        SearchInput.TextColor3 = th.Text
        SearchInput.PlaceholderColor3 = th.SubText
        Tween(AboutCard, 0.25, nil, nil, {BackgroundColor3 = th.Card})
        Tween(AboutStroke, 0.25, nil, nil, {Color = th.Stroke})
        AboutBanner.BackgroundColor3 = th.Accent
        AboutBannerGrad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, th.Accent),
            ColorSequenceKeypoint.new(1, th.Card)
        })
        AboutLogoRing.Color = th.Card
        if LogoSource == "" then AboutLogoImg.ImageColor3 = th.Accent end
        DevNameLbl.TextColor3 = th.Text
        DevRoleLbl.TextColor3 = th.SubText
        for _, gp in ipairs(gameTagPills) do
            gp.btn.BackgroundColor3 = gp.isComing and th.Input or th.Glass
            gp.btn.TextColor3 = gp.isComing and th.SubText or th.Text
            gp.stroke.Color = gp.isComing and th.Stroke or th.Accent
        end
        BioBox.BackgroundColor3 = th.Input
        BioStroke.Color = th.Stroke
        BioHeader.TextColor3 = th.Accent
        BioText.TextColor3 = th.Text
        DiscordRow.BackgroundColor3 = th.Glass
        DiscordRowStroke.Color = th.AccentLight
        DiscordIcon.ImageColor3 = th.Accent
        DiscordLbl.TextColor3 = th.Text
        DiscordUrlLbl.TextColor3 = th.SubText
        WebRow.BackgroundColor3 = th.Glass
        WebRowStroke.Color = th.AccentLight
        WebIcon.ImageColor3 = th.Accent
        WebLbl.TextColor3 = th.Text
        WebUrlLbl.TextColor3 = th.SubText
        Tween(QrCard, 0.25, nil, nil, {BackgroundColor3 = th.Card})
        Tween(QrCardStroke, 0.25, nil, nil, {Color = th.Stroke})
        QrHeaderLbl.TextColor3 = th.Accent
        QrSubLbl.TextColor3 = th.SubText
        QrUrlLbl.TextColor3 = th.SubText
        for _, bar in ipairs(bracketBars) do bar.BackgroundColor3 = th.Accent end
        for _, eye in ipairs(qrEyes) do eye.BackgroundColor3 = th.Accent end
        ScanBeam.BackgroundColor3 = th.Accent
        ScanLine.BackgroundColor3 = th.Accent
        CopyBtn.BackgroundColor3 = th.Glass
        CopyBtnStroke.Color = th.Accent
        CopyIcon.ImageColor3 = th.Text
        CopyLbl.TextColor3 = th.Text
        if curHomeList then SelectHomeTab(curHomeIdx, true) end
    end)

    -- STACKED TOAST NOTIFICATIONS
    local NotifyRegion = Create("Frame", {
        AnchorPoint = Vector2.new(1, 1), Size = UDim2.new(0, 310, 0, 76),
        Position = UDim2.new(1, -18, 1, -18), BackgroundTransparency = 1, ZIndex = 20, Parent = ScreenGui
    })
    local NotifyScale = Create("UIScale", {Scale = 1, Parent = NotifyRegion})
    onViewportResize = function(vp)
        ClampBubblePosition()
        NotifyScale.Scale = (vp.X < 460) and math.clamp((vp.X - 36) / 310, 0.72, 1) or 1
    end
    if workspace.CurrentCamera then
        onViewportResize(workspace.CurrentCamera.ViewportSize)
    end
    local toasts, stackOpen, stackPaused = {}, false, false
    local TOAST_H, TOAST_GAP, MAX_TOASTS = 56, 8, 3

    local function LayoutToasts()
        local live = {}
        for _, t in ipairs(toasts) do if not t.gone then table.insert(live, t) end end
        local n = #live
        for k, t in ipairs(live) do
            local i = n - k
            local y = stackOpen and (-i * (TOAST_H + TOAST_GAP)) or (-i * 11)
            local s = stackOpen and 1 or (1 - i * 0.055)
            local visible = (i < MAX_TOASTS)
            t.card.ZIndex = 30 - i
            t.targetY = y
            if not t.dragging then
                Tween(t.card, 0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {
                    Position = UDim2.new(0.5, 0, 1, y),
                    BackgroundTransparency = visible and 0 or 1
                })
                Tween(t.scale, 0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {Scale = s})
            end
            local backFade = (not stackOpen and i > 0)
            Tween(t.titleLbl, 0.2, nil, nil, {TextTransparency = (not visible or backFade) and 1 or 0})
            Tween(t.descLbl, 0.2, nil, nil, {TextTransparency = (not visible or backFade) and 1 or 0})
            Tween(t.okBadge, 0.2, nil, nil, {BackgroundTransparency = (not visible or backFade) and 1 or 0})
            Tween(t.closeBtn, 0.2, nil, nil, {TextTransparency = (not visible or backFade) and 1 or 0})
        end
        local regH = (stackOpen and n > 1) and (n * TOAST_H + (n - 1) * TOAST_GAP) or (TOAST_H + 22)
        NotifyRegion.Size = UDim2.new(0, 310, 0, regH)
    end

    local function DismissToast(t, dir)
        if t.gone then return end
        t.gone = true
        if t.barTween then t.barTween:Cancel() end
        if t.conns then
            for _, c in ipairs(t.conns) do
                if c and c.Connected then c:Disconnect() end
            end
            table.clear(t.conns)
        end
        LayoutToasts()
        if dir then
            Tween(t.card, 0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {
                Position = UDim2.new(0.5, dir * 340, 1, t.targetY or 0), BackgroundTransparency = 1
            })
        else
            Tween(t.card, 0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.In, {
                Position = UDim2.new(0.5, 0, 1, (t.targetY or 0) + 16), BackgroundTransparency = 1
            })
            Tween(t.scale, 0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.In, {Scale = 0.9})
        end
        task.delay(0.26, function()
            if t.card then t.card:Destroy() end
            local idx = table.find(toasts, t)
            if idx then table.remove(toasts, idx) end
        end)
    end

    local function StartToastTimer(t)
        if t.gone then return end
        t.startClock = os.clock()
        if t.barTween then t.barTween:Cancel() end
        if not stackPaused then
            t.barTween = Tween(t.bar, t.left, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, {Size = UDim2.new(0, 0, 1, 0)})
            local token = os.clock()
            t.timerToken = token
            task.delay(t.left, function()
                if not t.gone and not stackPaused and t.timerToken == token then DismissToast(t, nil) end
            end)
        end
    end

    NotifyRegion.MouseEnter:Connect(function()
        stackOpen, stackPaused = true, true
        for _, t in ipairs(toasts) do
            if not t.gone then
                t.timerToken = 0
                if t.barTween then t.barTween:Cancel() end
                t.left = math.max(0.4, t.left - (os.clock() - (t.startClock or os.clock())))
            end
        end
        LayoutToasts()
    end)
    NotifyRegion.MouseLeave:Connect(function()
        stackOpen, stackPaused = false, false
        for _, t in ipairs(toasts) do if not t.gone then StartToastTimer(t) end end
        LayoutToasts()
    end)

    function Window:Notify(nCfg)
        nCfg = nCfg or {}
        local th = self._theme
        local dur = tonumber(nCfg.Duration) or 4
        local titleStr = tostring(nCfg.Title or "Notification")
        local contentStr = tostring(nCfg.Content or "")
        local nType = string.lower(tostring(nCfg.Type or ""))
        local combined = string.lower(titleStr .. " " .. contentStr)
        local badgeColor, badgeIcon = StatusColors.Warn, "bell"
        if nType == "error" or nType == "off" or nType == "disable" or string.find(combined, "disable") or string.find(combined, "error") or string.find(combined, "fail") then
            badgeColor, badgeIcon = StatusColors.Danger, "x"
        elseif nType == "success" or nType == "on" or nType == "enable" or string.find(combined, "enable") or string.find(combined, "saved") or string.find(combined, "success") then
            badgeColor, badgeIcon = StatusColors.Mint, "check"
        end
        if nCfg.Icon then badgeIcon = nCfg.Icon end

        local Card = Create("Frame", {
            AnchorPoint = Vector2.new(0.5, 1), Size = UDim2.new(1, 0, 0, TOAST_H),
            Position = UDim2.new(0.5, 0, 1, 72), BackgroundColor3 = th.Card,
            BackgroundTransparency = 1, ClipsDescendants = true, Parent = NotifyRegion
        }, {
            Create("UICorner", {CornerRadius = UDim.new(0, 15)}),
            Create("UIStroke", {Color = th.Stroke, Thickness = 1.2, Transparency = 0.25})
        })
        local CardScale = Create("UIScale", {Scale = 0.9, Parent = Card})
        local OkBadge = Create("Frame", {
            AnchorPoint = Vector2.new(0, 0.5), Size = UDim2.new(0, 24, 0, 24),
            Position = UDim2.new(0, 14, 0.5, 0), BackgroundColor3 = badgeColor, Parent = Card
        }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
        local OkIcon = Create("ImageLabel", {
            AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.new(0, 13, 0, 13),
            Position = UDim2.new(0.5, 0, 0.5, 0), BackgroundTransparency = 1,
            ImageColor3 = th.Bg, Parent = OkBadge
        })
        ApplyIcon(OkIcon, badgeIcon)

        local TitleLbl = Create("TextLabel", {
            Size = UDim2.new(1, -86, 0, 18), Position = UDim2.new(0, 48, 0, 10),
            BackgroundTransparency = 1, FontFace = FontBold, Text = titleStr,
            TextSize = 14, TextColor3 = th.Text, TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd, Parent = Card
        })
        local DescLbl = Create("TextLabel", {
            Size = UDim2.new(1, -86, 0, 16), Position = UDim2.new(0, 48, 0, 28),
            BackgroundTransparency = 1, FontFace = FontRegular, Text = contentStr,
            TextSize = 12, TextColor3 = th.SubText, TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd, Parent = Card
        })
        local XBtn = Create("TextButton", {
            AnchorPoint = Vector2.new(1, 0.5), Size = UDim2.new(0, 24, 0, 24),
            Position = UDim2.new(1, -10, 0.5, 0), BackgroundTransparency = 1,
            FontFace = FontBold, Text = "×", TextSize = 16, TextColor3 = th.SubText, Parent = Card
        })
        local BarHolder = Create("Frame", {
            Size = UDim2.new(1, -32, 0, 2), Position = UDim2.new(0, 16, 1, -2),
            BackgroundTransparency = 1, Parent = Card
        })
        local Bar = Create("Frame", {
            Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = badgeColor,
            BorderSizePixel = 0, Parent = BarHolder
        }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})

        local t = {
            card = Card, scale = CardScale, okBadge = OkBadge, titleLbl = TitleLbl,
            descLbl = DescLbl, closeBtn = XBtn, bar = Bar, left = dur,
            gone = false, dragging = false, dx = 0, conns = {}
        }
        XBtn.MouseButton1Click:Connect(function() DismissToast(t, nil) end)
        local startX = 0
        Card.InputBegan:Connect(function(inp)
            if t.gone then return end
            if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                t.dragging, startX, t.dx = true, inp.Position.X, 0
            end
        end)
        table.insert(t.conns, Connect(UserInputService.InputChanged, function(inp)
            if t.dragging and not t.gone and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
                t.dx = inp.Position.X - startX
                Card.Position = UDim2.new(0.5, t.dx, 1, t.targetY or 0)
                Card.BackgroundTransparency = math.clamp(math.abs(t.dx) / 300, 0, 0.65)
            end
        end))
        table.insert(t.conns, Connect(UserInputService.InputEnded, function(inp)
            if t.dragging and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
                t.dragging = false
                if math.abs(t.dx) > 75 then DismissToast(t, t.dx > 0 and 1 or -1) else LayoutToasts() end
            end
        end))
        table.insert(toasts, t)
        local liveCount, oldest = 0, nil
        for _, item in ipairs(toasts) do
            if not item.gone then liveCount += 1; if not oldest then oldest = item end end
        end
        if liveCount > MAX_TOASTS and oldest then DismissToast(oldest, nil) end
        LayoutToasts()
        StartToastTimer(t)
    end

    -- ADD TAB & COMPONENTS
    function Window:AddTab(tCfg)
        tCfg = tCfg or {}
        local tabTitle = tostring(tCfg.Title or "Tab")
        local tabDesc = tostring(tCfg.Description or "Quick access")
        local tabIcon = tostring(tCfg.Icon or "layers")
        local tabIndex = #self._tabs + 1

        local TabBtn = Create("TextButton", {
            Size = UDim2.new(1, -16, 0, 38), BackgroundTransparency = 1,
            Text = "", AutoButtonColor = false, LayoutOrder = tabIndex, Parent = TabList
        }, {Create("UICorner", {CornerRadius = UDim.new(0, 10)})})
        local TIcon = Create("ImageLabel", {
            Size = UDim2.new(0, 17, 0, 17), Position = UDim2.new(0, 12, 0.5, -8.5),
            BackgroundTransparency = 1, ImageColor3 = self._theme.SubText, Parent = TabBtn
        })
        ApplyIcon(TIcon, tabIcon)
        local TLbl = Create("TextLabel", {
            Size = UDim2.new(1, -40, 1, 0), Position = UDim2.new(0, 34, 0, 0),
            BackgroundTransparency = 1, FontFace = FontBold, Text = tabTitle,
            TextSize = 14, TextColor3 = self._theme.SubText, TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd, Parent = TabBtn
        })

        local Page = Create("ScrollingFrame", {
            Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0,
            ScrollBarThickness = 3, ScrollBarImageColor3 = self._theme.Accent,
            AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new(0, 0, 0, 0),
            Visible = false, Parent = PageHolder
        }, {
            Create("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}),
            Create("UIPadding", {PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 14), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 12)})
        })

        local TabObj = {
            _btn = TabBtn, _icon = TIcon, _lbl = TLbl, _page = Page,
            _index = tabIndex, _order = 0, _title = tabTitle, _desc = tabDesc, _iconName = tabIcon
        }
        local function SelectThisTab()
            local th = Window._theme
            for _, other in ipairs(Window._tabs) do
                other._page.Visible = false
                other._icon.ImageColor3 = th.SubText
                other._lbl.TextColor3 = th.SubText
            end
            Window._activeTab = TabObj
            Page.Visible = true
            TIcon.ImageColor3 = th.Accent
            TLbl.TextColor3 = th.Text
            local targetY = 10 + (tabIndex - 1) * 44
            Tween(ActivePill, 0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {Position = UDim2.new(0, 8, 0, targetY)})
            ApplySearchFilter()
        end
        TabObj._select = SelectThisTab
        TabBtn.MouseButton1Click:Connect(SelectThisTab)

        Window:OnThemeChange(function(th)
            Page.ScrollBarImageColor3 = th.Accent
            if Window._activeTab == TabObj then
                TIcon.ImageColor3 = th.Accent
                TLbl.TextColor3 = th.Text
            else
                TIcon.ImageColor3 = th.SubText
                TLbl.TextColor3 = th.SubText
            end
        end)

        function TabObj:AddSection(title)
            self._order += 1
            local sTitle = type(title) == "table" and title.Title or tostring(title or "SECTION")
            local Lbl = Create("TextLabel", {
                Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, FontFace = FontBold,
                Text = string.upper(sTitle), TextSize = 13, TextColor3 = Window._theme.Accent,
                TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = self._order, Parent = Page
            })
            Lbl:SetAttribute("SearchKey", sTitle)
            Window:OnThemeChange(function(th) Lbl.TextColor3 = th.Accent end)
            return Lbl
        end

        function TabObj:AddParagraph(pCfg)
            pCfg = pCfg or {}
            self._order += 1
            local pTitle = tostring(pCfg.Title or "Info")
            local pContent = tostring(pCfg.Content or "")
            local Card = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 56), BackgroundColor3 = Window._theme.Card, LayoutOrder = self._order, Parent = Page
            }, {Create("UICorner", {CornerRadius = UDim.new(0, 10)})})
            local Stroke = Create("UIStroke", {Color = Window._theme.Stroke, Thickness = 1, Transparency = 0.35, Parent = Card})
            Card:SetAttribute("SearchKey", pTitle .. " " .. pContent)
            local TLbl = Create("TextLabel", {
                Size = UDim2.new(1, -24, 0, 18), Position = UDim2.new(0, 13, 0, 8), BackgroundTransparency = 1,
                FontFace = FontBold, Text = pTitle, TextSize = 14,
                TextColor3 = Window._theme.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = Card
            })
            local CLbl = Create("TextLabel", {
                Size = UDim2.new(1, -24, 0, 24), Position = UDim2.new(0, 13, 0, 27), BackgroundTransparency = 1,
                FontFace = FontRegular, Text = pContent, TextSize = 12,
                TextColor3 = Window._theme.SubText, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, Parent = Card
            })
            Window:OnThemeChange(function(th)
                Card.BackgroundColor3 = th.Card; Stroke.Color = th.Stroke; TLbl.TextColor3 = th.Text; CLbl.TextColor3 = th.SubText
            end)
        end

        function TabObj:AddButton(bCfg)
            bCfg = bCfg or {}
            self._order += 1
            local bTitle = tostring(bCfg.Title or "Button")
            local bDesc = tostring(bCfg.Description or "")
            local cb = bCfg.Callback or function() end
            local Card = Create("TextButton", {
                Size = UDim2.new(1, 0, 0, bDesc ~= "" and 52 or 44),
                BackgroundColor3 = Window._theme.Glass, Text = "", AutoButtonColor = false,
                LayoutOrder = self._order, Parent = Page
            })
            local _, Stroke = ApplyLiquidGlass(Card, 12, Window._theme.AccentLight, 0.58)
            Card:SetAttribute("SearchKey", bTitle .. " " .. bDesc)
            local TLbl = Create("TextLabel", {
                Size = UDim2.new(1, -48, 0, 18), Position = UDim2.new(0, 14, 0, bDesc ~= "" and 8 or 13),
                BackgroundTransparency = 1, FontFace = FontBold, Text = bTitle,
                TextSize = 14, TextColor3 = Window._theme.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = Card
            })
            local DLbl = nil
            if bDesc ~= "" then
                DLbl = Create("TextLabel", {
                    Size = UDim2.new(1, -48, 0, 14), Position = UDim2.new(0, 14, 0, 28),
                    BackgroundTransparency = 1, FontFace = FontRegular, Text = bDesc,
                    TextSize = 12, TextColor3 = Window._theme.SubText, TextXAlignment = Enum.TextXAlignment.Left, Parent = Card
                })
            end
            local Arrow = Create("ImageLabel", {
                Size = UDim2.new(0, 15, 0, 15), Position = UDim2.new(1, -26, 0.5, -7.5),
                BackgroundTransparency = 1, ImageColor3 = Window._theme.Accent, Parent = Card
            })
            ApplyIcon(Arrow, bCfg.Icon or "chevron-right")
            Card.MouseEnter:Connect(function() Tween(Card, 0.14, nil, nil, {BackgroundColor3 = Window._theme.GlassHover}) end)
            Card.MouseLeave:Connect(function() Tween(Card, 0.14, nil, nil, {BackgroundColor3 = Window._theme.Glass}) end)
            Card.MouseButton1Click:Connect(function() task.spawn(cb) end)
            Window:OnThemeChange(function(th)
                Card.BackgroundColor3 = th.Glass; Stroke.Color = th.AccentLight; TLbl.TextColor3 = th.Text
                if DLbl then DLbl.TextColor3 = th.SubText end; Arrow.ImageColor3 = th.Accent
            end)
        end

        function TabObj:AddToggle(tgCfg)
            tgCfg = tgCfg or {}
            self._order += 1
            local tTitle = tostring(tgCfg.Title or "Toggle")
            local tDesc = tostring(tgCfg.Description or "")
            local flag = tgCfg.Flag
            local state = tgCfg.Default == true
            local cb = tgCfg.Callback or function() end
            if flag then Window._flags[flag] = state end
            local Card = Create("TextButton", {
                Size = UDim2.new(1, 0, 0, tDesc ~= "" and 52 or 44),
                BackgroundColor3 = Window._theme.Card, Text = "", AutoButtonColor = false,
                LayoutOrder = self._order, Parent = Page
            }, {Create("UICorner", {CornerRadius = UDim.new(0, 10)})})
            local Stroke = Create("UIStroke", {Color = Window._theme.Stroke, Thickness = 1, Transparency = 0.35, Parent = Card})
            Card:SetAttribute("SearchKey", tTitle .. " " .. tDesc)
            local TLbl = Create("TextLabel", {
                Size = UDim2.new(1, -56, 0, 18), Position = UDim2.new(0, 14, 0, tDesc ~= "" and 8 or 13),
                BackgroundTransparency = 1, FontFace = FontBold, Text = tTitle,
                TextSize = 14, TextColor3 = Window._theme.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = Card
            })
            local DLbl = nil
            if tDesc ~= "" then
                DLbl = Create("TextLabel", {
                    Size = UDim2.new(1, -56, 0, 14), Position = UDim2.new(0, 14, 0, 28),
                    BackgroundTransparency = 1, FontFace = FontRegular, Text = tDesc,
                    TextSize = 12, TextColor3 = Window._theme.SubText, TextXAlignment = Enum.TextXAlignment.Left, Parent = Card
                })
            end
            local Box = Create("TextButton", {
                AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -13, 0.5, 0),
                Size = UDim2.new(0, 22, 0, 22), BackgroundColor3 = state and Window._theme.Accent or Window._theme.Input,
                Text = "", AutoButtonColor = false, Parent = Card
            }, {Create("UICorner", {CornerRadius = UDim.new(0, 6)})})
            local BoxStroke = Create("UIStroke", {Color = state and Window._theme.Accent or Window._theme.Stroke, Thickness = 1.2, Parent = Box})
            local CheckIcon = Create("ImageLabel", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = state and UDim2.new(0, 14, 0, 14) or UDim2.new(0, 4, 0, 4),
                BackgroundTransparency = 1, ImageColor3 = Color3.fromRGB(255, 255, 255),
                ImageTransparency = state and 0 or 1, Parent = Box
            })
            ApplyIcon(CheckIcon, "check")
            local Ctrl = {}
            function Ctrl:SetValue(v)
                state = (v == true)
                if flag then Window._flags[flag] = state end
                local th = Window._theme
                Tween(Box, 0.18, nil, nil, {BackgroundColor3 = state and th.Accent or th.Input})
                Tween(BoxStroke, 0.18, nil, nil, {Color = state and th.Accent or th.Stroke})
                Tween(CheckIcon, 0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {
                    Size = state and UDim2.new(0, 14, 0, 14) or UDim2.new(0, 4, 0, 4),
                    ImageTransparency = state and 0 or 1
                })
                task.spawn(cb, state)
            end
            if flag then Window._flagSetters[flag] = function(v) Ctrl:SetValue(v) end end
            Card.MouseButton1Click:Connect(function() Ctrl:SetValue(not state) end)
            Box.MouseButton1Click:Connect(function() Ctrl:SetValue(not state) end)
            Window:OnThemeChange(function(th)
                Card.BackgroundColor3 = th.Card; Stroke.Color = th.Stroke; TLbl.TextColor3 = th.Text
                if DLbl then DLbl.TextColor3 = th.SubText end
                Box.BackgroundColor3 = state and th.Accent or th.Input
                BoxStroke.Color = state and th.Accent or th.Stroke
            end)
            return Ctrl
        end

        function TabObj:AddSlider(sCfg)
            sCfg = sCfg or {}
            self._order += 1
            local sTitle = tostring(sCfg.Title or "Slider")
            local flag = sCfg.Flag
            local minV = tonumber(sCfg.Min) or 0
            local maxV = tonumber(sCfg.Max) or 100
            local step = tonumber(sCfg.Increment or sCfg.Step) or 1
            if step <= 0 then step = 1 end
            local curV = math.clamp(tonumber(sCfg.Default) or minV, minV, maxV)
            local suffix = tostring(sCfg.Suffix or "")
            local cb = sCfg.Callback or function() end
            if flag then Window._flags[flag] = curV end

            local Card = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 62), BackgroundColor3 = Window._theme.Card, LayoutOrder = self._order, Parent = Page
            }, {Create("UICorner", {CornerRadius = UDim.new(0, 10)})})
            local Stroke = Create("UIStroke", {Color = Window._theme.Stroke, Thickness = 1, Transparency = 0.35, Parent = Card})
            Card:SetAttribute("SearchKey", sTitle)

            local TLbl = Create("TextLabel", {
                Size = UDim2.new(1, -96, 0, 18), Position = UDim2.new(0, 14, 0, 9), BackgroundTransparency = 1,
                FontFace = FontBold, Text = sTitle, TextSize = 14,
                TextColor3 = Window._theme.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = Card
            })
            local ValBadge = Create("TextLabel", {
                Size = UDim2.new(0, 74, 0, 20), Position = UDim2.new(1, -86, 0, 8),
                BackgroundColor3 = Window._theme.Input, FontFace = FontBold,
                Text = tostring(curV) .. suffix, TextSize = 13, TextColor3 = Window._theme.Accent, Parent = Card
            }, {Create("UICorner", {CornerRadius = UDim.new(0, 6)})})

            local Rail = Create("TextButton", {
                Size = UDim2.new(1, -32, 0, 10), Position = UDim2.new(0, 16, 0, 40),
                BackgroundColor3 = Window._theme.Glass, Text = "", AutoButtonColor = false, Parent = Card
            })
            local _, RailStroke = ApplyLiquidGlass(Rail, 5, Window._theme.AccentLight, 0.55)

            local Fill = Create("Frame", {
                Size = UDim2.new((curV - minV) / math.max(0.0001, maxV - minV), 0, 1, 0),
                BackgroundColor3 = Window._theme.Accent, ZIndex = 2, Parent = Rail
            }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
            local FillGrad = Create("UIGradient", {Color = ColorSequence.new(Window._theme.Accent, Window._theme.AccentLight), Parent = Fill})

            local Knob = Create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(1, 0, 0.5, 0),
                Size = UDim2.new(0, 16, 0, 16), BackgroundColor3 = Color3.fromRGB(250, 250, 255),
                ZIndex = 5, Parent = Fill
            })
            local _, KnobStroke = ApplyLiquidGlass(Knob, 10, Window._theme.Accent, 0.15)

            local dragging, dragInput = false, nil
            local function SetVal(v)
                local num = tonumber(v) or minV
                local snapped = math.floor((num - minV) / step + 0.5) * step + minV
                if step < 1 then
                    local decimals = math.max(0, math.ceil(-math.log10(step)))
                    local mult = 10 ^ decimals
                    snapped = math.floor(snapped * mult + 0.5) / mult
                end
                curV = math.clamp(snapped, minV, maxV)
                if flag then Window._flags[flag] = curV end
                ValBadge.Text = tostring(curV) .. suffix
                Tween(Fill, 0.05, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, {
                    Size = UDim2.new((curV - minV) / math.max(0.0001, maxV - minV), 0, 1, 0)
                })
                task.spawn(cb, curV)
            end
            if flag then Window._flagSetters[flag] = SetVal end

            local function UpdateInput(inp)
                local alpha = math.clamp((inp.Position.X - Rail.AbsolutePosition.X) / math.max(1, Rail.AbsoluteSize.X), 0, 1)
                SetVal(minV + (maxV - minV) * alpha)
            end

            Rail.InputBegan:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                    dragging = true
                    dragInput = inp
                    Tween(Knob, 0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {Size = UDim2.new(0, 32, 0, 14)})
                    UpdateInput(inp)
                end
            end)
            Connect(UserInputService.InputEnded, function(inp)
                if dragging and (inp == dragInput or inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
                    dragging = false
                    dragInput = nil
                    Tween(Knob, 0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {Size = UDim2.new(0, 16, 0, 16)})
                end
            end)
            Connect(UserInputService.InputChanged, function(inp)
                if dragging and (inp == dragInput or inp.UserInputType == Enum.UserInputType.MouseMovement) then
                    UpdateInput(inp)
                end
            end)
            Window:OnThemeChange(function(th)
                Card.BackgroundColor3 = th.Card; Stroke.Color = th.Stroke; TLbl.TextColor3 = th.Text
                ValBadge.BackgroundColor3 = th.Input; ValBadge.TextColor3 = th.Accent
                Rail.BackgroundColor3 = th.Glass; RailStroke.Color = th.AccentLight
                Fill.BackgroundColor3 = th.Accent; FillGrad.Color = ColorSequence.new(th.Accent, th.AccentLight)
                KnobStroke.Color = th.Accent
            end)
            return {SetValue = SetVal}
        end

        function TabObj:AddDropdown(dCfg)
            dCfg = dCfg or {}
            self._order += 1
            local dTitle = tostring(dCfg.Title or "Dropdown")
            local flag = dCfg.Flag
            local opts = dCfg.Options or {}
            local isMulti = dCfg.Multi == true
            local cb = dCfg.Callback or function() end
            local selected = isMulti and {} or tostring(dCfg.Default or opts[1] or "")
            if isMulti and type(dCfg.Default) == "table" then
                for _, v in ipairs(dCfg.Default) do selected[v] = true end
            end
            if flag then Window._flags[flag] = selected end
            local open = false
            local Card = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = Window._theme.Glass,
                ClipsDescendants = true, LayoutOrder = self._order, Parent = Page
            })
            local _, Stroke = ApplyLiquidGlass(Card, 12, Window._theme.AccentLight, 0.58)
            Card:SetAttribute("SearchKey", dTitle)
            local Header = Create("TextButton", {Size = UDim2.new(1, 0, 0, 44), BackgroundTransparency = 1, Text = "", Parent = Card})
            local TLbl = Create("TextLabel", {
                Size = UDim2.new(0.48, 0, 1, 0), Position = UDim2.new(0, 14, 0, 0), BackgroundTransparency = 1,
                FontFace = FontBold, Text = dTitle, TextSize = 14,
                TextColor3 = Window._theme.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = Header
            })
            local SelLbl = Create("TextLabel", {
                Size = UDim2.new(0.42, -32, 1, 0), Position = UDim2.new(0.52, 0, 0, 0), BackgroundTransparency = 1,
                FontFace = FontRegular, Text = "", TextSize = 13, TextColor3 = Window._theme.Accent,
                TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd, Parent = Header
            })
            local Chev = Create("ImageLabel", {
                Size = UDim2.new(0, 15, 0, 15), Position = UDim2.new(1, -26, 0.5, -7.5),
                BackgroundTransparency = 1, ImageColor3 = Window._theme.SubText, Parent = Header
            })
            ApplyIcon(Chev, "chevron-down")
            local searchQuery = ""
            local SearchWrap = Create("Frame", {
                Size = UDim2.new(1, -16, 0, 28), Position = UDim2.new(0, 8, 0, 48),
                BackgroundColor3 = Window._theme.Input, Parent = Card
            }, {
                Create("UICorner", {CornerRadius = UDim.new(0, 7)}),
                Create("UIStroke", {Color = Window._theme.Border, Thickness = 1, Transparency = 0.45})
            })
            local SearchIcon = Create("ImageLabel", {
                Size = UDim2.new(0, 13, 0, 13), Position = UDim2.new(0, 9, 0.5, -6.5),
                BackgroundTransparency = 1, ImageColor3 = Window._theme.SubText, Parent = SearchWrap
            })
            ApplyIcon(SearchIcon, "search")
            local SearchBox = Create("TextBox", {
                Size = UDim2.new(1, -30, 1, 0), Position = UDim2.new(0, 26, 0, 0),
                BackgroundTransparency = 1, FontFace = FontRegular,
                PlaceholderText = "Tìm kiếm...", PlaceholderColor3 = Window._theme.SubText,
                Text = "", TextSize = 13, TextColor3 = Window._theme.Text,
                TextXAlignment = Enum.TextXAlignment.Left, ClearTextOnFocus = false, Parent = SearchWrap
            })
            local List = Create("ScrollingFrame", {
                Size = UDim2.new(1, -16, 0, 122), Position = UDim2.new(0, 8, 0, 82),
                BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
                ScrollBarImageColor3 = Window._theme.Accent, AutomaticCanvasSize = Enum.AutomaticSize.Y,
                CanvasSize = UDim2.new(0, 0, 0, 0), Parent = Card
            }, {Create("UIListLayout", {Padding = UDim.new(0, 4)})})

            local function UpdateText()
                if isMulti then
                    local t = {}
                    for _, o in ipairs(opts) do if selected[o] then table.insert(t, o) end end
                    SelLbl.Text = #t > 0 and table.concat(t, ", ") or "None"
                else
                    SelLbl.Text = selected ~= "" and selected or "Select..."
                end
            end
            local function Rebuild()
                local th = Window._theme
                for _, c in ipairs(List:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
                for _, o in ipairs(opts) do
                    local s = tostring(o)
                    if searchQuery == "" or string.find(string.lower(s), searchQuery, 1, true) then
                        local chosen = isMulti and (selected[s] == true) or (selected == s)
                        local b = Create("TextButton", {
                            Size = UDim2.new(1, -4, 0, 28), BackgroundColor3 = chosen and th.AccentDark or th.Input,
                            FontFace = chosen and FontBold or FontRegular, Text = "   " .. s,
                            TextSize = 13, TextColor3 = chosen and th.AccentLight or th.Text,
                            TextXAlignment = Enum.TextXAlignment.Left, AutoButtonColor = false, Parent = List
                        }, {Create("UICorner", {CornerRadius = UDim.new(0, 7)})})
                        b.MouseButton1Click:Connect(function()
                            if isMulti then
                                selected[s] = not selected[s]
                                UpdateText(); Rebuild()
                                local out = {}; for k, v in pairs(selected) do if v then table.insert(out, k) end end
                                if flag then Window._flags[flag] = out end
                                task.spawn(cb, out)
                            else
                                selected = s
                                if flag then Window._flags[flag] = selected end
                                UpdateText(); Rebuild()
                                open = false
                                Tween(Chev, 0.2, nil, nil, {Rotation = 0})
                                Tween(Card, 0.22, nil, nil, {Size = UDim2.new(1, 0, 0, 44)})
                                task.spawn(cb, selected)
                            end
                        end)
                    end
                end
            end
            SearchBox:GetPropertyChangedSignal("Text"):Connect(function()
                searchQuery = string.lower(SearchBox.Text or "")
                Rebuild()
            end)
            UpdateText(); Rebuild()
            Header.MouseButton1Click:Connect(function()
                open = not open
                Tween(Chev, 0.2, nil, nil, {Rotation = open and 180 or 0})
                Tween(Card, 0.24, nil, nil, {Size = UDim2.new(1, 0, 0, open and math.min(210, 88 + #opts * 32) or 44)})
            end)
            Window:OnThemeChange(function(th)
                Card.BackgroundColor3 = th.Glass; Stroke.Color = th.AccentLight; TLbl.TextColor3 = th.Text
                SelLbl.TextColor3 = th.Accent; Chev.ImageColor3 = th.SubText; List.ScrollBarImageColor3 = th.Accent
                SearchWrap.BackgroundColor3 = th.Input; SearchIcon.ImageColor3 = th.SubText
                SearchBox.TextColor3 = th.Text; SearchBox.PlaceholderColor3 = th.SubText
                Rebuild()
            end)
            local function SetDropdownValue(val)
                if isMulti then
                    selected = {}
                    if type(val) == "table" then
                        for k, v in pairs(val) do
                            if type(k) == "number" then selected[tostring(v)] = true
                            elseif v then selected[tostring(k)] = true end
                        end
                    end
                    local out = {}; for k, v in pairs(selected) do if v then table.insert(out, k) end end
                    if flag then Window._flags[flag] = out end
                    UpdateText(); Rebuild()
                    task.spawn(cb, out)
                else
                    selected = tostring(val or "")
                    if flag then Window._flags[flag] = selected end
                    UpdateText(); Rebuild()
                    task.spawn(cb, selected)
                end
            end
            if flag then Window._flagSetters[flag] = SetDropdownValue end

            return {
                SetValue = function(_, val) SetDropdownValue(val) end,
                Refresh = function(_, newOpts, newDef)
                    opts = newOpts or {}
                    if newDef ~= nil then
                        SetDropdownValue(newDef)
                    else
                        UpdateText(); Rebuild()
                    end
                end
            }
        end

        function TabObj:AddMultiDropdown(mCfg) mCfg = mCfg or {}; mCfg.Multi = true; return self:AddDropdown(mCfg) end

        function TabObj:AddTextbox(tbCfg)
            tbCfg = tbCfg or {}
            self._order += 1
            local tTitle = tostring(tbCfg.Title or "Input")
            local flag = tbCfg.Flag
            local cb = tbCfg.Callback or function() end
            local defText = tostring(tbCfg.Default or "")
            if flag then Window._flags[flag] = defText end
            local Card = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 44), BackgroundColor3 = Window._theme.Card, LayoutOrder = self._order, Parent = Page
            }, {Create("UICorner", {CornerRadius = UDim.new(0, 10)})})
            local Stroke = Create("UIStroke", {Color = Window._theme.Stroke, Thickness = 1, Transparency = 0.35, Parent = Card})
            Card:SetAttribute("SearchKey", tTitle)
            local TLbl = Create("TextLabel", {
                Size = UDim2.new(0.48, 0, 1, 0), Position = UDim2.new(0, 14, 0, 0), BackgroundTransparency = 1,
                FontFace = FontBold, Text = tTitle, TextSize = 14,
                TextColor3 = Window._theme.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = Card
            })
            local Box = Create("TextBox", {
                Size = UDim2.new(0.46, -14, 0, 26), Position = UDim2.new(0.54, 0, 0.5, -13),
                BackgroundColor3 = Window._theme.Input, FontFace = FontRegular,
                PlaceholderText = tostring(tbCfg.Placeholder or "Type here..."),
                PlaceholderColor3 = Window._theme.SubText, Text = defText,
                TextSize = 13, TextColor3 = Window._theme.Text, ClearTextOnFocus = false, Parent = Card
            }, {Create("UICorner", {CornerRadius = UDim.new(0, 7)})})
            local function SetText(v)
                local str = tostring(v or "")
                Box.Text = str
                if flag then Window._flags[flag] = str end
                task.spawn(cb, str)
            end
            if flag then Window._flagSetters[flag] = SetText end
            Box.FocusLost:Connect(function()
                if flag then Window._flags[flag] = Box.Text end
                task.spawn(cb, Box.Text)
            end)
            Window:OnThemeChange(function(th)
                Card.BackgroundColor3 = th.Card; Stroke.Color = th.Stroke; TLbl.TextColor3 = th.Text
                Box.BackgroundColor3 = th.Input; Box.TextColor3 = th.Text; Box.PlaceholderColor3 = th.SubText
            end)
            return {SetValue = function(_, v) SetText(v) end}
        end

        function TabObj:AddKeybind(kCfg)
            kCfg = kCfg or {}
            self._order += 1
            local kTitle = tostring(kCfg.Title or "Keybind")
            local curKey = kCfg.Default or Enum.KeyCode.E
            local cb = kCfg.Callback or function() end
            local listening = false
            local Card = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 42), BackgroundColor3 = Window._theme.Card, LayoutOrder = self._order, Parent = Page
            }, {Create("UICorner", {CornerRadius = UDim.new(0, 10)})})
            local Stroke = Create("UIStroke", {Color = Window._theme.Stroke, Thickness = 1, Transparency = 0.35, Parent = Card})
            Card:SetAttribute("SearchKey", kTitle)
            local TLbl = Create("TextLabel", {
                Size = UDim2.new(1, -104, 1, 0), Position = UDim2.new(0, 14, 0, 0), BackgroundTransparency = 1,
                FontFace = FontBold, Text = kTitle, TextSize = 14,
                TextColor3 = Window._theme.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = Card
            })
            local KBtn = Create("TextButton", {
                AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -12, 0.5, 0),
                Size = UDim2.new(0, 80, 0, 24), BackgroundColor3 = Window._theme.Input, FontFace = FontBold,
                Text = "[" .. curKey.Name .. "]", TextSize = 13, TextColor3 = Window._theme.Accent,
                AutoButtonColor = false, Parent = Card
            }, {Create("UICorner", {CornerRadius = UDim.new(0, 6)})})
            local entry = {Key = curKey, Trigger = function() if not listening then cb(curKey) end end}
            table.insert(Window._keybinds, entry)
            KBtn.MouseButton1Click:Connect(function() listening = true; KBtn.Text = "[Press...]" end)
            Connect(UserInputService.InputBegan, function(inp)
                if listening and inp.UserInputType == Enum.UserInputType.Keyboard then
                    curKey = inp.KeyCode; entry.Key = curKey; KBtn.Text = "[" .. curKey.Name .. "]"
                    task.wait(0.05); listening = false
                end
            end)
            Window:OnThemeChange(function(th)
                Card.BackgroundColor3 = th.Card; Stroke.Color = th.Stroke; TLbl.TextColor3 = th.Text
                KBtn.BackgroundColor3 = th.Input; KBtn.TextColor3 = th.Accent
            end)
        end

        function TabObj:AddColorPicker(cCfg)
            cCfg = cCfg or {}
            self._order += 1
            local cTitle = tostring(cCfg.Title or "Color")
            local col = cCfg.Default or Window._theme.Accent
            local cb = cCfg.Callback or function() end
            local h, s, v = col:ToHSV()
            local exp = false
            local Card = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 42), BackgroundColor3 = Window._theme.Card, ClipsDescendants = true,
                LayoutOrder = self._order, Parent = Page
            }, {Create("UICorner", {CornerRadius = UDim.new(0, 10)})})
            local Stroke = Create("UIStroke", {Color = Window._theme.Stroke, Thickness = 1, Transparency = 0.35, Parent = Card})
            Card:SetAttribute("SearchKey", cTitle)
            local TLbl = Create("TextLabel", {
                Size = UDim2.new(1, -80, 0, 42), Position = UDim2.new(0, 14, 0, 0), BackgroundTransparency = 1,
                FontFace = FontBold, Text = cTitle, TextSize = 14,
                TextColor3 = Window._theme.Text, TextXAlignment = Enum.TextXAlignment.Left, Parent = Card
            })
            local Sw = Create("TextButton", {
                AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 9),
                Size = UDim2.new(0, 44, 0, 24), BackgroundColor3 = col, Text = "", AutoButtonColor = false, Parent = Card
            }, {Create("UICorner", {CornerRadius = UDim.new(0, 6)})})
            local Hue = Create("TextButton", {
                Size = UDim2.new(1, -24, 0, 14), Position = UDim2.new(0, 12, 0, 50),
                BackgroundColor3 = Color3.fromRGB(255, 255, 255), Text = "", AutoButtonColor = false, Parent = Card
            }, {
                Create("UICorner", {CornerRadius = UDim.new(1, 0)}),
                Create("UIGradient", {Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
                    ColorSequenceKeypoint.new(0.2, Color3.fromRGB(255, 255, 0)),
                    ColorSequenceKeypoint.new(0.4, Color3.fromRGB(0, 255, 0)),
                    ColorSequenceKeypoint.new(0.6, Color3.fromRGB(0, 255, 255)),
                    ColorSequenceKeypoint.new(0.8, Color3.fromRGB(0, 0, 255)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0))
                })})
            })
            Sw.MouseButton1Click:Connect(function()
                exp = not exp
                Tween(Card, 0.22, nil, nil, {Size = UDim2.new(1, 0, 0, exp and 76 or 42)})
            end)
            local hueDragging, hueInput = false, nil
            local function UpdateHue(inp)
                h = math.clamp((inp.Position.X - Hue.AbsolutePosition.X) / math.max(1, Hue.AbsoluteSize.X), 0, 1)
                col = Color3.fromHSV(h, s, v)
                Sw.BackgroundColor3 = col
                task.spawn(cb, col)
            end
            Hue.InputBegan:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                    hueDragging = true
                    hueInput = inp
                    UpdateHue(inp)
                end
            end)
            Connect(UserInputService.InputChanged, function(inp)
                if hueDragging and (inp == hueInput or inp.UserInputType == Enum.UserInputType.MouseMovement) then
                    UpdateHue(inp)
                end
            end)
            Connect(UserInputService.InputEnded, function(inp)
                if hueDragging and (inp == hueInput or inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
                    hueDragging = false
                    hueInput = nil
                end
            end)
            Window:OnThemeChange(function(th)
                Card.BackgroundColor3 = th.Card; Stroke.Color = th.Stroke; TLbl.TextColor3 = th.Text
            end)
        end

        table.insert(self._tabs, TabObj)
        if #self._tabs == 1 then SelectThisTab() end
        if self._refreshHome then self._refreshHome() end
        return TabObj
    end

    SelectHomeTab(1, true)
    return Window
end

return DynexHub
