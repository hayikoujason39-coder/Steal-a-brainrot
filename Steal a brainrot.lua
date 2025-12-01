--[[
╔══════════════════════════════════════════════════════════════════════════════╗
║                                                                              ║
║     ██╗   ██╗██╗  ████████╗██╗███╗   ███╗ █████╗ ████████╗███████╗           ║
║     ██║   ██║██║  ╚══██╔══╝██║████╗ ████║██╔══██╗╚══██╔══╝██╔════╝           ║
║     ██║   ██║██║     ██║   ██║██╔████╔██║███████║   ██║   █████╗             ║
║     ██║   ██║██║     ██║   ██║██║╚██╔╝██║██╔══██║   ██║   ██╔══╝             ║
║     ╚██████╔╝███████╗██║   ██║██║ ╚═╝ ██║██║  ██║   ██║   ███████╗           ║
║      ╚═════╝ ╚══════╝╚═╝   ╚═╝╚═╝     ╚═╝╚═╝  ╚═╝   ╚═╝   ╚══════╝           ║
║                                                                              ║
║                    GUI SCRIPT V2.0 ULTIMATE EDITION                          ║
║                         Made with ❤️ for Roblox                              ║
║                                                                              ║
╚══════════════════════════════════════════════════════════════════════════════╝
]]

-- ═══════════════════════════════════════════════════════════════════════════
-- SERVICES
-- ═══════════════════════════════════════════════════════════════════════════

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local StarterGui = game:GetService("StarterGui")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")

-- ═══════════════════════════════════════════════════════════════════════════
-- CONFIGURATION
-- ═══════════════════════════════════════════════════════════════════════════

local CONFIG = {
    GUI_NAME = "UltimateGUI_V2",
    VERSION = "2.0 ULTIMATE",
    AUTHOR = "Script Master",
    
    -- Thèmes de couleurs
    THEMES = {
        Dark = {
            Primary = Color3.fromRGB(20, 20, 30),
            Secondary = Color3.fromRGB(30, 30, 45),
            Tertiary = Color3.fromRGB(45, 45, 65),
            Accent = Color3.fromRGB(100, 100, 255),
            AccentHover = Color3.fromRGB(130, 130, 255),
            Text = Color3.fromRGB(255, 255, 255),
            TextDim = Color3.fromRGB(150, 150, 160),
            Success = Color3.fromRGB(80, 200, 120),
            Error = Color3.fromRGB(255, 80, 80),
            Warning = Color3.fromRGB(255, 180, 0),
        },
        Purple = {
            Primary = Color3.fromRGB(25, 15, 35),
            Secondary = Color3.fromRGB(40, 25, 55),
            Tertiary = Color3.fromRGB(60, 40, 80),
            Accent = Color3.fromRGB(180, 100, 255),
            AccentHover = Color3.fromRGB(200, 130, 255),
            Text = Color3.fromRGB(255, 255, 255),
            TextDim = Color3.fromRGB(180, 160, 200),
            Success = Color3.fromRGB(100, 255, 180),
            Error = Color3.fromRGB(255, 100, 150),
            Warning = Color3.fromRGB(255, 200, 100),
        },
        Ocean = {
            Primary = Color3.fromRGB(10, 25, 35),
            Secondary = Color3.fromRGB(20, 40, 55),
            Tertiary = Color3.fromRGB(30, 60, 80),
            Accent = Color3.fromRGB(0, 200, 255),
            AccentHover = Color3.fromRGB(50, 220, 255),
            Text = Color3.fromRGB(255, 255, 255),
            TextDim = Color3.fromRGB(150, 200, 220),
            Success = Color3.fromRGB(0, 255, 150),
            Error = Color3.fromRGB(255, 100, 100),
            Warning = Color3.fromRGB(255, 220, 100),
        },
        Blood = {
            Primary = Color3.fromRGB(25, 10, 10),
            Secondary = Color3.fromRGB(45, 20, 20),
            Tertiary = Color3.fromRGB(70, 30, 30),
            Accent = Color3.fromRGB(255, 50, 50),
            AccentHover = Color3.fromRGB(255, 100, 100),
            Text = Color3.fromRGB(255, 255, 255),
            TextDim = Color3.fromRGB(200, 150, 150),
            Success = Color3.fromRGB(255, 200, 100),
            Error = Color3.fromRGB(255, 50, 50),
            Warning = Color3.fromRGB(255, 150, 50),
        },
        Matrix = {
            Primary = Color3.fromRGB(5, 15, 5),
            Secondary = Color3.fromRGB(10, 25, 10),
            Tertiary = Color3.fromRGB(20, 40, 20),
            Accent = Color3.fromRGB(0, 255, 65),
            AccentHover = Color3.fromRGB(50, 255, 100),
            Text = Color3.fromRGB(0, 255, 65),
            TextDim = Color3.fromRGB(0, 180, 50),
            Success = Color3.fromRGB(0, 255, 100),
            Error = Color3.fromRGB(255, 50, 50),
            Warning = Color3.fromRGB(255, 255, 0),
        },
    },
    
    -- Paramètres par défaut
    DEFAULT_THEME = "Dark",
    KEYBIND_TOGGLE = Enum.KeyCode.RightShift,
    KEYBIND_PANIC = Enum.KeyCode.P,
    
    -- Paramètres des plateformes
    PLATFORM_SIZE = Vector3.new(6, 0.5, 6),
    PLATFORM_DURATION = 3,
    PLATFORM_FOLLOW_TIME = 1,
}

-- ═══════════════════════════════════════════════════════════════════════════
-- VARIABLES GLOBALES
-- ═══════════════════════════════════════════════════════════════════════════

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
local camera = Workspace.CurrentCamera

local currentTheme = CONFIG.THEMES[CONFIG.DEFAULT_THEME]
local currentThemeName = CONFIG.DEFAULT_THEME

-- États des fonctionnalités
local States = {
    Noclip = false,
    InfiniteJump = false,
    Fly = false,
    Speed = false,
    JumpPower = false,
    ESP = false,
    Fullbright = false,
    NoFog = false,
    InfiniteStamina = false,
    AntiAFK = false,
    GodMode = false,
    Invisible = false,
}

-- Valeurs des sliders
local Values = {
    WalkSpeed = 16,
    JumpPower = 50,
    FlySpeed = 50,
    FOV = 70,
    Gravity = 196.2,
}

-- Connexions actives
local Connections = {}
local Platforms = {}

-- ═══════════════════════════════════════════════════════════════════════════
-- NETTOYAGE
-- ═══════════════════════════════════════════════════════════════════════════

local oldGui = game:GetService("CoreGui"):FindFirstChild(CONFIG.GUI_NAME)
if oldGui then oldGui:Destroy() end

-- ═══════════════════════════════════════════════════════════════════════════
-- CRÉATION DU SCREENGUI
-- ═══════════════════════════════════════════════════════════════════════════

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = CONFIG.GUI_NAME
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 999999999
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

pcall(function()
    ScreenGui.Parent = game:GetService("CoreGui")
end)
if not ScreenGui.Parent then
    ScreenGui.Parent = player:WaitForChild("PlayerGui")
end

-- ═══════════════════════════════════════════════════════════════════════════
-- UTILITAIRES
-- ═══════════════════════════════════════════════════════════════════════════

local Utils = {}

function Utils.Create(className, properties)
    local instance = Instance.new(className)
    for prop, value in pairs(properties or {}) do
        if prop ~= "Parent" then
            instance[prop] = value
        end
    end
    if properties and properties.Parent then
        instance.Parent = properties.Parent
    end
    return instance
end

function Utils.Tween(instance, properties, duration, style, direction)
    local tween = TweenService:Create(
        instance,
        TweenInfo.new(duration or 0.2, style or Enum.EasingStyle.Quad, direction or Enum.EasingDirection.Out),
        properties
    )
    tween:Play()
    return tween
