local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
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
    ["chevron-right"] = "rbxassetid://10709791437",
    ["sparkles"] = "rbxassetid://10734966248",
    ["zap"] = "rbxassetid://10747384394",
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
    Text = Color3.fromRGB(245, 242, 240),
    SubText = Color3.fromRGB(163, 150, 145),
    Stroke = Color3.fromRGB(78, 46, 32)
}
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
    if not obj then return end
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
local function LoadSportsCar3D(worldModel, assetId)
    for _, child in ipairs(worldModel:GetChildren()) do
        child:Destroy()
    end
    local ok, objs = pcall(function()
        return game:GetObjects("rbxassetid://" .. tostring(assetId))
    end)
    if not ok or not objs or not objs[1] then
        return nil, 12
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
    container:PivotTo(container:GetPivot() - cf.Position)
    local maxAxis = math.max(size.X, size.Y, size.Z)
    return container, math.max(6, maxAxis * 1.35)
end
local DynexAmber = {}
DynexAmber.__index = DynexAmber
function DynexAmber:CreateWindow(cfg)
    cfg = cfg or {}
    local TitleText = tostring(cfg.Title or "DYNEX HUB")
    local SubTitleText = tostring(cfg.SubTitle or "BLOX FRUITS")
    local SeriesName = tostring(cfg.SeriesName or "DYNEX Z SERIES")
    local Tagline = tostring(cfg.Tagline or "SCRIPT ROBLOX TỐT NHẤT 2026")
    local WatermarkText = tostring(cfg.Watermark or "DYNEX Z")
    local ModelId = cfg.ModelId or 16221969454
    local WinSize = cfg.Size or UDim2.new(0, 720, 0, 460)
    local MinimizeKey = cfg.MinimizeKey or Enum.KeyCode.RightControl
    local ConfigFolder = tostring(cfg.ConfigFolder or "DynexAmberConfigs")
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
        _flags = {},
        _flagSetters = {},
        _keybinds = {},
        _configFolder = ConfigFolder
    }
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
        BackgroundColor3 = Theme.Bg,
        ClipsDescendants = true,
        Parent = ScreenGui
    }, {
        Create("UICorner", {CornerRadius = UDim.new(0, 18)}),
        Create("UIStroke", {Color = Theme.Stroke, Thickness = 1.4, Transparency = 0.3})
    })
    local WindowScale = Create("UIScale", {Scale = 1, Parent = MainFrame})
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
    ApplyIcon(LogoIcon, cfg.Icon or "sparkles")
    Create("TextLabel", {
        Size = UDim2.new(0, 190, 0, 20),
        Position = UDim2.new(0, 56, 0, 13),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBlack,
        Text = string.upper(TitleText),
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
        Text = string.upper(SubTitleText),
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
        {Id = "Home", Label = "Trang Chủ", X = 2},
        {Id = "Pages", Label = "Trang", X = 93},
        {Id = "About", Label = "Giới Thiệu", X = 184}
    }
    local function SwitchView(viewId)
        Window._activeView = viewId
        HomeView.Visible = (viewId == "Home")
        PagesView.Visible = (viewId == "Pages")
        AboutView.Visible = (viewId == "About")
        for _, def in ipairs(navDefs) do
            local btn = NavButtons[def.Id]
            if def.Id == viewId then
                Tween(PillHighlight, 0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Position = UDim2.new(0, def.X, 0, 2)})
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
        Text = string.upper(WatermarkText),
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
        Text = "C H À O  M Ừ N G  Đ Ế N",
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
        Text = string.gsub(string.upper(SeriesName), " Z ", string.format(' <font color="#%s">Z</font> ', Theme.Accent:ToHex())),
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
        Text = string.upper(Tagline),
        TextSize = 11,
        TextColor3 = Theme.SubText,
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 3,
        Parent = HomeView
    })
    local Viewport = Create("ViewportFrame", {
        Size = UDim2.new(1, -40, 0, 220),
        Position = UDim2.new(0, 20, 0, 62),
        BackgroundTransparency = 1,
        Ambient = Color3.fromRGB(185, 175, 165),
        LightColor = Color3.fromRGB(255, 230, 210),
        LightDirection = Vector3.new(-1, -1, -1),
        ZIndex = 2,
        Parent = HomeView
    })
    local WorldModel = Create("WorldModel", {Parent = Viewport})
    local VCam = Create("Camera", {FieldOfView = 36, Parent = Viewport})
    Viewport.CurrentCamera = VCam
    local camDist = 14
    task.spawn(function()
        local _, autoDist = LoadSportsCar3D(WorldModel, ModelId)
        if autoDist then camDist = autoDist end
    end)
    local camAngle = math.rad(35)
    local camPitch = math.rad(14)
    local dragging3D = false
    local lastMouseX = 0
    Viewport.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging3D = true
            lastMouseX = inp.Position.X
        end
    end)
    UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging3D = false
        end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if dragging3D and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
            local dx = inp.Position.X - lastMouseX
            lastMouseX = inp.Position.X
            camAngle -= dx * 0.012
        end
    end)
    RunService.RenderStepped:Connect(function(dt)
        if not ScreenGui.Parent then return end
        if HomeView.Visible and not Window._minimized then
            if not dragging3D then camAngle += dt * 0.4 end
            local x = math.sin(camAngle) * math.cos(camPitch) * camDist
            local y = math.sin(camPitch) * camDist
            local z = math.cos(camAngle) * math.cos(camPitch) * camDist
            VCam.CFrame = CFrame.lookAt(Vector3.new(x, y, z), Vector3.zero)
        end
    end)
    Create("TextLabel", {
        Size = UDim2.new(0, 200, 0, 16),
        Position = UDim2.new(0, 28, 1, -116),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        Text = "TAB NHANH",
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
        Parent = PagesView
    }, {
        Create("UICorner", {CornerRadius = UDim.new(0, 12)}),
        Create("UIStroke", {Color = Theme.Stroke, Thickness = 1, Transparency = 0.45})
    })
    local ActiveIndicator = Create("Frame", {
        Size = UDim2.new(0, 4, 0, 20),
        Position = UDim2.new(0, 5, 0, 18),
        BackgroundColor3 = Theme.Accent,
        ZIndex = 4,
        Parent = Sidebar
    }, {
        Create("UICorner", {CornerRadius = UDim.new(1, 0)})
    })
    local TabScroll = Create("ScrollingFrame", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 0,
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        Parent = Sidebar
    }, {
        Create("UIListLayout", {Padding = UDim.new(0, 6), HorizontalAlignment = Enum.HorizontalAlignment.Center, SortOrder = Enum.SortOrder.LayoutOrder}),
        Create("UIPadding", {PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10)})
    })
    local SearchBar = Create("Frame", {
        Size = UDim2.new(1, -214, 0, 32),
        Position = UDim2.new(0, 198, 0, 8),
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
        PlaceholderText = "Tìm kiếm chức năng...",
        PlaceholderColor3 = Theme.SubText,
        Text = "",
        TextSize = 11,
        TextColor3 = Theme.Text,
        TextXAlignment = Enum.TextXAlignment.Left,
        ClearTextOnFocus = false,
        Parent = SearchBar
    })
    local PageHolder = Create("Frame", {
        Size = UDim2.new(1, -214, 1, -64),
        Position = UDim2.new(0, 198, 0, 48),
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        Parent = PagesView
    })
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
        Text = string.upper(SeriesName) .. " — DYNEX AMBER",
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
        Text = string.format("Người chơi: @%s\nPlace ID: %d\nModel 3D ID: %s\nPhím ẩn/hiện menu: %s\nKéo chuột trực tiếp lên xe 3D ở Trang Chủ để xoay góc nhìn.", LocalPlayer.Name, game.PlaceId, tostring(ModelId), MinimizeKey.Name),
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
    local function UpdateResponsiveScale()
        local cam = workspace.CurrentCamera
        if not cam then return end
        local vp = cam.ViewportSize
        if vp.X <= 0 or vp.Y <= 0 then return end
        local scaleX = (vp.X * 0.85) / WinSize.X.Offset
        local scaleY = (vp.Y * 0.82) / WinSize.Y.Offset
        WindowScale.Scale = math.clamp(math.min(scaleX, scaleY), 0.45, 1)
    end
    if workspace.CurrentCamera then
        workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(UpdateResponsiveScale)
        UpdateResponsiveScale()
    end
    local function ToggleUI()
        Window._minimized = not Window._minimized
        MainFrame.Visible = not Window._minimized
    end
    CloseBtn.MouseButton1Click:Connect(ToggleUI)
    UserInputService.InputBegan:Connect(function(inp, gpe)
        if not gpe then
            if inp.KeyCode == MinimizeKey then
                ToggleUI()
            end
            for _, kb in ipairs(Window._keybinds) do
                if kb.Key and inp.KeyCode == kb.Key then
                    task.spawn(kb.Trigger)
                end
            end
        end
    end)
    local NotifyHolder = Create("Frame", {
        AnchorPoint = Vector2.new(1, 1),
        Size = UDim2.new(0, 275, 1, -24),
        Position = UDim2.new(1, -14, 1, -14),
        BackgroundTransparency = 1,
        Parent = ScreenGui
    }, {
        Create("UIListLayout", {Padding = UDim.new(0, 8), VerticalAlignment = Enum.VerticalAlignment.Bottom})
    })
    function Window:Notify(nCfg)
        nCfg = nCfg or {}
        local dur = tonumber(nCfg.Duration) or 3
        local Card = Create("Frame", {
            Size = UDim2.new(1, 0, 0, 58),
            BackgroundColor3 = Theme.Card,
            ClipsDescendants = true,
            Parent = NotifyHolder
        }, {
            Create("UICorner", {CornerRadius = UDim.new(0, 10)}),
            Create("UIStroke", {Color = Theme.Accent, Thickness = 1.2, Transparency = 0.25})
        })
        Create("TextLabel", {
            Size = UDim2.new(1, -24, 0, 18),
            Position = UDim2.new(0, 12, 0, 8),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            Text = tostring(nCfg.Title or "Thông báo"),
            TextSize = 12,
            TextColor3 = Theme.Text,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = Card
        })
        Create("TextLabel", {
            Size = UDim2.new(1, -24, 0, 24),
            Position = UDim2.new(0, 12, 0, 26),
            BackgroundTransparency = 1,
            Font = Enum.Font.Gotham,
            Text = tostring(nCfg.Content or ""),
            TextSize = 11,
            TextColor3 = Theme.SubText,
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = Card
        })
        local Bar = Create("Frame", {
            Size = UDim2.new(1, 0, 0, 3),
            Position = UDim2.new(0, 0, 1, -3),
            BackgroundColor3 = Theme.Accent,
            BorderSizePixel = 0,
            Parent = Card
        })
        Tween(Bar, dur, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, {Size = UDim2.new(0, 0, 0, 3)})
        task.delay(dur, function()
            Tween(Card, 0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In, {Size = UDim2.new(1, 0, 0, 0)})
            task.wait(0.26)
            if Card then Card:Destroy() end
        end)
    end
    function Window:AddTab(tCfg)
        tCfg = tCfg or {}
        local tabTitle = tostring(tCfg.Title or "Tab")
        local tabDesc = tostring(tCfg.Description or "Mở nhanh chức năng")
        local tabIcon = tostring(tCfg.Icon or "layers")
        local tabIndex = #self._tabs + 1
        local TabBtn = Create("TextButton", {
            Size = UDim2.new(1, -16, 0, 36),
            BackgroundColor3 = Theme.Card,
            BackgroundTransparency = 1,
            Text = "",
            AutoButtonColor = false,
            LayoutOrder = tabIndex,
            Parent = TabScroll
        }, {Create("UICorner", {CornerRadius = UDim.new(0, 9)})})
        local TIcon = Create("ImageLabel", {
            Size = UDim2.new(0, 16, 0, 16),
            Position = UDim2.new(0, 12, 0.5, -8),
            BackgroundTransparency = 1,
            ImageColor3 = Theme.SubText,
            Parent = TabBtn
        })
        ApplyIcon(TIcon, tabIcon)
        local TLbl = Create("TextLabel", {
            Size = UDim2.new(1, -38, 1, 0),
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
                Tween(other._btn, 0.2, nil, nil, {BackgroundTransparency = 1})
                Tween(other._icon, 0.2, nil, nil, {ImageColor3 = Theme.SubText})
                Tween(other._lbl, 0.2, nil, nil, {TextColor3 = Theme.SubText})
            end
            Window._activeTab = TabObj
            Page.Visible = true
            Tween(TabBtn, 0.2, nil, nil, {BackgroundColor3 = Theme.AccentDark, BackgroundTransparency = 0.35})
            Tween(TIcon, 0.2, nil, nil, {ImageColor3 = Theme.Accent})
            Tween(TLbl, 0.2, nil, nil, {TextColor3 = Theme.Text})
            local targetY = 10 + (tabIndex - 1) * 42 + 8
            Tween(ActiveIndicator, 0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out, {Position = UDim2.new(0, 5, 0, targetY)})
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
            }, {
                Create("UICorner", {CornerRadius = UDim.new(0, 6)})
            })
            local BoxStroke = Create("UIStroke", {
                Color = state and Theme.Accent or Theme.Stroke,
                Thickness = 1.2,
                Transparency = 0.2,
                Parent = Box
            })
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
                Size = UDim2.new(1, 0, 0, 54),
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
                Size = UDim2.new(1, -26, 0, 6),
                Position = UDim2.new(0, 13, 0, 36),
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
            Rail.InputBegan:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
                    dragging = true
                    UpdateFromInput(inp)
                end
            end)
            UserInputService.InputEnded:Connect(function(inp)
                if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then dragging = false end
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
                Size = UDim2.new(1, 0, 0, 42),
                BackgroundColor3 = Theme.Card,
                ClipsDescendants = true,
                LayoutOrder = self._order,
                Parent = Page
            }, {
                Create("UICorner", {CornerRadius = UDim.new(0, 9)}),
                Create("UIStroke", {Color = Theme.Stroke, Thickness = 1, Transparency = 0.45})
            })
            Card:SetAttribute("SearchKey", dTitle)
            local HeaderBtn = Create("TextButton", {Size = UDim2.new(1, 0, 0, 42), BackgroundTransparency = 1, Text = "", Parent = Card})
            Create("TextLabel", {
                Size = UDim2.new(0.48, 0, 1, 0),
                Position = UDim2.new(0, 13, 0, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamBold,
                Text = dTitle,
                TextSize = 12,
                TextColor3 = Theme.Text,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = HeaderBtn
            })
            local SelectedLbl = Create("TextLabel", {
                Size = UDim2.new(0.45, -34, 1, 0),
                Position = UDim2.new(0.52, 0, 0, 0),
                BackgroundTransparency = 1,
                Font = Enum.Font.GothamMedium,
                Text = "",
                TextSize = 11,
                TextColor3 = Theme.Accent,
                TextXAlignment = Enum.TextXAlignment.Right,
                TextTruncate = Enum.TextTruncate.AtEnd,
                Parent = HeaderBtn
            })
            local Chevron = Create("ImageLabel", {
                Size = UDim2.new(0, 15, 0, 15),
                Position = UDim2.new(1, -26, 0.5, -7.5),
                BackgroundTransparency = 1,
                ImageColor3 = Theme.SubText,
                Parent = HeaderBtn
            })
            ApplyIcon(Chevron, "chevron-down")
            local ListScroll = Create("ScrollingFrame", {
                Size = UDim2.new(1, -22, 0, 118),
                Position = UDim2.new(0, 11, 0, 48),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ScrollBarThickness = 2,
                ScrollBarImageColor3 = Theme.Accent,
                AutomaticCanvasSize = Enum.AutomaticSize.Y,
                CanvasSize = UDim2.new(0, 0, 0, 0),
                Parent = Card
            }, {Create("UIListLayout", {Padding = UDim.new(0, 4)})})
            local function UpdateSelectedText()
                if isMulti then
                    local items = {}
                    for _, opt in ipairs(options) do if selected[opt] then table.insert(items, opt) end end
                    SelectedLbl.Text = #items > 0 and table.concat(items, ", ") or "None"
                else
                    SelectedLbl.Text = selected ~= "" and tostring(selected) or "Select..."
                end
            end
            local function RebuildOptions()
                for _, ch in ipairs(ListScroll:GetChildren()) do if ch:IsA("TextButton") then ch:Destroy() end end
                for _, opt in ipairs(options) do
                    local optStr = tostring(opt)
                    local isChosen = isMulti and (selected[optStr] == true) or (selected == optStr)
                    local OptBtn = Create("TextButton", {
                        Size = UDim2.new(1, -4, 0, 26),
                        BackgroundColor3 = isChosen and Theme.Accent or Theme.Input,
                        BackgroundTransparency = isChosen and 0.78 or 0.15,
                        Font = isChosen and Enum.Font.GothamBold or Enum.Font.Gotham,
                        Text = "   " .. optStr,
                        TextSize = 11,
                        TextColor3 = isChosen and Theme.Accent or Theme.Text,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        AutoButtonColor = false,
                        Parent = ListScroll
                    }, {Create("UICorner", {CornerRadius = UDim.new(0, 6)})})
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
                            task.spawn(callback, selected)
                        end
                    end)
                end
            end
            UpdateSelectedText()
            RebuildOptions()
            HeaderBtn.MouseButton1Click:Connect(function()
                isOpen = not isOpen
                Tween(Chevron, 0.22, nil, nil, {Rotation = isOpen and 180 or 0})
                Tween(Card, 0.26, Enum.EasingStyle.Quart, Enum.EasingDirection.Out, {
                    Size = UDim2.new(1, 0, 0, isOpen and math.min(176, 54 + #options * 30) or 42)
                })
            end)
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
                PlaceholderText = tostring(tbCfg.Placeholder or "Nhập nội dung..."),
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
