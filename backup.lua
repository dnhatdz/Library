local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer
local WindIcons = nil
task.spawn(function()
    pcall(function()
        WindIcons = loadstring(game:HttpGet("https://raw.githubusercontent.com/Footagesus/Icons/main/Main.lua"))()
        if WindIcons and WindIcons.SetIconsType then
            WindIcons.SetIconsType("lucide")
        end
    end)
end)
local FallbackLucide = {
    ["info"] = "rbxassetid://10723415903",
    ["home"] = "rbxassetid://10723407389",
    ["settings"] = "rbxassetid://10734950309",
    ["sliders"] = "rbxassetid://10734963400",
    ["user"] = "rbxassetid://10747373176",
    ["search"] = "rbxassetid://10734943674",
    ["check"] = "rbxassetid://10709790644",
    ["chevron-down"] = "rbxassetid://10709790948",
    ["chevron-left"] = "rbxassetid://10709791281",
    ["chevron-right"] = "rbxassetid://10709791437",
    ["sparkles"] = "rbxassetid://10734966248",
    ["zap"] = "rbxassetid://10747383819",
    ["shield"] = "rbxassetid://10734951847",
    ["swords"] = "rbxassetid://10734975486",
    ["tag"] = "rbxassetid://10734978006",
    ["layers"] = "rbxassetid://10723424505",
    ["bell"] = "rbxassetid://10709775704",
    ["x"] = "rbxassetid://10747384394"
}
local Theme = {
    Bg = Color3.fromRGB(10, 8, 8),
    Sidebar = Color3.fromRGB(16, 12, 11),
    Card = Color3.fromRGB(23, 18, 17),
    CardHover = Color3.fromRGB(34, 25, 22),
    Input = Color3.fromRGB(14, 11, 11),
    Accent = Color3.fromRGB(234, 88, 12),
    AccentDark = Color3.fromRGB(92, 34, 8),
    AccentSecondary = Color3.fromRGB(249, 115, 22),
    Mint = Color3.fromRGB(34, 197, 94),
    Warn = Color3.fromRGB(234, 179, 8),
    Danger = Color3.fromRGB(239, 68, 68),
    Text = Color3.fromRGB(245, 242, 240),
    SubText = Color3.fromRGB(163, 150, 145),
    Stroke = Color3.fromRGB(78, 46, 32)
}
local FIXED_MODEL_ID = 4666367835
local FIXED_TITLE = "DYNEX HUB"
local FIXED_SUBTITLE = "DYNEX AMBER"
local FIXED_SERIES = "DYNEX Z SERIES"
local FIXED_TAGLINE = "BEST ROBLOX SCRIPT 2026"
local FIXED_WATERMARK = "DYNEX Z"
local FIXED_SIZE = UDim2.new(0, 720, 0, 460)
local FIXED_KEY = Enum.KeyCode.RightControl
local FIXED_FOLDER = "DynexAmberConfigs"
local function ApplyIcon(imageLabel, iconName)
    if not imageLabel or not iconName or iconName == "" then return end
    if string.find(iconName, "rbxassetid://") or string.find(iconName, "rbxthumb://") then
        imageLabel.Image = iconName
        imageLabel.ImageRectSize = Vector2.zero
        imageLabel.ImageRectOffset = Vector2.zero
        return
    end
    local cleanName = string.lower(string.gsub(iconName, "^lucide%-", ""))
    if WindIcons and WindIcons.Icon then
        local ok, iconData = pcall(function() return WindIcons.Icon(cleanName, "lucide") end)
        if ok and iconData then
            if type(iconData) == "table" then
                imageLabel.Image = iconData[1] or ""
                if iconData[2] then
                    imageLabel.ImageRectSize = iconData[2].ImageRectSize or Vector2.zero
                    imageLabel.ImageRectOffset = iconData[2].ImageRectOffset or Vector2.zero
                end
                return
            elseif type(iconData) == "string" then
                imageLabel.Image = iconData
                return
            end
        end
    end
    imageLabel.Image = FallbackLucide[cleanName] or FallbackLucide["sparkles"]
end
local function Tween(obj, time, style, dir, props)
    if not obj then return nil end
    local t = TweenService:Create(obj, TweenInfo.new(time or 0.24, style or Enum.EasingStyle.Quart, dir or Enum.EasingDirection.Out), props)
    t:Play()
    return t
end
local function Create(className, props, children)
    local inst = Instance.new(className)
    for k, v in pairs(props or {}) do
        if k ~= "Parent" then inst[k] = v end
    end
    for _, child in ipairs(children or {}) do
        child.Parent = inst
    end
    if props and props.Parent then inst.Parent = props.Parent end
    return inst
end
local function MakeDraggable(handle, target, uiScaleObj)
    local dragging, dragInput, dragStart, startPos = false, nil, nil, nil
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = target.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    handle.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            local scale = (uiScaleObj and uiScaleObj.Scale) or 1
            Tween(target, 0.06, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, {
                Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + (delta.X / scale), startPos.Y.Scale, startPos.Y.Offset + (delta.Y / scale))
            })
        end
    end)
end
local function LoadSportsCar3D(worldModel)
    for _, child in ipairs(worldModel:GetChildren()) do
        child:Destroy()
    end
    local ok, objs = pcall(function()
        return game:GetObjects("rbxassetid://" .. tostring(FIXED_MODEL_ID))
    end)
    if not ok or not objs or not objs[1] then
        return nil, 11.5
    end
    local container = Instance.new("Model")
    container.Name = "DynexCar3D"
    objs[1].Parent = container
    for _, desc in ipairs(container:GetDescendants()) do
        if desc:IsA("Script") or desc:IsA("LocalScript") or desc:IsA("Sound") then
            desc:Destroy()
        elseif desc:IsA("BasePart") then
            desc.Anchored = true
            desc.CanCollide = false
        end
    end
    container.Parent = worldModel
    local cf, size = container:GetBoundingBox()
    container:PivotTo((container:GetPivot() - cf.Position) * CFrame.Angles(0, math.pi, 0))
    local maxAxis = math.max(size.X, size.Y, size.Z)
    return container, math.max(5.5, maxAxis * 1.15)