end

function Utils.AddCorner(instance, radius)
    return Utils.Create("UICorner", {CornerRadius = UDim.new(0, radius or 8), Parent = instance})
end

function Utils.AddStroke(instance, color, thickness)
    return Utils.Create("UIStroke", {
        Color = color or currentTheme.Accent,
        Thickness = thickness or 1,
        Parent = instance
    })
end

function Utils.AddGradient(instance, colors, rotation)
    local colorSeq = {}
    for i, color in ipairs(colors) do
        table.insert(colorSeq, ColorSequenceKeypoint.new((i-1)/(#colors-1), color))
    end
    return Utils.Create("UIGradient", {
        Color = ColorSequence.new(colorSeq),
        Rotation = rotation or 90,
        Parent = instance
    })
end

function Utils.AddShadow(instance)
    local shadow = Utils.Create("ImageLabel", {
        Name = "Shadow",
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        Position = UDim2.new(0.5, 0, 0.5, 4),
        Size = UDim2.new(1, 30, 1, 30),
        ZIndex = instance.ZIndex - 1,
        Image = "rbxassetid://6015897843",
        ImageColor3 = Color3.new(0, 0, 0),
        ImageTransparency = 0.5,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(49, 49, 450, 450),
        Parent = instance
    })
    return shadow
end

function Utils.Ripple(button)
    button.ClipsDescendants = true
    
    button.MouseButton1Click:Connect(function()
        local mouse = player:GetMouse()
        local ripple = Utils.Create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Color3.new(1, 1, 1),
            BackgroundTransparency = 0.7,
            Position = UDim2.new(0, mouse.X - button.AbsolutePosition.X, 0, mouse.Y - button.AbsolutePosition.Y),
            Size = UDim2.new(0, 0, 0, 0),
            Parent = button
        })
        Utils.AddCorner(ripple, 100)
        
        local size = math.max(button.AbsoluteSize.X, button.AbsoluteSize.Y) * 2
        Utils.Tween(ripple, {Size = UDim2.new(0, size, 0, size), BackgroundTransparency = 1}, 0.5)
        
        task.delay(0.5, function()
            ripple:Destroy()
        end)
    end)
end

-- ═══════════════════════════════════════════════════════════════════════════
-- SYSTÈME DE NOTIFICATIONS
-- ═══════════════════════════════════════════════════════════════════════════

local NotificationSystem = {}

local NotificationContainer = Utils.Create("Frame", {
    Name = "Notifications",
    AnchorPoint = Vector2.new(1, 0),
    BackgroundTransparency = 1,
    Position = UDim2.new(1, -20, 0, 20),
    Size = UDim2.new(0, 300, 1, -40),
    Parent = ScreenGui
})

Utils.Create("UIListLayout", {
    Padding = UDim.new(0, 10),
    FillDirection = Enum.FillDirection.Vertical,
    HorizontalAlignment = Enum.HorizontalAlignment.Right,
    SortOrder = Enum.SortOrder.LayoutOrder,
    VerticalAlignment = Enum.VerticalAlignment.Top,
    Parent = NotificationContainer
})

function NotificationSystem.Notify(title, message, notifType, duration)
    notifType = notifType or "Info"
    duration = duration or 3
    
    local colors = {
        Info = currentTheme.Accent,
        Success = currentTheme.Success,
        Error = currentTheme.Error,
        Warning = currentTheme.Warning,
    }
    
    local icons = {
        Info = "ℹ️",
        Success = "✅",
        Error = "❌",
        Warning = "⚠️",
    }
    
    local notif = Utils.Create("Frame", {
        Name = "Notification",
        BackgroundColor3 = currentTheme.Secondary,
        Size = UDim2.new(1, 0, 0, 70),
        Position = UDim2.new(1, 50, 0, 0),
        ClipsDescendants = true,
        Parent = NotificationContainer
    })
    Utils.AddCorner(notif, 10)
    Utils.AddStroke(notif, colors[notifType], 2)
    
    local accent = Utils.Create("Frame", {
        BackgroundColor3 = colors[notifType],
        Size = UDim2.new(0, 4, 1, 0),
        Parent = notif
    })
    Utils.AddCorner(accent, 10)
    
    local icon = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 15, 0, 10),
        Size = UDim2.new(0, 30, 0, 30),
        Text = icons[notifType],
        TextSize = 24,
        Parent = notif
    })
    
    local titleLabel = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 50, 0, 8),
        Size = UDim2.new(1, -60, 0, 22),
        Font = Enum.Font.GothamBold,
        Text = title,
        TextColor3 = currentTheme.Text,
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = notif
    })
    
    local messageLabel = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 50, 0, 32),
        Size = UDim2.new(1, -60, 0, 30),
        Font = Enum.Font.Gotham,
        Text = message,
        TextColor3 = currentTheme.TextDim,
        TextSize = 12,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        Parent = notif
    })
    
    local progress = Utils.Create("Frame", {
        BackgroundColor3 = colors[notifType],
        Position = UDim2.new(0, 0, 1, -3),
        Size = UDim2.new(1, 0, 0, 3),
        Parent = notif
    })
    
    -- Animations
    Utils.Tween(notif, {Position = UDim2.new(0, 0, 0, 0)}, 0.3, Enum.EasingStyle.Back)
    Utils.Tween(progress, {Size = UDim2.new(0, 0, 0, 3)}, duration, Enum.EasingStyle.Linear)
    
    task.delay(duration, function()
        Utils.Tween(notif, {Position = UDim2.new(1, 50, 0, 0), BackgroundTransparency = 1}, 0.3)
        task.wait(0.3)
        notif:Destroy()
    end)
end

-- ═══════════════════════════════════════════════════════════════════════════
-- INTERFACE PRINCIPALE
-- ═══════════════════════════════════════════════════════════════════════════

-- Frame principale
local MainFrame = Utils.Create("Frame", {
    Name = "MainFrame",
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = currentTheme.Primary,
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0, 550, 0, 400),
    Parent = ScreenGui
})
Utils.AddCorner(MainFrame, 12)
Utils.AddStroke(MainFrame, currentTheme.Accent, 2)
Utils.AddShadow(MainFrame)

-- Barre de titre
local TitleBar = Utils.Create("Frame", {
    Name = "TitleBar",
    BackgroundColor3 = currentTheme.Secondary,
    Size = UDim2.new(1, 0, 0, 45),
    Parent = MainFrame
})
Utils.AddCorner(TitleBar, 12)

-- Fix pour les coins inférieurs
local TitleFix = Utils.Create("Frame", {
    BackgroundColor3 = currentTheme.Secondary,
    Position = UDim2.new(0, 0, 1, -15),
    Size = UDim2.new(1, 0, 0, 15),
    BorderSizePixel = 0,
    Parent = TitleBar
})

-- Logo animé
local Logo = Utils.Create("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 15, 0, 0),
    Size = UDim2.new(0, 35, 1, 0),
    Font = Enum.Font.GothamBold,
    Text = "⚡",
    TextSize = 24,
    Parent = TitleBar
})

-- Animation du logo
spawn(function()
    while MainFrame.Parent do
        Utils.Tween(Logo, {Rotation = 10}, 0.5)
        wait(0.5)
        Utils.Tween(Logo, {Rotation = -10}, 0.5)
        wait(0.5)
    end
end)

-- Titre
local Title = Utils.Create("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 50, 0, 0),
    Size = UDim2.new(0, 200, 1, 0),
    Font = Enum.Font.GothamBold,
    Text = "ULTIMATE GUI",
    TextColor3 = currentTheme.Text,
    TextSize = 18,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = TitleBar
})

-- Version
local Version = Utils.Create("TextLabel", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 180, 0, 0),
    Size = UDim2.new(0, 60, 1, 0),
    Font = Enum.Font.Gotham,
    Text = "v" .. CONFIG.VERSION,
    TextColor3 = currentTheme.Accent,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = TitleBar
})

-- Bouton Minimiser
local MinimizeBtn = Utils.Create("TextButton", {
    Name = "Minimize",
    BackgroundColor3 = currentTheme.Warning,
    Position = UDim2.new(1, -85, 0.5, -12),
    Size = UDim2.new(0, 24, 0, 24),
    Font = Enum.Font.GothamBold,
    Text = "−",
    TextColor3 = Color3.new(0, 0, 0),
    TextSize = 18,
    Parent = TitleBar
})
Utils.AddCorner(MinimizeBtn, 6)
Utils.Ripple(MinimizeBtn)

-- Bouton Fermer
local CloseBtn = Utils.Create("TextButton", {
    Name = "Close",
    BackgroundColor3 = currentTheme.Error,
    Position = UDim2.new(1, -50, 0.5, -12),
    Size = UDim2.new(0, 24, 0, 24),
    Font = Enum.Font.GothamBold,
    Text = "×",
    TextColor3 = Color3.new(1, 1, 1),
    TextSize = 18,
    Parent = TitleBar
})
Utils.AddCorner(CloseBtn, 6)
Utils.Ripple(CloseBtn)

-- ═══════════════════════════════════════════════════════════════════════════
-- SYSTÈME D'ONGLETS
-- ═══════════════════════════════════════════════════════════════════════════

local TabContainer = Utils.Create("Frame", {
    Name = "TabContainer",
    BackgroundColor3 = currentTheme.Secondary,
    Position = UDim2.new(0, 0, 0, 45),
    Size = UDim2.new(0, 130, 1, -45),
    Parent = MainFrame
})

local TabFix = Utils.Create("Frame", {
    BackgroundColor3 = currentTheme.Secondary,
    Position = UDim2.new(1, -15, 0, 0),
    Size = UDim2.new(0, 15, 1, 0),
    BorderSizePixel = 0,
    Parent = TabContainer
})

Utils.Create("UICorner", {
    CornerRadius = UDim.new(0, 12),
    Parent = TabContainer
})

local TabButtonContainer = Utils.Create("Frame", {
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 10, 0, 15),
    Size = UDim2.new(1, -20, 1, -30),
    Parent = TabContainer
})

Utils.Create("UIListLayout", {
    Padding = UDim.new(0, 8),
    Parent = TabButtonContainer
})

local ContentContainer = Utils.Create("Frame", {
    Name = "ContentContainer",
    BackgroundTransparency = 1,
    Position = UDim2.new(0, 140, 0, 55),
    Size = UDim2.new(1, -150, 1, -65),
    ClipsDescendants = true,
    Parent = MainFrame
})

-- ═══════════════════════════════════════════════════════════════════════════
-- SYSTÈME DE CRÉATION D'UI
-- ═══════════════════════════════════════════════════════════════════════════

local UI = {}
local Tabs = {}
local CurrentTab = nil

function UI.CreateTab(name, icon)
    local TabContent = Utils.Create("ScrollingFrame", {
        Name = name .. "Content",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(1, 0, 1, 0),
        CanvasSize = UDim2.new(0, 0, 0, 0),
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = currentTheme.Accent,
        Visible = false,
        Parent = ContentContainer
    })
    
    Utils.Create("UIListLayout", {
        Padding = UDim.new(0, 10),
        Parent = TabContent
    })
    
    Utils.Create("UIPadding", {
        PaddingRight = UDim.new(0, 10),
        Parent = TabContent
    })
    
    local TabButton = Utils.Create("TextButton", {
        Name = name .. "Tab",
        BackgroundColor3 = currentTheme.Tertiary,
        BackgroundTransparency = 0.5,
        Size = UDim2.new(1, 0, 0, 40),
        Font = Enum.Font.GothamBold,
        Text = icon .. "  " .. name,
        TextColor3 = currentTheme.TextDim,
        TextSize = 13,
        Parent = TabButtonContainer
    })
    Utils.AddCorner(TabButton, 8)
    Utils.Ripple(TabButton)
    
    local indicator = Utils.Create("Frame", {
        Name = "Indicator",
        BackgroundColor3 = currentTheme.Accent,
        Position = UDim2.new(0, 0, 0.5, -10),
        Size = UDim2.new(0, 3, 0, 20),
        Visible = false,
        Parent = TabButton
    })
    Utils.AddCorner(indicator, 2)
    
    TabButton.MouseButton1Click:Connect(function()
        if CurrentTab then
            Tabs[CurrentTab].Content.Visible = false
            Tabs[CurrentTab].Button.BackgroundTransparency = 0.5
            Tabs[CurrentTab].Button.TextColor3 = currentTheme.TextDim
            Tabs[CurrentTab].Indicator.Visible = false
        end
        
        CurrentTab = name
        TabContent.Visible = true
        TabButton.BackgroundTransparency = 0
        TabButton.TextColor3 = currentTheme.Text
        indicator.Visible = true
        
        Utils.Tween(indicator, {Size = UDim2.new(0, 3, 0, 25)}, 0.1)
        task.wait(0.1)
        Utils.Tween(indicator, {Size = UDim2.new(0, 3, 0, 20)}, 0.1)
    end)
    
    Tabs[name] = {
        Content = TabContent,
        Button = TabButton,
        Indicator = indicator
    }
    
    local tab = {
        Content = TabContent,
        
        UpdateCanvas = function()
            local contentSize = TabContent.UIListLayout.AbsoluteContentSize
            TabContent.CanvasSize = UDim2.new(0, 0, 0, contentSize.Y + 10)
        end
    }
    
    return tab
end

function UI.CreateSection(tab, title)
    local Section = Utils.Create("Frame", {
        Name = title .. "Section",
        BackgroundColor3 = currentTheme.Secondary,
        Size = UDim2.new(1, 0, 0, 45),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = tab.Content
    })
    Utils.AddCorner(Section, 10)
    
    local SectionTitle = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 15, 0, 0),
        Size = UDim2.new(1, -30, 0, 40),
        Font = Enum.Font.GothamBold,
        Text = "📁 " .. title,
        TextColor3 = currentTheme.Accent,
        TextSize = 14,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = Section
    })
    
    local SectionContent = Utils.Create("Frame", {
        Name = "Content",
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 10, 0, 40),
        Size = UDim2.new(1, -20, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = Section
    })
    
    Utils.Create("UIListLayout", {
        Padding = UDim.new(0, 8),
        Parent = SectionContent
    })
    
    Utils.Create("UIPadding", {
        PaddingBottom = UDim.new(0, 10),
        Parent = SectionContent
    })
    
    return {
        Frame = Section,
        Content = SectionContent,
        Tab = tab
    }
end