end
local DynexAmber = {}
DynexAmber.__index = DynexAmber
function DynexAmber:CreateWindow()
    local parentGui = (gethui and gethui()) or CoreGui
    pcall(function()
        if parentGui:FindFirstChild("DN_DynexAmberUI") then parentGui.DN_DynexAmberUI:Destroy() end
    end)
    local ScreenGui = Create("ScreenGui", {
        Name = "DN_DynexAmberUI",
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        ResetOnSpawn = false
    })
    if not pcall(function() ScreenGui.Parent = parentGui end) then
        ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    end
    local Window = {
        _tabs = {},
        _quickCards = {},
        _activeTab = nil,
        _activeView = "Home",
        _minimized = false,
        _railMode = false,
        _flags = {},
        _flagSetters = {},
        _keybinds = {}
    }
    function Window:SaveConfig(profileName)
        local name = tostring(profileName or "default")
        pcall(function()
            if isfolder and makefolder and writefile then
                if not isfolder(FIXED_FOLDER) then makefolder(FIXED_FOLDER) end
                writefile(FIXED_FOLDER .. "/" .. name .. ".json", HttpService:JSONEncode(self._flags))
            end
        end)
    end
    function Window:LoadConfig(profileName)
        local name = tostring(profileName or "default")
        pcall(function()
            if isfile and readfile then
                local path = FIXED_FOLDER .. "/" .. name .. ".json"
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
        Size = FIXED_SIZE,
        Position = UDim2.new(0.5, 0, 0.5, 0),
        BackgroundColor3 = Theme.Bg,
        ClipsDescendants = true,
        Visible = false,
        Parent = ScreenGui
    }, {
        Create("UICorner", {CornerRadius = UDim.new(0, 18)}),
        Create("UIStroke", {Color = Theme.Stroke, Thickness = 1.4, Transparency = 0.3})
    })
    local WindowScale = Create("UIScale", {Scale = 1, Parent = MainFrame})
    local targetScale = 1
    local function UpdateResponsiveScale()
        local cam = workspace.CurrentCamera
        if not cam then return end
        local vp = cam.ViewportSize
        if vp.X <= 0 or vp.Y <= 0 then return end
        local scaleX = (vp.X * 0.85) / FIXED_SIZE.X.Offset
        local scaleY = (vp.Y * 0.82) / FIXED_SIZE.Y.Offset
        targetScale = math.clamp(math.min(scaleX, scaleY), 0.45, 1)
        if MainFrame.Visible then WindowScale.Scale = targetScale end
    end
    if workspace.CurrentCamera then
        workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(UpdateResponsiveScale)
        UpdateResponsiveScale()
    end
    task.spawn(function()
        local Intro = Create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.new(0, 420, 0, 170),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            BackgroundColor3 = Theme.Bg,
            ClipsDescendants = true,
            ZIndex = 50,
            Parent = ScreenGui
        }, {
            Create("UICorner", {CornerRadius = UDim.new(0, 18)}),
            Create("UIStroke", {Color = Theme.Accent, Thickness = 1.5, Transparency = 0.25})
        })
        local IntroScale = Create("UIScale", {Scale = 0.86, Parent = Intro})
        local Beam = Create("Frame", {
            Size = UDim2.new(0, 120, 1, 0),
            Position = UDim2.new(-0.4, 0, 0, 0),
            BackgroundColor3 = Theme.Accent,
            BackgroundTransparency = 0.78,
            BorderSizePixel = 0,
            ZIndex = 51,
            Parent = Intro
        }, {
            Create("UIGradient", {
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.5, 0.3),
                    NumberSequenceKeypoint.new(1, 1)
                })
            })
        })
        Create("TextLabel", {
            Size = UDim2.new(1, -32, 0, 16),
            Position = UDim2.new(0, 16, 0, 22),
            BackgroundTransparency = 1,
            Font = Enum.Font.Code,
            Text = "IGNITION SEQUENCE  •  V12 ENGINE",
            TextSize = 10,
            TextColor3 = Theme.SubText,
            ZIndex = 52,
            Parent = Intro
        })
        Create("TextLabel", {
            Size = UDim2.new(1, -32, 0, 38),
            Position = UDim2.new(0, 16, 0, 44),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBlack,
            RichText = true,
            Text = string.gsub(FIXED_SERIES, " Z ", string.format(' <font color="#%s">Z</font> ', Theme.Accent:ToHex())),
            TextSize = 28,
            TextColor3 = Theme.Text,
            ZIndex = 52,
            Parent = Intro
        })
        local RpmLbl = Create("TextLabel", {
            Size = UDim2.new(1, -40, 0, 18),
            Position = UDim2.new(0, 20, 0, 96),
            BackgroundTransparency = 1,
            Font = Enum.Font.Code,
            Text = "0 RPM   |   GEAR N",
            TextSize = 11,
            TextColor3 = Theme.Accent,
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 52,
            Parent = Intro
        })
        local TachRail = Create("Frame", {
            Size = UDim2.new(1, -40, 0, 8),
            Position = UDim2.new(0, 20, 0, 122),
            BackgroundColor3 = Theme.Card,
            ZIndex = 52,
            Parent = Intro
        }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
        local TachFill = Create("Frame", {
            Size = UDim2.new(0, 0, 1, 0),
            BackgroundColor3 = Theme.Accent,
            ZIndex = 53,
            Parent = TachRail
        }, {
            Create("UICorner", {CornerRadius = UDim.new(1, 0)}),
            Create("UIGradient", {Color = ColorSequence.new(Theme.Accent, Theme.Danger)})
        })
        Tween(IntroScale, 0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Scale = 1})
        Tween(Beam, 0.9, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut, {Position = UDim2.new(1.2, 0, 0, 0)})
        Tween(TachFill, 0.95, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {Size = UDim2.new(1, 0, 1, 0)})
        for step = 1, 18 do
            local rpm = math.floor((step / 18) * 9000)
            local gear = step < 6 and "1" or (step < 12 and "2" or "3")
            RpmLbl.Text = string.format("%d RPM   |   GEAR %s   •   READY", rpm, gear)
            task.wait(0.05)
        end
        task.wait(0.2)
        Tween(IntroScale, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.In, {Scale = 0.9})
        Tween(Intro, 0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.In, {BackgroundTransparency = 1})
        task.wait(0.26)
        Intro:Destroy()
        WindowScale.Scale = targetScale * 0.9
        MainFrame.Visible = true
        Tween(WindowScale, 0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Scale = targetScale})
    end)
    Create("Frame", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Theme.Accent,
        BackgroundTransparency = 0.92,
        ZIndex = 0,
        Parent = MainFrame
    }, {
        Create("UIGradient", {
            Rotation = 65,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.85),
                NumberSequenceKeypoint.new(0.5, 0.45),
                NumberSequenceKeypoint.new(1, 0.92)
            })
        })
    })
    local Topbar = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 62),
        BackgroundTransparency = 1,
        ZIndex = 5,
        Parent = MainFrame
    })
    MakeDraggable(Topbar, MainFrame, WindowScale)
    local LogoIcon = Create("ImageLabel", {
        Size = UDim2.new(0, 26, 0, 26),
        Position = UDim2.new(0, 22, 0.5, -13),
        BackgroundTransparency = 1,
        ImageColor3 = Theme.Accent,
        Parent = Topbar
    })
    ApplyIcon(LogoIcon, "sparkles")
    Create("TextLabel", {
        Size = UDim2.new(0, 190, 0, 20),
        Position = UDim2.new(0, 56, 0, 13),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack,
        Text = FIXED_TITLE,
        TextSize = 15,
        TextColor3 = Theme.Text,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = Topbar
    })
    Create("TextLabel", {
        Size = UDim2.new(0, 190, 0, 14),
        Position = UDim2.new(0, 56, 0, 33),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        Text = FIXED_SUBTITLE,
        TextSize = 10,
        TextColor3 = Theme.Accent,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = Topbar
    })
    local PillBar = Create("Frame", {
        AnchorPoint = Vector2.new(1, 0.5),
        Size = UDim2.new(0, 276, 0, 34),
        Position = UDim2.new(1, -56, 0.5, 0),
        BackgroundColor3 = Theme.Sidebar,
        Parent = Topbar
    }, {
        Create("UICorner", {CornerRadius = UDim.new(1, 0)}),
        Create("UIStroke", {Color = Theme.Stroke, Thickness = 1, Transparency = 0.4})
    })
    local PillHighlight = Create("Frame", {
        Size = UDim2.new(0, 90, 1, -4),
        Position = UDim2.new(0, 2, 0, 2),
        BackgroundColor3 = Theme.Accent,
        ZIndex = 1,
        Parent = PillBar
    }, {
        Create("UICorner", {CornerRadius = UDim.new(1, 0)})
    })
    local CloseBtn = Create("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5),
        Size = UDim2.new(0, 32, 0, 32),
        Position = UDim2.new(1, -16, 0.5, 0),
        BackgroundColor3 = Theme.Card,
        Text = "×",
        Font = Enum.Font.GothamBold,
        TextSize = 20,
        TextColor3 = Theme.SubText,
        AutoButtonColor = false,
        Parent = Topbar
    }, {
        Create("UICorner", {CornerRadius = UDim.new(1, 0)}),
        Create("UIStroke", {Color = Theme.Stroke, Thickness = 1, Transparency = 0.45})
    })
    local ViewsHolder = Create("Frame", {
        Size = UDim2.new(1, 0, 1, -62),
        Position = UDim2.new(0, 0, 0, 62),
        BackgroundTransparency = 1,
        ZIndex = 2,
        Parent = MainFrame
    })
    local HomeView = Create("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Visible = true, Parent = ViewsHolder})
    local PagesView = Create("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Visible = false, Parent = ViewsHolder})
    local AboutView = Create("Frame", {Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Visible = false, Parent = ViewsHolder})
    local NavButtons = {}
    local navDefs = {
        {Id = "Home", Label = "Home", X = 2},
        {Id = "Pages", Label = "Pages", X = 93},
        {Id = "About", Label = "About", X = 184}
    }
    local function SwitchView(viewId)
        Window._activeView = viewId
        HomeView.Visible = (viewId == "Home")
        PagesView.Visible = (viewId == "Pages")
        AboutView.Visible = (viewId == "About")
        for _, def in ipairs(navDefs) do
            local btn = NavButtons[def.Id]
            if def.Id == viewId then
                Tween(PillHighlight, 0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Position = UDim2.new(0, def.X, 0, 2)})
                Tween(btn, 0.2, nil, nil, {TextColor3 = Color3.fromRGB(255, 255, 255)})
            else
                Tween(btn, 0.2, nil, nil, {TextColor3 = Theme.SubText})
            end
        end
    end
    for _, def in ipairs(navDefs) do
        local b = Create("TextButton", {
            Size = UDim2.new(0, 90, 1, 0),
            Position = UDim2.new(0, def.X, 0, 0),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            Text = def.Label,
            TextSize = 11,
            TextColor3 = def.Id == "Home" and Color3.fromRGB(255, 255, 255) or Theme.SubText,
            ZIndex = 2,
            Parent = PillBar
        })
        b.MouseButton1Click:Connect(function() SwitchView(def.Id) end)
        NavButtons[def.Id] = b
    end
    Create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 150),
        Position = UDim2.new(0, 0, 0, 92),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack,
        Text = FIXED_WATERMARK,
        TextSize = 116,
        TextColor3 = Theme.Accent,
        TextTransparency = 0.84,
        ZIndex = 1,
        Parent = HomeView
    })
    Create("TextLabel", {
        Size = UDim2.new(0, 320, 0, 16),
        Position = UDim2.new(0, 28, 0, 4),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        Text = "W E L C O M E   T O",
        TextSize = 10,
        TextColor3 = Theme.SubText,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3,
        Parent = HomeView
    })
    Create("TextLabel", {
        Size = UDim2.new(1, -56, 0, 40),
        Position = UDim2.new(0, 28, 0, 22),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack,
        RichText = true,
        Text = string.gsub(FIXED_SERIES, " Z ", string.format(' <font color="#%s">Z</font> ', Theme.Accent:ToHex())),
        TextSize = 32,
        TextColor3 = Theme.Text,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3,
        Parent = HomeView
    })
    Create("Frame", {
        Size = UDim2.new(0, 34, 0, 2),
        Position = UDim2.new(0, 28, 0, 72),
        BackgroundColor3 = Theme.Accent,
        BorderSizePixel = 0,
        ZIndex = 3,
        Parent = HomeView
    })
    Create("TextLabel", {
        Size = UDim2.new(0, 360, 0, 16),
        Position = UDim2.new(0, 72, 0, 65),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        Text = FIXED_TAGLINE,
        TextSize = 11,
        TextColor3 = Theme.SubText,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3,
        Parent = HomeView
    })
    local Viewport = Create("ViewportFrame", {
        Size = UDim2.new(1, -40, 0, 205),
        Position = UDim2.new(0, 20, 0, 74),
        BackgroundTransparency = 1,
        Ambient = Color3.fromRGB(185, 175, 165),
        LightColor = Color3.fromRGB(255, 230, 210),
        LightDirection = Vector3.new(-1, -1, -1),
        ZIndex = 2,
        Parent = HomeView
    })
    local WorldModel = Create("WorldModel", {Parent = Viewport})
    local VCam = Create("Camera", {FieldOfView = 32, Parent = Viewport})
    Viewport.CurrentCamera = VCam
    local camAngle = math.rad(35)
    local camPitch = math.rad(13)
    local function SetStaticCamera(dist)
        local x = math.sin(camAngle) * math.cos(camPitch) * dist
        local y = math.sin(camPitch) * dist
        local z = math.cos(camAngle) * math.cos(camPitch) * dist
        VCam.CFrame = CFrame.lookAt(Vector3.new(x, y, z), Vector3.zero)
    end
    SetStaticCamera(11.5)
    task.spawn(function()
        local _, autoDist = LoadSportsCar3D(WorldModel)
        if autoDist then SetStaticCamera(autoDist) end
    end)
    Create("TextLabel", {
        Size = UDim2.new(0, 200, 0, 16),
        Position = UDim2.new(0, 28, 1, -116),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        Text = "QUICK TABS",
        TextSize = 10,
        TextColor3 = Theme.SubText,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3,
        Parent = HomeView
    })
    local QuickGrid = Create("Frame", {
        Size = UDim2.new(1, -56, 0, 82),
        Position = UDim2.new(0, 28, 1, -96),
        BackgroundTransparency = 1,
        ZIndex = 3,
        Parent = HomeView
    }, {
        Create("UIGridLayout", {
            CellSize = UDim2.new(0.25, -9, 1, 0),
            CellPadding = UDim2.new(0, 12, 0, 0),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    })
    local Sidebar = Create("Frame", {
        Size = UDim2.new(0, 168, 1, -24),
        Position = UDim2.new(0, 18, 0, 8),
        BackgroundColor3 = Theme.Sidebar,
        ClipsDescendants = false,
        ZIndex = 4,
        Parent = PagesView
    }, {
        Create("UICorner", {CornerRadius = UDim.new(0, 14)}),
        Create("UIStroke", {Color = Theme.Stroke, Thickness = 1, Transparency = 0.45})
    })
    local CollapseBtn = Create("TextButton", {
        AnchorPoint = Vector2.new(0.5, 0),
        Size = UDim2.new(0, 24, 0, 24),
        Position = UDim2.new(1, 0, 0, 16),
        BackgroundColor3 = Theme.Card,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 8,
        Parent = Sidebar
    }, {
        Create("UICorner", {CornerRadius = UDim.new(1, 0)}),
        Create("UIStroke", {Color = Theme.Stroke, Thickness = 1.2, Transparency = 0.3})
    })
    local CollapseIcon = Create("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.new(0, 12, 0, 12),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        BackgroundTransparency = 1,
        ImageColor3 = Theme.Text,
        ZIndex = 9,
        Parent = CollapseBtn
    })
    ApplyIcon(CollapseIcon, "chevron-left")
    local TabScroll = Create("ScrollingFrame", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 0,
        ClipsDescendants = true,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Parent = Sidebar
    })
    local ActivePill = Create("Frame", {
        Size = UDim2.new(1, -16, 0, 38),
        Position = UDim2.new(0, 8, 0, 10),
        BackgroundColor3 = Theme.AccentDark,
        BackgroundTransparency = 0.35,
        ZIndex = 1,
        Parent = TabScroll
    }, {
        Create("UICorner", {CornerRadius = UDim.new(0, 10)}),
        Create("UIStroke", {Color = Theme.Accent, Thickness = 1, Transparency = 0.55})
    })
    local TabList = Create("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        ZIndex = 2,
        Parent = TabScroll
    }, {
        Create("UIListLayout", {Padding = UDim.new(0, 6), HorizontalAlignment = Enum.HorizontalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder}),
        Create("UIPadding", {PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10)})
    })
    local SearchBar = Create("Frame", {
        Size = UDim2.new(1, -220, 0, 32),
        Position = UDim2.new(0, 204, 0, 8),
        BackgroundColor3 = Theme.Input,
        Parent = PagesView
    }, {
        Create("UICorner", {CornerRadius = UDim.new(0, 9)}),
        Create("UIStroke", {Color = Theme.Stroke, Thickness = 1, Transparency = 0.45})
    })
    local SearchIcon = Create("ImageLabel", {
        Size = UDim2.new(0, 14, 0, 14),
        Position = UDim2.new(0, 10, 0.5, -7),
        BackgroundTransparency = 1,
        ImageColor3 = Theme.SubText,
        Parent = SearchBar
    })
    ApplyIcon(SearchIcon, "search")
    local SearchInput = Create("TextBox", {
        Size = UDim2.new(1, -34, 1, 0),
        Position = UDim2.new(0, 30, 0, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        PlaceholderText = "Search features...",
        PlaceholderColor3 = Theme.SubText,
        Text = "",
        TextSize = 11,
        TextColor3 = Theme.Text,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        Parent = SearchBar
    })
    local PageHolder = Create("Frame", {
        Size = UDim2.new(1, -220, 1, -64),
        Position = UDim2.new(0, 204, 0, 48),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Parent = PagesView
    })
    CollapseBtn.MouseEnter:Connect(function()
        Tween(CollapseBtn, 0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Size = UDim2.new(0, 27, 0, 27)})
    end)
    CollapseBtn.MouseLeave:Connect(function()
        Tween(CollapseBtn, 0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Size = UDim2.new(0, 24, 0, 24)})
    end)
    CollapseBtn.MouseButton1Click:Connect(function()
        Window._railMode = not Window._railMode
        local rail = Window._railMode
        Tween(Sidebar, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Size = UDim2.new(0, rail and 58 or 168, 1, -24)})
        Tween(CollapseIcon, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Rotation = rail and 180 or 0})
        Tween(SearchBar, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {
            Position = UDim2.new(0, rail and 94 or 204, 0, 8),
            Size = UDim2.new(1, rail and -110 or -220, 0, 32)
        })
        Tween(PageHolder, 0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {
            Position = UDim2.new(0, rail and 94 or 204, 0, 48),
            Size = UDim2.new(1, rail and -110 or -220, 1, -64)
        })
        for _, tab in ipairs(Window._tabs) do
            Tween(tab._lbl, rail and 0.16 or 0.32, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {
                TextTransparency = rail and 1 or 0,
                Position = UDim2.new(0, rail and 24 or 34, 0, 0)
            })
        end
    end)
    local AboutCard = Create("Frame", {
        Size = UDim2.new(1, -48, 0, 150),
        Position = UDim2.new(0, 24, 0, 16),
        BackgroundColor3 = Theme.Card,
        Parent = AboutView
    }, {
        Create("UICorner", {CornerRadius = UDim.new(0, 14)}),
        Create("UIStroke", {Color = Theme.Stroke, Thickness = 1.2, Transparency = 0.35})
    })
    Create("TextLabel", {
        Size = UDim2.new(1, -32, 0, 26),
        Position = UDim2.new(0, 18, 0, 18),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack,
        Text = FIXED_SERIES .. " — " .. FIXED_SUBTITLE,
        TextSize = 18,
        TextColor3 = Theme.Accent,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = AboutCard
    })
    Create("TextLabel", {
        Size = UDim2.new(1, -32, 0, 86),
        Position = UDim2.new(0, 18, 0, 50),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamMedium,
        Text = string.format("Player: @%s\nPlace ID: %d\n3D Model ID: %d\nToggle Menu Key: %s", LocalPlayer.Name, game.PlaceId, FIXED_MODEL_ID, FIXED_KEY.Name),
        TextSize = 12,
        TextColor3 = Theme.SubText,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        Parent = AboutCard
    })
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
    local function ToggleUI()
        Window._minimized = not Window._minimized
        MainFrame.Visible = not Window._minimized
    end
    CloseBtn.MouseButton1Click:Connect(ToggleUI)
    UserInputService.InputBegan:Connect(function(inp, gpe)
        if not gpe then
            if inp.KeyCode == FIXED_KEY then
                ToggleUI()
            end
            for _, kb in ipairs(Window._keybinds) do
                if kb.Key and inp.KeyCode == kb.Key then
                    task.spawn(kb.Trigger)
                end
            end
        end
    end)
    local NotifyRegion = Create("Frame", {
        AnchorPoint = Vector2.new(1, 1),
        Size = UDim2.new(0, 310, 0, 76),
        Position = UDim2.new(1, -18, 1, -18),
        BackgroundTransparency = 1,
        ZIndex = 20,
        Parent = ScreenGui
    })
    local toasts = {}
    local stackOpen = false
    local stackPaused = false
    local TOAST_H = 56
    local TOAST_GAP = 8
    local MAX_TOASTS = 3
    local function LayoutToasts()
        local live = {}
        for _, t in ipairs(toasts) do
            if not t.gone then table.insert(live, t) end
        end
        local n = #live
        for k, t in ipairs(live) do
            local i = n - k
            local y = stackOpen and (-i * (TOAST_H + TOAST_GAP)) or (-i * 11)
            local s = stackOpen and 1 or (1 - i * 0.055)
            local visible = (i < MAX_TOASTS)
            t.card.ZIndex = 30 - i
            t.targetY = y
            if not t.dragging then
                Tween(t.card, 0.52, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {
                    Position = UDim2.new(0.5, 0, 1, y),
                    BackgroundTransparency = visible and 0 or 1
                })
                Tween(t.scale, 0.52, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Scale = s})
            end
            local backFade = (not stackOpen and i > 0)
            Tween(t.titleLbl, 0.22, nil, nil, {TextTransparency = (not visible or backFade) and 1 or 0})
            Tween(t.descLbl, 0.22, nil, nil, {TextTransparency = (not visible or backFade) and 1 or 0})
            Tween(t.okBadge, 0.22, nil, nil, {BackgroundTransparency = (not visible or backFade) and 1 or 0})
            Tween(t.closeBtn, 0.22, nil, nil, {TextTransparency = (not visible or backFade) and 1 or 0})
        end
        local regH = (stackOpen and n > 1) and (n * TOAST_H + (n - 1) * TOAST_GAP) or (TOAST_H + 22)
        NotifyRegion.Size = UDim2.new(0, 310, 0, regH)
    end
    local function DismissToast(t, dir)
        if t.gone then return end
        t.gone = true
        if t.barTween then t.barTween:Cancel() end
        LayoutToasts()
        if dir then
            Tween(t.card, 0.26, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {
                Position = UDim2.new(0.5, dir * 340, 1, t.targetY or 0),
                BackgroundTransparency = 1
            })
        else
            Tween(t.card, 0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.In, {
                Position = UDim2.new(0.5, 0, 1, (t.targetY or 0) + 16),
                BackgroundTransparency = 1
            })
            Tween(t.scale, 0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.In, {Scale = 0.9})
        end
        task.delay(0.28, function()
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
                if not t.gone and not stackPaused and t.timerToken == token then
                    DismissToast(t, nil)
                end
            end)
        end
    end
    NotifyRegion.MouseEnter:Connect(function()
        stackOpen = true
        stackPaused = true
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
        stackOpen = false
        stackPaused = false
        for _, t in ipairs(toasts) do
            if not t.gone then StartToastTimer(t) end
        end
        LayoutToasts()
    end)
    function Window:Notify(nCfg)
        nCfg = nCfg or {}
        local dur = tonumber(nCfg.Duration) or 4
        local titleStr = tostring(nCfg.Title or "Notification")
        local contentStr = tostring(nCfg.Content or "")
        local nType = string.lower(tostring(nCfg.Type or ""))
        local combined = string.lower(titleStr .. " " .. contentStr)
        local badgeColor = Theme.Warn
        local badgeIcon = "bell"
        if nType == "error" or nType == "off" or nType == "disable" or string.find(combined, "disable") or string.find(combined, "error") or string.find(combined, "fail") or string.find(combined, "tắt") then
            badgeColor = Theme.Danger
            badgeIcon = "x"
        elseif nType == "success" or nType == "on" or nType == "enable" or string.find(combined, "enable") or string.find(combined, "saved") or string.find(combined, "success") then
            badgeColor = Theme.Mint
            badgeIcon = "check"
        end
        if nCfg.Icon then badgeIcon = nCfg.Icon end
        local Card = Create("Frame", {
            AnchorPoint = Vector2.new(0.5, 1),
            Size = UDim2.new(1, 0, 0, TOAST_H),
            Position = UDim2.new(0.5, 0, 1, 72),
            BackgroundColor3 = Theme.Card,
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            Parent = NotifyRegion
        }, {
            Create("UICorner", {CornerRadius = UDim.new(0, 15)}),
            Create("UIStroke", {Color = Theme.Stroke, Thickness = 1.2, Transparency = 0.25})
        })
        local CardScale = Create("UIScale", {Scale = 0.9, Parent = Card})
        local OkBadge = Create("Frame", {
            AnchorPoint = Vector2.new(0, 0.5),
            Size = UDim2.new(0, 22, 0, 22),
            Position = UDim2.new(0, 14, 0.5, 0),
            BackgroundColor3 = badgeColor,
            Parent = Card
        }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
        local OkScale = Create("UIScale", {Scale = 0.3, Parent = OkBadge})
        local OkIcon = Create("ImageLabel", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = UDim2.new(0, 13, 0, 13),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            BackgroundTransparency = 1,
            ImageColor3 = Theme.Bg,
            Parent = OkBadge
        })
        ApplyIcon(OkIcon, badgeIcon)
        Tween(OkScale, 0.48, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Scale = 1})
        local TitleLbl = Create("TextLabel", {
            Size = UDim2.new(1, -84, 0, 18),
            Position = UDim2.new(0, 46, 0, 10),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            Text = titleStr,
            TextSize = 12,
            TextColor3 = Theme.Text,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Parent = Card
        })
        local DescLbl = Create("TextLabel", {
            Size = UDim2.new(1, -84, 0, 16),
            Position = UDim2.new(0, 46, 0, 28),
            BackgroundTransparency = 1,
            Font = Enum.Font.Gotham,
            Text = contentStr,
            TextSize = 10,
            TextColor3 = Theme.SubText,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Parent = Card
        })
        local XBtn = Create("TextButton", {
            AnchorPoint = Vector2.new(1, 0.5),
            Size = UDim2.new(0, 24, 0, 24),
            Position = UDim2.new(1, -10, 0.5, 0),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            Text = "×",
            TextSize = 16,
            TextColor3 = Theme.SubText,
            Parent = Card
        })
        local BarHolder = Create("Frame", {
            Size = UDim2.new(1, -32, 0, 2),
            Position = UDim2.new(0, 16, 1, -2),
            BackgroundTransparency = 1,
            Parent = Card
        })
        local Bar = Create("Frame", {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundColor3 = badgeColor,
            BackgroundTransparency = 0.2,
            BorderSizePixel = 0,
            Parent = BarHolder
        }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
        local t = {
            card = Card,
            scale = CardScale,
            okBadge = OkBadge,
            titleLbl = TitleLbl,
            descLbl = DescLbl,
            closeBtn = XBtn,
            bar = Bar,
            left = dur,
            gone = false,
            dragging = false,
            dx = 0
        }
        XBtn.MouseButton1Click:Connect(function() DismissToast(t, nil) end)
        local startX = 0
        Card.InputBegan:Connect(function(inp)
            if t.gone then return end
            if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                t.dragging = true
                startX = inp.Position.X
                t.dx = 0
            end
        end)
        UserInputService.InputChanged:Connect(function(inp)
            if t.dragging and not t.gone and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
                t.dx = inp.Position.X - startX
                Card.Position = UDim2.new(0.5, t.dx, 1, t.targetY or 0)
                Card.BackgroundTransparency = math.clamp(math.abs(t.dx) / 300, 0, 0.65)
            end
        end)
        UserInputService.InputEnded:Connect(function(inp)
            if t.dragging and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
                t.dragging = false
                if math.abs(t.dx) > 75 then
                    DismissToast(t, t.dx > 0 and 1 or -1)
                else
                    LayoutToasts()
                end
            end
        end)
        table.insert(toasts, t)
        local liveCount = 0
        local oldest = nil
        for _, item in ipairs(toasts) do
            if not item.gone then
                liveCount += 1
                if not oldest then oldest = item end
            end
        end
        if liveCount > MAX_TOASTS and oldest then
            DismissToast(oldest, nil)
        end
        LayoutToasts()
        StartToastTimer(t)
    end
    function Window:AddTab(tCfg)
        tCfg = tCfg or {}
        local tabTitle = tostring(tCfg.Title or "Tab")
        local tabDesc = tostring(tCfg.Description or "Quick access")
        local tabIcon = tostring(tCfg.Icon or "layers")
        local tabIndex = #self._tabs + 1
        local TabBtn = Create("TextButton", {
            Size = UDim2.new(1, -16, 0, 38),
            BackgroundTransparency = 1,
            Text = "",
            AutoButtonColor = false,
            LayoutOrder = tabIndex,
            Parent = TabList
        }, {Create("UICorner", {CornerRadius = UDim.new(0, 10)})})
        local TIcon = Create("ImageLabel", {
            Size = UDim2.new(0, 17, 0, 17),
            Position = UDim2.new(0, 12, 0.5, -8.5),
            BackgroundTransparency = 1,
            ImageColor3 = Theme.SubText,
            Parent = TabBtn
        })
        ApplyIcon(TIcon, tabIcon)
        local TLbl = Create("TextLabel", {
            Size = UDim2.new(1, -40, 1, 0),
            Position = UDim2.new(0, 34, 0, 0),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            Text = tabTitle,
            TextSize = 12,
            TextColor3 = Theme.SubText,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd,
            Parent = TabBtn
        })
        local Page = Create("ScrollingFrame", {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = Theme.Accent,
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            Visible = false,
            Parent = PageHolder
        }, {
            Create("UIListLayout", {Padding = UDim.new(0, 7), SortOrder = Enum.SortOrder.LayoutOrder}),
            Create("UIPadding", {PaddingTop = UDim.new(0, 3), PaddingBottom = UDim.new(0, 12), PaddingRight = UDim.new(0, 8)})
        })
        local TabObj = {_btn = TabBtn, _icon = TIcon, _lbl = TLbl, _page = Page, _index = tabIndex, _order = 0}
        local function SelectThisTab()
            for _, other in ipairs(Window._tabs) do
                other._page.Visible = false
                Tween(other._icon, 0.2, nil, nil, {ImageColor3 = Theme.SubText})
                Tween(other._lbl, 0.2, nil, nil, {TextColor3 = Theme.SubText})
            end
            Window._activeTab = TabObj
            Page.Visible = true
            Tween(TIcon, 0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {ImageColor3 = Theme.Accent})
            Tween(TLbl, 0.2, nil, nil, {TextColor3 = Theme.Text})
            local targetY = 10 + (tabIndex - 1) * 44
            Tween(ActivePill, 0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Position = UDim2.new(0, 8, 0, targetY)})
            ApplySearchFilter()
        end
        TabBtn.MouseButton1Click:Connect(SelectThisTab)
        if #self._quickCards < 4 and tCfg.QuickTab ~= false then
            local QCard = Create("TextButton", {
                BackgroundColor3 = Theme.Card,
                Text = "",
                AutoButtonColor = false,
                LayoutOrder = #self._quickCards + 1,
                Parent = QuickGrid
            }, {
                Create("UICorner", {CornerRadius = UDim.new(0, 12)}),
                Create("UIStroke", {Color = Theme.Accent, Thickness = 1.2, Transparency = 0.35}),
                Create("UIGradient", {Rotation = 135, Color = ColorSequence.new(Theme.AccentDark, Theme.Card)})
            })
            Create("TextLabel", {
                Size = UDim2.new(1, -44, 0, 18),
                Position = UDim2.new(0, 12, 0, 12),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamBlack,
                Text = string.upper(tabTitle),
                TextSize = 12,
                TextColor3 = Theme.Text,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = QCard
            })
            Create("TextLabel", {
                Size = UDim2.new(1, -46, 0, 38),
                Position = UDim2.new(0, 12, 0, 32),
                BackgroundTransparency = 1,
                Font = Enum.Font.Gotham,
                Text = tabDesc,
                TextSize = 10,
                TextColor3 = Theme.SubText,
                TextWrapped = true,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
                Parent = QCard
            })
            local QIcon = Create("ImageLabel", {
                Size = UDim2.new(0, 22, 0, 22),
                Position = UDim2.new(1, -32, 0.5, -11),
                BackgroundTransparency = 1,
                ImageColor3 = Theme.Accent,
                Parent = QCard
            })
            ApplyIcon(QIcon, tabIcon)
            QCard.MouseEnter:Connect(function() Tween(QCard, 0.18, nil, nil, {BackgroundColor3 = Theme.CardHover}) end)
            QCard.MouseLeave:Connect(function() Tween(QCard, 0.18, nil, nil, {BackgroundColor3 = Theme.Card}) end)
            QCard.MouseButton1Click:Connect(function()
                SelectThisTab()
                SwitchView("Pages")
            end)
            table.insert(self._quickCards, QCard)
        end
        function TabObj:AddSection(title)
            self._order += 1
            local sTitle = type(title) == "table" and title.Title or tostring(title or "SECTION")
            local Lbl = Create("TextLabel", {
                Size = UDim2.new(1, 0, 0, 22),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamBlack,
                Text = string.upper(sTitle),
                TextSize = 11,
                TextColor3 = Theme.Accent,
                TextXAlignment = Enum.TextXAlignment.Left,
                LayoutOrder = self._order,
                Parent = Page
            })
            Lbl:SetAttribute("SearchKey", sTitle)
            return Lbl
        end
        function TabObj:AddButton(bCfg)
            bCfg = bCfg or {}
            self._order += 1
            local bTitle = tostring(bCfg.Title or "Button")
            local bDesc = tostring(bCfg.Description or "")
            local callback = bCfg.Callback or function() end
            local Card = Create("TextButton", {
                Size = UDim2.new(1, 0, 0, bDesc ~= "" and 50 or 40),
                BackgroundColor3 = Theme.Card,
                Text = "",
                AutoButtonColor = false,
                LayoutOrder = self._order,
                Parent = Page
            }, {
                Create("UICorner", {CornerRadius = UDim.new(0, 9)}),
                Create("UIStroke", {Color = Theme.Stroke, Thickness = 1, Transparency = 0.45})
            })
            Card:SetAttribute("SearchKey", bTitle .. " " .. bDesc)
            Create("TextLabel", {
                Size = UDim2.new(1, -46, 0, 17),
                Position = UDim2.new(0, 13, 0, bDesc ~= "" and 8 or 11),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamBold,
                Text = bTitle,
                TextSize = 12,
                TextColor3 = Theme.Text,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = Card
            })
            if bDesc ~= "" then
                Create("TextLabel", {
                    Size = UDim2.new(1, -46, 0, 14),
                    Position = UDim2.new(0, 13, 0, 27),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.Gotham,
                    Text = bDesc,
                    TextSize = 10,
                    TextColor3 = Theme.SubText,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = Card
                })
            end
            local Arrow = Create("ImageLabel", {
                Size = UDim2.new(0, 15, 0, 15),
                Position = UDim2.new(1, -26, 0.5, -7.5),
                BackgroundTransparency = 1,
                ImageColor3 = Theme.Accent,
                Parent = Card
            })
            ApplyIcon(Arrow, bCfg.Icon or "chevron-right")
            Card.MouseEnter:Connect(function() Tween(Card, 0.16, nil, nil, {BackgroundColor3 = Theme.CardHover}) end)
            Card.MouseLeave:Connect(function() Tween(Card, 0.16, nil, nil, {BackgroundColor3 = Theme.Card}) end)
            Card.MouseButton1Click:Connect(function() task.spawn(callback) end)
        end
        function TabObj:AddToggle(tgCfg)
            tgCfg = tgCfg or {}
            self._order += 1
            local tTitle = tostring(tgCfg.Title or "Toggle")
            local tDesc = tostring(tgCfg.Description or "")
            local flag = tgCfg.Flag
            local state = tgCfg.Default == true
            local callback = tgCfg.Callback or function() end
            if flag then Window._flags[flag] = state end
            local Card = Create("Frame", {
                Size = UDim2.new(1, 0, 0, tDesc ~= "" and 50 or 40),
                BackgroundColor3 = Theme.Card,
                LayoutOrder = self._order,
                Parent = Page
            }, {
                Create("UICorner", {CornerRadius = UDim.new(0, 9)}),
                Create("UIStroke", {Color = Theme.Stroke, Thickness = 1, Transparency = 0.45})
            })
            Card:SetAttribute("SearchKey", tTitle .. " " .. tDesc)
            Create("TextLabel", {
                Size = UDim2.new(1, -56, 0, 17),
                Position = UDim2.new(0, 13, 0, tDesc ~= "" and 8 or 11),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamBold,
                Text = tTitle,
                TextSize = 12,
                TextColor3 = Theme.Text,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = Card
            })
            if tDesc ~= "" then
                Create("TextLabel", {
                    Size = UDim2.new(1, -56, 0, 14),
                    Position = UDim2.new(0, 13, 0, 27),
                    BackgroundTransparency = 1,
                    Font = Enum.Font.Gotham,
                    Text = tDesc,
                    TextSize = 10,
                    TextColor3 = Theme.SubText,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Parent = Card
                })
            end
            local Box = Create("TextButton", {
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -13, 0.5, 0),
                Size = UDim2.new(0, 22, 0, 22),
                BackgroundColor3 = state and Theme.Accent or Theme.Input,
                Text = "",
                AutoButtonColor = false,
                Parent = Card
            }, {Create("UICorner", {CornerRadius = UDim.new(0, 6)})})
            local BoxStroke = Create("UIStroke", {Color = state and Theme.Accent or Theme.Stroke, Thickness = 1.2, Transparency = 0.2, Parent = Box})
            local CheckIcon = Create("ImageLabel", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = state and UDim2.new(0, 14, 0, 14) or UDim2.new(0, 4, 0, 4),
                BackgroundTransparency = 1,
                ImageColor3 = Color3.fromRGB(255, 255, 255),
                ImageTransparency = state and 0 or 1,
                Parent = Box
            })
            ApplyIcon(CheckIcon, "check")
            local Controller = {}
            function Controller:SetValue(val)
                state = (val == true)
                if flag then Window._flags[flag] = state end
                Tween(Box, 0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {BackgroundColor3 = state and Theme.Accent or Theme.Input})
                Tween(BoxStroke, 0.2, nil, nil, {Color = state and Theme.Accent or Theme.Stroke})
                Tween(CheckIcon, 0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {
                    Size = state and UDim2.new(0, 14, 0, 14) or UDim2.new(0, 4, 0, 4),
                    ImageTransparency = state and 0 or 1
                })
                task.spawn(callback, state)
            end
            if flag then Window._flagSetters[flag] = function(v) Controller:SetValue(v) end end
            Box.MouseButton1Click:Connect(function() Controller:SetValue(not state) end)
            return Controller
        end
        function TabObj:AddSlider(sCfg)
            sCfg = sCfg or {}
            self._order += 1
            local sTitle = tostring(sCfg.Title or "Slider")
            local flag = sCfg.Flag
            local minVal = tonumber(sCfg.Min) or 0
            local maxVal = tonumber(sCfg.Max) or 100
            local curVal = math.clamp(tonumber(sCfg.Default) or minVal, minVal, maxVal)
            local suffix = tostring(sCfg.Suffix or "")
            local callback = sCfg.Callback or function() end
            if flag then Window._flags[flag] = curVal end
            local Card = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 56),
                BackgroundColor3 = Theme.Card,
                LayoutOrder = self._order,
                Parent = Page
            }, {
                Create("UICorner", {CornerRadius = UDim.new(0, 9)}),
                Create("UIStroke", {Color = Theme.Stroke, Thickness = 1, Transparency = 0.45})
            })
            Card:SetAttribute("SearchKey", sTitle)
            Create("TextLabel", {
                Size = UDim2.new(1, -96, 0, 17),
                Position = UDim2.new(0, 13, 0, 8),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamBold,
                Text = sTitle,
                TextSize = 12,
                TextColor3 = Theme.Text,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = Card
            })
            local ValBadge = Create("TextLabel", {
                Size = UDim2.new(0, 72, 0, 19),
                Position = UDim2.new(1, -85, 0, 7),
                BackgroundColor3 = Theme.Input,
                Font = Enum.Font.Code,
                Text = tostring(curVal) .. suffix,
                TextSize = 11,
                TextColor3 = Theme.Accent,
                Parent = Card
            }, {Create("UICorner", {CornerRadius = UDim.new(0, 6)})})
            local Rail = Create("TextButton", {
                Size = UDim2.new(1, -28, 0, 6),
                Position = UDim2.new(0, 14, 0, 38),
                BackgroundColor3 = Theme.Input,
                Text = "",
                AutoButtonColor = false,
                Parent = Card
            }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
            local Fill = Create("Frame", {
                Size = UDim2.new((curVal - minVal) / math.max(1, maxVal - minVal), 0, 1, 0),
                BackgroundColor3 = Theme.Accent,
                Parent = Rail
            }, {
                Create("UICorner", {CornerRadius = UDim.new(1, 0)}),
                Create("UIGradient", {Color = ColorSequence.new(Theme.Accent, Theme.AccentSecondary)})
            })
            local Knob = Create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0),
                Size = UDim2.new(0, 14, 0, 14),
                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                ZIndex = 4,
                Parent = Fill
            }, {
                Create("UICorner", {CornerRadius = UDim.new(1, 0)}),
                Create("UIStroke", {Color = Theme.Accent, Thickness = 2})
            })
            local dragging = false
            local function SetSliderValue(v)
                curVal = math.clamp(math.floor(tonumber(v) or minVal + 0.5), minVal, maxVal)
                if flag then Window._flags[flag] = curVal end
                ValBadge.Text = tostring(curVal) .. suffix
                Tween(Fill, 0.06, Enum.EasingStyle.Sine, Enum.EasingDirection.Out, {
                    Size = UDim2.new((curVal - minVal) / math.max(1, maxVal - minVal), 0, 1, 0)
                })
                task.spawn(callback, curVal)
            end
            if flag then Window._flagSetters[flag] = SetSliderValue end
            local function UpdateFromInput(input)
                local alpha = math.clamp((input.Position.X - Rail.AbsolutePosition.X) / math.max(1, Rail.AbsoluteSize.X), 0, 1)
                SetSliderValue(minVal + (maxVal - minVal) * alpha)
            end
            Rail.MouseEnter:Connect(function()
                if not dragging then Tween(Knob, 0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Size = UDim2.new(0, 16, 0, 16)}) end
            end)
            Rail.MouseLeave:Connect(function()
                if not dragging then Tween(Knob, 0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {Size = UDim2.new(0, 14, 0, 14)}) end
            end)
            Rail.InputBegan:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                    dragging = true
                    Tween(Knob, 0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Size = UDim2.new(0, 18, 0, 18)})
                    UpdateFromInput(inp)
                end
            end)
            UserInputService.InputEnded:Connect(function(inp)
                if dragging and (inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch) then
                    dragging = false
                    Tween(Knob, 0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, {Size = UDim2.new(0, 14, 0, 14)})
                end
            end)
            UserInputService.InputChanged:Connect(function(inp)
                if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
                    UpdateFromInput(inp)
                end
            end)
            return {SetValue = SetSliderValue}
        end
        function TabObj:AddDropdown(dCfg)
            dCfg = dCfg or {}
            self._order += 1
            local dTitle = tostring(dCfg.Title or "Dropdown")
            local flag = dCfg.Flag
            local options = dCfg.Options or {}
            local isMulti = dCfg.Multi == true
            local callback = dCfg.Callback or function() end
            local selected = isMulti and {} or tostring(dCfg.Default or options[1] or "")
            if isMulti and type(dCfg.Default) == "table" then
                for _, v in ipairs(dCfg.Default) do selected[v] = true end
            end
            if flag then Window._flags[flag] = selected end
            local isOpen = false
            local Card = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 44),
                BackgroundColor3 = Theme.Card,
                ClipsDescendants = true,
                LayoutOrder = self._order,
                Parent = Page
            })
            local CardCorner = Create("UICorner", {CornerRadius = UDim.new(0, 22), Parent = Card})
            Create("UIStroke", {Color = Theme.Stroke, Thickness = 1, Transparency = 0.4, Parent = Card})
            Card:SetAttribute("SearchKey", dTitle)
            local HeaderBtn = Create("TextButton", {Size = UDim2.new(1, 0, 0, 44), BackgroundTransparency = 1, Text = "", Parent = Card})
            local Badge = Create("Frame", {
                AnchorPoint = Vector2.new(0, 0.5),
                Size = UDim2.new(0, 20, 0, 20),
                Position = UDim2.new(0, 12, 0.5, 0),
                BackgroundColor3 = Theme.Accent,
                Parent = HeaderBtn
            }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
            local PlusV = Create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.new(0, 2, 0, 10),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                BackgroundColor3 = Theme.Text,
                BorderSizePixel = 0,
                Parent = Badge
            }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
            local PlusH = Create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.new(0, 10, 0, 2),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                BackgroundColor3 = Theme.Text,
                BorderSizePixel = 0,
                Parent = Badge
            }, {Create("UICorner", {CornerRadius = UDim.new(1, 0)})})
            local DoneIcon = Create("ImageLabel", {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.new(0, 11, 0, 11),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                BackgroundTransparency = 1,
                ImageColor3 = Theme.Bg,
                ImageTransparency = 1,
                Parent = Badge
            })
            ApplyIcon(DoneIcon, "check")
            local TLbl = Create("TextLabel", {
                Size = UDim2.new(0.45, 0, 1, 0),
                Position = UDim2.new(0, 42, 0, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamBold,
                Text = dTitle,
                TextSize = 12,
                TextColor3 = Theme.Text,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = HeaderBtn
            })
            local SelectedLbl = Create("TextLabel", {
                Size = UDim2.new(0.45, -18, 1, 0),
                Position = UDim2.new(0.55, 0, 0, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamMedium,
                Text = "",
                TextSize = 11,
                TextColor3 = Theme.Accent,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = HeaderBtn
            })
            local ListScroll = Create("ScrollingFrame", {
                Size = UDim2.new(1, -16, 0, 128),
                Position = UDim2.new(0, 8, 0, 46),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = 2,
                ScrollBarImageColor3 = Theme.Accent,
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                CanvasSize = UDim2.new(0, 0, 0, 0),
                Parent = Card
            })
            local HoverPill = Create("Frame", {
                Size = UDim2.new(1, -4, 0, 32),
                Position = UDim2.new(0, 0, 0, 0),
                BackgroundColor3 = Theme.CardHover,
                BackgroundTransparency = 1,
                ZIndex = 1,
                Parent = ListScroll
            }, {Create("UICorner", {CornerRadius = UDim.new(0, 10)})})
            local OptContainer = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                BackgroundTransparency = 1,
                ZIndex = 2,
                Parent = ListScroll
            }, {Create("UIListLayout", {Padding = UDim.new(0, 4)})})
            local optButtons = {}
            local function UpdateSelectedText()
                if isMulti then
                    local items = {}
                    for _, opt in ipairs(options) do if selected[opt] then table.insert(items, opt) end end
                    SelectedLbl.Text = #items > 0 and table.concat(items, ", ") or "None"
                else
                    SelectedLbl.Text = selected ~= "" and tostring(selected) or "Select..."
                end
            end
            local function SetOpen(v)
                isOpen = v
                Tween(Card, 0.48, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {
                    Size = UDim2.new(1, 0, 0, isOpen and math.min(182, 54 + #options * 36) or 44)
                })
                Tween(CardCorner, 0.35, nil, nil, {CornerRadius = UDim.new(0, isOpen and 16 or 22)})
                Tween(Badge, 0.48, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {
                    Rotation = isOpen and 135 or 0,
                    BackgroundColor3 = isOpen and Theme.CardHover or Theme.Accent
                })
                Tween(TLbl, 0.25, nil, nil, {TextColor3 = isOpen and Theme.SubText or Theme.Text})
                if not isOpen then
                    Tween(HoverPill, 0.16, nil, nil, {BackgroundTransparency = 1})
                else
                    for idx, btn in ipairs(optButtons) do
                        btn.TextTransparency = 1
                        task.delay(idx * 0.035, function()
                            if isOpen and btn.Parent then
                                Tween(btn, 0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {TextTransparency = 0})
                            end
                        end)
                    end
                end
            end
            local function FlashConfirm()
                Tween(Badge, 0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Rotation = 360, BackgroundColor3 = Theme.Mint})
                PlusV.Visible = false
                PlusH.Visible = false
                Tween(DoneIcon, 0.2, nil, nil, {ImageTransparency = 0})
                task.delay(1.1, function()
                    if not isOpen and Badge.Parent then
                        Badge.Rotation = 0
                        PlusV.Visible = true
                        PlusH.Visible = true
                        Tween(DoneIcon, 0.2, nil, nil, {ImageTransparency = 1})
                        Tween(Badge, 0.3, nil, nil, {BackgroundColor3 = Theme.Accent})
                    end
                end)
            end
            local function RebuildOptions()
                table.clear(optButtons)
                for _, ch in ipairs(OptContainer:GetChildren()) do if ch:IsA("TextButton") then ch:Destroy() end end
                for idx, opt in ipairs(options) do
                    local optStr = tostring(opt)
                    local isChosen = isMulti and (selected[optStr] == true) or (selected == optStr)
                    local OptBtn = Create("TextButton", {
                        Size = UDim2.new(1, -4, 0, 32),
                        BackgroundTransparency = 1,
                        Font = isChosen and Enum.Font.GothamBold or Enum.Font.GothamMedium,
                        Text = "   " .. optStr,
                        TextSize = 11,
                        TextColor3 = isChosen and Theme.Accent or Theme.Text,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        AutoButtonColor = false,
                        Parent = OptContainer
                    })
                    OptBtn.MouseEnter:Connect(function()
                        Tween(HoverPill, 0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {
                            Position = UDim2.new(0, 0, 0, (idx - 1) * 36),
                            BackgroundTransparency = 0
                        })
                    end)
                    OptBtn.MouseButton1Click:Connect(function()
                        if isMulti then
                            selected[optStr] = not selected[optStr]
                            UpdateSelectedText()
                            RebuildOptions()
                            local out = {}
                            for k, v in pairs(selected) do if v then table.insert(out, k) end end
                            if flag then Window._flags[flag] = out end
                            task.spawn(callback, out)
                        else
                            selected = optStr
                            if flag then Window._flags[flag] = selected end
                            UpdateSelectedText()
                            RebuildOptions()
                            SetOpen(false)
                            FlashConfirm()
                            task.spawn(callback, selected)
                        end
                    end)
                    table.insert(optButtons, OptBtn)
                end
            end
            ListScroll.MouseLeave:Connect(function()
                Tween(HoverPill, 0.16, nil, nil, {BackgroundTransparency = 1})
            end)
            UpdateSelectedText()
            RebuildOptions()
            HeaderBtn.MouseButton1Click:Connect(function() SetOpen(not isOpen) end)
            return {
                Refresh = function(_, newOptions, newDefault)
                    options = newOptions or {}
                    if newDefault ~= nil then selected = newDefault end
                    UpdateSelectedText()
                    RebuildOptions()
                end
            }
        end
        function TabObj:AddMultiDropdown(mCfg)
            mCfg = mCfg or {}
            mCfg.Multi = true
            return self:AddDropdown(mCfg)
        end
        function TabObj:AddTextbox(tbCfg)
            tbCfg = tbCfg or {}
            self._order += 1
            local tTitle = tostring(tbCfg.Title or "Input")
            local callback = tbCfg.Callback or function() end
            local Card = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 42),
                BackgroundColor3 = Theme.Card,
                LayoutOrder = self._order,
                Parent = Page
            }, {
                Create("UICorner", {CornerRadius = UDim.new(0, 9)}),
                Create("UIStroke", {Color = Theme.Stroke, Thickness = 1, Transparency = 0.45})
            })
            Card:SetAttribute("SearchKey", tTitle)
            Create("TextLabel", {
                Size = UDim2.new(0.5, 0, 1, 0),
                Position = UDim2.new(0, 13, 0, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamBold,
                Text = tTitle,
                TextSize = 12,
                TextColor3 = Theme.Text,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = Card
            })
            local Box = Create("TextBox", {
                Size = UDim2.new(0.45, -15, 0, 26),
                Position = UDim2.new(0.55, 0, 0.5, -13),
                BackgroundColor3 = Theme.Input,
                Font = Enum.Font.Gotham,
                PlaceholderText = tostring(tbCfg.Placeholder or "Type here..."),
                PlaceholderColor3 = Theme.SubText,
                Text = tostring(tbCfg.Default or ""),
                TextSize = 11,
                TextColor3 = Theme.Text,
                ClearTextOnFocus = false,
                Parent = Card
            }, {Create("UICorner", {CornerRadius = UDim.new(0, 6)})})
            Box.FocusLost:Connect(function() task.spawn(callback, Box.Text) end)
        end
        function TabObj:AddKeybind(kCfg)
            kCfg = kCfg or {}
            self._order += 1
            local kTitle = tostring(kCfg.Title or "Keybind")
            local currentKey = kCfg.Default or Enum.KeyCode.E
            local callback = kCfg.Callback or function() end
            local listening = false
            local Card = Create("Frame", {
                Size = UDim2.new(1, 0, 0, 40),
                BackgroundColor3 = Theme.Card,
                LayoutOrder = self._order,
                Parent = Page
            }, {
                Create("UICorner", {CornerRadius = UDim.new(0, 9)}),
                Create("UIStroke", {Color = Theme.Stroke, Thickness = 1, Transparency = 0.45})
            })
            Card:SetAttribute("SearchKey", kTitle)
            Create("TextLabel", {
                Size = UDim2.new(1, -105, 1, 0),
                Position = UDim2.new(0, 13, 0, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamBold,
                Text = kTitle,
                TextSize = 12,
                TextColor3 = Theme.Text,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = Card
            })
            local KeyBtn = Create("TextButton", {
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, -13, 0.5, 0),
                Size = UDim2.new(0, 78, 0, 24),
                BackgroundColor3 = Theme.Input,
                Font = Enum.Font.Code,
                Text = "[" .. tostring(currentKey.Name) .. "]",
                TextSize = 11,
                TextColor3 = Theme.Accent,
                AutoButtonColor = false,
                Parent = Card
            }, {Create("UICorner", {CornerRadius = UDim.new(0, 6)})})
            local kbEntry = {
                Key = currentKey,
                Trigger = function()
                    if not listening then callback(currentKey) end
                end
            }
            table.insert(Window._keybinds, kbEntry)
            KeyBtn.MouseButton1Click:Connect(function()
                listening = true
                KeyBtn.Text = "[Press...]"
            end)
            UserInputService.InputBegan:Connect(function(inp)
                if listening and inp.UserInputType == Enum.UserInputType.Keyboard then
                    currentKey = inp.KeyCode
                    kbEntry.Key = currentKey
                    KeyBtn.Text = "[" .. tostring(currentKey.Name) .. "]"
                    task.wait(0.05)
                    listening = false
                end
            end)
        end
        table.insert(self._tabs, TabObj)
        if #self._tabs == 1 then SelectThisTab() end
        return TabObj
    end
    return Window
end
return DynexAmber