function UI.CreateToggle(section, name, icon, description, default, callback)
    local Toggle = Utils.Create("Frame", {
        Name = name .. "Toggle",
        BackgroundColor3 = currentTheme.Tertiary,
        Size = UDim2.new(1, 0, 0, 55),
        Parent = section.Content
    })
    Utils.AddCorner(Toggle, 8)
    
    local Icon = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0.5, -15),
        Size = UDim2.new(0, 30, 0, 30),
        Text = icon,
        TextSize = 22,
        Parent = Toggle
    })
    
    local NameLabel = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 50, 0, 8),
        Size = UDim2.new(0, 150, 0, 18),
        Font = Enum.Font.GothamBold,
        Text = name,
        TextColor3 = currentTheme.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = Toggle
    })
    
    local DescLabel = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 50, 0, 28),
        Size = UDim2.new(0, 200, 0, 18),
        Font = Enum.Font.Gotham,
        Text = description,
        TextColor3 = currentTheme.TextDim,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = Toggle
    })
    
    local ToggleBack = Utils.Create("Frame", {
        BackgroundColor3 = currentTheme.Primary,
        Position = UDim2.new(1, -60, 0.5, -13),
        Size = UDim2.new(0, 50, 0, 26),
        Parent = Toggle
    })
    Utils.AddCorner(ToggleBack, 13)
    
    local ToggleCircle = Utils.Create("Frame", {
        BackgroundColor3 = Color3.new(1, 1, 1),
        Position = UDim2.new(0, 3, 0.5, -10),
        Size = UDim2.new(0, 20, 0, 20),
        Parent = ToggleBack
    })
    Utils.AddCorner(ToggleCircle, 10)
    
    local enabled = default or false
    
    local function updateToggle()
        local targetPos = enabled and UDim2.new(1, -23, 0.5, -10) or UDim2.new(0, 3, 0.5, -10)
        local targetColor = enabled and currentTheme.Success or currentTheme.Primary
        
        Utils.Tween(ToggleCircle, {Position = targetPos}, 0.2, Enum.EasingStyle.Back)
        Utils.Tween(ToggleBack, {BackgroundColor3 = targetColor}, 0.2)
        
        if callback then
            callback(enabled)
        end
    end
    
    local ToggleButton = Utils.Create("TextButton", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        Text = "",
        Parent = Toggle
    })
    
    ToggleButton.MouseButton1Click:Connect(function()
        enabled = not enabled
        updateToggle()
    end)
    
    if default then
        updateToggle()
    end
    
    section.Tab.UpdateCanvas()
    
    return {
        Frame = Toggle,
        SetEnabled = function(state)
            enabled = state
            updateToggle()
        end,
        GetEnabled = function()
            return enabled
        end
    }
end

function UI.CreateSlider(section, name, icon, min, max, default, callback)
    local Slider = Utils.Create("Frame", {
        Name = name .. "Slider",
        BackgroundColor3 = currentTheme.Tertiary,
        Size = UDim2.new(1, 0, 0, 65),
        Parent = section.Content
    })
    Utils.AddCorner(Slider, 8)
    
    local Icon = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, 8),
        Size = UDim2.new(0, 25, 0, 25),
        Text = icon,
        TextSize = 18,
        Parent = Slider
    })
    
    local NameLabel = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 45, 0, 8),
        Size = UDim2.new(0, 120, 0, 20),
        Font = Enum.Font.GothamBold,
        Text = name,
        TextColor3 = currentTheme.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = Slider
    })
    
    local ValueLabel = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(1, -60, 0, 8),
        Size = UDim2.new(0, 50, 0, 20),
        Font = Enum.Font.GothamBold,
        Text = tostring(default),
        TextColor3 = currentTheme.Accent,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Right,
        Parent = Slider
    })
    
    local SliderBack = Utils.Create("Frame", {
        BackgroundColor3 = currentTheme.Primary,
        Position = UDim2.new(0, 15, 0, 40),
        Size = UDim2.new(1, -30, 0, 8),
        Parent = Slider
    })
    Utils.AddCorner(SliderBack, 4)
    
    local SliderFill = Utils.Create("Frame", {
        BackgroundColor3 = currentTheme.Accent,
        Size = UDim2.new((default - min) / (max - min), 0, 1, 0),
        Parent = SliderBack
    })
    Utils.AddCorner(SliderFill, 4)
    Utils.AddGradient(SliderFill, {currentTheme.Accent, currentTheme.AccentHover}, 0)
    
    local SliderKnob = Utils.Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.new(1, 1, 1),
        Position = UDim2.new((default - min) / (max - min), 0, 0.5, 0),
        Size = UDim2.new(0, 18, 0, 18),
        Parent = SliderBack
    })
    Utils.AddCorner(SliderKnob, 9)
    
    local value = default
    local dragging = false
    
    local function updateSlider(input)
        local pos = math.clamp((input.Position.X - SliderBack.AbsolutePosition.X) / SliderBack.AbsoluteSize.X, 0, 1)
        value = math.floor(min + (max - min) * pos)
        
        SliderFill.Size = UDim2.new(pos, 0, 1, 0)
        SliderKnob.Position = UDim2.new(pos, 0, 0.5, 0)
        ValueLabel.Text = tostring(value)
        
        if callback then
            callback(value)
        end
    end
    
    SliderBack.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            updateSlider(input)
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateSlider(input)
        end
    end)
    
    section.Tab.UpdateCanvas()
    
    return {
        Frame = Slider,
        SetValue = function(val)
            value = math.clamp(val, min, max)
            local pos = (value - min) / (max - min)
            SliderFill.Size = UDim2.new(pos, 0, 1, 0)
            SliderKnob.Position = UDim2.new(pos, 0, 0.5, 0)
            ValueLabel.Text = tostring(value)
        end,
        GetValue = function()
            return value
        end
    }
end

function UI.CreateButton(section, name, icon, description, callback)
    local Button = Utils.Create("TextButton", {
        Name = name .. "Button",
        BackgroundColor3 = currentTheme.Tertiary,
        Size = UDim2.new(1, 0, 0, 50),
        Text = "",
        Parent = section.Content
    })
    Utils.AddCorner(Button, 8)
    Utils.Ripple(Button)
    
    local Icon = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0.5, -12),
        Size = UDim2.new(0, 24, 0, 24),
        Text = icon,
        TextSize = 18,
        Parent = Button
    })
    
    local NameLabel = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 45, 0, 8),
        Size = UDim2.new(1, -55, 0, 18),
        Font = Enum.Font.GothamBold,
        Text = name,
        TextColor3 = currentTheme.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = Button
    })
    
    local DescLabel = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 45, 0, 26),
        Size = UDim2.new(1, -55, 0, 16),
        Font = Enum.Font.Gotham,
        Text = description,
        TextColor3 = currentTheme.TextDim,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = Button
    })
    
    Button.MouseButton1Click:Connect(function()
        if callback then
            callback()
        end
    end)
    
    Button.MouseEnter:Connect(function()
        Utils.Tween(Button, {BackgroundColor3 = currentTheme.Secondary}, 0.1)
    end)
    
    Button.MouseLeave:Connect(function()
        Utils.Tween(Button, {BackgroundColor3 = currentTheme.Tertiary}, 0.1)
    end)
    
    section.Tab.UpdateCanvas()
    
    return {Frame = Button}
end

function UI.CreateDropdown(section, name, icon, options, default, callback)
    local Dropdown = Utils.Create("Frame", {
        Name = name .. "Dropdown",
        BackgroundColor3 = currentTheme.Tertiary,
        Size = UDim2.new(1, 0, 0, 50),
        ClipsDescendants = true,
        Parent = section.Content
    })
    Utils.AddCorner(Dropdown, 8)
    
    local Icon = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, 13),
        Size = UDim2.new(0, 24, 0, 24),
        Text = icon,
        TextSize = 18,
        Parent = Dropdown
    })
    
    local NameLabel = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 45, 0, 15),
        Size = UDim2.new(0, 100, 0, 20),
        Font = Enum.Font.GothamBold,
        Text = name,
        TextColor3 = currentTheme.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = Dropdown
    })
    
    local Selected = Utils.Create("TextButton", {
        BackgroundColor3 = currentTheme.Primary,
        Position = UDim2.new(1, -130, 0, 10),
        Size = UDim2.new(0, 120, 0, 30),
        Font = Enum.Font.GothamBold,
        Text = default .. " ▼",
        TextColor3 = currentTheme.Accent,
        TextSize = 12,
        Parent = Dropdown
    })
    Utils.AddCorner(Selected, 6)
    
    local OptionsFrame = Utils.Create("Frame", {
        BackgroundColor3 = currentTheme.Primary,
        Position = UDim2.new(0, 10, 0, 50),
        Size = UDim2.new(1, -20, 0, #options * 35 + 10),
        Visible = false,
        Parent = Dropdown
    })
    Utils.AddCorner(OptionsFrame, 6)
    
    Utils.Create("UIListLayout", {
        Padding = UDim.new(0, 5),
        Parent = OptionsFrame
    })
    
    Utils.Create("UIPadding", {
        PaddingTop = UDim.new(0, 5),
        PaddingLeft = UDim.new(0, 5),
        PaddingRight = UDim.new(0, 5),
        PaddingBottom = UDim.new(0, 5),
        Parent = OptionsFrame
    })
    
    local isOpen = false
    local currentValue = default
    
    for _, option in ipairs(options) do
        local OptionBtn = Utils.Create("TextButton", {
            BackgroundColor3 = currentTheme.Tertiary,
            Size = UDim2.new(1, 0, 0, 30),
            Font = Enum.Font.Gotham,
            Text = option,
            TextColor3 = currentTheme.Text,
            TextSize = 12,
            Parent = OptionsFrame
        })
        Utils.AddCorner(OptionBtn, 4)
        
        OptionBtn.MouseButton1Click:Connect(function()
            currentValue = option
            Selected.Text = option .. " ▼"
            isOpen = false
            OptionsFrame.Visible = false
            Utils.Tween(Dropdown, {Size = UDim2.new(1, 0, 0, 50)}, 0.2)
            
            if callback then
                callback(option)
            end
        end)
        
        OptionBtn.MouseEnter:Connect(function()
            Utils.Tween(OptionBtn, {BackgroundColor3 = currentTheme.Secondary}, 0.1)
        end)
        OptionBtn.MouseLeave:Connect(function()
            Utils.Tween(OptionBtn, {BackgroundColor3 = currentTheme.Tertiary}, 0.1)
        end)
    end
    
    Selected.MouseButton1Click:Connect(function()
        isOpen = not isOpen
        OptionsFrame.Visible = isOpen
        
        local targetSize = isOpen and UDim2.new(1, 0, 0, 60 + #options * 35) or UDim2.new(1, 0, 0, 50)
        Utils.Tween(Dropdown, {Size = targetSize}, 0.2)
        
        Selected.Text = currentValue .. (isOpen and " ▲" or " ▼")
    end)
    
    section.Tab.UpdateCanvas()
    
    return {
        Frame = Dropdown,
        GetValue = function() return currentValue end
    }
end

function UI.CreateKeybind(section, name, icon, default, callback)
    local Keybind = Utils.Create("Frame", {
        Name = name .. "Keybind",
        BackgroundColor3 = currentTheme.Tertiary,
        Size = UDim2.new(1, 0, 0, 45),
        Parent = section.Content
    })
    Utils.AddCorner(Keybind, 8)
    
    local Icon = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0.5, -12),
        Size = UDim2.new(0, 24, 0, 24),
        Text = icon,
        TextSize = 18,
        Parent = Keybind
    })
    
    local NameLabel = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 45, 0.5, -10),
        Size = UDim2.new(0, 150, 0, 20),
        Font = Enum.Font.GothamBold,
        Text = name,
        TextColor3 = currentTheme.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = Keybind
    })
    
    local KeyButton = Utils.Create("TextButton", {
        BackgroundColor3 = currentTheme.Primary,
        Position = UDim2.new(1, -90, 0.5, -13),
        Size = UDim2.new(0, 80, 0, 26),
        Font = Enum.Font.GothamBold,
        Text = default.Name,
        TextColor3 = currentTheme.Accent,
        TextSize = 11,
        Parent = Keybind
    })
    Utils.AddCorner(KeyButton, 6)
    
    local currentKey = default
    local listening = false
    
    KeyButton.MouseButton1Click:Connect(function()
        listening = true
        KeyButton.Text = "..."
        KeyButton.TextColor3 = currentTheme.Warning
    end)
    
    UserInputService.InputBegan:Connect(function(input, processed)
        if listening and input.UserInputType == Enum.UserInputType.Keyboard then
            currentKey = input.KeyCode
            KeyButton.Text = input.KeyCode.Name
            KeyButton.TextColor3 = currentTheme.Accent
            listening = false
            
            if callback then
                callback(currentKey)
            end
        end
    end)
    
    section.Tab.UpdateCanvas()
    
    return {
        Frame = Keybind,
        GetKey = function() return currentKey end
    }
end

function UI.CreateColorPicker(section, name, icon, default, callback)
    local ColorPicker = Utils.Create("Frame", {
        Name = name .. "ColorPicker",
        BackgroundColor3 = currentTheme.Tertiary,
        Size = UDim2.new(1, 0, 0, 50),
        ClipsDescendants = true,
        Parent = section.Content
    })
    Utils.AddCorner(ColorPicker, 8)
    
    local Icon = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0, 13),
        Size = UDim2.new(0, 24, 0, 24),
        Text = icon,
        TextSize = 18,
        Parent = ColorPicker
    })
    
    local NameLabel = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 45, 0, 15),
        Size = UDim2.new(0, 100, 0, 20),
        Font = Enum.Font.GothamBold,
        Text = name,
        TextColor3 = currentTheme.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = ColorPicker
    })
    
    local ColorDisplay = Utils.Create("TextButton", {
        BackgroundColor3 = default,
        Position = UDim2.new(1, -50, 0, 12),
        Size = UDim2.new(0, 40, 0, 26),
        Text = "",
        Parent = ColorPicker
    })
    Utils.AddCorner(ColorDisplay, 6)
    Utils.AddStroke(ColorDisplay, Color3.new(1, 1, 1), 2)
    
    local ColorFrame = Utils.Create("Frame", {
        BackgroundColor3 = currentTheme.Primary,
        Position = UDim2.new(0, 10, 0, 55),
        Size = UDim2.new(1, -20, 0, 100),
        Visible = false,
        Parent = ColorPicker
    })
    Utils.AddCorner(ColorFrame, 8)
    
    local colors = {
        Color3.fromRGB(255, 0, 0),
        Color3.fromRGB(255, 127, 0),
        Color3.fromRGB(255, 255, 0),
        Color3.fromRGB(0, 255, 0),
        Color3.fromRGB(0, 255, 255),
        Color3.fromRGB(0, 0, 255),
        Color3.fromRGB(127, 0, 255),
        Color3.fromRGB(255, 0, 255),
        Color3.fromRGB(255, 255, 255),
        Color3.fromRGB(0, 0, 0),
    }
    
    Utils.Create("UIGridLayout", {
        CellSize = UDim2.new(0.18, 0, 0, 40),
        CellPadding = UDim2.new(0.02, 0, 0, 8),
        Parent = ColorFrame
    })
    
    Utils.Create("UIPadding", {
        PaddingTop = UDim.new(0, 8),
        PaddingLeft = UDim.new(0, 8),
        Parent = ColorFrame
    })
    
    local currentColor = default
    local isOpen = false
    
    for _, color in ipairs(colors) do
        local ColorBtn = Utils.Create("TextButton", {
            BackgroundColor3 = color,
            Text = "",
            Parent = ColorFrame
        })
        Utils.AddCorner(ColorBtn, 6)
        
        ColorBtn.MouseButton1Click:Connect(function()
            currentColor = color
            ColorDisplay.BackgroundColor3 = color
            
            if callback then
                callback(color)
            end
        end)
    end
    
    ColorDisplay.MouseButton1Click:Connect(function()
        isOpen = not isOpen
        ColorFrame.Visible = isOpen
        
        local targetSize = isOpen and UDim2.new(1, 0, 0, 165) or UDim2.new(1, 0, 0, 50)
        Utils.Tween(ColorPicker, {Size = targetSize}, 0.2)
    end)
    
    section.Tab.UpdateCanvas()
    
    return {
        Frame = ColorPicker,
        GetColor = function() return currentColor end
    }
end

function UI.CreateTextInput(section, name, icon, placeholder, callback)
    local Input = Utils.Create("Frame", {
        Name = name .. "Input",
        BackgroundColor3 = currentTheme.Tertiary,
        Size = UDim2.new(1, 0, 0, 50),
        Parent = section.Content
    })
    Utils.AddCorner(Input, 8)
    
    local Icon = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 12, 0.5, -12),
        Size = UDim2.new(0, 24, 0, 24),
        Text = icon,
        TextSize = 18,
        Parent = Input
    })
    
    local NameLabel = Utils.Create("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 45, 0.5, -10),
        Size = UDim2.new(0, 80, 0, 20),
        Font = Enum.Font.GothamBold,
        Text = name,
        TextColor3 = currentTheme.Text,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = Input
    })
    
    local TextBox = Utils.Create("TextBox", {
        BackgroundColor3 = currentTheme.Primary,
        Position = UDim2.new(0, 130, 0.5, -13),
        Size = UDim2.new(1, -145, 0, 26),
        Font = Enum.Font.Gotham,
        PlaceholderText = placeholder,
        PlaceholderColor3 = currentTheme.TextDim,
        Text = "",
        TextColor3 = currentTheme.Text,
        TextSize = 12,
        ClearTextOnFocus = false,
        Parent = Input
    })
    Utils.AddCorner(TextBox, 6)
    
    TextBox.FocusLost:Connect(function(enterPressed)
        if callback then
            callback(TextBox.Text, enterPressed)
        end
    end)
    
    section.Tab.UpdateCanvas()
    
    return {
        Frame = Input,
        GetText = function() return TextBox.Text end,
        SetText = function(text) TextBox.Text = text end
    }
end

-- ═══════════════════════════════════════════════════════════════════════════
-- CERCLE FLOTTANT
-- ═══════════════════════════════════════════════════════════════════════════

local FloatingCircle = Utils.Create("Frame", {
    Name = "FloatingCircle",
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = currentTheme.Secondary,
    Position = UDim2.new(0, 50, 0.5, 0),
    Size = UDim2.new(0, 60, 0, 60),
    Visible = false,
    Parent = ScreenGui
})
Utils.AddCorner(FloatingCircle, 30)
Utils.AddStroke(FloatingCircle, currentTheme.Accent, 3)
Utils.AddGradient(FloatingCircle, {currentTheme.Secondary, currentTheme.Tertiary}, 45)

local CircleIcon = Utils.Create("TextLabel", {
    BackgroundTransparency = 1,
    Size = UDim2.new(1, 0, 1, 0),
    Text = "⚡",
    TextSize = 28,
    Parent = FloatingCircle
})

local CircleButton = Utils.Create("TextButton", {
    BackgroundTransparency = 1,
    Size = UDim2.new(1, 0, 1, 0),
    Text = "",
    Parent = FloatingCircle
})

-- Animation de rotation du cercle
spawn(function()
    local rotation = 0
    while true do
        if FloatingCircle.Visible then
            rotation = rotation + 2
            FloatingCircle.Rotation = math.sin(math.rad(rotation)) * 5
        end
        RunService.Heartbeat:Wait()
    end
end)

-- ═══════════════════════════════════════════════════════════════════════════
-- SYSTÈME DE DRAG
-- ═══════════════════════════════════════════════════════════════════════════

local function makeDraggable(frame, handle)
    handle = handle or frame
    local dragging = false
    local dragStart, startPos
    
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
            
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
end

makeDraggable(MainFrame, TitleBar)
makeDraggable(FloatingCircle)

-- ═══════════════════════════════════════════════════════════════════════════
-- FONCTIONNALITÉS PRINCIPALES
-- ═══════════════════════════════════════════════════════════════════════════

local Features = {}

function Features.ToggleNoclip(enabled)
    States.Noclip = enabled
    
    if Connections.Noclip then
        Connections.Noclip:Disconnect()
    end
    
    if enabled then
        Connections.Noclip = RunService.Stepped:Connect(function()
            if character then
                for _, part in pairs(character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
        NotificationSystem.Notify("Fantôme", "Mode fantôme activé!", "Success")
    else
        if character then
            for _, part in pairs(character:GetDescendants()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                    part.CanCollide = true
                end
            end
        end
        NotificationSystem.Notify("Fantôme", "Mode fantôme désactivé", "Info")
    end
end

function Features.CreatePlatform()
    if not character or not humanoidRootPart then return end
    
    local platform = Utils.Create("Part", {
        Name = "JumpPlatform",
        Size = CONFIG.PLATFORM_SIZE,
        Position = humanoidRootPart.Position - Vector3.new(0, 3.5, 0),
        Anchored = true,
        CanCollide = true,
        Transparency = 0.5,
        BrickColor = BrickColor.new("Bright blue"),
        Material = Enum.Material.ForceField,
        Parent = workspace
    })
    
    local mesh = Instance.new("CylinderMesh")
    mesh.Scale = Vector3.new(1, 0.15, 1)
    mesh.Parent = platform
    
    -- Animation d'apparition
    platform.Size = Vector3.new(0.5, 0.5, 0.5)
    Utils.Tween(platform, {Size = CONFIG.PLATFORM_SIZE}, 0.15, Enum.EasingStyle.Back)
    
    table.insert(Platforms, platform)
    
    -- Suivre le joueur
    local startTime = tick()
    local followConn
    followConn = RunService.Heartbeat:Connect(function()
        if platform and platform.Parent and humanoidRootPart then
            if tick() - startTime < CONFIG.PLATFORM_FOLLOW_TIME then
                local targetPos = humanoidRootPart.Position - Vector3.new(0, 3.5, 0)
                platform.Position = platform.Position:Lerp(targetPos, 0.25)
            else
                followConn:Disconnect()
            end
        else
            followConn:Disconnect()
        end
    end)
    
    -- Supprimer après délai
    task.delay(CONFIG.PLATFORM_DURATION, function()
        if platform and platform.Parent then
            Utils.Tween(platform, {Transparency = 1, Size = Vector3.new(0.5, 0.5, 0.5)}, 0.3)
            task.wait(0.3)
            platform:Destroy()
            
            for i, p in ipairs(Platforms) do
                if p == platform then
                    table.remove(Platforms, i)
                    break
                end
            end
        end
    end)
    
    return platform
end

function Features.ToggleInfiniteJump(enabled)
    States.InfiniteJump = enabled
    
    if Connections.InfiniteJump then
        Connections.InfiniteJump:Disconnect()
    end
    
    if enabled then
        Connections.InfiniteJump = UserInputService.JumpRequest:Connect(function()
            if humanoid and States.InfiniteJump then
                humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                Features.CreatePlatform()
            end
        end)
        NotificationSystem.Notify("Saut Infini", "Plateformes activées!", "Success")
    else
        for _, platform in ipairs(Platforms) do
            if platform and platform.Parent then
                platform:Destroy()
            end
        end
        Platforms = {}
        NotificationSystem.Notify("Saut Infini", "Plateformes désactivées", "Info")
    end
end

function Features.ToggleFly(enabled)
    States.Fly = enabled
    
    if Connections.Fly then
        Connections.Fly:Disconnect()
    end
    if Connections.FlyInput then
        Connections.FlyInput:Disconnect()
    end
    
    if enabled then
        local bodyGyro = Instance.new("BodyGyro")
        bodyGyro.Name = "FlyGyro"
        bodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
        bodyGyro.P = 10000
        bodyGyro.Parent = humanoidRootPart
        
        local bodyVel = Instance.new("BodyVelocity")
        bodyVel.Name = "FlyVelocity"
        bodyVel.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        bodyVel.Velocity = Vector3.new(0, 0, 0)
        bodyVel.Parent = humanoidRootPart
        
        Connections.Fly = RunService.RenderStepped:Connect(function()
            if States.Fly and bodyGyro and bodyVel then
                bodyGyro.CFrame = camera.CFrame
                
                local moveDir = Vector3.new(0, 0, 0)
                
                if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                    moveDir = moveDir + camera.CFrame.LookVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                    moveDir = moveDir - camera.CFrame.LookVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                    moveDir = moveDir - camera.CFrame.RightVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                    moveDir = moveDir + camera.CFrame.RightVector
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                    moveDir = moveDir + Vector3.new(0, 1, 0)
                end
                if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
                    moveDir = moveDir - Vector3.new(0, 1, 0)
                end
                
                if moveDir.Magnitude > 0 then
                    moveDir = moveDir.Unit
                end
                
                bodyVel.Velocity = moveDir * Values.FlySpeed
            end
        end)
        
        NotificationSystem.Notify("Vol", "Mode vol activé! (WASD + Space/Ctrl)", "Success")
    else
        local gyro = humanoidRootPart:FindFirstChild("FlyGyro")
        local vel = humanoidRootPart:FindFirstChild("FlyVelocity")
        if gyro then gyro:Destroy() end
        if vel then vel:Destroy() end
        
        NotificationSystem.Notify("Vol", "Mode vol désactivé", "Info")
    end
end

function Features.ToggleSpeed(enabled)
    States.Speed = enabled
    
    if enabled then
        humanoid.WalkSpeed = Values.WalkSpeed
        NotificationSystem.Notify("Vitesse", "Vitesse: " .. Values.WalkSpeed, "Success")
    else
        humanoid.WalkSpeed = 16
        NotificationSystem.Notify("Vitesse", "Vitesse normale", "Info")
    end
end

function Features.ToggleJumpPower(enabled)
    States.JumpPower = enabled
    
    if enabled then
        humanoid.JumpPower = Values.JumpPower
        humanoid.UseJumpPower = true
        NotificationSystem.Notify("Saut", "Puissance: " .. Values.JumpPower, "Success")
    else
        humanoid.JumpPower = 50
        NotificationSystem.Notify("Saut", "Saut normal", "Info")
    end
end

function Features.ToggleESP(enabled)
    States.ESP = enabled
    
    if enabled then
        for _, target in pairs(Players:GetPlayers()) do
            if target ~= player and target.Character then
                local highlight = Instance.new("Highlight")
                highlight.Name = "ESPHighlight"
                highlight.FillColor = Color3.fromRGB(255, 0, 0)
                highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                highlight.FillTransparency = 0.5
                highlight.Parent = target.Character
            end
        end
        
        Connections.ESP = Players.PlayerAdded:Connect(function(newPlayer)
            newPlayer.CharacterAdded:Connect(function(char)
                if States.ESP then
                    task.wait(1)
                    local highlight = Instance.new("Highlight")
                    highlight.Name = "ESPHighlight"
                    highlight.FillColor = Color3.fromRGB(255, 0, 0)
                    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                    highlight.FillTransparency = 0.5
                    highlight.Parent = char
                end
            end)
        end)
        
        NotificationSystem.Notify("ESP", "Joueurs visibles!", "Success")
    else
        if Connections.ESP then
            Connections.ESP:Disconnect()
        end
        
        for _, target in pairs(Players:GetPlayers()) do
            if target.Character then
                local highlight = target.Character:FindFirstChild("ESPHighlight")
                if highlight then highlight:Destroy() end
            end
        end
        
        NotificationSystem.Notify("ESP", "ESP désactivé", "Info")
    end
end

function Features.ToggleFullbright(enabled)
    States.Fullbright = enabled
    
    if enabled then
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = false
        Lighting.Ambient = Color3.new(1, 1, 1)
        
        NotificationSystem.Notify("Fullbright", "Lumière maximum!", "Success")
    else
        Lighting.Brightness = 1
        Lighting.GlobalShadows = true
        Lighting.Ambient = Color3.fromRGB(128, 128, 128)
        
        NotificationSystem.Notify("Fullbright", "Lumière normale", "Info")
    end
end

function Features.ToggleAntiAFK(enabled)
    States.AntiAFK = enabled
    
    if enabled then
        local vu = game:GetService("VirtualUser")
        Connections.AntiAFK = player.Idled:Connect(function()
            vu:CaptureController()
            vu:ClickButton2(Vector2.new())
        end)
        NotificationSystem.Notify("Anti-AFK", "Vous ne serez pas kick!", "Success")
    else
        if Connections.AntiAFK then
            Connections.AntiAFK:Disconnect()
        end
        NotificationSystem.Notify("Anti-AFK", "Anti-AFK désactivé", "Info")
    end
end

function Features.Teleport(position)
    if humanoidRootPart then
        humanoidRootPart.CFrame = CFrame.new(position)
        NotificationSystem.Notify("Téléportation", "Téléporté!", "Success")
    end
end

function Features.Respawn()
    if character and humanoid then
        humanoid.Health = 0
        NotificationSystem.Notify("Respawn", "Respawn en cours...", "Info")
    end
end

function Features.Rejoin()
    game:GetService("TeleportService"):Teleport(game.PlaceId, player)
end

-- ═══════════════════════════════════════════════════════════════════════════
-- CRÉATION DES ONGLETS ET CONTENU
-- ═══════════════════════════════════════════════════════════════════════════

-- Onglet Principal
local MainTab = UI.CreateTab("Principal", "🏠")

local MovementSection = UI.CreateSection(MainTab, "Mouvement")
UI.CreateToggle(MovementSection, "Fantôme", "👻", "Traverser les murs", false, Features.ToggleNoclip)
UI.CreateToggle(MovementSection, "Saut Infini", "🦘", "Plateformes sous les pieds", false, Features.ToggleInfiniteJump)
UI.CreateToggle(MovementSection, "Vol", "🕊️", "Voler librement (WASD)", false, Features.ToggleFly)

local SpeedSection = UI.CreateSection(MainTab, "Vitesse & Saut")
UI.CreateToggle(SpeedSection, "Speed Hack", "⚡", "Modifier la vitesse", false, Features.ToggleSpeed)
UI.CreateSlider(SpeedSection, "Vitesse", "🏃", 16, 500, 16, function(value)
    Values.WalkSpeed = value
    if States.Speed then
        humanoid.WalkSpeed = value
    end
end)
UI.CreateToggle(SpeedSection, "Jump Power", "🦿", "Modifier le saut", false, Features.ToggleJumpPower)
UI.CreateSlider(SpeedSection, "Puissance Saut", "📈", 50, 500, 50, function(value)
    Values.JumpPower = value
    if States.JumpPower then
        humanoid.JumpPower = value
    end
end)

-- Onglet Visuel
local VisualTab = UI.CreateTab("Visuel", "👁️")

local ESPSection = UI.CreateSection(VisualTab, "ESP")
UI.CreateToggle(ESPSection, "Player ESP", "🎯", "Voir les joueurs", false, Features.ToggleESP)
UI.CreateColorPicker(ESPSection, "Couleur ESP", "🎨", Color3.fromRGB(255, 0, 0), function(color)
    for _, target in pairs(Players:GetPlayers()) do
        if target.Character then
            local highlight = target.Character:FindFirstChild("ESPHighlight")
            if highlight then
                highlight.FillColor = color
            end
        end
    end
end)

local LightSection = UI.CreateSection(VisualTab, "Lumière")
UI.CreateToggle(LightSection, "Fullbright", "☀️", "Maximum luminosité", false, Features.ToggleFullbright)
UI.CreateSlider(LightSection, "FOV", "📷", 30, 120, 70, function(value)
    Values.FOV = value
    camera.FieldOfView = value
end)

-- Onglet Téléportation
local TeleportTab = UI.CreateTab("Téléport", "🌀")

local TeleportSection = UI.CreateSection(TeleportTab, "Téléportation")
UI.CreateButton(TeleportSection, "Spawn", "🏠", "Retour au spawn", function()
    local spawn = workspace:FindFirstChild("SpawnLocation")
    if spawn then
        Features.Teleport(spawn.Position + Vector3.new(0, 5, 0))
    else
        Features.Teleport(Vector3.new(0, 50, 0))
    end
end)

UI.CreateTextInput(TeleportSection, "Position", "📍", "X, Y, Z", function(text, enter)
    if enter then
        local coords = string.split(text, ",")
        if #coords == 3 then
            local x = tonumber(coords[1]) or 0
            local y = tonumber(coords[2]) or 0
            local z = tonumber(coords[3]) or 0
            Features.Teleport(Vector3.new(x, y, z))
        end
    end
end)

local PlayerTeleportSection = UI.CreateSection(TeleportTab, "Téléport Joueur")

local function refreshPlayerList()
    -- Créer une liste de joueurs
    local playerNames = {}
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= player then
            table.insert(playerNames, p.Name)
        end
    end
    return playerNames
end

UI.CreateDropdown(PlayerTeleportSection, "Joueur", "👤", refreshPlayerList(), refreshPlayerList()[1] or "Aucun", function(selectedPlayer)
    local target = Players:FindFirstChild(selectedPlayer)
    if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
        Features.Teleport(target.Character.HumanoidRootPart.Position + Vector3.new(0, 3, 0))
    end
end)

-- Onglet Paramètres
local SettingsTab = UI.CreateTab("Paramètres", "⚙️")

local ThemeSection = UI.CreateSection(SettingsTab, "Thème")
UI.CreateDropdown(ThemeSection, "Thème", "🎨", {"Dark", "Purple", "Ocean", "Blood", "Matrix"}, CONFIG.DEFAULT_THEME, function(themeName)
    currentTheme = CONFIG.THEMES[themeName]
    currentThemeName = themeName
    NotificationSystem.Notify("Thème", "Thème changé: " .. themeName, "Success")
    -- Note: Pour un changement de thème complet en temps réel, il faudrait recréer la GUI
end)

local KeybindSection = UI.CreateSection(SettingsTab, "Raccourcis")
UI.CreateKeybind(KeybindSection, "Toggle GUI", "⌨️", CONFIG.KEYBIND_TOGGLE, function(key)
    CONFIG.KEYBIND_TOGGLE = key
end)
UI.CreateKeybind(KeybindSection, "Panic Key", "🚨", CONFIG.KEYBIND_PANIC, function(key)
    CONFIG.KEYBIND_PANIC = key
end)

local MiscSection = UI.CreateSection(SettingsTab, "Divers")
UI.CreateToggle(MiscSection, "Anti-AFK", "💤", "Éviter d'être kick", false, Features.ToggleAntiAFK)
UI.CreateButton(MiscSection, "Respawn", "💀", "Se faire respawn", Features.Respawn)
UI.CreateButton(MiscSection, "Rejoin", "🔄", "Rejoindre le serveur", Features.Rejoin)

-- Sélectionner le premier onglet
Tabs["Principal"].Button.MouseButton1Click:Fire()

-- ═══════════════════════════════════════════════════════════════════════════
-- ÉVÉNEMENTS
-- ═══════════════════════════════════════════════════════════════════════════

-- Bouton Fermer
CloseBtn.MouseButton1Click:Connect(function()
    -- Désactiver toutes les fonctionnalités
    Features.ToggleNoclip(false)
    Features.ToggleInfiniteJump(false)
    Features.ToggleFly(false)
    Features.ToggleESP(false)
    
    -- Animation de fermeture
    Utils.Tween(MainFrame, {
        Size = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1
    }, 0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In)
    
    task.wait(0.3)
    ScreenGui:Destroy()
end)

-- Bouton Minimiser
MinimizeBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    FloatingCircle.Visible = true
    
    FloatingCircle.Size = UDim2.new(0, 0, 0, 0)
    Utils.Tween(FloatingCircle, {Size = UDim2.new(0, 60, 0, 60)}, 0.3, Enum.EasingStyle.Back)
end)

-- Bouton Cercle Flottant
CircleButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = true
    FloatingCircle.Visible = false
end)

-- Raccourcis clavier
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if input.KeyCode == CONFIG.KEYBIND_TOGGLE then
        if MainFrame.Visible then
            MinimizeBtn.MouseButton1Click:Fire()
        else
            CircleButton.MouseButton1Click:Fire()
        end
    elseif input.KeyCode == CONFIG.KEYBIND_PANIC then
        ScreenGui:Destroy()
    end
end)

-- Gestion du respawn
player.CharacterAdded:Connect(function(char)
    character = char
    humanoid = char:WaitForChild("Humanoid")
    humanoidRootPart = char:WaitForChild("HumanoidRootPart")
    
    task.wait(0.5)
    
    if States.Noclip then Features.ToggleNoclip(true) end
    if States.InfiniteJump then Features.ToggleInfiniteJump(true) end
    if States.Fly then Features.ToggleFly(true) end
    if States.Speed then humanoid.WalkSpeed = Values.WalkSpeed end
    if States.JumpPower then humanoid.JumpPower = Values.JumpPower end
    if States.ESP then Features.ToggleESP(true) end
end)

-- Effets de survol boutons
CloseBtn.MouseEnter:Connect(function()
    Utils.Tween(CloseBtn, {BackgroundColor3 = Color3.fromRGB(255, 100, 100)}, 0.1)
end)
CloseBtn.MouseLeave:Connect(function()
    Utils.Tween(CloseBtn, {BackgroundColor3 = currentTheme.Error}, 0.1)
end)

MinimizeBtn.MouseEnter:Connect(function()
    Utils.Tween(MinimizeBtn, {BackgroundColor3 = Color3.fromRGB(255, 210, 50)}, 0.1)
end)
MinimizeBtn.MouseLeave:Connect(function()
    Utils.Tween(MinimizeBtn, {BackgroundColor3 = currentTheme.Warning}, 0.1)
end)

-- ═══════════════════════════════════════════════════════════════════════════
-- ANIMATION D'OUVERTURE
-- ═══════════════════════════════════════════════════════════════════════════

MainFrame.Size = UDim2.new(0, 0, 0, 0)
MainFrame.BackgroundTransparency = 1
Utils.Tween(MainFrame, {
    Size = UDim2.new(0, 550, 0, 400),
    BackgroundTransparency = 0
}, 0.5, Enum.EasingStyle.Back)

-- ═══════════════════════════════════════════════════════════════════════════
-- MESSAGE DE BIENVENUE
-- ═══════════════════════════════════════════════════════════════════════════

task.wait(0.6)
NotificationSystem.Notify("Bienvenue!", "Ultimate GUI V2.0 chargé avec succès!", "Success", 4)
task.wait(0.3)
NotificationSystem.Notify("Raccourcis", "Toggle: RightShift | Panic: P", "Info", 4)

print([[
╔══════════════════════════════════════════════════════════════════════════════╗
║                     ULTIMATE GUI V2.0 - LOADED SUCCESSFULLY                  ║
║                                                                              ║
║  Features:                                                                   ║
║  ✅ Ghost Mode (Noclip)      ✅ Infinite Jump with Platforms                 ║
║  ✅ Fly Mode                 ✅ Speed Hack                                   ║
║  ✅ Jump Power               ✅ Player ESP                                   ║
║  ✅ Fullbright               ✅ Anti-AFK                                     ║
║  ✅ Teleportation            ✅ 5 Color Themes                               ║
║  ✅ Customizable Keybinds    ✅ Notification System                          ║
║                                                                              ║
║  Keybinds: RightShift = Toggle | P = Panic Close                            ║
╚══════════════════════════════════════════════════════════════════════════════╝
]])
