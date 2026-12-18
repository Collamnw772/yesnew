--[[
    Made by samet
    Example is at the bottom.

    Date:
    7/30/2026 11:53 PM

    If you find any bugs or anything that needs to be changed, please let me know in the ticket or dms
    ^^^ if you find anything that I forgot to do aswell.
]]

if getgenv().Library then
    if getgenv().Library.Exit then
        getgenv().Library:Exit()
    elseif getgenv().Library.Unload then
        getgenv().Library:Unload()
    end
end

cloneref = cloneref or function(Object) return Object end 

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local GuiService = game:GetService("GuiService")
local CoreGui = cloneref(game:GetService("CoreGui"))

gethui = gethui or function() return CoreGui end

local LocalPlayer = Players.LocalPlayer
local IsMobile = UserInputService.TouchEnabled or false
local GuiInset = GuiService:GetGuiInset().Y
local Mouse = cloneref(LocalPlayer:GetMouse())

local Library = { 
    Flags = { },

    MenuKeybind = tostring(Enum.KeyCode.RightShift),

    Directory = "vaping it",
    Folders = {
        Assets = "/Assets",
        Configs = "/Configs"
    },

    FontSize = 14,

    Animation = {
        Time = 0.22,
        Style = "Quart",
        Direction = "Out"
    },

    ZIndexOrder = {
        ["OptionHolder"] = 10,
        ["KeybindWindow"] = 10,
        ["ColorpickerWindow"] = 12
    },

    GlobalChatConfig = {
        Enabled = false,
        Url = "",
        ApiKey = "",
        PollInterval = 2.5,
        MaxMessages = 80,
        AutoConnect = true,
    },

    -- Ignore below
    GlobalChatCleanup = nil,
    Threads = { },
    Connections = { },
    SetFlags = { },

    ThemingStuff = { },
    ThemeMap = { },

    OpenFrames = { },
    OpenFrameTriggers = { },
    OpenFrameInteracting = false,

    Notifications = { },

    Holder = nil,
    UnusedHolder = nil,

    Theme = nil,

    Font = nil,
    FontRegular = nil,
    FontMedium = nil,
    FontSemiBold = nil,
    FontBold = nil,
    FontMono = nil,
} do 
    Library.__index = Library

    local Flags = Library.Flags 
    local SetFlags = Library.SetFlags

    local Keys = {
        ["Unknown"]           = "Unknown",
        ["Backspace"]         = "Back",
        ["Tab"]               = "Tab",
        ["Clear"]             = "Clear",
        ["Return"]            = "Return",
        ["Pause"]             = "Pause",
        ["Escape"]            = "Escape",
        ["Space"]             = "Space",
        ["QuotedDouble"]      = '"',
        ["Hash"]              = "#",
        ["Dollar"]            = "$",
        ["Percent"]           = "%",
        ["Ampersand"]         = "&",
        ["Quote"]             = "'",
        ["LeftParenthesis"]   = "(",
        ["RightParenthesis"]  = " )",
        ["Asterisk"]          = "*",
        ["Plus"]              = "+",
        ["Comma"]             = ",",
        ["Minus"]             = "-",
        ["Period"]            = ".",
        ["Slash"]             = "`",
        ["Three"]             = "3",
        ["Seven"]             = "7",
        ["Eight"]             = "8",
        ["Colon"]             = ":",
        ["Semicolon"]         = ";",
        ["LessThan"]          = "<",
        ["GreaterThan"]       = ">",
        ["Question"]          = "?",
        ["Equals"]            = "=",
        ["At"]                = "@",
        ["LeftBracket"]       = "LeftBracket",
        ["RightBracket"]      = "RightBracked",
        ["BackSlash"]         = "BackSlash",
        ["Caret"]             = "^",
        ["Underscore"]        = "_",
        ["Backquote"]         = "`",
        ["LeftCurly"]         = "{",
        ["Pipe"]              = "|",
        ["RightCurly"]        = "}",
        ["Tilde"]             = "~",
        ["Delete"]            = "Delete",
        ["End"]               = "End",
        ["KeypadZero"]        = "Keypad0",
        ["KeypadOne"]         = "Keypad1",
        ["KeypadTwo"]         = "Keypad2",
        ["KeypadThree"]       = "Keypad3",
        ["KeypadFour"]        = "Keypad4",
        ["KeypadFive"]        = "Keypad5",
        ["KeypadSix"]         = "Keypad6",
        ["KeypadSeven"]       = "Keypad7",
        ["KeypadEight"]       = "Keypad8",
        ["KeypadNine"]        = "Keypad9",
        ["KeypadPeriod"]      = "KeypadP",
        ["KeypadDivide"]      = "KeypadD",
        ["KeypadMultiply"]    = "KeypadM",
        ["KeypadMinus"]       = "KeypadM",
        ["KeypadPlus"]        = "KeypadP",
        ["KeypadEnter"]       = "KeypadE",
        ["KeypadEquals"]      = "KeypadE",
        ["Insert"]            = "Insert",
        ["Home"]              = "Home",
        ["PageUp"]            = "PageUp",
        ["PageDown"]          = "PageDown",
        ["RightShift"]        = "RightShift",
        ["LeftShift"]         = "LeftShift",
        ["RightControl"]      = "RightControl",
        ["LeftControl"]       = "LeftControl",
        ["LeftAlt"]           = "LeftAlt",
        ["RightAlt"]          = "RightAlt"
    }

    -- Folders
    local function SafeLibraryMakeFolder(Path)
        if isfolder and isfolder(Path) then
            return true
        end

        return pcall(function()
            makefolder(Path)
        end)
    end

    local function SafeLibraryWriteFile(Path, Content)
        return pcall(function()
            writefile(Path, Content)
        end)
    end

    SafeLibraryMakeFolder(Library.Directory)

    for _, Folder in Library.Folders do
        SafeLibraryMakeFolder(Library.Directory .. Folder)
    end

    if not isfile(Library.Directory .. "/autoload.json") then
        SafeLibraryWriteFile(Library.Directory .. "/autoload.json", "")
    end

    local Themes = {
        ["Preset"] = {
            ["Background"] = Color3.fromRGB(11, 12, 16),
            ["Inline"] = Color3.fromRGB(20, 22, 30),
            ["Tab"] = Color3.fromRGB(30, 34, 46),
            ["Text"] = Color3.fromRGB(246, 248, 255),
            ["Inactive Text"] = Color3.fromRGB(154, 160, 182),
            ["Accent"] = Color3.fromRGB(134, 98, 255),
            ["Outline"] = Color3.fromRGB(46, 51, 70),
            ["Hovered Element"] = Color3.fromRGB(40, 45, 62),
        },
        ["Sky"] = {
            ["Background"] = Color3.fromRGB(13, 17, 21),
            ["Inline"] = Color3.fromRGB(22, 28, 34),
            ["Tab"] = Color3.fromRGB(32, 41, 49),
            ["Text"] = Color3.fromRGB(244, 250, 255),
            ["Inactive Text"] = Color3.fromRGB(148, 166, 180),
            ["Accent"] = Color3.fromRGB(56, 210, 248),
            ["Outline"] = Color3.fromRGB(46, 59, 70),
            ["Hovered Element"] = Color3.fromRGB(40, 52, 62),
        },
        ["Magma"] = {
            ["Background"] = Color3.fromRGB(18, 12, 14),
            ["Inline"] = Color3.fromRGB(29, 20, 22),
            ["Tab"] = Color3.fromRGB(42, 29, 32),
            ["Text"] = Color3.fromRGB(250, 240, 242),
            ["Inactive Text"] = Color3.fromRGB(172, 146, 152),
            ["Accent"] = Color3.fromRGB(239, 68, 68),
            ["Outline"] = Color3.fromRGB(64, 43, 47),
            ["Hovered Element"] = Color3.fromRGB(54, 37, 41),
        },
        ["Sand"] = {
            ["Background"] = Color3.fromRGB(22, 20, 17),
            ["Inline"] = Color3.fromRGB(33, 30, 25),
            ["Tab"] = Color3.fromRGB(46, 42, 35),
            ["Text"] = Color3.fromRGB(248, 244, 236),
            ["Inactive Text"] = Color3.fromRGB(174, 165, 148),
            ["Accent"] = Color3.fromRGB(245, 208, 115),
            ["Outline"] = Color3.fromRGB(70, 64, 52),
            ["Hovered Element"] = Color3.fromRGB(58, 53, 43),
        },
        ["Navy"] = {
            ["Background"] = Color3.fromRGB(12, 15, 23),
            ["Inline"] = Color3.fromRGB(20, 26, 38),
            ["Tab"] = Color3.fromRGB(30, 38, 56),
            ["Text"] = Color3.fromRGB(236, 242, 255),
            ["Inactive Text"] = Color3.fromRGB(142, 158, 188),
            ["Accent"] = Color3.fromRGB(59, 130, 246),
            ["Outline"] = Color3.fromRGB(46, 58, 84),
            ["Hovered Element"] = Color3.fromRGB(39, 49, 72),
        },
        ["Emerald"] = {
            ["Background"] = Color3.fromRGB(11, 17, 14),
            ["Inline"] = Color3.fromRGB(19, 28, 24),
            ["Tab"] = Color3.fromRGB(28, 41, 35),
            ["Text"] = Color3.fromRGB(238, 250, 243),
            ["Inactive Text"] = Color3.fromRGB(138, 166, 151),
            ["Accent"] = Color3.fromRGB(52, 211, 153),
            ["Outline"] = Color3.fromRGB(42, 62, 52),
            ["Hovered Element"] = Color3.fromRGB(36, 53, 45),
        },
        ["Rose"] = {
            ["Background"] = Color3.fromRGB(18, 12, 16),
            ["Inline"] = Color3.fromRGB(29, 20, 26),
            ["Tab"] = Color3.fromRGB(42, 29, 37),
            ["Text"] = Color3.fromRGB(254, 244, 250),
            ["Inactive Text"] = Color3.fromRGB(178, 144, 162),
            ["Accent"] = Color3.fromRGB(244, 114, 182),
            ["Outline"] = Color3.fromRGB(64, 43, 55),
            ["Hovered Element"] = Color3.fromRGB(54, 37, 47),
        },
        ["Midnight"] = {
            ["Background"] = Color3.fromRGB(10, 11, 18),
            ["Inline"] = Color3.fromRGB(18, 20, 32),
            ["Tab"] = Color3.fromRGB(27, 30, 48),
            ["Text"] = Color3.fromRGB(240, 243, 255),
            ["Inactive Text"] = Color3.fromRGB(142, 149, 184),
            ["Accent"] = Color3.fromRGB(129, 140, 248),
            ["Outline"] = Color3.fromRGB(42, 48, 74),
            ["Hovered Element"] = Color3.fromRGB(36, 41, 64),
        },
        ["Coral"] = {
            ["Background"] = Color3.fromRGB(19, 14, 12),
            ["Inline"] = Color3.fromRGB(31, 23, 20),
            ["Tab"] = Color3.fromRGB(44, 33, 28),
            ["Text"] = Color3.fromRGB(255, 246, 242),
            ["Inactive Text"] = Color3.fromRGB(178, 152, 142),
            ["Accent"] = Color3.fromRGB(255, 112, 67),
            ["Outline"] = Color3.fromRGB(66, 49, 42),
            ["Hovered Element"] = Color3.fromRGB(56, 42, 36),
        },
        ["Mono"] = {
            ["Background"] = Color3.fromRGB(11, 11, 13),
            ["Inline"] = Color3.fromRGB(21, 21, 24),
            ["Tab"] = Color3.fromRGB(32, 32, 37),
            ["Text"] = Color3.fromRGB(248, 248, 252),
            ["Inactive Text"] = Color3.fromRGB(152, 152, 160),
            ["Accent"] = Color3.fromRGB(238, 238, 244),
            ["Outline"] = Color3.fromRGB(48, 48, 55),
            ["Hovered Element"] = Color3.fromRGB(41, 41, 47),
        },
        ["Obsidian"] = {
            ["Background"] = Color3.fromRGB(9, 9, 12),
            ["Inline"] = Color3.fromRGB(18, 18, 24),
            ["Tab"] = Color3.fromRGB(28, 28, 37),
            ["Text"] = Color3.fromRGB(246, 246, 252),
            ["Inactive Text"] = Color3.fromRGB(150, 152, 168),
            ["Accent"] = Color3.fromRGB(168, 85, 247),
            ["Outline"] = Color3.fromRGB(44, 44, 58),
            ["Hovered Element"] = Color3.fromRGB(36, 36, 49),
        },
        ["Nord"] = {
            ["Background"] = Color3.fromRGB(21, 25, 33),
            ["Inline"] = Color3.fromRGB(31, 37, 49),
            ["Tab"] = Color3.fromRGB(43, 51, 67),
            ["Text"] = Color3.fromRGB(238, 242, 248),
            ["Inactive Text"] = Color3.fromRGB(160, 173, 194),
            ["Accent"] = Color3.fromRGB(136, 192, 208),
            ["Outline"] = Color3.fromRGB(62, 73, 94),
            ["Hovered Element"] = Color3.fromRGB(52, 62, 80),
        },
        ["Amber"] = {
            ["Background"] = Color3.fromRGB(17, 14, 11),
            ["Inline"] = Color3.fromRGB(28, 23, 18),
            ["Tab"] = Color3.fromRGB(40, 33, 26),
            ["Text"] = Color3.fromRGB(252, 246, 236),
            ["Inactive Text"] = Color3.fromRGB(176, 160, 138),
            ["Accent"] = Color3.fromRGB(245, 158, 11),
            ["Outline"] = Color3.fromRGB(62, 51, 39),
            ["Hovered Element"] = Color3.fromRGB(52, 43, 33),
        },
    }

    local ThemeOrder = { "Preset", "Obsidian", "Midnight", "Navy", "Nord", "Sky", "Emerald", "Amber", "Sand", "Coral", "Rose", "Magma", "Mono" }

    Library.Themes = Themes
    Library.ThemeOrder = ThemeOrder
    Library.Theme = table.clone(Themes["Preset"])

    Library.ApplyTheme = function(Self, Name)
        local ThemeData = Themes[Name]

        if not ThemeData then
            return false
        end

        local PrevSuppress = Library._SuppressThemeApply
        Library._SuppressThemeApply = true

        for Index, Color in ThemeData do
            Library.Theme[Index] = Color

            local SetFunction = SetFlags[Index .. "Theming"]
            if SetFunction then
                SetFunction(Color, 0)
            end
        end

        Library._SuppressThemeApply = PrevSuppress
        if not Library._SuppressThemeApply then
            Library:RefreshAllThemes()
        end

        return true
    end

    Library.AnimatedColorpickers = { }
    Library.RainbowTime = 0

    Library.LerpColor = function(Self, A, B, T)
        return A:Lerp(B, math.clamp(T, 0, 1))
    end

    Library.EnsureColorpickerAnimations = function(Self)
        if Library.ColorpickerAnimationConnection then
            return
        end

        local AnimAccum = 0
        local AnimStep = 1 / 20 -- 20 Hz cap prevents RenderStepped FPS drops

        Library.ColorpickerAnimationConnection = Library:Connect(RunService.RenderStepped, function(DeltaTime)
            if not next(Library.AnimatedColorpickers) then
                if Library.ColorpickerAnimationConnection then
                    Library.ColorpickerAnimationConnection:Disconnect()
                    Library.ColorpickerAnimationConnection = nil
                end
                return
            end

            AnimAccum += DeltaTime
            if AnimAccum < AnimStep then
                return
            end
            local StepDt = AnimAccum
            AnimAccum = 0

            local RainbowSpeedSum = 0
            local RainbowCount = 0

            for Colorpicker in Library.AnimatedColorpickers do
                if Colorpicker.AnimationEnabled and Colorpicker.AnimationMode == "Rainbow" then
                    local Speed = Colorpicker.AnimationSpeed
                    RainbowSpeedSum += Speed * Speed
                    RainbowCount += 1
                end
            end

            if RainbowCount > 0 then
                Library.RainbowTime += StepDt * (RainbowSpeedSum / RainbowCount)
            end

            for Colorpicker in Library.AnimatedColorpickers do
                if not Colorpicker.AnimationEnabled then
                    continue
                end

                local Mode = Colorpicker.AnimationMode
                if not Mode then
                    continue
                end

                local Speed = Colorpicker.AnimationSpeed
                Speed = Speed * Speed

                local Color
                local Alpha = Colorpicker.Alpha

                if Mode == "Rainbow" then
                    Color = Color3.fromHSV((Library.RainbowTime * 0.2) % 1, Colorpicker.Saturation, Colorpicker.Value)
                else
                    Colorpicker.AnimationTime += StepDt * Speed

                    local Time = Colorpicker.AnimationTime
                    local Primary = Colorpicker.KeyframeOne
                    local Secondary = Colorpicker.KeyframeTwo
                    if not Primary or not Secondary then
                        continue
                    end

                    local T = 0

                    if Mode == "Linear" then
                        T = Time % 1
                    elseif Mode == "Strobe" then
                        T = math.floor(Time * 4) % 2
                    elseif Mode == "Ping Pong" then
                        T = math.abs((Time % 2) - 1)
                    elseif Mode == "Pulse" then
                        T = math.abs(math.sin(Time * 2))
                    elseif Mode == "Oscillation" then
                        T = (math.sin(Time) + 1) * 0.5
                    end

                    Color = Library:LerpColor(Primary.Color, Secondary.Color, T)
                    Alpha = Primary.Alpha + (Secondary.Alpha - Primary.Alpha) * T
                end

                Colorpicker:Set(Color, Alpha, true)
            end
        end)
    end

    Library.SetColorpickerAnimating = function(Self, Colorpicker, Enabled)
        if Enabled then
            Library.AnimatedColorpickers[Colorpicker] = true
            Library:EnsureColorpickerAnimations()
        else
            Library.AnimatedColorpickers[Colorpicker] = nil
            if not next(Library.AnimatedColorpickers) and Library.ColorpickerAnimationConnection then
                Library.ColorpickerAnimationConnection:Disconnect()
                Library.ColorpickerAnimationConnection = nil
            end
        end
    end

    local CustomFont = { } do
        local FontsFolder = Library.Directory .. Library.Folders.Assets .. "/Fonts"
        SafeLibraryMakeFolder(Library.Directory .. Library.Folders.Assets)
        SafeLibraryMakeFolder(FontsFolder)

        local function IsValidFontBytes(Bytes)
            if type(Bytes) ~= "string" or #Bytes < 4096 then
                return false
            end
            local Magic = string.sub(Bytes, 1, 4)
            return Magic == "\0\1\0\0" or Magic == "OTTO" or Magic == "true"
        end

        local function FetchBinaryUrl(Url)
            local ReqFn = (typeof(request) == "function" and request)
                or (typeof(http_request) == "function" and http_request)
                or (syn and typeof(syn.request) == "function" and syn.request)
                or (http and typeof(http.request) == "function" and http.request)
            if ReqFn then
                local Ok, Res = pcall(ReqFn, { Url = Url, Method = "GET" })
                if Ok and type(Res) == "table" and tonumber(Res.StatusCode) == 200 and IsValidFontBytes(Res.Body) then
                    return Res.Body
                end
            end
            local OkGet, Body = pcall(function()
                return game:HttpGet(Url)
            end)
            if OkGet and IsValidFontBytes(Body) then
                return Body
            end
            return nil
        end

        local function FallbackBuiltinFont(Family, Weight)
            local Ok, Builtin = pcall(function()
                return Font.new("rbxasset://fonts/families/" .. Family .. ".json", Weight or Enum.FontWeight.Medium, Enum.FontStyle.Normal)
            end)
            if Ok and Builtin then
                return Builtin
            end
            return Font.fromEnum(Enum.Font.GothamMedium)
        end

        local function EnsureFontTtf(FileName, Url)
            local TtfPath = FontsFolder .. "/" .. FileName
            local HasValid = false
            if typeof(isfile) == "function" and typeof(readfile) == "function" then
                local OkCheck, Exists = pcall(isfile, TtfPath)
                if OkCheck and Exists then
                    local OkRead, Existing = pcall(readfile, TtfPath)
                    HasValid = OkRead and IsValidFontBytes(Existing)
                end
            end
            if not HasValid and typeof(writefile) == "function" then
                local Downloaded = FetchBinaryUrl(Url)
                if Downloaded then
                    HasValid = SafeLibraryWriteFile(TtfPath, Downloaded)
                end
            end
            return HasValid and TtfPath or nil
        end

        function CustomFont:LoadFace(FaceId, FileName, Url, FallbackFamily, FallbackWeight)
            local CustomAsset = (typeof(getcustomasset) == "function" and getcustomasset)
                or (typeof(getsynasset) == "function" and getsynasset)
            if CustomAsset and typeof(writefile) == "function" then
                local TtfPath = EnsureFontTtf(FileName, Url)
                if TtfPath then
                    local OkFont, LoadedFont = pcall(function()
                        local DescriptorPath = FontsFolder .. "/" .. FaceId .. ".font"
                        local FontDescriptor = {
                            name = FaceId,
                            faces = {
                                {
                                    name = "Regular",
                                    weight = 400,
                                    style = "normal",
                                    assetId = CustomAsset(TtfPath)
                                }
                            }
                        }
                        writefile(DescriptorPath, HttpService:JSONEncode(FontDescriptor))
                        return Font.new(CustomAsset(DescriptorPath))
                    end)
                    if OkFont and LoadedFont then
                        return LoadedFont
                    end
                end
            end
            return FallbackBuiltinFont(FallbackFamily or "GothamSSm", FallbackWeight or Enum.FontWeight.Medium)
        end

        local GeistBase = "https://cdn.jsdelivr.net/gh/vercel/geist-font@main/packages/next/dist/fonts/"
        local FontSpecs = {
            { key = "FontRegular",  id = "GeistSansRegular",  file = "Geist-Regular.ttf",    url = GeistBase .. "geist-sans/Geist-Regular.ttf",    fb = "GothamSSm",  w = Enum.FontWeight.Regular },
            { key = "FontMedium",   id = "GeistSansMedium",   file = "Geist-Medium.ttf",     url = GeistBase .. "geist-sans/Geist-Medium.ttf",     fb = "GothamSSm",  w = Enum.FontWeight.Medium },
            { key = "FontSemiBold", id = "GeistSansSemiBold", file = "Geist-SemiBold.ttf",   url = GeistBase .. "geist-sans/Geist-SemiBold.ttf",   fb = "GothamSSm",  w = Enum.FontWeight.SemiBold },
            { key = "FontBold",     id = "GeistSansBold",     file = "Geist-Bold.ttf",       url = GeistBase .. "geist-sans/Geist-Bold.ttf",       fb = "GothamSSm",  w = Enum.FontWeight.Bold },
            { key = "FontMono",     id = "GeistMonoMedium",   file = "GeistMono-Medium.ttf", url = GeistBase .. "geist-mono/GeistMono-Medium.ttf", fb = "RobotoMono", w = Enum.FontWeight.Medium },
        }

        -- Parallel warm-up when uncached so first launch stays near-instant
        local PendingDownloads = 0
        for _, Spec in ipairs(FontSpecs) do
            local TtfPath = FontsFolder .. "/" .. Spec.file
            local Exists = (typeof(isfile) == "function" and select(2, pcall(isfile, TtfPath))) == true
            if not Exists then
                PendingDownloads += 1
                task.spawn(function()
                    pcall(EnsureFontTtf, Spec.file, Spec.url)
                    PendingDownloads -= 1
                end)
            end
        end
        local WaitStart = os.clock()
        while PendingDownloads > 0 and (os.clock() - WaitStart) < 2.2 do
            task.wait(0.02)
        end

        for _, Spec in ipairs(FontSpecs) do
            Library[Spec.key] = CustomFont:LoadFace(Spec.id, Spec.file, Spec.url, Spec.fb, Spec.w)
        end
        Library.Font = Library.FontMedium
    end

    Library.Exit = function(Self)
        if Library.GlobalChatCleanup then
            pcall(Library.GlobalChatCleanup)
            Library.GlobalChatCleanup = nil
        end

        for _, Connection in Library.Connections do 
            Connection:Disconnect()
        end

        for _, Thread in Library.Threads do 
            coroutine.close(Thread)
        end

        if Self.Holder then 
            Self.Holder.Instance:Destroy()
        end

        if Self.NotifHolder then 
            Self.NotifHolder.Instance:Destroy()
        end

        if Self.UnusedHolder then 
            Self.UnusedHolder.Instance:Destroy()
        end

        Library = nil
        getgenv().Library = nil
    end

    Library.Create = function(Self, Class, Properties)
        local Data = {
            Class = Class,
            Properties = Properties,
            Instance = Instance.new(Class)
        }

        for Index, Property in Properties do 
            if Property == "FontFace" then
                Data.Instance[Property] = Library.Font
                continue
            end

            if Property == "TextSize" then 
                Data.Instance[Property] = Library.FontSize
                continue
            end

            if Property == "Name" then 
                Data.Instance[Property] = "\0"
                continue
            end

            if Class == "TextButton" then 
                if Property == "AutoButtonColor" then 
                    Data.Instance[Property] = false
                    continue
                end

                if Property == "Text" then 
                    Data.Instance[Property] = ""
                    continue
                end
            end

            Data.Instance[Index] = Property
        end

        return setmetatable(Data, Library)
    end

    Library.Thread = function(Self, Function)
        local NewThread = coroutine.create(Function)
        
        coroutine.wrap(function()
            coroutine.resume(NewThread)
        end)()

        table.insert(Library.Threads, NewThread)
        return NewThread
    end

    Library.Connect = function(Self, Signal, Callback)
        local Connection

        if Self.Instance then
            if Self.Instance[Signal] then 
                if IsMobile and Signal == "MouseButton1Down" then 
                    Connection = Self.Instance.InputBegan:Connect(function(Input)
                        if Input.UserInputType == Enum.UserInputType.Touch or Input.UserInputType == Enum.UserInputType.MouseButton1 then
                            Callback(Input)
                        end
                    end)

                    return
                end
                
                Connection = Self.Instance[Signal]:Connect(Callback)
            else
                Connection = Signal:Connect(Callback)
            end
        else
            Connection = Signal:Connect(Callback)
        end

        table.insert(Library.Connections, Connection)
        return Connection
    end

    Library.Tween = function(Self, Properties, Info, IsRawItem)
        local Object = Self.Instance or IsRawItem
        Info = Info or TweenInfo.new(Library.Animation.Time, Enum.EasingStyle[Library.Animation.Style], Enum.EasingDirection[Library.Animation.Direction])

        if not Object then 
            return 
        end

        local NewTween = TweenService:Create(Object, Info, Properties)
        NewTween:Play()

        return NewTween
    end

    Library.GetTweenProperty = function(Self, IsRawItem)
        local Object = Self.Instance or IsRawItem

        if not Object then 
            return { }
        end

        if Object:IsA("Frame") then
            return { "BackgroundTransparency" }
        elseif Object:IsA("TextLabel") or Object:IsA("TextButton") then
            return { "TextTransparency", "BackgroundTransparency" }
        elseif Object:IsA("ImageLabel") or Object:IsA("ImageButton") then
            return { "BackgroundTransparency", "ImageTransparency" }
        elseif Object:IsA("ScrollingFrame") then
            return { "BackgroundTransparency", "ScrollBarImageTransparency" }
        elseif Object:IsA("TextBox") then
            return { "TextTransparency", "BackgroundTransparency" }
        elseif Object:IsA("UIStroke") then 
            return { "Transparency" }
        end
    end

    Library.Fade = function(Self, Property, Visibility, IsRawItem)
        local Object = Self.Instance or IsRawItem

        if not Object then 
            return 
        end

        local OldTransparency = Object[Property]
        if OldTransparency >= 0.999 then
            return
        end

        Object[Property] = Visibility and 1 or OldTransparency

        local NewTween = Library:Tween({
            [Property] = Visibility and OldTransparency or 1
        }, nil, Object)

        NewTween.Completed:Once(function()
            if not Visibility and Object.Parent then 
                task.wait()
                Object[Property] = OldTransparency
            end
        end)

        return NewTween
    end

    local function CollectVisibleFadeTargets(Root, Out)
        Out[#Out + 1] = Root
        local Kids = Root:GetChildren()
        for i = 1, #Kids do
            local Child = Kids[i]
            if Child:IsA("GuiObject") then
                if Child.Visible then
                    CollectVisibleFadeTargets(Child, Out)
                end
            else
                Out[#Out + 1] = Child
            end
        end
    end

    Library.FadeDescendants = function(Self, Visibility, Callback)
        if Library._LoadingConfig then
            Self.Instance.Visible = Visibility
            if Callback and type(Callback) == "function" then
                Callback()
            end
            return
        end

        if Visibility then 
            Self.Instance.Visible = true 
        end

        local NewTween 

        local Children = { }
        CollectVisibleFadeTargets(Self.Instance, Children)

        for _, Child in Children do 
            local TransparencyProperty = Library:GetTweenProperty(Child)

            if not TransparencyProperty then 
                continue 
            end

            if type(TransparencyProperty) == "table" then
                for _, Property in TransparencyProperty do
                    local Created = Library:Fade(Property, Visibility, Child)
                    if Created then
                        NewTween = Created
                    end
                end
            else
                local Created = Library:Fade(TransparencyProperty, Visibility, Child)
                if Created then
                    NewTween = Created
                end
            end
        end

        if not NewTween then
            if Callback and type(Callback) == "function" then 
                Callback()
            end

            Self.Instance.Visible = Visibility
            return
        end

        NewTween.Completed:Once(function()
            if Callback and type(Callback) == "function" then 
                Callback()
            end

            Self.Instance.Visible = Visibility
        end)
    end

    Library.MakeDraggable = function(Self, Handle)
        if not Self.Instance then
            return
        end

        local Gui = Self.Instance
        local HandleInstance = (Handle and Handle.Instance) or Gui
        local Dragging = false
        local DragStart
        local StartPosition

        local Set = function(Input)
            if Gui:GetAttribute("EXT_Resizing") then
                Dragging = false
                return
            end
            local Scale = Library:GetScreenScale()
            local DragDelta = (Input.Position - DragStart) / Scale
            local NewX = StartPosition.X.Offset + DragDelta.X
            local NewY = StartPosition.Y.Offset + DragDelta.Y

            local ScreenSize = Gui.Parent.AbsoluteSize / Scale
            local GuiSize = Gui.AbsoluteSize / Scale

            NewX = math.clamp(NewX, 0, math.max(0, ScreenSize.X - GuiSize.X))
            NewY = math.clamp(NewY, 0, math.max(0, ScreenSize.Y - GuiSize.Y))

            Gui.Position = UDim2.new(0, math.round(NewX), 0, math.round(NewY))
        end

        local InputChanged

        Library:Connect(HandleInstance.InputBegan, function(Input)
            if Gui:GetAttribute("EXT_Resizing") then return end
            if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                Dragging = true
                DragStart = Input.Position
                StartPosition = Gui.Position

                if InputChanged then
                    return
                end

                InputChanged = Input.Changed:Connect(function()
                    if Input.UserInputState == Enum.UserInputState.End or Input.UserInputState == Enum.UserInputState.Cancel then
                        Dragging = false
                        if InputChanged then
                            InputChanged:Disconnect()
                            InputChanged = nil
                        end
                    end
                end)
            end
        end)

        Library:Connect(UserInputService.InputChanged, function(Input)
            if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                if Dragging then
                    Set(Input)
                end
            end
        end)

        return Dragging
    end

    Library.ConvertAnchor = function(Self)
        if not Self.Instance then
            return
        end

        local Gui = Self.Instance
        local AbsPos = Gui.AbsolutePosition

        Gui.AnchorPoint = Vector2.new(0, 0)
        task.wait()
        local Scale = Library:GetScreenScale()
        Gui.Position = UDim2.new(0, math.round(AbsPos.X / Scale), 0, math.round((AbsPos.Y + GuiInset) / Scale))
    end

    Library.MakeResizeable = function(Self, Minimum)
        if not Self.Instance then
            return
        end

        local Gui = Self.Instance
        Gui:SetAttribute("EXT_ResizerV2", true)
        Minimum = Minimum or Vector2.new(480, 360)

        local Resizing = false
        local CurrentSide = nil
        local ActiveInput = nil

        local StartMouse = nil
        local StartPosition = nil
        local StartSize = nil
        local TargetPos = nil
        local TargetSize = nil

        local EdgeHit = 8
        local CornerHit = 18

        local MakeHandle = function(Name, Position, Size, Side, GlowPos, GlowSize, Z)
            local Hit = Library:Create("TextButton", {
                Name = "Resize_" .. Name,
                Size = Size,
                Position = Position,
                BackgroundTransparency = 1,
                Text = "",
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Parent = Gui,
                ZIndex = Z or 99998,
            })

            return { Button = Hit, Glow = nil, Side = Side }
        end

        local Handles = {
            MakeHandle("L",  UDim2.new(0, -4, 0, CornerHit),           UDim2.new(0, EdgeHit, 1, -CornerHit * 2), "L",  UDim2.new(0, 4, 0, 8),   UDim2.new(0, 2, 1, -16), 99997),
            MakeHandle("R",  UDim2.new(1, -EdgeHit + 4, 0, CornerHit), UDim2.new(0, EdgeHit, 1, -CornerHit * 2), "R",  UDim2.new(1, -6, 0, 8),  UDim2.new(0, 2, 1, -16), 99997),
            MakeHandle("T",  UDim2.new(0, CornerHit, 0, -4),           UDim2.new(1, -CornerHit * 2, 0, EdgeHit), "T",  UDim2.new(0, 8, 0, 4),   UDim2.new(1, -16, 0, 2), 99997),
            MakeHandle("B",  UDim2.new(0, CornerHit, 1, -EdgeHit + 4), UDim2.new(1, -CornerHit * 2, 0, EdgeHit), "B",  UDim2.new(0, 8, 1, -6),  UDim2.new(1, -16, 0, 2), 99997),
            MakeHandle("TL", UDim2.new(0, -4, 0, -4),                  UDim2.new(0, CornerHit, 0, CornerHit),    "TL", nil, nil, 99999),
            MakeHandle("TR", UDim2.new(1, -CornerHit + 4, 0, -4),      UDim2.new(0, CornerHit, 0, CornerHit),    "TR", nil, nil, 99999),
            MakeHandle("BL", UDim2.new(0, -4, 1, -CornerHit + 4),      UDim2.new(0, CornerHit, 0, CornerHit),    "BL", nil, nil, 99999),
            MakeHandle("BR", UDim2.new(1, -CornerHit + 2, 1, -CornerHit + 2), UDim2.new(0, CornerHit + 2, 0, CornerHit + 2), "BR", nil, nil, 99999),
        }

        local BRHandle = Handles[8].Button.Instance
        local GripHolder = Library:Create("Frame", {
            Name = "ResizeGrip",
            AnchorPoint = Vector2.new(1, 1),
            Position = UDim2.new(1, -5, 1, -5),
            Size = UDim2.fromOffset(10, 10),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Active = false,
            Parent = Gui,
            ZIndex = 100000,
        })
        local GripScale = Instance.new("UIScale")
        GripScale.Scale = 1
        GripScale.Parent = GripHolder.Instance

        local GripDots = {}
        local DotCoords = {
            { 0, 0 },
            { 4, 0 }, { 0, 4 },
            { 8, 0 }, { 4, 4 }, { 0, 8 },
        }
        for idx, pt in ipairs(DotCoords) do
            local dot = Library:Create("Frame", {
                Name = "GripDot" .. idx,
                AnchorPoint = Vector2.new(1, 1),
                Position = UDim2.new(1, -pt[1], 1, -pt[2]),
                Size = UDim2.fromOffset(2, 2),
                BackgroundColor3 = Library.Theme["Inactive Text"],
                BackgroundTransparency = 0.45,
                BorderSizePixel = 0,
                Active = false,
                Parent = GripHolder.Instance,
                ZIndex = 100000,
            }):AddToTheme({ BackgroundColor3 = "Inactive Text" })
            Library:Create("UICorner", { CornerRadius = UDim.new(1, 0), Parent = dot.Instance })
            table.insert(GripDots, dot)
        end

        local GripTweenInfo = TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        local function PaintGrip(active)
            local col = active and Library.Theme["Accent"] or Library.Theme["Inactive Text"]
            local tr = active and 0 or 0.45
            TweenService:Create(GripScale, GripTweenInfo, { Scale = active and 1.08 or 1 }):Play()
            for _, dot in ipairs(GripDots) do
                dot:ChangeItemTheme({ BackgroundColor3 = active and "Accent" or "Inactive Text" })
                dot:Tween({ BackgroundColor3 = col, BackgroundTransparency = tr }, GripTweenInfo)
            end
        end

        local BeginResizing = function(Side, Input)
            Resizing = true
            CurrentSide = Side
            ActiveInput = Input
            Gui:SetAttribute("EXT_Resizing", true)

            StartMouse = UserInputService:GetMouseLocation()
            StartPosition = Vector2.new(Gui.Position.X.Offset, Gui.Position.Y.Offset)
            StartSize = Vector2.new(Gui.Size.X.Offset, Gui.Size.Y.Offset)
            TargetPos = StartPosition
            TargetSize = StartSize

            for _, h in ipairs(Handles) do
                if h.Glow then
                    h.Glow:Tween({ BackgroundTransparency = (h.Side == Side) and 0 or 1 }, TweenInfo.new(0.12))
                end
            end
            if Side == "BR" then PaintGrip(true) end
        end

        local EndResizing = function()
            Resizing = false
            CurrentSide = nil
            ActiveInput = nil
            Gui:SetAttribute("EXT_Resizing", false)

            for _, h in ipairs(Handles) do
                if h.Glow then
                    h.Glow:Tween({ BackgroundTransparency = 1 }, TweenInfo.new(0.15))
                end
            end
            PaintGrip(false)
        end

        for _, h in ipairs(Handles) do
            h.Button:Connect("MouseEnter", function()
                if Resizing then return end
                if h.Glow then h.Glow:Tween({ BackgroundTransparency = 0.2 }, TweenInfo.new(0.14)) end
                if h.Side == "BR" then PaintGrip(true) end
            end)
            h.Button:Connect("MouseLeave", function()
                if Resizing then return end
                if h.Glow then h.Glow:Tween({ BackgroundTransparency = 1 }, TweenInfo.new(0.14)) end
                if h.Side == "BR" then PaintGrip(false) end
            end)
            h.Button:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    BeginResizing(h.Side, Input)
                end
            end)
        end

        Library:Connect(UserInputService.InputEnded, function(Input)
            if Resizing and (Input == ActiveInput or Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch) then
                EndResizing()
            end
        end)

        Library:Connect(RunService.RenderStepped, function(dt)
            if not Resizing or not CurrentSide then
                return
            end

            local Scale = Library:GetScreenScale()
            local MouseLocation = UserInputService:GetMouseLocation()
            local dx = (MouseLocation.X - StartMouse.X) / Scale
            local dy = (MouseLocation.Y - StartMouse.Y) / Scale

            local x, y = StartPosition.X, StartPosition.Y
            local w, h = StartSize.X, StartSize.Y

            local hasL = CurrentSide:find("L", 1, true) ~= nil
            local hasR = CurrentSide:find("R", 1, true) ~= nil
            local hasT = CurrentSide:find("T", 1, true) ~= nil
            local hasB = CurrentSide:find("B", 1, true) ~= nil

            if hasL then x = StartPosition.X + dx; w = StartSize.X - dx end
            if hasR then w = StartSize.X + dx end
            if hasT then y = StartPosition.Y + dy; h = StartSize.Y - dy end
            if hasB then h = StartSize.Y + dy end

            local Screen = (Gui.Parent and Gui.Parent.AbsoluteSize or Vector2.new(1920, 1080)) / Scale
            local MaxW = math.max(Minimum.X, Screen.X - 20)
            local MaxH = math.max(Minimum.Y, Screen.Y - 20)

            if w < Minimum.X then
                if hasL then x = x - (Minimum.X - w) end
                w = Minimum.X
            elseif w > MaxW then
                if hasL then x = x + (w - MaxW) end
                w = MaxW
            end

            if h < Minimum.Y then
                if hasT then y = y - (Minimum.Y - h) end
                h = Minimum.Y
            elseif h > MaxH then
                if hasT then y = y + (h - MaxH) end
                h = MaxH
            end

            x = math.clamp(x, 0, math.max(0, Screen.X - w))
            y = math.clamp(y, 0, math.max(0, Screen.Y - h))

            TargetPos = Vector2.new(x, y)
            TargetSize = Vector2.new(w, h)

            local alpha = math.clamp((dt or 0.016) * 32, 0, 1)
            local curPos = Vector2.new(Gui.Position.X.Offset, Gui.Position.Y.Offset):Lerp(TargetPos, alpha)
            local curSize = Vector2.new(Gui.Size.X.Offset, Gui.Size.Y.Offset):Lerp(TargetSize, alpha)

            Gui.Position = UDim2.fromOffset(math.round(curPos.X), math.round(curPos.Y))
            Gui.Size = UDim2.fromOffset(math.round(curSize.X), math.round(curSize.Y))
        end)
    end

    Library.IsMouseOverFrame = function(Self)
        if not Self.Instance then 
            return 
        end

        local Object = Self.Instance

        local MousePosition = Vector2.new(Mouse.X, Mouse.Y)

        return MousePosition.X >= Object.AbsolutePosition.X and MousePosition.X <= Object.AbsolutePosition.X + Object.AbsoluteSize.X 
        and MousePosition.Y >= Object.AbsolutePosition.Y and MousePosition.Y <= Object.AbsolutePosition.Y + Object.AbsoluteSize.Y
    end

    Library.SafeCall = function(Self, Function, ...)
        local Arguements = { ... }
        local Success, Result = pcall(Function, table.unpack(Arguements))

        if not Success then
            warn(Result)
            return false
        end

        return Success, Result
    end

    Library.Round = function(Self, Number, Float)
        local Multiplier = 1 / (Float or 1)
        return math.floor(Number * Multiplier) / Multiplier
    end

    Library.GetConfig = function(Self)
        local Config = { }

        local Success, Result = Library:SafeCall(function()
            for Index, Value in Library.Flags do 
                if type(Value) == "table" and Value.Key then
                    Config[Index] = {Key = tostring(Value.Key), Mode = Value.Mode}
                elseif type(Value) == "table" and Value.Color then
                    Config[Index] = {Color = "#" .. Value.HexValue, Alpha = Value.Alpha}
                else
                    Config[Index] = Value
                end
            end
        end)

        if not Success then
            warn("Failed to get config:\n"..Result)
            return
        end

        return HttpService:JSONEncode(Config)
    end

    Library.LoadConfig = function(Self, Config)
        local Decoded = HttpService:JSONDecode(Config)

        Library._LoadingConfig = true
        Library._SuppressThemeApply = true

        local ThemeTouched = false
        local Success, Result = Library:SafeCall(function()
            -- Apply SelectedTheme first so custom *Theming overrides win cleanly
            if Decoded["SelectedTheme"] ~= nil then
                local ThemeSetter = Library.SetFlags["SelectedTheme"]
                if ThemeSetter then
                    ThemeSetter(Decoded["SelectedTheme"])
                    ThemeTouched = true
                end
            end

            for Index, Value in Decoded do
                if Index == "SelectedTheme" then
                    continue
                end

                local SetFunction = Library.SetFlags[Index]
                if not SetFunction then
                    continue
                end

                if type(Index) == "string" and string.sub(Index, -7) == "Theming" then
                    ThemeTouched = true
                end

                if type(Value) == "table" and Value.Key then 
                    SetFunction(Value)
                elseif type(Value) == "table" and Value.Color then
                    SetFunction(Value.Color, Value.Alpha)
                else
                    SetFunction(Value)
                end
            end
        end)

        Library._LoadingConfig = false
        Library._SuppressThemeApply = false

        if ThemeTouched then
            Library:RefreshAllThemes()
        end

        return Success, Result
    end

    Library.GetConfigsList = function(Self, Element)
        local List = { }
        local ReturnList = { }

        List = listfiles(Library.Directory .. Library.Folders.Configs)

        for Index = 1, #List do 
            local File = List[Index]

            if File:sub(-5) == ".json" then
                local Position = File:find(".json", 1, true)
                local StartPosition = Position

                local Character = File:sub(Position, Position)
                while Character ~= "/" and Character ~= "\\" and Character ~= "" do
                    Position = Position - 1
                    Character = File:sub(Position, Position)
                end

                if Character == "/" or Character == "\\" then
                    table.insert(ReturnList, File:sub(Position + 1, StartPosition - 1))
                end
            end
        end

        Element:Refresh(ReturnList)
    end

    Library.AddToTheme = function(Self, Properties)
        local Object = Self.Instance

        local ThemeData = {
            Item = Object,
            Properties = Properties,
        }

        for Property, Value in ThemeData.Properties do
            if type(Value) == "string" then
                if not Library.Theme[Value] then
                    Object[Property] = Value 
                end

                Object[Property] = Library.Theme[Value]
            else
                Object[Property] = Value()
            end
        end

        table.insert(Library.ThemingStuff, ThemeData)
        Library.ThemeMap[Object] = ThemeData
        return Self
    end

    Library.ChangeItemTheme = function(Self, Properties)
        local Object = Self.Instance

        if not Library.ThemeMap[Object] then 
            return
        end

        Library.ThemeMap[Object].Properties = Properties
        Library.ThemeMap[Object] = Library.ThemeMap[Object]
    end

    Library.RefreshAllThemes = function(Self)
        local WriteIdx = 1
        local Stuff = Library.ThemingStuff
        for ReadIdx = 1, #Stuff do
            local Entry = Stuff[ReadIdx]
            local Obj = Entry and Entry.Item
            if Obj and Obj.Parent ~= nil then
                for Property, Value in Entry.Properties do
                    if type(Value) == "string" then
                        local Col = Library.Theme[Value]
                        if Col then
                            Obj[Property] = Col
                        end
                    elseif type(Value) == "function" then
                        Obj[Property] = Value()
                    end
                end
                Stuff[WriteIdx] = Entry
                WriteIdx += 1
            elseif Obj then
                Library.ThemeMap[Obj] = nil
            end
        end
        for ClearIdx = WriteIdx, #Stuff do
            Stuff[ClearIdx] = nil
        end
    end

    Library.ChangeTheme = function(Self, Theme, Color)
        Library.Theme[Theme] = Color
        if Library._SuppressThemeApply then
            return
        end

        local WriteIdx = 1
        local Stuff = Library.ThemingStuff
        for ReadIdx = 1, #Stuff do
            local Entry = Stuff[ReadIdx]
            local Obj = Entry and Entry.Item
            if Obj and Obj.Parent ~= nil then
                for Property, Value in Entry.Properties do
                    if type(Value) == "string" and Value == Theme then
                        Obj[Property] = Color
                    elseif type(Value) == "function" and Theme == "Accent" then
                        Obj[Property] = Value()
                    end
                end
                Stuff[WriteIdx] = Entry
                WriteIdx += 1
            elseif Obj then
                Library.ThemeMap[Obj] = nil
            end
        end
        for ClearIdx = WriteIdx, #Stuff do
            Stuff[ClearIdx] = nil
        end
    end

    Library.OnHover = function(Self, OnHoverEnter, OnHoverLeave)
        local Object = Self.Instance

        if not Object then 
            return 
        end 

        Library:Connect(Object.MouseEnter, OnHoverEnter)
        Library:Connect(Object.MouseLeave, OnHoverLeave)
    end

    Library.IsMouseOverItems = function(Self, Items)
        for _, Item in Items do
            if Item and Item:IsMouseOverFrame() then
                return true
            end
        end

        return false
    end

    Library.RegisterOpenFrameTrigger = function(Self, Trigger)
        Library.OpenFrameTriggers[Trigger] = true
    end

    Library.IsMouseOverAnyOpenFrameTrigger = function(Self)
        for Trigger in Library.OpenFrameTriggers do
            if Trigger:IsMouseOverFrame() then
                return true
            end
        end

        return false
    end

    Library.IsMouseOverOpenFrameData = function(Self, Data)
        if Self:IsMouseOverItems(Data.HoverItems) then
            return true
        end

        if Data.GetHoverItems then
            return Self:IsMouseOverItems(Data.GetHoverItems())
        end

        return false
    end

    Library.ShouldKeepOpenFrame = function(Self, Frame)
        local Data = Library.OpenFrames[Frame]

        if not Data then
            return false
        end

        if Self:IsMouseOverOpenFrameData(Data) then
            return true
        end

        for ChildFrame, ChildData in Library.OpenFrames do
            if ChildData.Owner == Frame and ChildFrame.IsOpen and Self:ShouldKeepOpenFrame(ChildFrame) then
                return true
            end
        end

        return false
    end

    Library.RegisterOpenFrame = function(Self, Frame, Data)
        local Owner = Data.Owner

        if Owner == nil and Data.AnchorInstance then
            Owner = Self:FindOpenFrameOwner(Data.AnchorInstance)
        end

        Data.Owner = Owner

        if Owner then
            Self:CloseOpenFramesExcept(Frame, Owner)
        else
            Self:CloseOpenFramesExcept(Frame)
        end

        Library.OpenFrames[Frame] = Data
        Library:EnsureOpenFramesConnection()
    end

    Library.UnregisterOpenFrame = function(Self, Frame)
        Library.OpenFrames[Frame] = nil
    end

    Library.FindOpenFrameOwner = function(Self, Instance)
        if not Instance then
            return nil
        end

        for Frame, Data in Library.OpenFrames do
            if Frame.IsOpen and Data.PopupInstance then
                if Instance:IsDescendantOf(Data.PopupInstance) or Instance == Data.PopupInstance then
                    return Frame
                end
            end
        end

        return nil
    end

    Library.CloseOpenFramesExcept = function(Self, KeepFrame, KeepOwner)
        for Frame, Data in Library.OpenFrames do
            if Frame == KeepFrame or Frame == KeepOwner then
                continue
            end

            if Frame.IsOpen then
                Frame:SetOpen(false)
            end
        end
    end

    Library.CloseOpenFrameChildren = function(Self, Parent)
        for Frame, Data in Library.OpenFrames do
            if Data.Owner == Parent and Frame.IsOpen then
                Frame:SetOpen(false)
            end
        end
    end

    Library.SetOpenFrameInteracting = function(Self, Bool)
        Library.OpenFrameInteracting = Bool
    end

    Library.ProcessOpenFrames = function(Self)
        if Library.OpenFrameInteracting then
            return
        end

        if Self:IsMouseOverAnyOpenFrameTrigger() then
            return
        end

        local ToClose = { }

        for Frame, Data in Library.OpenFrames do
            if Frame.IsOpen and not Frame.Picking and not Self:ShouldKeepOpenFrame(Frame) then
                table.insert(ToClose, Frame)
            end
        end

        for _, Frame in ToClose do
            Frame:SetOpen(false)
        end
    end

    Library.EnsureOpenFramesConnection = function(Self)
        if Library.OpenFramesInputConnection then
            return
        end

        Library.OpenFramesInputConnection = Library:Connect(UserInputService.InputBegan, function(Input)
            if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then
                return
            end

            task.defer(function()
                Library:ProcessOpenFrames()
            end)
        end)
    end

    Library.GetScreenScale = function(Self)
        local Scale = 1
    
        for _, Obj in Library.Holder.Instance:GetDescendants() do
            if Obj:IsA("UIScale") then
                Scale *= Obj.Scale
            end
        end
    
        return Scale
    end
    
    Library.GetContrastColor = function(Self, Color)
        Color = Color or Library.Theme["Accent"]
        local Luminance = (0.299 * Color.R) + (0.587 * Color.G) + (0.114 * Color.B)
        return Luminance > 0.62 and Color3.fromRGB(16, 17, 22) or Color3.fromRGB(250, 250, 255)
    end

    Library.FormatKeyName = function(Self, KeyStr)
        local Clean = tostring(KeyStr or "None")
        Clean = string.gsub(Clean, "Enum%.KeyCode%.", "")
        Clean = string.gsub(Clean, "Enum%.UserInputType%.", "")
        Clean = Keys[Clean] or Clean
        if Clean == "RightShift" then return "RShift"
        elseif Clean == "LeftShift" then return "LShift"
        elseif Clean == "RightControl" then return "RCtrl"
        elseif Clean == "LeftControl" then return "LCtrl"
        elseif Clean == "RightAlt" then return "RAlt"
        elseif Clean == "LeftAlt" then return "LAlt"
        elseif Clean == "MouseButton1" then return "MB1"
        elseif Clean == "MouseButton2" then return "MB2"
        elseif Clean == "MouseButton3" then return "MB3"
        end
        return Clean
    end

    Library.AddShadow = function(Self, ParentInstance, CornerRadius, ZIndex)
        if not ParentInstance then
            return nil, nil
        end

        local BaseCorner = CornerRadius or 10
        local BaseZ = ZIndex or 0
        local Layers = {}
        local Specs = {
            { spread = 3,  y = 2,  tr = 0.62, corner = BaseCorner + 3 },
            { spread = 10, y = 5,  tr = 0.78, corner = BaseCorner + 8 },
            { spread = 20, y = 10, tr = 0.90, corner = BaseCorner + 14 },
        }

        for Idx, Spec in ipairs(Specs) do
            local Layer = Library:Create("Frame", {
                Name = "\0",
                Parent = ParentInstance,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, Spec.y),
                Size = UDim2.new(1, Spec.spread * 2, 1, Spec.spread * 2),
                BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                BackgroundTransparency = Spec.tr,
                BorderSizePixel = 0,
                Active = false,
                ZIndex = BaseZ,
            })
            Layer.Instance:SetAttribute("EXT_Shadow", true)
            Library:Create("UICorner", {
                Name = "\0",
                Parent = Layer.Instance,
                CornerRadius = UDim.new(0, Spec.corner),
            })
            Layers[Idx] = Layer
        end

        return Layers[3], Layers
    end

    Library.AddAccentShimmer = function(Self, ParentInstance, ZIndex)
        if not ParentInstance then
            return nil
        end

        local BaseZ = ZIndex or 5
        local Shimmer = Library:Create("Frame", {
            Name = "\0",
            Parent = ParentInstance,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 0),
            Size = UDim2.new(0.65, 0, 0, 2),
            BackgroundColor3 = Library.Theme["Accent"],
            BackgroundTransparency = 0.15,
            BorderSizePixel = 0,
            Active = false,
            ZIndex = BaseZ,
        }):AddToTheme({ BackgroundColor3 = "Accent" })

        Library:Create("UICorner", {
            Name = "\0",
            Parent = Shimmer.Instance,
            CornerRadius = UDim.new(1, 0),
        })

        Library:Create("UIGradient", {
            Name = "\0",
            Parent = Shimmer.Instance,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.2, 0.35),
                NumberSequenceKeypoint.new(0.5, 0.05),
                NumberSequenceKeypoint.new(0.8, 0.35),
                NumberSequenceKeypoint.new(1, 1),
            }),
        })

        local SoftBleed = Library:Create("Frame", {
            Name = "\0",
            Parent = ParentInstance,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 2),
            Size = UDim2.new(0.52, 0, 0, 1),
            BackgroundColor3 = Library.Theme["Accent"],
            BackgroundTransparency = 0.84,
            BorderSizePixel = 0,
            Active = false,
            ZIndex = BaseZ,
        }):AddToTheme({ BackgroundColor3 = "Accent" })

        Library:Create("UIGradient", {
            Name = "\0",
            Parent = SoftBleed.Instance,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.5, 0),
                NumberSequenceKeypoint.new(1, 1),
            }),
        })

        return Shimmer
    end

    Library.AddSurfaceSheen = function(Self, ParentInstance, TopColor, BottomColor, Rotation)
        if not ParentInstance then
            return nil
        end

        return Library:Create("UIGradient", {
            Name = "\0",
            Parent = ParentInstance,
            Rotation = Rotation or 90,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, TopColor or Color3.fromRGB(255, 255, 255)),
                ColorSequenceKeypoint.new(1, BottomColor or Color3.fromRGB(224, 228, 240)),
            }),
        })
    end

    Library.AddTopHighlight = function(Self, ParentInstance, Inset, Transparency, ZIndex)
        if not ParentInstance then
            return nil
        end

        local Margin = Inset or 10
        local Highlight = Library:Create("Frame", {
            Name = "\0",
            Parent = ParentInstance,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 0, 0),
            Size = UDim2.new(1, -(Margin * 2), 0, 1),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BackgroundTransparency = Transparency or 0.91,
            BorderSizePixel = 0,
            Active = false,
            ZIndex = ZIndex or 2,
        })

        Library:Create("UIGradient", {
            Name = "\0",
            Parent = Highlight.Instance,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.18, 0.25),
                NumberSequenceKeypoint.new(0.5, 0),
                NumberSequenceKeypoint.new(0.82, 0.25),
                NumberSequenceKeypoint.new(1, 1),
            }),
        })

        return Highlight
    end

    Library.AddStrokeGradient = function(Self, StrokeInstance)
        if not StrokeInstance then
            return nil
        end

        return Library:Create("UIGradient", {
            Name = "\0",
            Parent = StrokeInstance,
            Rotation = 90,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.05),
                NumberSequenceKeypoint.new(0.45, 0.30),
                NumberSequenceKeypoint.new(1, 0.58),
            }),
        })
    end

    Library.PopupPosition = function(Self, Anchor, Popup, ExtraY, PopupWidth, PopupHeight)
        local Scale = Library:GetScreenScale()
        ExtraY = ExtraY or 8

        local HolderSize = (Library.Holder and Library.Holder.Instance and Library.Holder.Instance.AbsoluteSize) or Vector2.new(1920, 1080)
        local ScreenW = HolderSize.X / Scale
        local ScreenH = HolderSize.Y / Scale

        local AnchorX = Anchor.AbsolutePosition.X / Scale
        local AnchorY = (Anchor.AbsolutePosition.Y + GuiInset) / Scale
        local AnchorW = Anchor.AbsoluteSize.X / Scale
        local AnchorH = Anchor.AbsoluteSize.Y / Scale

        local W = PopupWidth or (Popup and Popup.AbsoluteSize.X / Scale) or 220
        local H = PopupHeight or (Popup and Popup.AbsoluteSize.Y / Scale) or 180
        if W <= 0 then W = 220 end
        if H <= 0 then H = 180 end

        local X = AnchorX
        if X + W > ScreenW - 10 then
            X = math.max(10, (AnchorX + AnchorW) - W)
        end
        X = math.clamp(X, 10, math.max(10, ScreenW - W - 10))

        local BelowY = AnchorY + AnchorH + ExtraY
        local AboveY = AnchorY - H - ExtraY
        local Y = BelowY
        local Flipped = false

        if BelowY + H > ScreenH - 10 and AboveY >= 10 then
            Y = AboveY
            Flipped = true
        else
            Y = math.clamp(BelowY, 10, math.max(10, ScreenH - H - 10))
        end

        return UDim2.fromOffset(math.round(X), math.round(Y)), Flipped
    end

    Library.VisibleCheck = function(Self)
        local Object = Self.Instance 

        if not Object then 
            return 
        end

        local OriginalParent = Object.Parent

        Library:Connect(Object:GetPropertyChangedSignal("Visible"), function()
            local IsVisible = Object.Visible
            Object.Parent = IsVisible and OriginalParent or Library.UnusedHolder.Instance
        end)
    end

    Library.Holder = Library:Create("ScreenGui", {
        Parent = gethui(),
        IgnoreGuiInset = true,
        Name = "\0",
        ZIndexBehavior = Enum.ZIndexBehavior.Global,
        ResetOnSpawn = false
    })

    Library.NotifHolder = Library:Create("ScreenGui", {
        Parent = gethui(),
        IgnoreGuiInset = true,
        Name = "\0",
        DisplayOrder = 999999999,
        ZIndexBehavior = Enum.ZIndexBehavior.Global,
        ResetOnSpawn = false
    })

    Library:Create("UIListLayout", {
        Parent = Library.NotifHolder.Instance,
        Name = "\0",
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Right,
        VerticalAlignment = Enum.VerticalAlignment.Bottom,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 8)
    })

    Library:Create("UIPadding", {
        Parent = Library.NotifHolder.Instance,
        Name = "\0",
        PaddingTop = UDim.new(0, 18),
        PaddingBottom = UDim.new(0, 18),
        PaddingLeft = UDim.new(0, 18),
        PaddingRight = UDim.new(0, 18)
    })

    Library.UnusedHolder = Library:Create("ScreenGui", {
        Parent = gethui(),
        Name = "\0",
        Enabled = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Global,
        ResetOnSpawn = false
    })

    do
        Library.CreateColorpicker = function(Self, Data)
            local Colorpicker = {
                Hue = 0,
                Saturation = 0,
                Value = 0,

                Alpha = 0,

                Color = Color3.fromRGB(255, 255, 255),
                HexValue = "#FFFFFF",

                Flag = Data.Flag,
                IsOpen = false,
                Mini = Data.Mini == true,

                AnimationEnabled = false,
                AnimationMode = "Linear",
                AnimationSpeed = 1,
                AnimationTime = 0,

                Pages = { },
                Current = nil,

                Items = { }
            }

            local Items = { } do
                Items["ColorpickerButton"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Data.Parent.Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    Size = UDim2.new(0, 26, 0, 18),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color3.fromRGB(108, 79, 255)
                })
                
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["ColorpickerButton"].Instance,
                    CornerRadius = UDim.new(0, 6)
                })

                Items["ButtonStroke"] = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["ColorpickerButton"].Instance,
                    Color = Library.Theme["Outline"],
                    Thickness = 1,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})

                local SwatchInnerRim = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ColorpickerButton"].Instance,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = UDim2.new(1, -2, 1, -2),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Active = false
                })
                Library:Create("UICorner", { Name = "\0", Parent = SwatchInnerRim.Instance, CornerRadius = UDim.new(0, 5) })
                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = SwatchInnerRim.Instance,
                    Color = Color3.fromRGB(255, 255, 255),
                    Transparency = 0.84,
                    Thickness = 1,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                })

                Items["ColorpickerButton"]:OnHover(function()
                    Items["ButtonStroke"]:Tween({Color = Library.Theme["Accent"]})
                end, function()
                    if not Colorpicker.IsOpen then
                        Items["ButtonStroke"]:Tween({Color = Library.Theme["Outline"]})
                    end
                end)

                local WindowHeight = Colorpicker.Mini and 236 or 286
                
                Items["ColorpickerWindow"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Library.Holder.Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    Visible = false,
                    AutoButtonColor = false,
                    Position = UDim2.new(0, 996, 0, 92),
                    Size = UDim2.new(0, 260, 0, WindowHeight),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({BackgroundColor3 = 'Background'})

                Library:AddShadow(Items["ColorpickerWindow"].Instance, 10, Library.ZIndexOrder.ColorpickerWindow - 1)
                Library:AddAccentShimmer(Items["ColorpickerWindow"].Instance, Library.ZIndexOrder.ColorpickerWindow + 1)
                Library:AddSurfaceSheen(Items["ColorpickerWindow"].Instance)
                
                Items["Top"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ColorpickerWindow"].Instance,
                    Size = UDim2.new(1, 0, 0, 46),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Inline"]
                }):AddToTheme({BackgroundColor3 = 'Inline'})
                Library:AddSurfaceSheen(Items["Top"].Instance)
                
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["Top"].Instance,
                    TopLeftRadius = UDim.new(0, 10),
                    TopRightRadius = UDim.new(0, 10),
                    BottomRightRadius = UDim.new(0, 0),
                    BottomLeftRadius = UDim.new(0, 0)
                })
                
                Items["Pages"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Top"].Instance,
                    AnchorPoint = Vector2.new(1, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(1, 0, 0, 0),
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0
                })
                
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Pages"].Instance,
                    PaddingLeft = UDim.new(0, 8),
                    PaddingRight = UDim.new(0, 8)
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Pages"].Instance,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    Padding = UDim.new(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
                
                Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Top"].Instance,
                    Position = UDim2.new(0, 0, 1, 0),
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({BackgroundColor3 = 'Outline'})
                
                Items["Content"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ColorpickerWindow"].Instance,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 0, 0, 47),
                    Size = UDim2.new(1, 0, 1, -47),
                    BorderSizePixel = 0
                })

                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["ColorpickerWindow"].Instance,
                    CornerRadius = UDim.new(0, 10)
                })                

                local ColorWinStroke = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["ColorpickerWindow"].Instance,
                    Color = Library.Theme["Outline"],
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                Library:AddStrokeGradient(ColorWinStroke.Instance)                

                Colorpicker.Items = Items
            end

            function Colorpicker:SetVisibility(Bool)
                Items["ColorpickerButton"].Instance.Visible = Bool
            end

            function Colorpicker:Update(IsFromAlpha)
                local Hue, Saturation, Value = Colorpicker.Hue, Colorpicker.Saturation, Colorpicker.Value
                Colorpicker.Color = Color3.fromHSV(Hue, Saturation, Value)
                Colorpicker.HexValue = Colorpicker.Color:ToHex()
        
                Items["ColorpickerButton"]:Tween({BackgroundColor3 = Colorpicker.Color})

                if Items["Palette"] then
                    Items["Palette"]:Tween({BackgroundColor3 = Color3.fromHSV(Hue, 1, 1)})
                end

                if Items["PreviewSwatch"] then
                    Items["PreviewSwatch"].Instance.BackgroundColor3 = Colorpicker.Color
                end

                if Items["HexInput"] and not Items["HexInput"].Instance:IsFocused() then
                    Items["HexInput"].Instance.Text = string.upper(Colorpicker.HexValue)
                end

                Flags[Colorpicker.Flag] = {
                    Alpha = Colorpicker.Alpha,
                    Color = Colorpicker.Color,
                    HexValue = Colorpicker.HexValue,
                    Transparency = 1 - Colorpicker.Alpha
                }
    
                if not IsFromAlpha and Items["Alpha"] then 
                    Items["Alpha"]:Tween({BackgroundColor3 = Colorpicker.Color})
                end
    
                if Data.Callback then 
                    Library:SafeCall(Data.Callback, Colorpicker.Color, Colorpicker.Alpha)
                end
            end

            local Debounce = false 
            local ColorpickerWindow = Items["ColorpickerWindow"].Instance
            local ColorpickerButton = Items["ColorpickerButton"].Instance

            local IsSettings = Data.IsSettings or Data.Mini or (Data.Section and Data.Section.IsSettings)

            local function SyncColorpickerZIndex(Open)
                local BaseZ = Open and (IsSettings and Library.ZIndexOrder.ColorpickerWindow + 4 or Library.ZIndexOrder.ColorpickerWindow) or 1
                local Descendants = ColorpickerWindow:GetDescendants()
                table.insert(Descendants, ColorpickerWindow)

                for _, Value in Descendants do
                    if Value.ClassName:find("UI") then
                        continue
                    end

                    if Value:GetAttribute("EXT_Shadow") then
                        Value.ZIndex = math.max(0, BaseZ - 1)
                    elseif Value:GetAttribute("EXT_TopLayer") then
                        Value.ZIndex = BaseZ + 2
                    else
                        Value.ZIndex = BaseZ
                    end
                end
            end

            function Colorpicker:SetOpen(Bool)
                if Debounce then 
                    return 
                end

                Colorpicker.IsOpen = Bool

                Debounce = true 

                local PopupW = ColorpickerWindow.Size.X.Offset
                local PopupH = ColorpickerWindow.Size.Y.Offset
                local TargetPos, Flipped = Library:PopupPosition(ColorpickerButton, ColorpickerWindow, 8, PopupW, PopupH)
                local SlideDelta = Flipped and 8 or -8
                
                if Colorpicker.IsOpen then 
                    ColorpickerWindow.Position = UDim2.fromOffset(TargetPos.X.Offset, TargetPos.Y.Offset + SlideDelta)

                    ColorpickerWindow.Parent = Library.Holder.Instance
                    ColorpickerWindow.Visible = true
                    Items["ColorpickerWindow"]:Tween({Position = TargetPos})
                    Items["ButtonStroke"]:Tween({Color = Library.Theme["Accent"]})
                    
                    Items["ColorpickerWindow"]:FadeDescendants(true, function()
                        Debounce = false
                    end)

                    Library:RegisterOpenFrame(Colorpicker, {
                        HoverItems = { Items["ColorpickerWindow"], Items["ColorpickerButton"] },
                        AnchorInstance = ColorpickerButton,
                        PopupInstance = ColorpickerWindow,
                    })
                else
                    Items["ColorpickerWindow"]:Tween({Position = UDim2.fromOffset(TargetPos.X.Offset, TargetPos.Y.Offset + SlideDelta)})
                    Items["ButtonStroke"]:Tween({Color = Library.Theme["Outline"]})
                    Items["ColorpickerWindow"]:FadeDescendants(false, function()
                        ColorpickerWindow.Parent = Library.UnusedHolder.Instance
                        Debounce = false
                    end)

                    Library:CloseOpenFrameChildren(Colorpicker)
                    Library:UnregisterOpenFrame(Colorpicker)
                end

                SyncColorpickerZIndex(Colorpicker.IsOpen)
            end

            Items["ColorpickerWindow"]:VisibleCheck()
    
            local SlidingPalette = false
            local PaletteChanged
            
            function Colorpicker:SlidePalette(Input)
                if not Input or not SlidingPalette then
                    return
                end

                local RelX = math.clamp((Input.Position.X - Items["Palette"].Instance.AbsolutePosition.X) / Items["Palette"].Instance.AbsoluteSize.X, 0, 1)
                local RelY = math.clamp((Input.Position.Y - Items["Palette"].Instance.AbsolutePosition.Y) / Items["Palette"].Instance.AbsoluteSize.Y, 0, 1)
    
                Colorpicker.Saturation = 1 - RelX
                Colorpicker.Value = 1 - RelY
    
                Items["PaletteDragger"]:Tween({Position = UDim2.new(RelX, 0, RelY, 0)}, TweenInfo.new(0.08, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                Colorpicker:Update()
            end
            
            local SlidingHue = false
            local HueChanged
    
            function Colorpicker:SlideHue(Input)
                if not Input or not SlidingHue then
                    return
                end
                
                local ValueY = math.clamp((Input.Position.Y - Items["Hue"].Instance.AbsolutePosition.Y) / Items["Hue"].Instance.AbsoluteSize.Y, 0, 1)
    
                Colorpicker.Hue = ValueY
    
                Items["HueDragger"]:Tween({Position = UDim2.new(0.5, 0, ValueY, 0)}, TweenInfo.new(0.08, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                Colorpicker:Update()
            end
    
            local SlidingAlpha = false 
            local AlphaChanged
    
            function Colorpicker:SlideAlpha(Input)
                if not Input or not SlidingAlpha then
                    return
                end
    
                local ValueX = math.clamp((Input.Position.X - Items["Alpha"].Instance.AbsolutePosition.X) / Items["Alpha"].Instance.AbsoluteSize.X, 0, 1)
    
                Colorpicker.Alpha = ValueX
    
                Items["AlphaDragger"]:Tween({Position = UDim2.new(ValueX, 0, 0.5, 0)}, TweenInfo.new(0.08, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                Colorpicker:Update(true)
            end
    
            function Colorpicker:Set(Color, Alpha, FromAnimation)
                if type(Color) == "table" then
                    Color = Color3.fromRGB(Color[1], Color[2], Color[3])
                elseif type(Color) == "string" then
                    Color = Color3.fromHex(Color)
                else
                    Color = Color
                end 

                Colorpicker.Hue, Colorpicker.Saturation, Colorpicker.Value = Color:ToHSV()
                Colorpicker.Alpha = Alpha or 0  

                local PaletteValueX = math.clamp(1 - Colorpicker.Saturation, 0, 1)
                local PaletteValueY = math.clamp(1 - Colorpicker.Value, 0, 1)
    
                local AlphaPositionX = math.clamp(Colorpicker.Alpha, 0, 1)
                local HuePositionY = math.clamp(Colorpicker.Hue, 0, 1)

                local DraggerInfo = TweenInfo.new(Library.Animation.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

                if FromAnimation or Library._LoadingConfig then
                    Colorpicker.Color = Color
                    Colorpicker.HexValue = Colorpicker.Color:ToHex()
                    if Items["ColorpickerButton"].Instance.Parent then
                        Items["ColorpickerButton"].Instance.BackgroundColor3 = Colorpicker.Color
                    end

                    -- Only update popup internals directly when popup is open (or on config load) — zero Tween spam!
                    if Colorpicker.IsOpen or Library._LoadingConfig then
                        if Items["PreviewSwatch"] then
                            Items["PreviewSwatch"].Instance.BackgroundColor3 = Colorpicker.Color
                        end

                        if Items["HexInput"] and not Items["HexInput"].Instance:IsFocused() then
                            Items["HexInput"].Instance.Text = string.upper(Colorpicker.HexValue)
                        end

                        if Items["Palette"] then
                            Items["Palette"].Instance.BackgroundColor3 = Color3.fromHSV(Colorpicker.Hue, 1, 1)
                        end

                        if Items["Alpha"] then
                            Items["Alpha"].Instance.BackgroundColor3 = Colorpicker.Color
                        end

                        if Items["PaletteDragger"] then
                            Items["PaletteDragger"].Instance.Position = UDim2.new(PaletteValueX, 0, PaletteValueY, 0)
                        end

                        if Items["HueDragger"] then
                            Items["HueDragger"].Instance.Position = UDim2.new(0.5, 0, HuePositionY, 0)
                        end

                        if Items["AlphaDragger"] then
                            Items["AlphaDragger"].Instance.Position = UDim2.new(AlphaPositionX, 0, 0.5, 0)
                        end
                    end

                    Flags[Colorpicker.Flag] = {
                        Alpha = Colorpicker.Alpha,
                        Color = Colorpicker.Color,
                        HexValue = Colorpicker.HexValue,
                        Transparency = 1 - Colorpicker.Alpha
                    }

                    if Data.Callback then 
                        Library:SafeCall(Data.Callback, Colorpicker.Color, Colorpicker.Alpha)
                    end

                    return
                end
    
                if Items["PaletteDragger"] then
                    Items["PaletteDragger"]:Tween({Position = UDim2.new(PaletteValueX, 0, PaletteValueY, 0)}, DraggerInfo)
                end

                if Items["HueDragger"] then
                    Items["HueDragger"]:Tween({Position = UDim2.new(0.5, 0, HuePositionY, 0)}, DraggerInfo)
                end

                if Items["AlphaDragger"] then
                    Items["AlphaDragger"]:Tween({Position = UDim2.new(AlphaPositionX, 0, 0.5, 0)}, DraggerInfo)
                end

                Colorpicker:Update()
            end

            function Colorpicker:Page(Params)
                Params = Params or { }

                local Page = {
                    Name = Params.Name or Params.name or "Page",
                    Icon = Params.Icon or Params.icon or "",

                    Colorpicker = Colorpicker,
                    Items = { },
                    Active = false,
                    Debounce = false
                }

                local PageItems = { } do
                    PageItems["Inactive"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Colorpicker.Items["Pages"].Instance,
                        TextColor3 = Color3.fromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0, 0, 0, 30),
                        BorderSizePixel = 0,
                        ClipsDescendants = true,
                        LayoutOrder = #Colorpicker.Pages + 1,
                        AutomaticSize = Enum.AutomaticSize.X,
                        BackgroundColor3 = Library.Theme["Tab"]
                    }):AddToTheme({BackgroundColor3 = 'Tab'})
                    
                    Library:Create("UICorner", {
                        Name = "\0",
                        Parent = PageItems["Inactive"].Instance,
                        CornerRadius = UDim.new(0, 7)
                    })

                    PageItems["Stroke"] = Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = PageItems["Inactive"].Instance,
                        Color = Library.Theme["Accent"],
                        Transparency = 1,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    }):AddToTheme({Color = 'Accent'})
                    
                    PageItems["Icon"] = Library:Create("ImageLabel", {
                        Name = "\0",
                        Parent = PageItems["Inactive"].Instance,
                        ImageColor3 = Library.Theme["Inactive Text"],
                        AnchorPoint = Vector2.new(0, 0.5),
                        Image = Page.Icon,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 0, 0.5, 0),
                        Size = UDim2.new(0, 15, 0, 15),
                        BorderSizePixel = 0
                    }):AddToTheme({ImageColor3 = 'Inactive Text'})
                    
                    PageItems["Text"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.FontMedium,
                        TextSize = Library.FontSize - 1, 
                        Parent = PageItems["Inactive"].Instance,
                        Visible = true,
                        TextTransparency = 0,
                        AnchorPoint = Vector2.new(0, 0.5),
                        TextColor3 = Library.Theme["Inactive Text"],
                        Text = Page.Name,
                        BackgroundTransparency = 1,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        Position = UDim2.new(0, 21, 0.5, 0),
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.XY
                    }):AddToTheme({TextColor3 = 'Inactive Text'})
                    
                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = PageItems["Inactive"].Instance,
                        PaddingRight = UDim.new(0, 10),
                        PaddingLeft = UDim.new(0, 9)
                    })                

                    PageItems["Page"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Library.UnusedHolder.Instance,
                        BackgroundTransparency = 1,
                        Visible = false,
                        Size = UDim2.new(1, 0, 1, 0),
                        BorderSizePixel = 0
                    })

                    Page.Items = PageItems
                end

                PageItems["Inactive"]:OnHover(function()
                    if Page.Active then return end 

                    PageItems["Icon"]:Tween({ImageColor3 = Library.Theme.Text})
                    PageItems["Text"]:Tween({TextColor3 = Library.Theme.Text})
                    PageItems["Inactive"]:Tween({BackgroundTransparency = 0.45})
                end, function()
                    if Page.Active then return end 

                    PageItems["Icon"]:Tween({ImageColor3 = Library.Theme["Inactive Text"]})
                    PageItems["Text"]:Tween({TextColor3 = Library.Theme["Inactive Text"]})
                    PageItems["Inactive"]:Tween({BackgroundTransparency = 1})
                end)

                function Page:Turn()
                    local Old = Colorpicker.Current 

                    if Old == Page then 
                        return 
                    end

                    if Page.Debounce then 
                        return
                    end

                    if Old and Old.Debounce then 
                        return 
                    end

                    Page.Debounce = true 
                    
                    if Old then 
                        Old.Items["Icon"]:ChangeItemTheme({ImageColor3 = "Inactive Text"})
                        Old.Items["Icon"]:Tween({ImageColor3 = Library.Theme["Inactive Text"]})
                        Old.Items["Text"]:ChangeItemTheme({TextColor3 = "Inactive Text"})
                        Old.Items["Text"]:Tween({TextColor3 = Library.Theme["Inactive Text"]})

                        Old.Items["Inactive"]:Tween({BackgroundTransparency = 1})
                        Old.Items["Stroke"]:Tween({Transparency = 1})

                        Old.Items["Page"].Instance.Visible = false
                        Old.Items["Page"].Instance.Parent = Library.UnusedHolder.Instance
                        Old.Active = false
                        Old.Debounce = false
                    end

                    PageItems["Page"].Instance.Parent = Colorpicker.Items["Content"].Instance
                    PageItems["Page"].Instance.Visible = true

                    SyncColorpickerZIndex(Colorpicker.IsOpen)

                    PageItems["Icon"]:ChangeItemTheme({ImageColor3 = "Accent"})
                    PageItems["Icon"]:Tween({ImageColor3 = Library.Theme.Accent})
                    PageItems["Text"]:ChangeItemTheme({TextColor3 = "Text"})
                    PageItems["Text"]:Tween({TextColor3 = Library.Theme.Text})
                    
                    PageItems["Inactive"]:Tween({BackgroundTransparency = 0})
                    PageItems["Stroke"]:Tween({Transparency = 0.55})

                    Colorpicker.Current = Page
                    Page.Active = true
                    Page.Debounce = false
                end

                PageItems["Inactive"]:Connect("MouseButton1Down", function()
                    Page:Turn()
                end)

                table.insert(Colorpicker.Pages, Page)
                return Page
            end

            do -- Pages
                local ColorTab
                local AnimationsTab

                if Colorpicker.Mini then
                    Items["Top"].Instance.Visible = false
                    Items["Content"].Instance.Position = UDim2.new(0, 0, 0, 0)
                    Items["Content"].Instance.Size = UDim2.new(1, 0, 1, 0)

                    Items["Color"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Content"].Instance,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 1, 0),
                        BorderSizePixel = 0
                    })
                else
                    ColorTab = Colorpicker:Page({Name = "Color", Icon = "rbxassetid://78658715450812"})
                    AnimationsTab = Colorpicker:Page({Name = "Animations", Icon = "rbxassetid://102653368798088"})
                    Items["Color"] = ColorTab.Items.Page
                end

                do -- Color tab
                    Items["Palette"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["Color"].Instance,
                        TextColor3 = Color3.fromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        Position = UDim2.new(0, 10, 0, 10),
                        Size = UDim2.new(1, -42, 1, -76),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Color3.fromRGB(108, 79, 255)
                    })
                    
                    Library:Create("UICorner", {
                        Name = "\0",
                        Parent = Items["Palette"].Instance,
                        CornerRadius = UDim.new(0, 6)
                    })

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Palette"].Instance,
                        Color = Library.Theme["Outline"],
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    }):AddToTheme({Color = 'Outline'})
                    
                    Items["Saturation"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Palette"].Instance,
                        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                        Size = UDim2.new(1, 0, 1, 0),
                        BorderSizePixel = 0
                    })
                    
                    Library:Create("UIGradient", {
                        Name = "\0",
                        Parent = Items["Saturation"].Instance,
                        Transparency = NumberSequence.new{
                            NumberSequenceKeypoint.new(0, 1),
                            NumberSequenceKeypoint.new(1, 0)
                        }
                    })
                    
                    Library:Create("UICorner", {
                        Name = "\0",
                        Parent = Items["Saturation"].Instance,
                        CornerRadius = UDim.new(0, 6)
                    })
                    
                    Items["Value"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Palette"].Instance,
                        Size = UDim2.new(1, 0, 1, 0),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                    })
                    
                    Library:Create("UIGradient", {
                        Name = "\0",
                        Parent = Items["Value"].Instance,
                        Rotation = 90,
                        Transparency = NumberSequence.new{
                            NumberSequenceKeypoint.new(0, 1),
                            NumberSequenceKeypoint.new(1, 0)
                        }
                    })
                    
                    Library:Create("UICorner", {
                        Name = "\0",
                        Parent = Items["Value"].Instance,
                        CornerRadius = UDim.new(0, 6)
                    })
                    
                    Items["PaletteDragger"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Palette"].Instance,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        BackgroundTransparency = 1,
                        Size = UDim2.new(0, 12, 0, 12),
                        BorderSizePixel = 0
                    })
                    Items["PaletteDragger"].Instance:SetAttribute("EXT_TopLayer", true)
                    
                    Library:Create("UICorner", {
                        Name = "\0",
                        Parent = Items["PaletteDragger"].Instance,
                        CornerRadius = UDim.new(1, 0)
                    })
                    
                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["PaletteDragger"].Instance,
                        Color = Color3.fromRGB(255, 255, 255),
                        Thickness = 2
                    })

                    local PaletteDraggerInner = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["PaletteDragger"].Instance,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Size = UDim2.new(1, 4, 1, 4),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0
                    })
                    PaletteDraggerInner.Instance:SetAttribute("EXT_TopLayer", true)
                    Library:Create("UICorner", { Name = "\0", Parent = PaletteDraggerInner.Instance, CornerRadius = UDim.new(1, 0) })
                    Library:Create("UIStroke", { Name = "\0", Parent = PaletteDraggerInner.Instance, Color = Color3.fromRGB(0, 0, 0), Thickness = 1, Transparency = 0.35 })
                    
                    Items["Hue"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["Color"].Instance,
                        TextColor3 = Color3.fromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                        AnchorPoint = Vector2.new(1, 0),
                        Position = UDim2.new(1, -10, 0, 10),
                        Size = UDim2.new(0, 14, 1, -76),
                        BorderSizePixel = 0
                    })
                    
                    Library:Create("UICorner", {
                        Name = "\0",
                        Parent = Items["Hue"].Instance,
                        CornerRadius = UDim.new(0, 6)
                    })

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Hue"].Instance,
                        Color = Library.Theme["Outline"],
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    }):AddToTheme({Color = 'Outline'})
                    
                    Library:Create("UIGradient", {
                        Name = "\0",
                        Parent = Items["Hue"].Instance,
                        Rotation = 90,
                        Color = ColorSequence.new{
                            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
                            ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255, 255, 0)),
                            ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0, 255, 0)),
                            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 255)),
                            ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0, 0, 255)),
                            ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255, 0, 255)),
                            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0))
                        }
                    })
                    
                    Items["HueDragger"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Hue"].Instance,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0, 0),
                        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                        Size = UDim2.new(1, 4, 0, 6),
                        BorderSizePixel = 0
                    })
                    Items["HueDragger"].Instance:SetAttribute("EXT_TopLayer", true)
                    
                    Library:Create("UICorner", {
                        Name = "\0",
                        Parent = Items["HueDragger"].Instance,
                        CornerRadius = UDim.new(1, 0)
                    })
                    
                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["HueDragger"].Instance,
                        Color = Color3.fromRGB(0, 0, 0),
                        Transparency = 0.3,
                        Thickness = 1
                    })
                    
                    Items["Alpha"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["Color"].Instance,
                        TextColor3 = Color3.fromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        AnchorPoint = Vector2.new(0, 1),
                        Position = UDim2.new(0, 10, 1, -44),
                        Size = UDim2.new(1, -20, 0, 14),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Color3.fromRGB(108, 79, 255)
                    })
                    
                    Library:Create("UICorner", {
                        Name = "\0",
                        Parent = Items["Alpha"].Instance,
                        CornerRadius = UDim.new(0, 6)
                    })

                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["Alpha"].Instance,
                        Color = Library.Theme["Outline"],
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    }):AddToTheme({Color = 'Outline'})
                    
                    Items["Checkers"] = Library:Create("ImageLabel", {
                        Name = "\0",
                        Parent = Items["Alpha"].Instance,
                        ScaleType = Enum.ScaleType.Tile,
                        TileSize = UDim2.new(0, 6, 0, 6),
                        Image = "http://www.roblox.com/asset/?id=18274452449",
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 1, 0),
                        ZIndex = 2,
                        ImageColor3 = Color3.fromRGB(255, 255, 255),
                        BorderSizePixel = 0
                    })
                    
                    Library:Create("UIGradient", {
                        Name = "\0",
                        Parent = Items["Checkers"].Instance,
                        Transparency = NumberSequence.new{
                            NumberSequenceKeypoint.new(0, 1),
                            NumberSequenceKeypoint.new(0.37, 0.5),
                            NumberSequenceKeypoint.new(1, 0)
                        }
                    })
                    
                    Library:Create("UICorner", {
                        Name = "\0",
                        Parent = Items["Checkers"].Instance,
                        CornerRadius = UDim.new(0, 6)
                    })
                    
                    Items["AlphaDragger"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Alpha"].Instance,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0, 0, 0.5, 0),
                        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                        Size = UDim2.new(0, 6, 1, 4),
                        BorderSizePixel = 0
                    })
                    Items["AlphaDragger"].Instance:SetAttribute("EXT_TopLayer", true)
                    
                    Library:Create("UICorner", {
                        Name = "\0",
                        Parent = Items["AlphaDragger"].Instance,
                        CornerRadius = UDim.new(1, 0)
                    })
                    
                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["AlphaDragger"].Instance,
                        Color = Color3.fromRGB(0, 0, 0),
                        Transparency = 0.3,
                        Thickness = 1
                    })

                    -- Live color preview + editable hex input bar
                    Items["HexRow"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Color"].Instance,
                        AnchorPoint = Vector2.new(0, 1),
                        Position = UDim2.new(0, 10, 1, -10),
                        Size = UDim2.new(1, -20, 0, 26),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0
                    })

                    Items["PreviewSwatch"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["HexRow"].Instance,
                        Size = UDim2.new(0, 26, 0, 26),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Colorpicker.Color
                    })
                    Library:Create("UICorner", { Name = "\0", Parent = Items["PreviewSwatch"].Instance, CornerRadius = UDim.new(0, 6) })
                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["PreviewSwatch"].Instance,
                        Color = Library.Theme["Outline"],
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    }):AddToTheme({Color = 'Outline'})

                    Items["HexFrame"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["HexRow"].Instance,
                        Position = UDim2.new(0, 34, 0, 0),
                        Size = UDim2.new(1, -34, 1, 0),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Inline"]
                    }):AddToTheme({BackgroundColor3 = 'Inline'})
                    Library:Create("UICorner", { Name = "\0", Parent = Items["HexFrame"].Instance, CornerRadius = UDim.new(0, 6) })
                    Items["HexStroke"] = Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Items["HexFrame"].Instance,
                        Color = Library.Theme["Outline"],
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    }):AddToTheme({Color = 'Outline'})

                    Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.FontMono,
                        TextSize = Library.FontSize - 1,
                        Parent = Items["HexFrame"].Instance,
                        TextColor3 = Library.Theme["Inactive Text"],
                        Text = "#",
                        Position = UDim2.new(0, 8, 0, 0),
                        Size = UDim2.new(0, 12, 1, 0),
                        BackgroundTransparency = 1,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        BorderSizePixel = 0
                    }):AddToTheme({TextColor3 = 'Inactive Text'})

                    Items["HexInput"] = Library:Create("TextBox", {
                        Name = "\0",
                        FontFace = Library.FontMono,
                        TextSize = Library.FontSize - 1,
                        Parent = Items["HexFrame"].Instance,
                        TextColor3 = Library.Theme["Text"],
                        PlaceholderColor3 = Library.Theme["Inactive Text"],
                        PlaceholderText = "FFFFFF",
                        Text = "FFFFFF",
                        Position = UDim2.new(0, 20, 0, 0),
                        Size = UDim2.new(1, -26, 1, 0),
                        BackgroundTransparency = 1,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        ClearTextOnFocus = false,
                        BorderSizePixel = 0
                    }):AddToTheme({TextColor3 = 'Text'})

                    Items["HexInput"]:Connect("Focused", function()
                        Items["HexStroke"]:ChangeItemTheme({Color = "Accent"})
                        Items["HexStroke"]:Tween({Color = Library.Theme["Accent"]})
                    end)

                    Items["HexInput"]:Connect("FocusLost", function()
                        Items["HexStroke"]:ChangeItemTheme({Color = "Outline"})
                        Items["HexStroke"]:Tween({Color = Library.Theme["Outline"]})
                        local Raw = string.gsub(Items["HexInput"].Instance.Text or "", "[^%x]", "")
                        if #Raw == 6 then
                            local Ok, Parsed = pcall(Color3.fromHex, Raw)
                            if Ok and Parsed then
                                Colorpicker:Set(Parsed, Colorpicker.Alpha)
                                return
                            end
                        end
                        Items["HexInput"].Instance.Text = string.upper(Colorpicker.HexValue or "FFFFFF")
                    end)
                end

                if ColorTab then
                    ColorTab:Turn()
                end

                if not Colorpicker.Mini then
                    do -- Animations tab
                        Items["Animations"] = AnimationsTab.Items.Page
                        
                        Library:Create("UIPadding", {
                            Name = "\0",
                            Parent = Items["Animations"].Instance,
                            PaddingTop = UDim.new(0, 10),
                            PaddingBottom = UDim.new(0, 10),
                            PaddingRight = UDim.new(0, 10),
                            PaddingLeft = UDim.new(0, 10)
                        })
                        
                        Library:Create("UIListLayout", {
                            Name = "\0",
                            Parent = Items["Animations"].Instance,
                            Padding = UDim.new(0, 8),
                            SortOrder = Enum.SortOrder.LayoutOrder
                        })

                        local KeyframeOneLabel
                        local KeyframeTwoLabel

                        local SyncAnimationControls = function(Mode)
                            local IsRainbow = Mode == "Rainbow"

                            if KeyframeOneLabel then
                                KeyframeOneLabel:SetVisibility(not IsRainbow)
                            end

                            if KeyframeTwoLabel then
                                KeyframeTwoLabel:SetVisibility(not IsRainbow)
                            end
                        end

                        local UpdateAnimating = function()
                            Library:SetColorpickerAnimating(Colorpicker, Colorpicker.AnimationEnabled)
                        end

                        Library:Toggle({
                            Name = "Enabled",
                            Flag = Colorpicker.Flag .. "_Enabled",
                            Default = false,
                            Parent = Items["Animations"],
                            Callback = function(Value)
                                Colorpicker.AnimationEnabled = Value
                                UpdateAnimating()
                            end
                        })

                        Library:Dropdown({
                            Name = "Animations",
                            Flag = Colorpicker.Flag .. "_Animation",
                            Items = {"Linear", "Oscillation", "Pulse", "Strobe", "Ping Pong", "Rainbow"},
                            Default = "Linear",
                            Parent = Items["Animations"],
                            Callback = function(Value)
                                Colorpicker.AnimationMode = Value
                                SyncAnimationControls(Value)
                                UpdateAnimating()
                            end
                        })

                        Library:Slider({
                            Name = "Speed",
                            Flag = Colorpicker.Flag .. "_Speed",
                            Min = 0,
                            Max = 3,
                            Default = 1,
                            Decimals = 0.01,
                            Suffix = "x",
                            Parent = Items["Animations"],
                            Callback = function(Value)
                                Colorpicker.AnimationSpeed = Value
                            end
                        })

                        KeyframeOneLabel = Library:Label({Name = "Keyframe 1", Parent = Items["Animations"]})
                        Colorpicker.KeyframeOne = Library:CreateColorpicker({
                            Parent = KeyframeOneLabel.Items.SubElements,
                            Flag = Colorpicker.Flag .. "_Keyframe1",
                            Default = Color3.fromRGB(255, 0, 0),
                            Mini = true,
                            IsSettings = true,
                        })

                        KeyframeTwoLabel = Library:Label({Name = "Keyframe 2", Parent = Items["Animations"]})
                        Colorpicker.KeyframeTwo = Library:CreateColorpicker({
                            Parent = KeyframeTwoLabel.Items.SubElements,
                            Flag = Colorpicker.Flag .. "_Keyframe2",
                            Default = Color3.fromRGB(255, 255, 255),
                            Mini = true,
                            IsSettings = true,
                        })

                        Colorpicker.AnimationEnabled = Flags[Colorpicker.Flag .. "_Enabled"] or false
                        Colorpicker.AnimationMode = Flags[Colorpicker.Flag .. "_Animation"] or "Linear"
                        Colorpicker.AnimationSpeed = Flags[Colorpicker.Flag .. "_Speed"] or 1

                        SyncAnimationControls(Colorpicker.AnimationMode)
                        UpdateAnimating()
                    end
                end
            end

            Items["ColorpickerButton"]:Connect("MouseButton1Down", function()
                Colorpicker:SetOpen(not Colorpicker.IsOpen)
            end)

            Library:RegisterOpenFrameTrigger(Items["ColorpickerButton"])
    
            if Items["Palette"] then
                Items["Palette"]:Connect("InputBegan", function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                        Library:SetOpenFrameInteracting(true)
                        SlidingPalette = true 
    
                        Colorpicker:SlidePalette(Input)
    
                        if PaletteChanged then
                            return
                        end
    
                        PaletteChanged = Input.Changed:Connect(function()
                            if Input.UserInputState == Enum.UserInputState.End then
                                SlidingPalette = false
                                Library:SetOpenFrameInteracting(false)
    
                                PaletteChanged:Disconnect()
                                PaletteChanged = nil
                            end
                        end)
                    end
                end)
            end
    
            if Items["Hue"] then
                Items["Hue"]:Connect("InputBegan", function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                        Library:SetOpenFrameInteracting(true)
                        SlidingHue = true 
    
                        Colorpicker:SlideHue(Input)
    
                        if HueChanged then
                            return
                        end
    
                        HueChanged = Input.Changed:Connect(function()
                            if Input.UserInputState == Enum.UserInputState.End then
                                SlidingHue = false
                                Library:SetOpenFrameInteracting(false)
    
                                HueChanged:Disconnect()
                                HueChanged = nil
                            end
                        end)
                    end
                end)
            end
    
            if Items["Alpha"] then
                Items["Alpha"]:Connect("InputBegan", function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                        Library:SetOpenFrameInteracting(true)
                        SlidingAlpha = true 
    
                        Colorpicker:SlideAlpha(Input)
    
                        if AlphaChanged then
                            return
                        end
    
                        AlphaChanged = Input.Changed:Connect(function()
                            if Input.UserInputState == Enum.UserInputState.End then
                                SlidingAlpha = false
                                Library:SetOpenFrameInteracting(false)
    
                                AlphaChanged:Disconnect()
                                AlphaChanged = nil
                            end
                        end)
                    end
                end)
            end

            if Items["Alpha"] and Items["Palette"] and Items["Hue"] then 
                Library:Connect(UserInputService.InputChanged, function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                        if SlidingPalette then
                            Colorpicker:SlidePalette(Input)
                        elseif SlidingHue then
                            Colorpicker:SlideHue(Input)
                        elseif SlidingAlpha then
                            Colorpicker:SlideAlpha(Input)
                        end
                    end
                end)
            end

            if Data.Default then
                Colorpicker:Set(Data.Default, Data.Alpha)
            end
    
            SetFlags[Colorpicker.Flag] = function(Value, Alpha)
                Colorpicker:Set(Value, Alpha)
            end

            return Colorpicker, Items 
        end

        Library.CreateKeybind = function(Self, Data)
            local Keybind = {
                Name = Data.Name or "Keybind",
                Flag = Data.Flag,
                IsOpen = false,

                Key = "",
                Mode = "",
                Value = "",

                Toggled = false,
                Picking = false,

                Items = { },
            }

            local Items = { } do
                Items["KeyButton"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.FontMono,
                    TextSize = Library.FontSize - 3,
                    Parent = Data.Parent.Instance,
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = "MB2",
                    AutoButtonColor = false,
                    BackgroundTransparency = 0,
                    BackgroundColor3 = Library.Theme["Tab"],
                    Size = UDim2.new(0, 0, 0, 21),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({TextColor3 = 'Inactive Text', BackgroundColor3 = 'Tab'})

                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["KeyButton"].Instance,
                    CornerRadius = UDim.new(0, 5)
                })

                Items["KeyStroke"] = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["KeyButton"].Instance,
                    Color = Library.Theme["Outline"],
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["KeyButton"].Instance,
                    PaddingLeft = UDim.new(0, 7),
                    PaddingRight = UDim.new(0, 7)
                })

                Items["KeyButton"]:OnHover(function()
                    if Keybind.Picking then return end
                    Items["KeyButton"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"], TextColor3 = Library.Theme["Text"]})
                    Items["KeyStroke"]:Tween({Color = Library.Theme["Accent"]})
                end, function()
                    if Keybind.Picking or Keybind.IsOpen then return end
                    Items["KeyButton"]:Tween({BackgroundColor3 = Library.Theme["Tab"], TextColor3 = Library.Theme["Inactive Text"]})
                    Items["KeyStroke"]:Tween({Color = Library.Theme["Outline"]})
                end)
                
                Items["KeybindWindow"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Library.Holder.Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    Visible = false,
                    AutoButtonColor = false,
                    Size = UDim2.new(0, 224, 0, 0),
                    Position = UDim2.new(0, 1004, 0, 121),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = Library.Theme["Inline"]
                }):AddToTheme({BackgroundColor3 = 'Inline'})

                Library:AddShadow(Items["KeybindWindow"].Instance, 10, Library.ZIndexOrder.KeybindWindow - 1)
                Library:AddAccentShimmer(Items["KeybindWindow"].Instance, Library.ZIndexOrder.KeybindWindow + 1)
                Library:AddSurfaceSheen(Items["KeybindWindow"].Instance)
                
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["KeybindWindow"].Instance,
                    PaddingTop = UDim.new(0, 10),
                    PaddingBottom = UDim.new(0, 10),
                    PaddingRight = UDim.new(0, 10),
                    PaddingLeft = UDim.new(0, 10)
                })
                
                local KeybindWinStroke = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["KeybindWindow"].Instance,
                    Color = Library.Theme["Outline"],
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                Library:AddStrokeGradient(KeybindWinStroke.Instance)
                
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["KeybindWindow"].Instance,
                    CornerRadius = UDim.new(0, 10)
                })
                
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["KeybindWindow"].Instance,
                    Padding = UDim.new(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontSemiBold,
                    TextSize = Library.FontSize - 2,
                    Parent = Items["KeybindWindow"].Instance,
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = "Keybind Settings",
                    LayoutOrder = 0,
                    Size = UDim2.new(1, 0, 0, 16),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0
                }):AddToTheme({TextColor3 = 'Inactive Text'})
                
                Keybind.Items = Items
            end

            local ListItem 

            if Library.KeyList then
                ListItem = Library.KeyList:Add(Keybind.Name, "None")
            end

            local Debounce = false
            local KeybindWindow = Items["KeybindWindow"].Instance
            local KeyButton = Items["KeyButton"].Instance

            local IsSettings = Data.Section and Data.Section.IsSettings

            function Keybind:SetOpen(Bool)
                if Debounce then 
                    return 
                end

                Keybind.IsOpen = Bool

                Debounce = true 

                local PopupH = math.max(KeybindWindow.AbsoluteSize.Y, 114)
                local TargetPos, Flipped = Library:PopupPosition(KeyButton, KeybindWindow, 8, 224, PopupH)
                local SlideDelta = Flipped and 8 or -8
                
                if Keybind.IsOpen then 
                    KeybindWindow.Position = UDim2.fromOffset(TargetPos.X.Offset, TargetPos.Y.Offset + SlideDelta)

                    KeybindWindow.Parent = Library.Holder.Instance
                    Items["KeybindWindow"]:Tween({Position = TargetPos})
                    Items["KeyStroke"]:Tween({Color = Library.Theme["Accent"]})
                    
                    Items["KeybindWindow"]:FadeDescendants(true, function()
                        Debounce = false 
                    end)

                    Library:RegisterOpenFrame(Keybind, {
                        HoverItems = { Items["KeybindWindow"], Items["KeyButton"] },
                        AnchorInstance = KeyButton,
                        PopupInstance = KeybindWindow,
                    })
                else
                    Items["KeybindWindow"]:Tween({Position = UDim2.fromOffset(TargetPos.X.Offset, TargetPos.Y.Offset + SlideDelta)})
                    Items["KeyStroke"]:Tween({Color = Library.Theme["Outline"]})
                    Items["KeyButton"]:Tween({BackgroundColor3 = Library.Theme["Tab"], TextColor3 = Library.Theme["Inactive Text"]})
                    Items["KeybindWindow"]:FadeDescendants(false, function()
                        Items["KeybindWindow"].Instance.Parent = Library.UnusedHolder.Instance
                        Debounce = false
                    end)

                    Library:CloseOpenFrameChildren(Keybind)
                    Library:UnregisterOpenFrame(Keybind)
                end

                local BaseZ = Keybind.IsOpen and (IsSettings and Library.ZIndexOrder.KeybindWindow or Library.ZIndexOrder.KeybindWindow + 1) or 1
                local Descendants = KeybindWindow:GetDescendants()
                table.insert(Descendants, KeybindWindow)

                for Index, Value in Descendants do 
                    if Value.ClassName:find("UI") then
                        continue
                    end

                    if Value:GetAttribute("EXT_Shadow") then
                        Value.ZIndex = math.max(0, BaseZ - 1)
                    else
                        Value.ZIndex = BaseZ
                    end
                end
            end

            Items["KeybindWindow"]:VisibleCheck()
    
            function Keybind:SetMode()
                Flags[Keybind.Flag] = {
                    Mode = Keybind.Mode,
                    Key = Keybind.Key,
                    Toggled = Keybind.Toggled
                }
    
                if Data.Callback then 
                    Library:SafeCall(Data.Callback, Keybind.Toggled)
                end

                if ListItem then
                    ListItem:SetStatus(Keybind.Toggled)
                end
            end

            local ModeDropdown = Library:Dropdown({
                Name = "Mode",
                Flag = Keybind.Flag .. "ModeDropdown",
                Parent = Items["KeybindWindow"],
                Items = { "Toggle", "Hold", "Always" },
                Default = "Toggle",
                Callback = function(Value)
                    Keybind.Mode = Value

                    Keybind:SetMode()

                    if Value == "Always" then 
                        Keybind:Press(true)
                    end
                end
            })

            local ResetButton = Library:Button({
                Name = "Reset",
                Parent  = Items["KeybindWindow"],
                Callback = function()
                    if Data.Default then
                        Keybind:Set(Data.Default)
                    end
                end
            })
    
            function Keybind:Press(Bool)
                if Keybind.Mode == "Toggle" then 
                    Keybind.Toggled = not Keybind.Toggled
                elseif Keybind.Mode == "Hold" then 
                    Keybind.Toggled = Bool
                elseif Keybind.Mode == "Always" then 
                    Keybind.Toggled = true
                end
    
                Flags[Keybind.Flag] = {
                    Mode = Keybind.Mode,
                    Key = Keybind.Key,
                    Toggled = Keybind.Toggled
                }
    
                if Data.Callback then 
                    Library:SafeCall(Data.Callback, Keybind.Toggled)
                end

                if ListItem then
                    ListItem:SetStatus(Keybind.Toggled)
                end
            end
    
            function Keybind:Set(Key)
                if string.find(tostring(Key), "Enum") then 
                    Keybind.Key = tostring(Key)
    
                    Key = Key.Name == "Backspace" and "None" or Key.Name
    
                    local KeyString = Keys[Keybind.Key] or string.gsub(Key, "Enum.", "") or "None"
                    local TextToDisplay = string.gsub(string.gsub(KeyString, "KeyCode.", ""), "UserInputType.", "") or "None"
    
                    Keybind.Value = TextToDisplay
                    Items["KeyButton"].Instance.Text = TextToDisplay
    
                    Flags[Keybind.Flag] = {
                        Mode = Keybind.Mode,
                        Key = Keybind.Key,
                        Toggled = Keybind.Toggled
                    }
    
                    if Data.Callback then 
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end

                    if ListItem then
                        ListItem:Set(Keybind.Name, Keybind.Value)
                    end
                elseif type(Key) == "table" then
                    local RealKey = Key.Key == "Backspace" and "None" or Key.Key
                    Keybind.Key = tostring(Key.Key)
    
                    if Key.Mode then
                        Keybind.Mode = Key.Mode
                        Keybind:SetMode()
                    else
                        Keybind.Mode = "Toggle"
                        Keybind:SetMode()
                    end
    
                    local KeyString = Keys[Keybind.Key] or string.gsub(tostring(RealKey), "Enum.", "") or RealKey
                    local TextToDisplay = KeyString and string.gsub(string.gsub(KeyString, "KeyCode.", ""), "UserInputType.", "") or "None"
    
                    TextToDisplay = string.gsub(string.gsub(KeyString, "KeyCode.", ""), "UserInputType.", "")
    
                    Keybind.Value = TextToDisplay
                    Items["KeyButton"].Instance.Text = TextToDisplay
    
                    if Data.Callback then 
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end

                    if ListItem then
                        ListItem:Set(Keybind.Name, Keybind.Value)
                        ListItem:SetStatus(Keybind.Toggled)
                    end
                elseif table.find({"Toggle", "Hold", "Always"}, Key) then
                    Keybind.Mode = Key
                    Keybind:SetMode()
    
                    if Data.Callback then 
                        Library:SafeCall(Data.Callback, Keybind.Toggled)
                    end
                end

                Keybind.Picking = false
                if Items["KeyStroke"] and not Keybind.IsOpen then
                    Items["KeyStroke"]:Tween({Color = Library.Theme["Outline"]})
                    Items["KeyButton"]:Tween({TextColor3 = Library.Theme["Inactive Text"]})
                end
            end
    
            Items["KeyButton"]:Connect("MouseButton1Click", function()
                Keybind.Picking = true 
    
                Items["KeyButton"].Instance.Text = "..."
                Items["KeyButton"]:Tween({TextColor3 = Library.Theme["Accent"]})
                Items["KeyStroke"]:Tween({Color = Library.Theme["Accent"]})
    
                local InputBegan
                InputBegan = UserInputService.InputBegan:Connect(function(Input)
                    if Input.UserInputType == Enum.UserInputType.Keyboard then 
                        Keybind:Set(Input.KeyCode)
                    else
                        Keybind:Set(Input.UserInputType)
                    end
    
                    InputBegan:Disconnect()
                    InputBegan = nil
                end)
            end)
    
            Library:Connect(UserInputService.InputBegan, function(Input, GPE)
                if Keybind.Value == "None" then
                    return
                end
    
                if not GPE then
                    if tostring(Input.KeyCode) == Keybind.Key then
                        if Keybind.Mode == "Toggle" then 
                            Keybind:Press()
                        elseif Keybind.Mode == "Hold" then 
                            Keybind:Press(true)
                        elseif Keybind.Mode == "Always" then 
                            Keybind:Press(true)
                        end
                    elseif tostring(Input.UserInputType) == Keybind.Key then
                        if Keybind.Mode == "Toggle" then 
                            Keybind:Press()
                        elseif Keybind.Mode == "Hold" then 
                            Keybind:Press(true)
                        elseif Keybind.Mode == "Always" then 
                            Keybind:Press(true)
                        end
                    end
                end
            end)
    
            Library:Connect(UserInputService.InputEnded, function(Input, GPE)
                if GPE then
                    return
                end

                if Keybind.Value == "None" then
                    return
                end
    
                if tostring(Input.KeyCode) == Keybind.Key then
                    if Keybind.Mode == "Hold" then 
                        Keybind:Press(false)
                    elseif Keybind.Mode == "Always" then 
                        Keybind:Press(true)
                    end
                elseif tostring(Input.UserInputType) == Keybind.Key then
                    if Keybind.Mode == "Hold" then 
                        Keybind:Press(false)
                    elseif Keybind.Mode == "Always" then 
                        Keybind:Press(true)
                    end
                end
            end)

            Library:RegisterOpenFrameTrigger(Items["KeyButton"])
    
            Items["KeyButton"]:Connect("MouseButton2Down", function()
                Keybind:SetOpen(not Keybind.IsOpen)
            end)
    
            if Data.Default then 
                Keybind:Set({
                    Mode = Data.Mode or "Toggle",
                    Key = Data.Default,
                })
            end
    
            SetFlags[Keybind.Flag] = function(Value)
                Keybind:Set(Value)
            end

            return Keybind, Items 
        end

Library.Watermark = function(Self, Params)
            Params = Params or { }

            local Watermark = { 
                Name = Params.Name or Params.name or Self.Name or "Watermark",
                Logo = Params.Logo or Params.logo or Self.Logo,

                Window = Self,
                Items = { }
            }

            local Items = { } do 
                Items["Watermark"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    AnchorPoint = Vector2.new(0.5, 1),
                    Position = UDim2.new(0.5, 0, 1, -14),
                    Size = UDim2.new(0, 0, 0, 36),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundTransparency = 0.04,
                    BackgroundColor3 = Library.Theme["Inline"]
                }):AddToTheme({BackgroundColor3 = 'Inline'})
                
                Items["Watermark"]:MakeDraggable()
                Library:AddShadow(Items["Watermark"].Instance, 10, 0)
                Library:AddAccentShimmer(Items["Watermark"].Instance, 4)
                Library:AddSurfaceSheen(Items["Watermark"].Instance)
                Library:AddTopHighlight(Items["Watermark"].Instance, 10, 0.90, 3)
                
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["Watermark"].Instance,
                    CornerRadius = UDim.new(0, 10)
                })
                
                local WmStroke = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Watermark"].Instance,
                    Color = Library.Theme["Outline"],
                    Transparency = 0.15,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                Library:AddStrokeGradient(WmStroke.Instance)

                Items["Row"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Watermark"].Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 0, 1, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                })
                
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Row"].Instance,
                    PaddingRight = UDim.new(0, 14),
                    PaddingLeft = UDim.new(0, 10)
                })
                
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Row"].Instance,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, 10),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
                
                Items["Main"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Row"].Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 0, 1, 0),
                    BorderSizePixel = 0,
                    LayoutOrder = 1,
                    AutomaticSize = Enum.AutomaticSize.X
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Main"].Instance,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Items["Logo"] = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = Items["Main"].Instance,
                    ImageColor3 = Color3.fromRGB(255, 255, 255),
                    ScaleType = Enum.ScaleType.Fit,
                    Image = Watermark.Logo or "rbxthumb://type=Asset&id=132857511218951&w=420&h=420",
                    BackgroundTransparency = 0,
                    BackgroundColor3 = Library.Theme["Tab"],
                    Size = UDim2.new(0, 24, 0, 24),
                    LayoutOrder = 1,
                    BorderSizePixel = 0
                }):AddToTheme({BackgroundColor3 = 'Tab'})
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["Logo"].Instance,
                    CornerRadius = UDim.new(0, 7)
                })
                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Logo"].Instance,
                    Color = Library.Theme["Outline"],
                    Transparency = 0.25,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                
                Items["Title"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontSemiBold,
                    TextSize = Library.FontSize,
                    Parent = Items["Main"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Watermark.Name,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    LayoutOrder = 2,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Text'})
                
                local WmDivider = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Row"].Instance,
                    Size = UDim2.new(0, 1, 0, 18),
                    LayoutOrder = 2,
                    BackgroundTransparency = 0.25,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({BackgroundColor3 = 'Outline'})
                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = WmDivider.Instance,
                    Rotation = 90,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(0.5, 0.25),
                        NumberSequenceKeypoint.new(1, 1)
                    })
                })
                
                Items["NewHolder"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Row"].Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 0, 1, 0),
                    LayoutOrder = 3,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["NewHolder"].Instance,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, 10),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
                
                Items["FPSText"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontMono,
                    TextSize = Library.FontSize - 2,
                    Parent = Items["NewHolder"].Instance,
                    RichText = true,
                    TextColor3 = Library.Theme["Text"],
                    Text = '<font color="rgb(142, 146, 166)">FPS</font> 0',
                    LayoutOrder = 1,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Text'})

                local StatDot = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["NewHolder"].Instance,
                    Size = UDim2.new(0, 4, 0, 4),
                    LayoutOrder = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                Library:Create("UICorner", { Name = "\0", Parent = StatDot.Instance, CornerRadius = UDim.new(1, 0) })
                
                Items["PingText"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontMono,
                    TextSize = Library.FontSize - 2,
                    Parent = Items["NewHolder"].Instance,
                    RichText = true,
                    TextColor3 = Library.Theme["Text"],
                    Text = '<font color="rgb(142, 146, 166)">PING</font> 0ms',
                    LayoutOrder = 3,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Text'})

                Watermark.Items = Items
            end

            local GetInactiveRGB = function()
                local Color = Library.Theme["Inactive Text"]
                return string.format(
                    "rgb(%d, %d, %d)",
                    math.floor(Color.R * 255 + 0.5),
                    math.floor(Color.G * 255 + 0.5),
                    math.floor(Color.B * 255 + 0.5)
                )
            end

            local GetPing = function()
                local Ok, Value = pcall(function()
                    return math.floor(LocalPlayer:GetNetworkPing() * 1000)
                end)

                if Ok and Value and Value > 0 then
                    return Value
                end

                Ok, Value = pcall(function()
                    return math.floor(game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue())
                end)

                return (Ok and Value) or 0
            end

            local FrameCount = 0
            local LastUpdate = os.clock()

            Library:Connect(RunService.RenderStepped, function()
                FrameCount += 1

                local Now = os.clock()
                if Now - LastUpdate < 1 then
                    return
                end

                local FPS = FrameCount
                FrameCount = 0
                LastUpdate = Now

                local Color = GetInactiveRGB()
                Items["FPSText"].Instance.Text = string.format('<font color="%s">FPS</font> %d', Color, FPS)
                Items["PingText"].Instance.Text = string.format('<font color="%s">PING</font> %dms', Color, GetPing())
            end)

            function Watermark:Center()
                Items["Watermark"]:ConvertAnchor()
            end

            function Watermark:SetVisibility(Bool)
                Items["Watermark"].Instance.Visible = Bool
            end

            function Watermark:SetText(Text)
                Watermark.Name = tostring(Text)
                Items["Title"].Instance.Text = Watermark.Name
            end

            Watermark:Center()
            Self.Watermark = Watermark

            return setmetatable(Watermark, Library)
        end

        Library.KeybindList = function(Self, Params)
            Params = Params or { }
            
            local KeybindList = {
                Name = Params.Name or Params.name or "Keybind List",
                Keys = { },
                Window = Self,
                Items = { }
            }

            local Items = { } do
                Items["KeybindList"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    BackgroundTransparency = 0.04,
                    BackgroundColor3 = Library.Theme["Inline"],
                    Position = UDim2.new(0, 14, 0.5, 0),
                    Size = UDim2.new(0, 224, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y
                }):AddToTheme({BackgroundColor3 = 'Inline'})
                Library:AddShadow(Items["KeybindList"].Instance, 10, 0)
                Library:AddAccentShimmer(Items["KeybindList"].Instance, 4)
                Library:AddSurfaceSheen(Items["KeybindList"].Instance)
                Library:AddTopHighlight(Items["KeybindList"].Instance, 10, 0.90, 3)

                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["KeybindList"].Instance,
                    CornerRadius = UDim.new(0, 10)
                })

                local KlStroke = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["KeybindList"].Instance,
                    Color = Library.Theme["Outline"],
                    Transparency = 0.15,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                Library:AddStrokeGradient(KlStroke.Instance)
                
                Items["Top"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["KeybindList"].Instance,
                    Size = UDim2.new(1, 0, 0, 34),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0.55,
                    BackgroundColor3 = Library.Theme["Tab"]
                }):AddToTheme({BackgroundColor3 = 'Tab'})
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["Top"].Instance,
                    TopLeftRadius = UDim.new(0, 10),
                    TopRightRadius = UDim.new(0, 10),
                    BottomRightRadius = UDim.new(0, 0),
                    BottomLeftRadius = UDim.new(0, 0)
                })
                
                local HeaderDotRing = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Top"].Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 10, 0.5, 0),
                    Size = UDim2.new(0, 7, 0, 18),
                    BackgroundTransparency = 0.86,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                Library:Create("UICorner", { Name = "\0", Parent = HeaderDotRing.Instance, CornerRadius = UDim.new(1, 0) })

                local HeaderPill = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Top"].Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 12, 0.5, 0),
                    Size = UDim2.new(0, 3, 0, 14),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                Library:Create("UICorner", { Name = "\0", Parent = HeaderPill.Instance, CornerRadius = UDim.new(1, 0) })
                
                Items["Title"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontSemiBold,
                    TextSize = Library.FontSize,
                    Parent = Items["Top"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = KeybindList.Name,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 23, 0.5, 0),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Text'})

                local KlTopLine = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Top"].Instance,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                    Size = UDim2.new(1, 0, 0, 1),
                    BackgroundTransparency = 0.35,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({BackgroundColor3 = 'Outline'})
                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = KlTopLine.Instance,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.65),
                        NumberSequenceKeypoint.new(0.12, 0),
                        NumberSequenceKeypoint.new(0.88, 0),
                        NumberSequenceKeypoint.new(1, 0.65)
                    })
                })
                
                Items["Content"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["KeybindList"].Instance,
                    Size = UDim2.new(1, 0, 0, 0),
                    Position = UDim2.new(0, 0, 0, 34),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1
                })
                
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Content"].Instance,
                    PaddingTop = UDim.new(0, 8),
                    PaddingBottom = UDim.new(0, 8),
                    PaddingRight = UDim.new(0, 10),
                    PaddingLeft = UDim.new(0, 10)
                })
                
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Content"].Instance,
                    Padding = UDim.new(0, 0),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Items["KeybindList"]:MakeDraggable(Items["Top"])
                Items["KeybindList"]:MakeDraggable(Items["Content"])

                KeybindList.Items = Items 
            end

            local KeybindTweenInfo = TweenInfo.new(0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
            local RowHeight = 20
            local RowGap = 6
            local RowSlot = RowHeight + RowGap
            local SlideOffset = 12

            function KeybindList:Add(Name, Key)
                local RowItems = { } do
                    RowItems["NewKey"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["Content"].Instance,
                        BackgroundTransparency = 1,
                        ClipsDescendants = true,
                        Size = UDim2.new(1, 0, 0, 0),
                        Visible = false,
                        BorderSizePixel = 0
                    })
                    
                    RowItems["Text"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize - 1,
                        Parent = RowItems["NewKey"].Instance,
                        TextColor3 = Library.Theme["Text"],
                        Text = Name or "Keybind",
                        TextTransparency = 1,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, -SlideOffset, 0, RowHeight / 2),
                        BackgroundTransparency = 1,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.XY
                    }):AddToTheme({TextColor3 = 'Text'})
                    
                    RowItems["Key"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.FontMono,
                        TextSize = Library.FontSize - 3,
                        Parent = RowItems["NewKey"].Instance,
                        TextColor3 = Library.Theme["Accent"],
                        Text = string.upper(tostring(Key or "None")),
                        TextTransparency = 1,
                        BackgroundTransparency = 1,
                        BackgroundColor3 = Library.Theme["Background"],
                        AnchorPoint = Vector2.new(1, 0.5),
                        Position = UDim2.new(1, SlideOffset, 0, RowHeight / 2),
                        Size = UDim2.new(0, 0, 0, 18),
                        TextXAlignment = Enum.TextXAlignment.Center,
                        BorderSizePixel = 0,
                        AutomaticSize = Enum.AutomaticSize.X
                    }):AddToTheme({TextColor3 = 'Accent', BackgroundColor3 = 'Background'})

                    Library:Create("UICorner", { Name = "\0", Parent = RowItems["Key"].Instance, CornerRadius = UDim.new(0, 4) })
                    Library:Create("UIPadding", { Name = "\0", Parent = RowItems["Key"].Instance, PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) })
                    RowItems["KeyStroke"] = Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = RowItems["Key"].Instance,
                        Color = Library.Theme["Outline"],
                        Transparency = 1,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    }):AddToTheme({Color = 'Outline'})
                end

                local NewKey = {
                    Name = Name or "Keybind",
                    Key = Key or "None",
                    Active = false,
                    Items = RowItems
                }

                function NewKey:Set(NewName, NewKeyValue)
                    if NewName ~= nil then
                        NewKey.Name = tostring(NewName)
                        RowItems["Text"].Instance.Text = NewKey.Name
                    end

                    if NewKeyValue ~= nil then
                        NewKey.Key = tostring(NewKeyValue)
                        RowItems["Key"].Instance.Text = string.upper(NewKey.Key)
                    end
                end

                function NewKey:SetStatus(Bool)
                    if NewKey.Active == Bool then
                        return
                    end

                    NewKey.Active = Bool

                    if Bool then
                        RowItems["NewKey"].Instance.Visible = true
                        RowItems["NewKey"]:Tween({Size = UDim2.new(1, 0, 0, RowSlot)}, KeybindTweenInfo)

                        RowItems["Text"]:Tween({TextTransparency = 0, Position = UDim2.new(0, 0, 0, RowHeight / 2)}, KeybindTweenInfo)
                        RowItems["Key"]:Tween({TextTransparency = 0, BackgroundTransparency = 0, Position = UDim2.new(1, -1, 0, RowHeight / 2)}, KeybindTweenInfo)
                        RowItems["KeyStroke"]:Tween({Transparency = 0}, KeybindTweenInfo)
                    else
                        RowItems["NewKey"]:Tween({Size = UDim2.new(1, 0, 0, 0)}, KeybindTweenInfo)
                        RowItems["Text"]:Tween({TextTransparency = 1, Position = UDim2.new(0, -SlideOffset, 0, RowHeight / 2)}, KeybindTweenInfo)
                        RowItems["Key"]:Tween({TextTransparency = 1, BackgroundTransparency = 1, Position = UDim2.new(1, SlideOffset, 0, RowHeight / 2)}, KeybindTweenInfo)
                        RowItems["KeyStroke"]:Tween({Transparency = 1}, KeybindTweenInfo)

                        task.delay(0.28, function()
                            if not NewKey.Active and RowItems["NewKey"].Instance.Parent then
                                RowItems["NewKey"].Instance.Visible = false
                            end
                        end)
                    end
                end

                function NewKey:Remove()
                    local Index = table.find(KeybindList.Keys, NewKey)

                    if Index then
                        table.remove(KeybindList.Keys, Index)
                    end

                    RowItems["NewKey"].Instance:Destroy()
                end

                table.insert(KeybindList.Keys, NewKey)
                return NewKey
            end

            function KeybindList:SetVisibility(Bool)
                Items["KeybindList"].Instance.Visible = Bool
            end

            function KeybindList:SetText(Text)
                KeybindList.Name = tostring(Text)
                Items["Title"].Instance.Text = KeybindList.Name
            end

            function KeybindList:Center()
                Items["KeybindList"]:ConvertAnchor()
            end

            KeybindList:Center()

            Library.KeyList = KeybindList
            Self.KeybindList = KeybindList

            return setmetatable(KeybindList, Library)
        end

        local NotifOrderCounter = 0

        Library.Notification = function(Self, Params)
            Params = Params or { }

            local Name = tostring(Params.Name or Params.name or "Notification")
            local Description = tostring(Params.Description or Params.description or "")
            local Duration = tonumber(Params.Duration or Params.duration) or 5
            local RawColor = Params.Color or Params.color
            local CombinedLower = string.lower(Name .. " " .. Description)
            local IsError = false
            local IsWarn = false

            if not RawColor or RawColor == Library.Theme.Accent then
                if CombinedLower:find("error", 1, true) or CombinedLower:find("failed", 1, true) or CombinedLower:find("invalid", 1, true) then
                    IsError = true
                elseif CombinedLower:find("warn", 1, true) then
                    IsWarn = true
                end
            end

            local Color = RawColor
            if IsError then
                Color = Color3.fromRGB(239, 68, 68)
            elseif IsWarn then
                Color = Color3.fromRGB(245, 158, 11)
            elseif not Color then
                Color = Library.Theme.Accent
            end

            NotifOrderCounter += 1

            local Notification = {
                Removing = false,
                Items = { }
            }

            local Items = { } do 
                Items["Notification"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.NotifHolder.Instance,
                    Size = UDim2.new(0, 304, 0, 0),
                    LayoutOrder = NotifOrderCounter,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    ClipsDescendants = false,
                    ZIndex = 100
                })

                Items["CardShadow"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Notification"].Instance,
                    Position = UDim2.new(0, 22, 0, -2),
                    Size = UDim2.new(1, 8, 1, 8),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                    Active = false,
                    ZIndex = 99
                })
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["CardShadow"].Instance,
                    CornerRadius = UDim.new(0, 14)
                })

                Items["Card"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Notification"].Instance,
                    Position = UDim2.new(0, 26, 0, 0),
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    ClipsDescendants = true,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    BackgroundColor3 = Library.Theme["Inline"],
                    ZIndex = 100
                }):AddToTheme({BackgroundColor3 = 'Inline'})
                Library:AddSurfaceSheen(Items["Card"].Instance)
                
                Items["Stroke"] = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Card"].Instance,
                    Color = Library.Theme["Outline"],
                    Transparency = 1,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["Card"].Instance,
                    CornerRadius = UDim.new(0, 10)
                })

                Items["AccentStrip"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Card"].Instance,
                    Position = UDim2.new(0, 0, 0, 8),
                    Size = UDim2.new(0, 3, 1, -16),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Color,
                    ZIndex = 102
                })
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["AccentStrip"].Instance,
                    CornerRadius = UDim.new(1, 0)
                })

                Items["Badge"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Card"].Instance,
                    Position = UDim2.new(0, 14, 0, 11),
                    Size = UDim2.new(0, 28, 0, 28),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    BackgroundColor3 = Color,
                    ZIndex = 101
                })
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["Badge"].Instance,
                    CornerRadius = UDim.new(0, 8)
                })
                Items["BadgeStroke"] = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Badge"].Instance,
                    Color = Color,
                    Transparency = 1,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                })

                if IsError or IsWarn then
                    Items["BadgeGlyph"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.FontBold,
                        TextSize = Library.FontSize + 1,
                        Parent = Items["Badge"].Instance,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Size = UDim2.new(1, 0, 1, 0),
                        BackgroundTransparency = 1,
                        Text = "!",
                        TextColor3 = Color,
                        TextTransparency = 1,
                        BorderSizePixel = 0,
                        ZIndex = 102
                    })
                else
                    Items["BadgeIcon"] = Library:Create("ImageLabel", {
                        Name = "\0",
                        Parent = Items["Badge"].Instance,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Size = UDim2.new(0, 13, 0, 13),
                        BackgroundTransparency = 1,
                        Image = "rbxassetid://133055463536692",
                        ImageColor3 = Color,
                        ImageTransparency = 1,
                        BorderSizePixel = 0,
                        ZIndex = 102
                    })
                end

                Items["Body"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Card"].Instance,
                    Position = UDim2.new(0, 52, 0, 0),
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, -82, 0, 0),
                    BorderSizePixel = 0,
                    ZIndex = 101
                })
                
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Body"].Instance,
                    PaddingTop = UDim.new(0, 10),
                    PaddingBottom = UDim.new(0, 13)
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Body"].Instance,
                    Padding = UDim.new(0, 3),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
                
                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontSemiBold,
                    TextSize = Library.FontSize,
                    Parent = Items["Body"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Name,
                    TextTransparency = 1,
                    TextWrapped = true,
                    LayoutOrder = 1,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    ZIndex = 101
                }):AddToTheme({TextColor3 = 'Text'})

                Items["Duration"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontMono,
                    TextSize = Library.FontSize - 2,
                    Parent = Items["Card"].Instance,
                    Visible = false,
                    TextTransparency = 1,
                    BackgroundTransparency = 1,
                    Text = ""
                })
                
                Items["Description"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontRegular,
                    TextSize = Library.FontSize - 1,
                    LineHeight = 1.15,
                    Parent = Items["Body"].Instance,
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = Description,
                    TextTransparency = 1,
                    Visible = Description ~= "",
                    TextWrapped = true,
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Size = UDim2.new(1, 0, 0, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    ZIndex = 101
                }):AddToTheme({TextColor3 = 'Inactive Text'})

                Items["DismissHit"] = Library:Create("TextButton", {
                    Name = "\0",
                    Parent = Items["Card"].Instance,
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    AutoButtonColor = false,
                    Text = "",
                    BorderSizePixel = 0,
                    ZIndex = 103
                })

                Items["CloseBtn"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize + 2,
                    Parent = Items["Card"].Instance,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, -7, 0, 7),
                    Size = UDim2.new(0, 22, 0, 22),
                    AutoButtonColor = false,
                    BackgroundColor3 = Library.Theme["Tab"],
                    BackgroundTransparency = 1,
                    TextColor3 = Library.Theme["Inactive Text"],
                    TextTransparency = 1,
                    Text = "×",
                    BorderSizePixel = 0,
                    ZIndex = 104
                }):AddToTheme({BackgroundColor3 = 'Tab', TextColor3 = 'Inactive Text'})
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["CloseBtn"].Instance,
                    CornerRadius = UDim.new(0, 6)
                })

                Items["LinerTrack"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Card"].Instance,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 10, 1, -5),
                    Size = UDim2.new(1, -20, 0, 3),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    BackgroundColor3 = Library.Theme["Background"],
                    ZIndex = 101
                }):AddToTheme({BackgroundColor3 = 'Background'})
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["LinerTrack"].Instance,
                    CornerRadius = UDim.new(1, 0)
                })
                
                Items["Liner"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["LinerTrack"].Instance,
                    Position = UDim2.new(0, 0, 0, 0),
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    BackgroundColor3 = Color,
                    ZIndex = 102
                })
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["Liner"].Instance,
                    CornerRadius = UDim.new(1, 0)
                })
            end

            Notification.Items = Items
            table.insert(Library.Notifications, Notification)

            local ToastTweenIn = TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
            local ToastTweenOut = TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

            local SetToastVisible = function(Show)
                local TInfo = Show and ToastTweenIn or ToastTweenOut
                Items["CardShadow"]:Tween({
                    BackgroundTransparency = Show and 0.72 or 1,
                    Position = Show and UDim2.new(0, -4, 0, -2) or UDim2.new(0, 22, 0, -2)
                }, TInfo)
                Items["Card"]:Tween({
                    BackgroundTransparency = Show and 0.03 or 1,
                    Position = Show and UDim2.new(0, 0, 0, 0) or UDim2.new(0, 24, 0, 0)
                }, TInfo)
                Items["Stroke"]:Tween({Transparency = Show and 0.15 or 1}, TInfo)
                Items["AccentStrip"]:Tween({BackgroundTransparency = Show and 0 or 1}, TInfo)
                Items["Badge"]:Tween({BackgroundTransparency = Show and 0.86 or 1}, TInfo)
                Items["BadgeStroke"]:Tween({Transparency = Show and 0.72 or 1}, TInfo)
                if Items["BadgeIcon"] then
                    Items["BadgeIcon"]:Tween({ImageTransparency = Show and 0 or 1}, TInfo)
                end
                if Items["BadgeGlyph"] then
                    Items["BadgeGlyph"]:Tween({TextTransparency = Show and 0 or 1}, TInfo)
                end
                Items["Text"]:Tween({TextTransparency = Show and 0 or 1}, TInfo)
                Items["Description"]:Tween({TextTransparency = Show and 0 or 1}, TInfo)
                Items["CloseBtn"]:Tween({TextTransparency = Show and 0.2 or 1, BackgroundTransparency = 1}, TInfo)
                Items["LinerTrack"]:Tween({BackgroundTransparency = Show and 0 or 1}, TInfo)
                Items["Liner"]:Tween({BackgroundTransparency = Show and 0.1 or 1}, TInfo)
            end

            function Notification:Dismiss()
                if Notification.Removing then
                    return
                end
                Notification.Removing = true

                for Index, Value in Library.Notifications do
                    if Value == Notification then
                        table.remove(Library.Notifications, Index)
                        break
                    end
                end

                SetToastVisible(false)
                Items["Notification"]:Tween({Size = UDim2.new(0, 304, 0, 0)}, ToastTweenOut)

                task.delay(0.22, function()
                    if Items["Notification"] and Items["Notification"].Instance then
                        Items["Notification"].Instance:Destroy()
                    end
                end)
            end

            Items["CloseBtn"]:OnHover(function()
                if Notification.Removing then return end
                Items["CloseBtn"]:Tween({BackgroundTransparency = 0.25, TextColor3 = Library.Theme["Text"], TextTransparency = 0})
            end, function()
                if Notification.Removing then return end
                Items["CloseBtn"]:Tween({BackgroundTransparency = 1, TextColor3 = Library.Theme["Inactive Text"], TextTransparency = 0.2})
            end)

            Items["DismissHit"]:OnHover(function()
                if Notification.Removing then return end
                Items["Stroke"]:Tween({Color = Color})
            end, function()
                if Notification.Removing then return end
                Items["Stroke"]:Tween({Color = Library.Theme["Outline"]})
            end)

            Items["CloseBtn"]:Connect("MouseButton1Click", function()
                Notification:Dismiss()
            end)

            Items["DismissHit"]:Connect("MouseButton1Click", function()
                Notification:Dismiss()
            end)

            Library:Thread(function()
                task.wait()
                if Notification.Removing or not Items["Card"].Instance or not Items["Card"].Instance.Parent then
                    return
                end

                local CardHeight = math.max(50, Items["Card"].Instance.AbsoluteSize.Y)
                Items["Notification"]:Tween({Size = UDim2.new(0, 304, 0, CardHeight)}, ToastTweenIn)
                SetToastVisible(true)

                Items["Liner"]:Tween({Size = UDim2.new(0, 0, 1, 0)}, TweenInfo.new(Duration, Enum.EasingStyle.Linear, Enum.EasingDirection.Out))

                task.delay(Duration, function()
                    Notification:Dismiss()
                end)
            end)

            return Notification
        end

        Library.ESPPreview = function(Self, Params)
            Params = Params or { }

            local ESPPreview = {
                Name = Params.Name or Params.name or "ESP Preview",

                Window = Self,
                Player = nil,
                Spinning = false,
                Items = { }
            }

            local BottomHeight = 38

            local Items = { } do
                Items["ESPPreview"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = ESPPreview.Window.Items.MainFrame.Instance,
                    Position = UDim2.new(1, 12, 0, 0),
                    Size = UDim2.new(0, 210, 0, 276),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0.04,
                    BackgroundColor3 = Library.Theme["Inline"]
                }):AddToTheme({BackgroundColor3 = 'Inline'})

                Library:AddShadow(Items["ESPPreview"].Instance, 10, 0)
                Library:AddAccentShimmer(Items["ESPPreview"].Instance, 3)
                Library:AddSurfaceSheen(Items["ESPPreview"].Instance)
                Library:AddTopHighlight(Items["ESPPreview"].Instance, 10, 0.90, 2)
                
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["ESPPreview"].Instance,
                    CornerRadius = UDim.new(0, 10)
                })
                
                local EspStroke = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["ESPPreview"].Instance,
                    Color = Library.Theme["Outline"],
                    Transparency = 0.15,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                Library:AddStrokeGradient(EspStroke.Instance)
                
                Items["Top"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ESPPreview"].Instance,
                    Size = UDim2.new(1, 0, 0, 34),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0.55,
                    BackgroundColor3 = Library.Theme["Tab"]
                }):AddToTheme({BackgroundColor3 = 'Tab'})
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["Top"].Instance,
                    TopLeftRadius = UDim.new(0, 10),
                    TopRightRadius = UDim.new(0, 10),
                    BottomRightRadius = UDim.new(0, 0),
                    BottomLeftRadius = UDim.new(0, 0)
                })

                local ESPHalo = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Top"].Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 10, 0.5, 0),
                    Size = UDim2.new(0, 7, 0, 18),
                    BackgroundTransparency = 0.86,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                Library:Create("UICorner", { Name = "\0", Parent = ESPHalo.Instance, CornerRadius = UDim.new(1, 0) })

                local ESPHeaderPill = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Top"].Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 12, 0.5, 0),
                    Size = UDim2.new(0, 3, 0, 14),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                Library:Create("UICorner", { Name = "\0", Parent = ESPHeaderPill.Instance, CornerRadius = UDim.new(1, 0) })
                
                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontSemiBold,
                    TextSize = Library.FontSize,
                    Parent = Items["Top"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = ESPPreview.Name,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 23, 0.5, 0),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Text'})

                local EspTopLine = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Top"].Instance,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                    Size = UDim2.new(1, 0, 0, 1),
                    BackgroundTransparency = 0.35,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({BackgroundColor3 = 'Outline'})
                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = EspTopLine.Instance,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.65),
                        NumberSequenceKeypoint.new(0.12, 0),
                        NumberSequenceKeypoint.new(0.88, 0),
                        NumberSequenceKeypoint.new(1, 0.65)
                    })
                })
                
                Items["ViewportBackground"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["ESPPreview"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    BackgroundColor3 = Library.Theme["Background"],
                    BackgroundTransparency = 0.35,
                    Position = UDim2.new(0, 0, 0, 34),
                    Size = UDim2.new(1, 0, 1, -(34 + BottomHeight)),
                    BorderSizePixel = 0
                }):AddToTheme({BackgroundColor3 = 'Background'})
                
                Items["Viewport"] = Library:Create("ViewportFrame", {
                    Name = "\0",
                    Parent = Items["ViewportBackground"].Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    Ambient = Color3.fromRGB(210, 210, 220),
                    LightColor = Color3.fromRGB(255, 255, 255)
                })

                Items["Bottom"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["ESPPreview"].Instance,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                    Size = UDim2.new(1, 0, 0, BottomHeight),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Tab"]
                }):AddToTheme({BackgroundColor3 = 'Tab'})

                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["Bottom"].Instance,
                    TopLeftRadius = UDim.new(0, 0),
                    TopRightRadius = UDim.new(0, 0),
                    BottomLeftRadius = UDim.new(0, 10),
                    BottomRightRadius = UDim.new(0, 10)
                })

                Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Bottom"].Instance,
                    Position = UDim2.new(0, 0, 0, 0),
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({BackgroundColor3 = 'Outline'})

                Items["BottomContent"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Bottom"].Instance,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 12, 0, 6),
                    Size = UDim2.new(1, -24, 1, -12),
                    BorderSizePixel = 0
                })

                ESPPreview.Items = Items 
            end

            local ClampPitch = function(PitchValue)
                return math.clamp(PitchValue, math.rad(-80), math.rad(80))
            end

            local LocalCharacter = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
            local Viewport = Items["Viewport"]

            local ViewportCamera = Instance.new("Camera")
            Viewport.Instance.CurrentCamera = ViewportCamera
            ViewportCamera.CameraType = Enum.CameraType.Track
            ViewportCamera.Parent = Viewport.Instance

            local ViewportModel
            local Zoom = 6
            local MinZoom = 2
            local MaxZoom = 20

            local LastPosition
            local IsRotating = false
            local Sensitivity = 0.7

            local Yaw = math.rad(180)
            local Roll = 0
            local Pitch = 0

            local YawVelocity = 0
            local PitchVelocity = 0

            local Damping = 0.975
            local VelocityPower = 0.01
            local SpinSpeed = math.rad(35)

            local UpdateCamera = function()
                Library:Tween({CFrame = CFrame.new(Vector3.new(0, 2, Zoom), Vector3.new(0, 1, 0))}, nil, ViewportCamera)
            end

            local SetupModel = function(Character)
                if ViewportModel then
                    ViewportModel:Destroy()
                    ViewportModel = nil
                end

                if not Character then
                    return
                end

                Character.Archivable = true
                ViewportModel = Character:Clone()
                Character.Archivable = false

                if ViewportModel.PrimaryPart then
                    ViewportModel.PrimaryPart.Anchored = true
                end

                ViewportModel.Parent = Viewport.Instance

                for _, Value in ViewportModel:GetDescendants() do
                    if Value:IsA("LocalScript") or Value:IsA("Script") then
                        Value:Destroy()
                    elseif Value:IsA("BasePart") then
                        Value.Anchored = true
                        Value.CanCollide = false
                    end
                end

                local HumanoidRootPart = ViewportModel:FindFirstChild("HumanoidRootPart")
                if HumanoidRootPart then
                    if not ViewportModel.PrimaryPart then
                        ViewportModel.PrimaryPart = HumanoidRootPart
                    end

                    ViewportModel:SetPrimaryPartCFrame(CFrame.Angles(0, math.rad(180), 0) + Vector3.new(0, 2, 0))
                    ViewportCamera.CFrame = CFrame.new(Vector3.new(0, 2, Zoom), Vector3.new(0, 1, 0))
                end

                ViewportCamera.CameraSubject = ViewportModel
                ESPPreview.Player = ViewportModel
            end

            if LocalCharacter then
                SetupModel(LocalCharacter)
            end

            Library:Connect(LocalPlayer.CharacterAdded, function(Character)
                task.wait(0.25)
                SetupModel(Character)
            end)

            local ViewportInputChanged
            Items["ViewportBackground"]:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    IsRotating = true
                    LastPosition = Input.Position

                    if ViewportInputChanged then
                        return
                    end

                    ViewportInputChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            IsRotating = false
                            ViewportInputChanged:Disconnect()
                            ViewportInputChanged = nil
                        end
                    end)
                end
            end)

            Items["ViewportBackground"]:Connect("InputChanged", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                    if not LastPosition or not IsRotating then
                        return
                    end

                    local RotationDelta = Input.Position - LastPosition
                    local DeltaX = RotationDelta.X
                    local DeltaY = RotationDelta.Y

                    Yaw = Yaw - math.rad(DeltaX * Sensitivity)
                    Pitch = ClampPitch(Pitch - math.rad(DeltaY * Sensitivity))

                    YawVelocity = -DeltaX * VelocityPower
                    PitchVelocity = -DeltaY * VelocityPower

                    LastPosition = Input.Position
                end

                if Input.UserInputType == Enum.UserInputType.MouseWheel then
                    Zoom = math.clamp(Zoom - Input.Position.Z, MinZoom, MaxZoom)
                    UpdateCamera()
                end
            end)

            Library:Connect(RunService.RenderStepped, function(DeltaTime)
                if not Items["ESPPreview"].Instance.Visible then
                    return
                end
                if not IsRotating and not ESPPreview.Spinning and YawVelocity == 0 and PitchVelocity == 0 then
                    return
                end

                if not IsRotating then
                    if ESPPreview.Spinning then
                        Yaw = Yaw + SpinSpeed * DeltaTime
                        YawVelocity = 0
                    else
                        Yaw = Yaw + YawVelocity
                        YawVelocity = YawVelocity * Damping

                        if math.abs(YawVelocity) < 0.0001 then
                            YawVelocity = 0
                        end
                    end

                    Pitch = ClampPitch(Pitch + PitchVelocity)
                    PitchVelocity = PitchVelocity * Damping

                    if math.abs(PitchVelocity) < 0.0001 then
                        PitchVelocity = 0
                    end
                end

                if ViewportModel and ViewportModel.PrimaryPart then
                    local Rotation = CFrame.Angles(Pitch, Yaw, Roll)
                    ViewportModel:SetPrimaryPartCFrame(Rotation + Vector3.new(0, 2, 0))
                end
            end)

            UpdateCamera()

            setmetatable(ESPPreview, Library)

            ESPPreview:Toggle({
                Name = "Spin",
                Flag = "ESPPreview/Spin",
                Parent = Items["BottomContent"],
                Default = false,
                Callback = function(Value)
                    ESPPreview.Spinning = Value
                end
            })

            function ESPPreview:SetVisibility(Bool)
                Items["ESPPreview"].Instance.Visible = Bool
            end

            function ESPPreview:SetText(Text)
                ESPPreview.Name = tostring(Text)
                Items["Text"].Instance.Text = ESPPreview.Name
            end

            Self.ESPPreview = ESPPreview

            return ESPPreview
        end

        Library.Window = function(Self, Params)
            Params = Params or { }

            local Window = {
                Name = Params.Name or Params.name or "Window",
                SubName = Params.SubName or Params.subname or "",
                Logo = Params.Logo or Params.logo or "rbxthumb://type=Asset&id=132857511218951&w=420&h=420",

                IsOpen = true,
                Pages = { },
                Items = { }
            }

            local Items = { } do 
                if IsMobile then 
                    Library:Create("UIScale", {
                        Parent = Library.Holder.Instance,
                        Scale = 0.65
                    })
                end

                local WinSize = Params.Size or Params.size or UDim2.new(0, 740, 0, 560)
                Items["MainFrame"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.Holder.Instance,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = WinSize,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0.04,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({BackgroundColor3 = 'Background'})
                
                Items["MainFrame"]:MakeResizeable(Vector2.new(480, 360))
                Library:AddShadow(Items["MainFrame"].Instance, 12, 0)
                Library:AddAccentShimmer(Items["MainFrame"].Instance, 6)
                Library:AddSurfaceSheen(Items["MainFrame"].Instance)
                Library:AddTopHighlight(Items["MainFrame"].Instance, 12, 0.90, 5)
                
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["MainFrame"].Instance,
                    CornerRadius = UDim.new(0, 12)
                })
                
                local MainStroke = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["MainFrame"].Instance,
                    Color = Library.Theme["Outline"],
                    Transparency = 0.15,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                Library:AddStrokeGradient(MainStroke.Instance)
                
                Items["Top"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["MainFrame"].Instance,
                    Size = UDim2.new(1, 0, 0, 56),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0.04,
                    BackgroundColor3 = Library.Theme["Inline"]
                }):AddToTheme({BackgroundColor3 = 'Inline'})
                Library:AddSurfaceSheen(Items["Top"].Instance)

                local BrandAmbientGlow = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Top"].Instance,
                    Position = UDim2.new(0, 0, 0, 0),
                    Size = UDim2.new(0, 210, 1, 0),
                    BackgroundColor3 = Library.Theme["Accent"],
                    BackgroundTransparency = 0.91,
                    BorderSizePixel = 0,
                    Active = false
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = BrandAmbientGlow.Instance,
                    TopLeftRadius = UDim.new(0, 12),
                    TopRightRadius = UDim.new(0, 0),
                    BottomRightRadius = UDim.new(0, 0),
                    BottomLeftRadius = UDim.new(0, 0)
                })
                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = BrandAmbientGlow.Instance,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(0.55, 0.55),
                        NumberSequenceKeypoint.new(1, 1)
                    })
                })

                Items["MainFrame"]:MakeDraggable(Items["Top"])
                
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["Top"].Instance,
                    TopLeftRadius = UDim.new(0, 12),
                    TopRightRadius = UDim.new(0, 12),
                    BottomRightRadius = UDim.new(0, 0),
                    BottomLeftRadius = UDim.new(0, 0)
                })

                local TopBottomLine = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Top"].Instance,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                    Size = UDim2.new(1, 0, 0, 1),
                    BackgroundTransparency = 0.35,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({BackgroundColor3 = 'Outline'})
                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = TopBottomLine.Instance,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.65),
                        NumberSequenceKeypoint.new(0.15, 0),
                        NumberSequenceKeypoint.new(0.85, 0),
                        NumberSequenceKeypoint.new(1, 0.65)
                    })
                })
                
                Items["Logo"] = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = Items["Top"].Instance,
                    ImageColor3 = Color3.fromRGB(255, 255, 255),
                    ScaleType = Enum.ScaleType.Fit,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Image = Window.Logo,
                    BackgroundTransparency = 0,
                    Position = UDim2.new(0, 12, 0.5, 0),
                    Size = UDim2.new(0, 36, 0, 36),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Tab"]
                }):AddToTheme({BackgroundColor3 = 'Tab'})
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["Logo"].Instance,
                    CornerRadius = UDim.new(0, 9)
                })
                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Logo"].Instance,
                    Color = Library.Theme["Outline"],
                    Transparency = 0.25,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                Library:AddTopHighlight(Items["Logo"].Instance, 4, 0.88, 2)

                local HasSubName = Window.SubName ~= nil and Window.SubName ~= ""
                
                Items["Title"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontBold,
                    TextSize = Library.FontSize + 2,
                    Parent = Items["Top"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Window.Name,
                    AnchorPoint = HasSubName and Vector2.new(0, 0) or Vector2.new(0, 0.5),
                    Position = HasSubName and UDim2.new(0, 56, 0, 9) or UDim2.new(0, 56, 0.5, 0),
                    Size = UDim2.new(0, 124, 0, 20),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    BorderSizePixel = 0
                }):AddToTheme({TextColor3 = 'Text'})
                
                Items["SubTitle"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontMedium,
                    TextSize = Library.FontSize - 2,
                    Parent = Items["Top"].Instance,
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = Window.SubName,
                    Visible = HasSubName,
                    Position = UDim2.new(0, 56, 0, 30),
                    Size = UDim2.new(0, 124, 0, 15),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    BorderSizePixel = 0
                }):AddToTheme({TextColor3 = 'Inactive Text'})

                local HeaderSep = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Top"].Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 186, 0.5, 0),
                    Size = UDim2.new(0, 1, 0, 28),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0.25,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({BackgroundColor3 = 'Outline'})
                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = HeaderSep.Instance,
                    Rotation = 90,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(0.5, 0.35),
                        NumberSequenceKeypoint.new(1, 1)
                    })
                })
                
                Items["Pages"] = Library:Create("ScrollingFrame", {
                    Name = "\0",
                    Parent = Items["Top"].Instance,
                    BackgroundColor3 = Library.Theme["Background"],
                    BackgroundTransparency = 0.32,
                    Position = UDim2.new(0, 194, 0, 8),
                    Size = UDim2.new(1, -206, 0, 40),
                    BorderSizePixel = 0,
                    ClipsDescendants = true,
                    CanvasSize = UDim2.new(0, 0, 0, 0),
                    AutomaticCanvasSize = Enum.AutomaticSize.X,
                    ScrollingDirection = Enum.ScrollingDirection.X,
                    ScrollBarThickness = 0,
                    ElasticBehavior = Enum.ElasticBehavior.Never
                }):AddToTheme({BackgroundColor3 = 'Background'})

                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["Pages"].Instance,
                    CornerRadius = UDim.new(0, 10)
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Pages"].Instance,
                    Color = Library.Theme["Outline"],
                    Transparency = 0.45,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Pages"].Instance,
                    PaddingLeft = UDim.new(0, 5),
                    PaddingRight = UDim.new(0, 5)
                })

                local PagesLayout = Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Pages"].Instance,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, 6),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                local function SyncPagesAlign()
                    local pf = Items["Pages"].Instance
                    local ll = PagesLayout.Instance
                    if not pf or not ll then return end
                    local overflows = ll.AbsoluteContentSize.X + 8 > pf.AbsoluteSize.X
                    ll.HorizontalAlignment = overflows and Enum.HorizontalAlignment.Left or Enum.HorizontalAlignment.Right
                    if not overflows then pf.CanvasPosition = Vector2.zero end
                end
                Library:Connect(PagesLayout.Instance:GetPropertyChangedSignal("AbsoluteContentSize"), SyncPagesAlign)
                Library:Connect(Items["Pages"].Instance:GetPropertyChangedSignal("AbsoluteSize"), SyncPagesAlign)
                Library:Connect(Items["Pages"].Instance.InputChanged, function(Input)
                    if Input.UserInputType == Enum.UserInputType.MouseWheel then
                        local pf = Items["Pages"].Instance
                        local maxX = math.max(0, PagesLayout.Instance.AbsoluteContentSize.X + 8 - pf.AbsoluteSize.X)
                        if maxX > 0 then
                            pf.CanvasPosition = Vector2.new(math.clamp(pf.CanvasPosition.X - Input.Position.Z * 42, 0, maxX), 0)
                        end
                    end
                end)        
                
                Items["Content"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["MainFrame"].Instance,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 0, 0, 56),
                    Size = UDim2.new(1, 0, 1, -84),
                    BorderSizePixel = 0
                })

                -- Minimal status footer bar
                Items["Bottom"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["MainFrame"].Instance,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                    Size = UDim2.new(1, 0, 0, 28),
                    ZIndex = 5,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0.04,
                    BackgroundColor3 = Library.Theme["Inline"]
                }):AddToTheme({BackgroundColor3 = 'Inline'})
                Library:AddSurfaceSheen(Items["Bottom"].Instance)

                Items["MainFrame"]:MakeDraggable(Items["Bottom"])

                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["Bottom"].Instance,
                    TopLeftRadius = UDim.new(0, 0),
                    TopRightRadius = UDim.new(0, 0),
                    BottomLeftRadius = UDim.new(0, 12),
                    BottomRightRadius = UDim.new(0, 12)
                })

                local BottomTopLine = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Bottom"].Instance,
                    Position = UDim2.new(0, 0, 0, 0),
                    Size = UDim2.new(1, 0, 0, 1),
                    ZIndex = 6,
                    BackgroundTransparency = 0.35,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({BackgroundColor3 = 'Outline'})
                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = BottomTopLine.Instance,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0.65),
                        NumberSequenceKeypoint.new(0.15, 0),
                        NumberSequenceKeypoint.new(0.85, 0),
                        NumberSequenceKeypoint.new(1, 0.65)
                    })
                })

                local StatusRing = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Bottom"].Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 12, 0.5, 0),
                    Size = UDim2.new(0, 7, 0, 14),
                    ZIndex = 6,
                    BackgroundTransparency = 0.86,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                Library:Create("UICorner", { Name = "\0", Parent = StatusRing.Instance, CornerRadius = UDim.new(1, 0) })

                local StatusDot = Library:Create("Frame", {
                    Name = "\0",
                    Parent = StatusRing.Instance,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = UDim2.new(0, 3, 0, 10),
                    ZIndex = 7,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                Library:Create("UICorner", { Name = "\0", Parent = StatusDot.Instance, CornerRadius = UDim.new(1, 0) })

                Items["ActivePageText"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontMedium,
                    TextSize = Library.FontSize - 2,
                    Parent = Items["Bottom"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    TextTransparency = 0.12,
                    Text = Window.Name,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 26, 0.5, 0),
                    ZIndex = 6,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Text'})

                local KeyHintRow = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Bottom"].Instance,
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -24, 0.5, 0),
                    Size = UDim2.new(0, 0, 0, 18),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundTransparency = 1,
                    ZIndex = 6,
                    BorderSizePixel = 0
                })
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = KeyHintRow.Instance,
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 6)
                })

                Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontRegular,
                    TextSize = Library.FontSize - 2,
                    Parent = KeyHintRow.Instance,
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = "Menu",
                    LayoutOrder = 1,
                    ZIndex = 6,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Inactive Text'})

                Items["KeybindHint"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontMono,
                    TextSize = Library.FontSize - 3,
                    Parent = KeyHintRow.Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Library:FormatKeyName(Library.MenuKeybind),
                    LayoutOrder = 2,
                    ZIndex = 6,
                    Size = UDim2.new(0, 0, 0, 18),
                    BackgroundColor3 = Library.Theme["Tab"],
                    BackgroundTransparency = 0,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                }):AddToTheme({TextColor3 = 'Text', BackgroundColor3 = 'Tab'})
                Library:Create("UICorner", { Name = "\0", Parent = Items["KeybindHint"].Instance, CornerRadius = UDim.new(0, 5) })
                Library:Create("UIPadding", { Name = "\0", Parent = Items["KeybindHint"].Instance, PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7) })
                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["KeybindHint"].Instance,
                    Color = Library.Theme["Outline"],
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})

                Window.Items = Items
            end

            function Window:UpdateKeybindHint()
                if Items["KeybindHint"] then
                    Items["KeybindHint"].Instance.Text = Library:FormatKeyName(Library.MenuKeybind)
                end
            end

            local Debounce = false

            function Window:SetOpen(Bool)
                if Debounce then 
                    return 
                end

                Debounce = true 

                Window.IsOpen = Bool
                Items["MainFrame"]:FadeDescendants(Bool, function()
                    Debounce = false
                end)

                for Index, Value in Library.OpenFrames do 
                    Value:SetOpen(false)
                end
            end

            function Window:Center()
                Items["MainFrame"]:ConvertAnchor()
            end

            Library:Connect(UserInputService.InputBegan, function(Input)
                if tostring(Input.KeyCode) == Library.MenuKeybind or tostring(Input.UserInputType) == Library.MenuKeybind then
                    if UserInputService:GetFocusedTextBox() then
                        return
                    end

                    Window:SetOpen(not Window.IsOpen)
                end
            end)

            Window:Center()
            return setmetatable(Window, Library)
        end

        Library.Page = function(Self, Params)
            Params = Params or { }

            local Page = {
                Name = Params.Name or Params.name or "Page",
                Icon = Params.Icon or Params.icon or "",

                Window = Self,
                ColumnsData = { },
                Items = { },
                Active = false,
                Debounce = false
            }

            local Items = { } do
                Items["Inactive"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Page.Window.Items["Pages"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 34, 0, 34),
                    BorderSizePixel = 0,
                    ClipsDescendants = true,
                    AutomaticSize = Enum.AutomaticSize.None,
                    BackgroundColor3 = Library.Theme["Tab"]
                }):AddToTheme({BackgroundColor3 = 'Tab'})
                Library:AddSurfaceSheen(Items["Inactive"].Instance)
                
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["Inactive"].Instance,
                    CornerRadius = UDim.new(0, 8)
                })

                Items["TabStroke"] = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Inactive"].Instance,
                    Color = Library.Theme["Accent"],
                    Transparency = 1,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Accent'})

                Items["ActiveBar"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Inactive"].Instance,
                    AnchorPoint = Vector2.new(0.5, 1),
                    Position = UDim2.new(0.5, 0, 1, -2),
                    Size = UDim2.new(0, 0, 0, 2),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                Library:Create("UICorner", { Name = "\0", Parent = Items["ActiveBar"].Instance, CornerRadius = UDim.new(1, 0) })
                
                Items["Icon"] = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = Items["Inactive"].Instance,
                    ImageColor3 = Library.Theme["Inactive Text"],
                    AnchorPoint = Vector2.new(0, 0.5),
                    Image = Page.Icon,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 0, 0.5, 0),
                    Size = UDim2.new(0, 16, 0, 16),
                    BorderSizePixel = 0
                }):AddToTheme({ImageColor3 = 'Inactive Text'})
                
                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontSemiBold,
                    TextSize = Library.FontSize - 1, 
                    Parent = Items["Inactive"].Instance,
                    Visible = true,
                    TextTransparency = 1,
                    AnchorPoint = Vector2.new(0, 0.5),
                    TextColor3 = Library.Theme["Text"],
                    Text = Page.Name,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Position = UDim2.new(0, 24, 0.5, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Text'})
                
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Inactive"].Instance,
                    PaddingRight = UDim.new(0, 9),
                    PaddingLeft = UDim.new(0, 9)
                })                

                Items["Page"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Library.UnusedHolder.Instance,
                    BackgroundTransparency = 1,
                    Visible = false,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0
                })
                
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Page"].Instance,
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalFlex = Enum.UIFlexAlignment.Fill,
                    Padding = UDim.new(0, 4),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })
                
                Items["LeftColumn"] = Library:Create("ScrollingFrame", {
                    Name = "\0",
                    Parent = Items["Page"].Instance,
                    ScrollBarImageColor3 = Library.Theme["Accent"],
                    ScrollBarImageTransparency = 0.6,
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    ScrollBarThickness = 2,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    CanvasSize = UDim2.new(0, 0, 0, 0)
                }):AddToTheme({ScrollBarImageColor3 = 'Accent'})
                
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["LeftColumn"].Instance,
                    PaddingTop = UDim.new(0, 10),
                    PaddingLeft = UDim.new(0, 14),
                    PaddingRight = UDim.new(0, 6),
                    PaddingBottom = UDim.new(0, 36)
                })
                
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["LeftColumn"].Instance,
                    Padding = UDim.new(0, 12),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Items["RightColumn"] = Library:Create("ScrollingFrame", {
                    Name = "\0",
                    Parent = Items["Page"].Instance,
                    ScrollBarImageColor3 = Library.Theme["Accent"],
                    ScrollBarImageTransparency = 0.6,
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    ScrollBarThickness = 2,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    BorderSizePixel = 0,
                    CanvasSize = UDim2.new(0, 0, 0, 0)
                }):AddToTheme({ScrollBarImageColor3 = 'Accent'})
                
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["RightColumn"].Instance,
                    PaddingTop = UDim.new(0, 10),
                    PaddingLeft = UDim.new(0, 6),
                    PaddingRight = UDim.new(0, 14),
                    PaddingBottom = UDim.new(0, 36)
                })
                
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["RightColumn"].Instance,
                    Padding = UDim.new(0, 12),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })                

                Page.ColumnsData[1] = Items["LeftColumn"]
                Page.ColumnsData[2] = Items["RightColumn"]

                Page.Items = Items
            end

            Items["Inactive"]:OnHover(function()
                if Page.Active then return end 

                Items["Icon"]:Tween({ImageColor3 = Library.Theme.Text})
                Items["Inactive"]:Tween({BackgroundTransparency = 0.45})
                Items["TabStroke"]:Tween({Transparency = 0.78})
            end, function()
                if Page.Active then return end 

                Items["Icon"]:Tween({ImageColor3 = Library.Theme["Inactive Text"]})
                Items["Inactive"]:Tween({BackgroundTransparency = 1})
                Items["TabStroke"]:Tween({Transparency = 1})
            end)

            function Page:Turn()
                local Old = Page.Window.Current 

                if Old == Page then return end
                if Page.Debounce then return end
                if Old and Old.Debounce then return end

                Page.Debounce = true 
                
                if Old then 
                    Old.Items["Icon"]:ChangeItemTheme({ImageColor3 = "Inactive Text"})
                    Old.Items["Icon"]:Tween({ImageColor3 = Library.Theme["Inactive Text"]})

                    Old.Items["Inactive"]:Tween({BackgroundTransparency = 1, Size = UDim2.new(0, 34, 0, 34)})
                    Old.Items["TabStroke"]:Tween({Transparency = 1})
                    Old.Items["ActiveBar"]:Tween({BackgroundTransparency = 1, Size = UDim2.new(0, 0, 0, 2)})
                    Old.Items["Text"]:Tween({TextTransparency = 1})

                    Old.Items["Page"]:FadeDescendants(false, function()
                        Old.Items["Page"].Instance.Parent = Library.UnusedHolder.Instance
                    end)

                    Old.Active = false
                end

                Items["Text"].Instance.Visible = true

                local TextWidth = Items["Text"].Instance.TextBounds.X
                if TextWidth <= 0 then
                    TextWidth = #(Page.Name) * (Library.FontSize * 0.56)
                end

                local TabWidth = math.max(34, math.ceil(46 + TextWidth))

                Items["Page"].Instance.Parent = Page.Window.Items["Content"].Instance
                Items["Page"].Instance.Visible = true
                Items["Page"]:FadeDescendants(true, function()
                    Page.Debounce = false
                end)

                Items["Icon"]:ChangeItemTheme({ImageColor3 = "Accent"})
                Items["Icon"]:Tween({ImageColor3 = Library.Theme.Accent})

                Items["Inactive"]:Tween({
                    BackgroundTransparency = 0,
                    Size = UDim2.new(0, TabWidth, 0, 34)
                })
                Items["TabStroke"]:Tween({Transparency = 0.55})
                Items["ActiveBar"]:Tween({BackgroundTransparency = 0, Size = UDim2.new(0.45, 0, 0, 2)})
                Items["Text"]:Tween({TextTransparency = 0})

                if Page.Window.Items["ActivePageText"] then
                    Page.Window.Items["ActivePageText"].Instance.Text = Page.Name
                end

                Page.Window.Current = Page
                Page.Active = true
            end

            Items["Inactive"]:Connect("MouseButton1Down", function()
                Page:Turn()
            end)

            if #Page.Window.Pages == 0 then 
                Page:Turn()
            end

            table.insert(Page.Window.Pages, Page)
            return setmetatable(Page, Library)
        end

Library.Section = function(Self, Params)
    Params = Params or { } 

    local Section = {
        Name = Params.Name or Params.name or "Section",
        Side = Params.Side or Params.side or 1,

        Window = Self.Window,
        Page = Self,
        Items = { },
    }

    local Items = { } do 
        Items["Section"] = Library:Create("Frame", {
            Name = "\0",
            Parent = Section.Page.ColumnsData[Section.Side].Instance,
            Size = UDim2.new(1, 0, 0, 60),
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.Y,
            BackgroundColor3 = Library.Theme["Inline"]
        }):AddToTheme({BackgroundColor3 = 'Inline'})
        Library:AddSurfaceSheen(Items["Section"].Instance)
        Library:AddTopHighlight(Items["Section"].Instance, 10, 0.92, 2)
        
        Library:Create("UICorner", {
            Name = "\0",
            Parent = Items["Section"].Instance,
            CornerRadius = UDim.new(0, 10)
        })

        local SectionStroke = Library:Create("UIStroke", {
            Name = "\0",
            Parent = Items["Section"].Instance,
            Color = Library.Theme["Outline"],
            Transparency = 0.2,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        }):AddToTheme({Color = 'Outline'})
        Library:AddStrokeGradient(SectionStroke.Instance)
        
        Items["Top"] = Library:Create("Frame", {
            Name = "\0",
            Parent = Items["Section"].Instance,
            Size = UDim2.new(1, 0, 0, 36),
            BorderSizePixel = 0,
            BackgroundTransparency = 0.55,
            BackgroundColor3 = Library.Theme["Tab"]
        }):AddToTheme({BackgroundColor3 = 'Tab'})

        Library:Create("UICorner", {
            Name = "\0",
            Parent = Items["Top"].Instance,
            TopLeftRadius = UDim.new(0, 10),
            TopRightRadius = UDim.new(0, 10),
            BottomRightRadius = UDim.new(0, 0),
            BottomLeftRadius = UDim.new(0, 0)
        })

        local AccentHalo = Library:Create("Frame", {
            Name = "\0",
            Parent = Items["Top"].Instance,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 10, 0.5, 0),
            Size = UDim2.new(0, 7, 0, 18),
            BackgroundTransparency = 0.86,
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme["Accent"]
        }):AddToTheme({BackgroundColor3 = 'Accent'})
        Library:Create("UICorner", { Name = "\0", Parent = AccentHalo.Instance, CornerRadius = UDim.new(1, 0) })

        Items["AccentBar"] = Library:Create("Frame", {
            Name = "\0",
            Parent = Items["Top"].Instance,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 12, 0.5, 0),
            Size = UDim2.new(0, 3, 0, 14),
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme["Accent"]
        }):AddToTheme({BackgroundColor3 = 'Accent'})
        Library:Create("UICorner", { Name = "\0", Parent = Items["AccentBar"].Instance, CornerRadius = UDim.new(1, 0) })
        
        Items["Text"] = Library:Create("TextLabel", {
            Name = "\0",
            FontFace = Library.FontSemiBold,
            TextSize = Library.FontSize,
            Parent = Items["Top"].Instance,
            TextColor3 = Library.Theme["Text"],
            Text = Section.Name,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 23, 0.5, 0),
            BackgroundTransparency = 1,
            TextXAlignment = Enum.TextXAlignment.Left,
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.XY
        }):AddToTheme({TextColor3 = 'Text'})

        local HeaderLine = Library:Create("Frame", {
            Name = "\0",
            Parent = Items["Top"].Instance,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.new(0, 0, 1, 0),
            Size = UDim2.new(1, 0, 0, 1),
            BackgroundTransparency = 0.35,
            BorderSizePixel = 0,
            BackgroundColor3 = Library.Theme["Outline"]
        }):AddToTheme({BackgroundColor3 = 'Outline'})
        Library:Create("UIGradient", {
            Name = "\0",
            Parent = HeaderLine.Instance,
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.65),
                NumberSequenceKeypoint.new(0.12, 0),
                NumberSequenceKeypoint.new(0.88, 0),
                NumberSequenceKeypoint.new(1, 0.65)
            })
        })
        
        Library:Create("UIPadding", {
            Name = "\0",
            Parent = Items["Section"].Instance,
            PaddingBottom = UDim.new(0, 12)
        })
        
        Items["Content"] = Library:Create("Frame", {
            Name = "\0",
            Parent = Items["Section"].Instance,
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 12, 0, 44),
            Size = UDim2.new(1, -24, 0, 0),
            BorderSizePixel = 0,
            AutomaticSize = Enum.AutomaticSize.Y
        })
        
        Library:Create("UIListLayout", {
            Name = "\0",
            Parent = Items["Content"].Instance,
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder
        })

        Section.Items = Items
    end 

    return setmetatable(Section, Library)
end

        Library.Toggle = function(Self, Params)
            Params = Params or { }

            local Toggle = {
                Name = Params.Name or Params.name or "Toggle",
                Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
                Default = Params.Default or Params.default or false,
                Callback = Params.Callback or Params.callback or function() end,

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,

                Value = false,
                Items = { }
            }

            local Parent 

            if Params.Parent then 
                Parent = Params.Parent
            else
                Parent = Toggle.Section.Items["Content"]
            end

            local Items = { } do 
                Items["Toggle"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Parent.Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 28),
                    BorderSizePixel = 0
                })

                Items["HoverBg"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Toggle"].Instance,
                    Position = UDim2.new(0, -6, 0, 0),
                    Size = UDim2.new(1, 12, 1, 0),
                    Visible = true,
                    Active = false,
                    BackgroundColor3 = Library.Theme["Hovered Element"],
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0
                }):AddToTheme({BackgroundColor3 = 'Hovered Element'})

                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["HoverBg"].Instance,
                    CornerRadius = UDim.new(0, 7)
                })
                
                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Toggle"].Instance,
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = Toggle.Name,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 0, 0.5, 0),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Inactive Text'})
                
                Items["IndicatorOutline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Toggle"].Instance,
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, 0, 0.5, 0),
                    Size = UDim2.new(0, 36, 0, 20),
                    Active = false,
                    ZIndex = 2,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Tab"]
                }):AddToTheme({BackgroundColor3 = 'Tab'})

                Items["Indicator"] = Items["IndicatorOutline"]
                
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["IndicatorOutline"].Instance,
                    CornerRadius = UDim.new(1, 0)
                })

                Items["TrackStroke"] = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["IndicatorOutline"].Instance,
                    Color = Library.Theme["Outline"],
                    Transparency = 0.25,
                    Thickness = 1,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                
                -- Kept hidden strictly for external field compatibility; track colors directly on IndicatorOutline
                Items["Inline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["IndicatorOutline"].Instance,
                    Size = UDim2.new(1, 0, 1, 0),
                    Visible = false,
                    Active = false,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                Items["Inline"].Instance:SetAttribute("IsToggleInline", true)
                Items["Inline"].Instance:SetAttribute("ToggleValue", false)

                Items["Knob"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["IndicatorOutline"].Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 4, 0.5, 0),
                    Size = UDim2.new(0, 12, 0, 12),
                    Active = false,
                    ZIndex = 5,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Inactive Text"]
                }):AddToTheme({BackgroundColor3 = 'Inactive Text'})

                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["Knob"].Instance,
                    CornerRadius = UDim.new(1, 0)
                })

                Items["KnobIcon"] = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = Items["Knob"].Instance,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = UDim2.new(0, 9, 0, 9),
                    Active = false,
                    Visible = false,
                    ZIndex = 6,
                    BackgroundTransparency = 1,
                    Image = "rbxassetid://133055463536692",
                    ImageTransparency = 1,
                    ImageColor3 = Library.Theme["Accent"],
                    BorderSizePixel = 0
                }):AddToTheme({ImageColor3 = 'Accent'})
                Items["KnobIcon"].Instance:SetAttribute("IsToggleCheck", true)
                Items["KnobIcon"].Instance:SetAttribute("ToggleValue", false)
                
                Items["SubElements"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Toggle"].Instance,
                    AnchorPoint = Vector2.new(1, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(1, -44, 0, 0),
                    Size = UDim2.new(0, 0, 1, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                })
                
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["SubElements"].Instance,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, 6),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })                
            
                Toggle.Items = Items
            end

            local SwitchTween = TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
            local StretchTween = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            local SettleTween = TweenInfo.new(0.16, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            local AnimToken = 0

            Items["Toggle"]:OnHover(function()
                Items["HoverBg"]:Tween({BackgroundTransparency = 0.55}, SwitchTween)
                if not Toggle.Value then
                    Items["IndicatorOutline"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]}, SwitchTween)
                    Items["TrackStroke"]:Tween({Color = Library.Theme["Inactive Text"], Transparency = 0.1}, SwitchTween)
                    Items["Knob"]:Tween({BackgroundColor3 = Library.Theme.Text}, SwitchTween)
                    Items["Text"]:Tween({TextColor3 = Library.Theme.Text}, SwitchTween)
                end
            end, function()
                Items["HoverBg"]:Tween({BackgroundTransparency = 1}, SwitchTween)
                if not Toggle.Value then
                    Items["IndicatorOutline"]:Tween({BackgroundColor3 = Library.Theme["Tab"]}, SwitchTween)
                    Items["TrackStroke"]:Tween({Color = Library.Theme["Outline"], Transparency = 0.25}, SwitchTween)
                    Items["Knob"]:Tween({BackgroundColor3 = Library.Theme["Inactive Text"]}, SwitchTween)
                    Items["Text"]:Tween({TextColor3 = Library.Theme["Inactive Text"]}, SwitchTween)
                end
            end)

            function Toggle:Set(Bool)
                Bool = Bool == true
                local IsFirstInit = not Toggle._Initialized
                if Library._LoadingConfig and not IsFirstInit and Toggle.Value == Bool then
                    return
                end
                Toggle._Initialized = true
                Toggle.Value = Bool 
                AnimToken += 1
                local MyToken = AnimToken

                Items["Inline"].Instance:SetAttribute("ToggleValue", Bool)
                Items["KnobIcon"].Instance:SetAttribute("ToggleValue", false)
                Items["KnobIcon"].Instance.Visible = false
                Items["KnobIcon"].Instance.ImageTransparency = 1
                if Library._SetBaseTransparency then
                    Library._SetBaseTransparency(Items["KnobIcon"].Instance, "ImageTransparency", 1)
                end

                local Contrast = Library:GetContrastColor(Library.Theme.Accent)
                local KnobPos = Bool and UDim2.new(0, 19, 0.5, 0) or UDim2.new(0, 4, 0.5, 0)
                local KnobSize = Bool and UDim2.new(0, 14, 0, 14) or UDim2.new(0, 12, 0, 12)

                if Library._LoadingConfig or IsFirstInit then
                    Items["Knob"].Instance.Size = KnobSize
                    Items["Knob"].Instance.Position = KnobPos
                    if Bool then
                        Items["Text"]:ChangeItemTheme({TextColor3 = "Text"})
                        Items["Text"].Instance.TextColor3 = Library.Theme.Text
                        Items["IndicatorOutline"]:ChangeItemTheme({BackgroundColor3 = "Accent"})
                        Items["IndicatorOutline"].Instance.BackgroundColor3 = Library.Theme.Accent
                        Items["TrackStroke"]:ChangeItemTheme({Color = "Accent"})
                        Items["TrackStroke"].Instance.Color = Library.Theme.Accent
                        Items["TrackStroke"].Instance.Transparency = 0
                        Items["Knob"]:ChangeItemTheme({BackgroundColor3 = function() return Library:GetContrastColor(Library.Theme.Accent) end})
                        Items["Knob"].Instance.BackgroundColor3 = Contrast
                    else
                        Items["Text"]:ChangeItemTheme({TextColor3 = "Inactive Text"})
                        Items["Text"].Instance.TextColor3 = Library.Theme["Inactive Text"]
                        Items["IndicatorOutline"]:ChangeItemTheme({BackgroundColor3 = "Tab"})
                        Items["IndicatorOutline"].Instance.BackgroundColor3 = Library.Theme["Tab"]
                        Items["TrackStroke"]:ChangeItemTheme({Color = "Outline"})
                        Items["TrackStroke"].Instance.Color = Library.Theme.Outline
                        Items["TrackStroke"].Instance.Transparency = 0.25
                        Items["Knob"]:ChangeItemTheme({BackgroundColor3 = "Inactive Text"})
                        Items["Knob"].Instance.BackgroundColor3 = Library.Theme["Inactive Text"]
                    end
                elseif Bool then 
                    Items["Text"]:ChangeItemTheme({TextColor3 = "Text"})
                    Items["Text"]:Tween({TextColor3 = Library.Theme.Text}, SwitchTween)

                    Items["IndicatorOutline"]:ChangeItemTheme({BackgroundColor3 = "Accent"})
                    Items["IndicatorOutline"]:Tween({BackgroundColor3 = Library.Theme.Accent}, SwitchTween)

                    Items["TrackStroke"]:ChangeItemTheme({Color = "Accent"})
                    Items["TrackStroke"]:Tween({Color = Library.Theme.Accent, Transparency = 0}, SwitchTween)

                    Items["Knob"]:ChangeItemTheme({BackgroundColor3 = function() return Library:GetContrastColor(Library.Theme.Accent) end})

                    -- Tactile pill-stretch glide into ON position
                    Items["Knob"]:Tween({
                        Position = UDim2.new(0, 9, 0.5, 0),
                        Size = UDim2.new(0, 18, 0, 14),
                        BackgroundColor3 = Contrast
                    }, StretchTween)

                    task.delay(0.075, function()
                        if MyToken ~= AnimToken or not Items["Knob"].Instance.Parent then
                            return
                        end
                        Items["Knob"]:Tween({
                            Position = KnobPos,
                            Size = KnobSize
                        }, SettleTween)
                    end)
                else
                    Items["Text"]:ChangeItemTheme({TextColor3 = "Inactive Text"})
                    Items["Text"]:Tween({TextColor3 = Library.Theme["Inactive Text"]}, SwitchTween)

                    Items["IndicatorOutline"]:ChangeItemTheme({BackgroundColor3 = "Tab"})
                    Items["IndicatorOutline"]:Tween({BackgroundColor3 = Library.Theme["Tab"]}, SwitchTween)

                    Items["TrackStroke"]:ChangeItemTheme({Color = "Outline"})
                    Items["TrackStroke"]:Tween({Color = Library.Theme.Outline, Transparency = 0.25}, SwitchTween)

                    Items["Knob"]:ChangeItemTheme({BackgroundColor3 = "Inactive Text"})

                    -- Tactile pill-stretch glide into OFF position
                    Items["Knob"]:Tween({
                        Position = UDim2.new(0, 9, 0.5, 0),
                        Size = UDim2.new(0, 17, 0, 12),
                        BackgroundColor3 = Library.Theme["Inactive Text"]
                    }, StretchTween)

                    task.delay(0.075, function()
                        if MyToken ~= AnimToken or not Items["Knob"].Instance.Parent then
                            return
                        end
                        Items["Knob"]:Tween({
                            Position = KnobPos,
                            Size = KnobSize
                        }, SettleTween)
                    end)
                end

                Flags[Toggle.Flag] = Bool
                Library:SafeCall(Toggle.Callback, Bool)
            end

            function Toggle:SetVisibility(Bool)
                Items["Toggle"].Instance.Visible = Bool 
            end

            function Toggle:SetText(Text)
                Items["Text"].Instance.Text = tostring(Text)
            end

            function Toggle:Colorpicker(Data)
                Data = Data or { }

                local Colorpicker = {
                    Flag = Data.Flag or Data.flag or (Data.Name or Data.name or Toggle.Name),
                    Default = Data.Default or Data.default or Color3.fromRGB(255, 255, 255),
                    Callback = Data.Callback or Data.callback or function() end,
                    Alpha = Data.Alpha or Data.alpha or 0,

                    Window = Toggle.Window,
                    Page = Toggle.Page,
                    Section = Toggle.Section,
                }

                local NewColorpicker, ColorpickerItems = Library:CreateColorpicker({
                    Parent = Items["SubElements"],
                    Page = Colorpicker.Page,
                    Section = Colorpicker.Section,
                    Flag = Colorpicker.Flag,
                    Default = Colorpicker.Default,
                    Callback = Colorpicker.Callback,
                    Alpha = Colorpicker.Alpha
                })

                return NewColorpicker
            end

            function Toggle:Keybind(Data)
                Data = Data or { }

                local Keybind = {
                    Name = Data.Name or Data.name or Toggle.Name,
                    Flag = Data.Flag or Data.flag or (Data.Name or Data.name or Toggle.Name),
                    Default = Data.Default or Data.default or Enum.KeyCode.E,
                    Callback = Data.Callback or Data.callback or function() end,
                    Mode = Data.Mode or Data.mode or "Toggle",

                    Window = Toggle.Window,
                    Page = Toggle.Page,
                    Section = Toggle.Section,
                }

                local NewKeybind, KeybindItems = Library:CreateKeybind({
                    Parent = Items["SubElements"],
                    Name = Keybind.Name,
                    Page = Keybind.Page,
                    Section = Keybind.Section,
                    Flag = Keybind.Flag,
                    Default = Keybind.Default,
                    Mode = Keybind.Mode,
                    Callback = Keybind.Callback
                })

                return NewKeybind
            end

            Items["Toggle"]:Connect("MouseButton1Down", function()
                Toggle:Set(not Toggle.Value)
            end)

            Toggle:Set(Toggle.Default)

            SetFlags[Toggle.Flag] = function(Value)
                Toggle:Set(Value)
            end

            return setmetatable(Toggle, Library)
        end

        Library.Button = function(Self, Params)
            Params = Params or { }

            local Button = {
                Name = Params.Name or Params.name or "Button",
                Callback = Params.Callback or Params.callback or function() end,

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,
                Items = { }
            }

            local Parent 

            if Params.Parent then 
                Parent = Params.Parent
            else
                Parent = Button.Section.Items["Content"]
            end

            local Items = { } do 
                Items["Button"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Parent.Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    ClipsDescendants = true,
                    Size = UDim2.new(1, 0, 0, 32),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Tab"]
                }):AddToTheme({BackgroundColor3 = 'Tab'})
                Library:AddSurfaceSheen(Items["Button"].Instance)
                Library:AddTopHighlight(Items["Button"].Instance, 8, 0.91, 2)

                Items["RealButton"] = Items["Button"]

                Items["PressScale"] = Library:Create("UIScale", {
                    Name = "\0",
                    Parent = Items["Button"].Instance,
                    Scale = 1
                })
                
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["Button"].Instance,
                    CornerRadius = UDim.new(0, 8)
                })

                Items["Stroke"] = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Button"].Instance,
                    Color = Library.Theme["Outline"],
                    Transparency = 0.2,
                    Thickness = 1,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                Library:AddStrokeGradient(Items["Stroke"].Instance)
                
                Items["Accent"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Button"].Instance,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["Accent"].Instance,
                    CornerRadius = UDim.new(0, 8)
                })

                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontSemiBold,
                    TextSize = Library.FontSize - 1,
                    Parent = Items["Button"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Button.Name,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Text'})

                Button.Items = Items
            end

            Items["RealButton"]:OnHover(function()
                Items["RealButton"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]})
                Items["Stroke"]:Tween({Color = Library.Theme["Accent"], Transparency = 0.1})
            end, function()
                Items["RealButton"]:Tween({BackgroundColor3 = Library.Theme.Tab})
                Items["Stroke"]:Tween({Color = Library.Theme.Outline, Transparency = 0.2})
            end)

            function Button:Press()
                task.spawn(function()
                    Items["PressScale"]:Tween({Scale = 0.982}, TweenInfo.new(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out))
                    Items["Accent"].Instance.BackgroundTransparency = 0.8
                    Items["Accent"]:Tween({BackgroundTransparency = 1}, TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                    task.delay(0.07, function()
                        if Items["PressScale"] and Items["PressScale"].Instance and Items["PressScale"].Instance.Parent then
                            Items["PressScale"]:Tween({Scale = 1}, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out))
                        end
                    end)
                end)

                Library:SafeCall(Button.Callback)
            end

            function Button:SetVisibility(Bool)
                Items["Button"].Instance.Visible = Bool
            end

            function Button:SetText(Text)
                Items["Text"].Instance.Text = tostring(Text)
            end

            Items["RealButton"]:Connect("MouseButton1Down", function()
                Button:Press()
            end)

            return setmetatable(Button, Library)
        end

        Library.Slider = function(Self, Params)
            Params = Params or { }

            local Slider = {
                Name = Params.Name or Params.name or "Slider",
                Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
                Default = Params.Default or Params.default or 0,
                Min = Params.Min or Params.min or 0,
                Max = Params.Max or Params.max or 100,
                Callback = Params.Callback or Params.callback or function() end,
                Decimals = Params.Decimals or Params.decimals or 1,
                Suffix = Params.Suffix or Params.suffix or "",

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,

                Value = 0,
                Sliding = false,
                Items = { }
            }

            local Parent 

            if Params.Parent then 
                Parent = Params.Parent
            else
                Parent = Slider.Section.Items["Content"]
            end

            local Items = { } do 
                Items["Slider"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Parent.Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 42),
                    BorderSizePixel = 0
                })
                
                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Slider"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Slider.Name,
                    Position = UDim2.new(0, 0, 0, 2),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Text'})

                Items["ValueBadge"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Slider"].Instance,
                    AnchorPoint = Vector2.new(1, 0),
                    Position = UDim2.new(1, 0, 0, 0),
                    Size = UDim2.new(0, 0, 0, 20),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 0.25,
                    BackgroundColor3 = Library.Theme["Tab"]
                }):AddToTheme({BackgroundColor3 = 'Tab'})

                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["ValueBadge"].Instance,
                    CornerRadius = UDim.new(0, 6)
                })

                Items["ValueStroke"] = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["ValueBadge"].Instance,
                    Color = Library.Theme["Outline"],
                    Transparency = 0.3,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["ValueBadge"].Instance,
                    PaddingLeft = UDim.new(0, 7),
                    PaddingRight = UDim.new(0, 7)
                })

                Items["Value"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontMono,
                    TextSize = Library.FontSize - 3,
                    Parent = Items["ValueBadge"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    TextTransparency = 0.15,
                    Text = "0",
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Text'})
                
                Items["RealSliderOutline"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Slider"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                    Size = UDim2.new(1, 0, 0, 18),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0
                })
                
                Items["RealSlider"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["RealSliderOutline"].Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 0, 0.5, 0),
                    Size = UDim2.new(1, 0, 0, 6),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({BackgroundColor3 = 'Background'})
                
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["RealSlider"].Instance,
                    CornerRadius = UDim.new(1, 0)
                })

                Items["TrackStroke"] = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["RealSlider"].Instance,
                    Color = Library.Theme["Outline"],
                    Transparency = 0.3,
                    Thickness = 1,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                
                Items["Accent"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["RealSlider"].Instance,
                    Size = UDim2.new(0, 0, 1, 0),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["Accent"].Instance,
                    CornerRadius = UDim.new(1, 0)
                })

                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["Accent"].Instance,
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromRGB(215, 215, 230)),
                        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
                    })
                })
                
                Items["DraggerOutline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["RealSlider"].Instance,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0, 0, 0.5, 0),
                    BackgroundColor3 = Color3.fromRGB(250, 250, 255),
                    Size = UDim2.new(0, 12, 0, 12),
                    BorderSizePixel = 0
                })
                
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["DraggerOutline"].Instance,
                    CornerRadius = UDim.new(1, 0)
                })

                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["DraggerOutline"].Instance,
                    Color = Library.Theme["Accent"],
                    Thickness = 1.5,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Accent'})

                Items["DraggerHalo"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["DraggerOutline"].Instance,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = UDim2.new(0, 22, 0, 22),
                    BackgroundColor3 = Library.Theme["Accent"],
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Active = false,
                    ZIndex = 0
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["DraggerHalo"].Instance,
                    CornerRadius = UDim.new(1, 0)
                })
                
                Items["DraggerInline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["DraggerOutline"].Instance,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = UDim2.new(0, 4, 0, 4),
                    Visible = false,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["DraggerInline"].Instance,
                    CornerRadius = UDim.new(1, 0)
                })

                Slider.Items = Items 
            end

            Items["RealSliderOutline"]:OnHover(function()
                Items["RealSlider"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]})
                Items["DraggerOutline"]:Tween({Size = UDim2.new(0, 14, 0, 14)})
                Items["DraggerHalo"]:Tween({BackgroundTransparency = 0.82})
            end, function()
                if not Slider.Sliding then
                    Items["RealSlider"]:Tween({BackgroundColor3 = Library.Theme.Background})
                    Items["DraggerOutline"]:Tween({Size = UDim2.new(0, 12, 0, 12)})
                    Items["DraggerHalo"]:Tween({BackgroundTransparency = 1})
                end
            end)

            Slider.DisplayValue = Slider.Default

            function Slider:AnimateValue(NewValue)
                if Slider.ValueTween then
                    Slider.ValueTween:Disconnect()
                end

                local Start = Slider.DisplayValue
                local Goal = NewValue
                local Duration = 0.14

                local Clock = tick()

                Slider.ValueTween = RunService.RenderStepped:Connect(function()
                    local Alpha = math.clamp((tick() - Clock) / Duration, 0, 1)
                    Alpha = TweenService:GetValue(Alpha, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

                    local Current = Start + (Goal - Start) * Alpha

                    local Rounded = Library:Round(Current, Slider.Decimals)

                    Items["Value"].Instance.Text = string.format("%s%s", Rounded, Slider.Suffix)

                    if Alpha >= 1 then
                        Slider.DisplayValue = Goal
                        Items["Value"].Instance.Text = string.format("%s%s", Goal, Slider.Suffix)

                        Slider.ValueTween:Disconnect()
                        Slider.ValueTween = nil
                    end
                end)
            end

            function Slider:Set(Value)
                local RoundedVal = Library:Round(math.clamp(Value, Slider.Min, Slider.Max), Slider.Decimals)
                if Library._LoadingConfig and Slider._Initialized and Slider.Value == RoundedVal then
                    return
                end
                Slider._Initialized = true
                Slider.Value = RoundedVal

                local Range = Slider.Max - Slider.Min
                local Percent = Range ~= 0 and math.clamp((Slider.Value - Slider.Min) / Range, 0, 1) or 0

                if Library._LoadingConfig then
                    if Slider.ValueTween then
                        Slider.ValueTween:Disconnect()
                        Slider.ValueTween = nil
                    end
                    Slider.DisplayValue = Slider.Value
                    Items["Value"].Instance.Text = string.format("%s%s", Slider.Value, Slider.Suffix)
                    Items["Accent"].Instance.Size = UDim2.new(Percent, 0, 1, 0)
                    Items["Accent"].Instance.BackgroundTransparency = (Slider.Value == Slider.Min) and 1 or 0
                    Items["DraggerOutline"].Instance.Position = UDim2.new(Percent, (12 / 2) - (Percent * 12), 0.5, 0)
                else
                    local SlideInfo = TweenInfo.new(Slider.Sliding and 0.08 or Library.Animation.Time, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)

                    Items["Accent"]:Tween({Size = UDim2.new(Percent, 0, 1, 0)}, SlideInfo)
                    Slider:AnimateValue(Slider.Value)

                    Items["DraggerOutline"]:Tween({Position = UDim2.new(Percent, (12 / 2) - (Percent * 12), 0.5, 0)}, SlideInfo)

                    if Slider.Value == Slider.Min then 
                        Items["Accent"]:Tween({BackgroundTransparency = 1}, SlideInfo)
                    else
                        Items["Accent"]:Tween({BackgroundTransparency = 0}, SlideInfo)
                    end
                end

                Flags[Slider.Flag] = Slider.Value
                Library:SafeCall(Slider.Callback, Slider.Value)
            end

            function Slider:SetVisibility(Bool)
                Items["Slider"].Instance.Visible = Bool
            end

            function Slider:GetSize(Input)
                local SizeX = (Input.Position.X - Items["RealSlider"].Instance.AbsolutePosition.X) / Items["RealSlider"].Instance.AbsoluteSize.X
                local Value = ((Slider.Max - Slider.Min) * SizeX) + Slider.Min

                return Value
            end

            function Slider:SetText(Text)
                Items["Text"].Instance.Text = tostring(Text)
            end

            local InputChanged 
            
            Items["RealSliderOutline"]:Connect("InputBegan", function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                    Slider.Sliding = true
                    Items["ValueStroke"]:Tween({Color = Library.Theme["Accent"], Transparency = 0})
                    Items["Value"]:Tween({TextColor3 = Library.Theme["Accent"], TextTransparency = 0})
                    Items["DraggerOutline"]:Tween({Size = UDim2.new(0, 14, 0, 14)})
                    Items["DraggerHalo"]:Tween({BackgroundTransparency = 0.78})

                    local Value = Slider:GetSize(Input)

                    Slider:Set(Value)

                    if InputChanged then
                        return
                    end

                    InputChanged = Input.Changed:Connect(function()
                        if Input.UserInputState == Enum.UserInputState.End then
                            Slider.Sliding = false
                            Items["ValueStroke"]:Tween({Color = Library.Theme["Outline"], Transparency = 0.3})
                            Items["Value"]:Tween({TextColor3 = Library.Theme["Text"], TextTransparency = 0.15})
                            Items["RealSlider"]:Tween({BackgroundColor3 = Library.Theme.Background})
                            Items["DraggerOutline"]:Tween({Size = UDim2.new(0, 12, 0, 12)})
                            Items["DraggerHalo"]:Tween({BackgroundTransparency = 1})

                            InputChanged:Disconnect()
                            InputChanged = nil
                        end
                    end)
                end
            end)

            Library:Connect(UserInputService.InputChanged, function(Input)
                if Input.UserInputType == Enum.UserInputType.MouseMovement or Input.UserInputType == Enum.UserInputType.Touch then
                    if Slider.Sliding then
                        local Value = Slider:GetSize(Input)

                        Slider:Set(Value)
                    end
                end
            end)

            Slider:Set(Slider.Default)

            SetFlags[Slider.Flag] = function(Value)
                Slider:Set(Value)
            end

            return setmetatable(Slider, Library)
        end

        local OptionSearchInfo = TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        local OptionHeight = 26
        local OptionGap = 3
        local OptionSlot = OptionHeight + OptionGap

        local SetOptionSearchVisible = function(OptionData, OptionItems, Visible)
            if OptionData.SearchVisible == Visible then
                return
            end

            OptionData.SearchVisible = Visible

            local Button = OptionItems["Toggle"]
            local ButtonInstance = Button.Instance
            local IsMulti = OptionData.IsMulti == true

            if Visible then
                ButtonInstance.Visible = true
                Button:Tween({Size = UDim2.new(1, 0, 0, OptionSlot)}, OptionSearchInfo)
                if IsMulti then
                    OptionItems["IndicatorOutline"]:Tween({BackgroundTransparency = 0}, OptionSearchInfo)
                    if OptionItems["IndStroke"] then
                        OptionItems["IndStroke"]:Tween({Transparency = 0}, OptionSearchInfo)
                    end
                else
                    OptionItems["IndicatorOutline"]:Tween({BackgroundTransparency = 1}, OptionSearchInfo)
                    if OptionItems["IndStroke"] then
                        OptionItems["IndStroke"]:Tween({Transparency = 1}, OptionSearchInfo)
                    end
                end

                if OptionData.IsSelected then
                    OptionItems["Text"]:Tween({TextTransparency = 0, TextColor3 = Library.Theme.Text}, OptionSearchInfo)
                    OptionItems["Inline"]:Tween({BackgroundTransparency = 0}, OptionSearchInfo)
                    OptionItems["Check"]:Tween({ImageTransparency = 0}, OptionSearchInfo)
                    if OptionItems["RowBg"] then
                        OptionItems["RowBg"]:Tween({BackgroundTransparency = 0.45}, OptionSearchInfo)
                    end
                else
                    OptionItems["Text"]:Tween({TextTransparency = 0, TextColor3 = Library.Theme["Inactive Text"]}, OptionSearchInfo)
                    OptionItems["Inline"]:Tween({BackgroundTransparency = 1}, OptionSearchInfo)
                    OptionItems["Check"]:Tween({ImageTransparency = 1}, OptionSearchInfo)
                    if OptionItems["RowBg"] then
                        OptionItems["RowBg"]:Tween({BackgroundTransparency = 1}, OptionSearchInfo)
                    end
                end
            else
                Button:Tween({Size = UDim2.new(1, 0, 0, 0)}, OptionSearchInfo)
                OptionItems["Text"]:Tween({TextTransparency = 1}, OptionSearchInfo)
                OptionItems["IndicatorOutline"]:Tween({BackgroundTransparency = 1}, OptionSearchInfo)
                if OptionItems["IndStroke"] then
                    OptionItems["IndStroke"]:Tween({Transparency = 1}, OptionSearchInfo)
                end
                OptionItems["Inline"]:Tween({BackgroundTransparency = 1}, OptionSearchInfo)
                OptionItems["Check"]:Tween({ImageTransparency = 1}, OptionSearchInfo)
                if OptionItems["RowBg"] then
                    OptionItems["RowBg"]:Tween({BackgroundTransparency = 1}, OptionSearchInfo)
                end
            end
        end

        local SearchOptions = function(Options, Query, Holder)
            Query = string.lower(tostring(Query or ""))

            for _, OptionData in Options do
                local Matches = Query == "" or string.find(string.lower(OptionData.Name), Query, 1, true) ~= nil
                OptionData:SetSearchVisible(Matches)
            end

            if Holder then
                Holder:Tween({CanvasPosition = Vector2.new(0, 0)}, OptionSearchInfo)
            end
        end

        Library.Dropdown = function(Self, Params)
            Params = Params or { }

            local Dropdown = {
                Name = Params.Name or Params.name or "Dropdown",
                OptionItems = Params.Items or Params.items or { },
                Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
                Default = Params.Default or Params.default or "",
                Callback = Params.Callback or Params.callback or function() end,
                Multi = Params.Multi or Params.multi or false,
                MaxSize = Params.MaxSize or Params.maxsize or 172,

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,

                Value = { },
                Options = { },
                IsOpen = false,
                Items = { }
            }

            local Parent 

            if Params.Parent then 
                Parent = Params.Parent
            else
                Parent = Dropdown.Section.Items["Content"]
            end

            local Items = { } do 
                Items["Dropdown"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Parent.Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 54),
                    BorderSizePixel = 0
                })
                
                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Dropdown"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Dropdown.Name,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Text'})
                
                Items["RealDropdown"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Dropdown"].Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    AutoButtonColor = false,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                    Size = UDim2.new(1, 0, 0, 32),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({BackgroundColor3 = 'Background'})
                Library:AddSurfaceSheen(Items["RealDropdown"].Instance)

                Items["RealDropdownOutline"] = Items["RealDropdown"]
                
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["RealDropdown"].Instance,
                    CornerRadius = UDim.new(0, 8)
                })

                Items["DropStroke"] = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["RealDropdown"].Instance,
                    Color = Library.Theme["Outline"],
                    Thickness = 1,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                
                Items["Value"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontRegular,
                    TextSize = Library.FontSize - 1,
                    Parent = Items["RealDropdown"].Instance,
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = "...",
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 10, 0.5, 0),
                    Size = UDim2.new(1, -34, 1, 0),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.AtEnd,
                    BorderSizePixel = 0
                }):AddToTheme({TextColor3 = 'Inactive Text'})
                
                Items["Icon"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontBold,
                    TextSize = Library.FontSize,
                    Parent = Items["RealDropdown"].Instance,
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = "▾",
                    AnchorPoint = Vector2.new(1, 0.5),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(1, -10, 0.5, 0),
                    Size = UDim2.new(0, 16, 0, 16),
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    BorderSizePixel = 0
                }):AddToTheme({TextColor3 = 'Inactive Text'})          
                
                Items["OptionHolder"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Library.Holder.Instance,
                    TextColor3 = Color3.fromRGB(0, 0, 0),
                    Text = "",
                    Visible = false,
                    AutoButtonColor = false,
                    Position = UDim2.new(0.719742476940155, 0, 0.1462799459695816, 0),
                    Size = UDim2.new(0, 241, 0, 172),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Inline"]
                }):AddToTheme({BackgroundColor3 = 'Inline'})

                Library:AddShadow(Items["OptionHolder"].Instance, 10, Library.ZIndexOrder.OptionHolder - 1)
                Library:AddAccentShimmer(Items["OptionHolder"].Instance, Library.ZIndexOrder.OptionHolder + 1)
                Library:AddSurfaceSheen(Items["OptionHolder"].Instance)
                
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["OptionHolder"].Instance,
                    CornerRadius = UDim.new(0, 10)
                })
                
                local OptionHolderStroke = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["OptionHolder"].Instance,
                    Color = Library.Theme["Outline"],
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                Library:AddStrokeGradient(OptionHolderStroke.Instance)

                Items["SearchBox"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["OptionHolder"].Instance,
                    Position = UDim2.new(0, 8, 0, 8),
                    Size = UDim2.new(1, -16, 0, 28),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({BackgroundColor3 = 'Background'})
                Library:Create("UICorner", { Name = "\0", Parent = Items["SearchBox"].Instance, CornerRadius = UDim.new(0, 7) })
                Items["SearchStroke"] = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["SearchBox"].Instance,
                    Color = Library.Theme["Outline"],
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})

                Items["SearchIcon"] = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = Items["SearchBox"].Instance,
                    ImageColor3 = Library.Theme["Inactive Text"],
                    AnchorPoint = Vector2.new(0, 0.5),
                    Image = "rbxassetid://132783180980031",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 8, 0.5, 0),
                    Size = UDim2.new(0, 13, 0, 13),
                    BorderSizePixel = 0
                }):AddToTheme({ImageColor3 = 'Inactive Text'})
                
                Items["Search"] = Library:Create("TextBox", {
                    Name = "\0",
                    FontFace = Library.FontRegular,
                    TextSize = Library.FontSize - 1,
                    Parent = Items["SearchBox"].Instance,
                    TextWrapped = false,
                    ClipsDescendants = true,
                    PlaceholderColor3 = Library.Theme["Inactive Text"],
                    PlaceholderText = "Search...",
                    Size = UDim2.new(1, -32, 1, 0),
                    TextColor3 = Library.Theme["Text"],
                    Text = "",
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Position = UDim2.new(0, 26, 0, 0),
                    ClearTextOnFocus = false,
                    BorderSizePixel = 0
                }):AddToTheme({TextColor3 = 'Text'})

                Items["Search"]:Connect("Focused", function()
                    Items["SearchStroke"]:Tween({Color = Library.Theme["Accent"]})
                    Items["SearchIcon"]:Tween({ImageColor3 = Library.Theme["Accent"]})
                end)

                Items["Search"]:Connect("FocusLost", function()
                    Items["SearchStroke"]:Tween({Color = Library.Theme["Outline"]})
                    Items["SearchIcon"]:Tween({ImageColor3 = Library.Theme["Inactive Text"]})
                end)

                Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["OptionHolder"].Instance,
                    Position = UDim2.new(0, 0, 0, 42),
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({BackgroundColor3 = 'Outline'})
                
                Items["Holder"] = Library:Create("ScrollingFrame", {
                    Name = "\0",
                    Parent = Items["OptionHolder"].Instance,
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    BorderSizePixel = 0,
                    CanvasSize = UDim2.new(0, 0, 0, 0),
                    ScrollBarImageColor3 = Library.Theme["Accent"],
                    MidImage = "rbxassetid://103256802537537",
                    ScrollBarThickness = 2,
                    Size = UDim2.new(1, -12, 1, -50),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 6, 0, 46),
                    BottomImage = "rbxassetid://103256802537537",
                    TopImage = "rbxassetid://103256802537537"
                }):AddToTheme({ScrollBarImageColor3 = 'Accent'})
                
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Holder"].Instance,
                    PaddingRight = UDim.new(0, 4),
                    PaddingBottom = UDim.new(0, 2)
                })
                
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Holder"].Instance,
                    Padding = UDim.new(0, 0),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })                

                Dropdown.Items = Items 
            end

            Items["RealDropdown"]:OnHover(function()
                Items["RealDropdown"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]})
                if not Dropdown.IsOpen then
                    Items["DropStroke"]:Tween({Color = Library.Theme["Accent"]})
                end
            end, function()
                Items["RealDropdown"]:Tween({BackgroundColor3 = Library.Theme.Background})
                if not Dropdown.IsOpen then
                    Items["DropStroke"]:Tween({Color = Library.Theme.Outline})
                end
            end)

            function Dropdown:Set(Value)
                if Dropdown.Multi then 
                    if type(Value) ~= "table" then 
                        return
                    end

                    Dropdown.Value = Value

                    for Index, Value in Value do
                        local OptionData = Dropdown.Options[Value]
                         
                        if not OptionData then
                            continue
                        end

                        OptionData.IsSelected = true 
                        OptionData:ToggleState("Active")
                    end

                    Flags[Dropdown.Flag] = Value
                    local HasMulti = #Value > 0
                    Items["Value"].Instance.Text = HasMulti and table.concat(Value, ", ") or "..."
                    Items["Value"]:ChangeItemTheme({TextColor3 = HasMulti and "Text" or "Inactive Text"})
                    Items["Value"].Instance.TextColor3 = Library.Theme[HasMulti and "Text" or "Inactive Text"]
                else
                    if not Dropdown.Options[Value] then
                        return
                    end

                    local OptionData = Dropdown.Options[Value]

                    Dropdown.Value = Value

                    for Index, Value in Dropdown.Options do
                        if Value ~= OptionData then
                            Value.IsSelected = false 
                            Value:ToggleState("Inactive")
                        else
                            Value.IsSelected = true 
                            Value:ToggleState("Active")
                        end
                    end

                    Flags[Dropdown.Flag] = Value
                    Items["Value"].Instance.Text = Value
                    Items["Value"]:ChangeItemTheme({TextColor3 = "Text"})
                    Items["Value"].Instance.TextColor3 = Library.Theme["Text"]
                end

                Library:SafeCall(Dropdown.Callback, Dropdown.Value)
            end

            function Dropdown:Add(Value)
                local IsMulti = Dropdown.Multi == true
                local OptionItems = { } do 
                    OptionItems["Toggle"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["Holder"].Instance,
                        TextColor3 = Color3.fromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        BackgroundTransparency = 1,
                        ClipsDescendants = true,
                        Size = UDim2.new(1, 0, 0, OptionSlot),
                        BorderSizePixel = 0
                    })

                    OptionItems["RowBg"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = OptionItems["Toggle"].Instance,
                        Size = UDim2.new(1, 0, 0, OptionHeight),
                        BackgroundColor3 = Library.Theme["Tab"],
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0
                    }):AddToTheme({BackgroundColor3 = 'Tab'})
                    Library:Create("UICorner", { Name = "\0", Parent = OptionItems["RowBg"].Instance, CornerRadius = UDim.new(0, 6) })
                    
                    OptionItems["Text"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.FontRegular,
                        TextSize = Library.FontSize - 1,
                        Parent = OptionItems["Toggle"].Instance,
                        TextColor3 = Library.Theme["Inactive Text"],
                        Text = Value,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, IsMulti and 28 or 14, 0, OptionHeight / 2),
                        Size = UDim2.new(1, IsMulti and -34 or -36, 0, OptionHeight),
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        BackgroundTransparency = 1,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        BorderSizePixel = 0
                    }):AddToTheme({TextColor3 = 'Inactive Text'})
                    
                    OptionItems["IndicatorOutline"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = OptionItems["Toggle"].Instance,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, IsMulti and 6 or 5, 0, OptionHeight / 2),
                        Size = IsMulti and UDim2.new(0, 15, 0, 15) or UDim2.new(0, 3, 0, 14),
                        BackgroundTransparency = IsMulti and 0 or 1,
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Background"]
                    }):AddToTheme({BackgroundColor3 = 'Background'})

                    OptionItems["Indicator"] = OptionItems["IndicatorOutline"]
                    
                    Library:Create("UICorner", {
                        Name = "\0",
                        Parent = OptionItems["IndicatorOutline"].Instance,
                        CornerRadius = IsMulti and UDim.new(0, 4) or UDim.new(1, 0)
                    })

                    OptionItems["IndStroke"] = Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = OptionItems["IndicatorOutline"].Instance,
                        Color = Library.Theme["Outline"],
                        Transparency = IsMulti and 0 or 1,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    }):AddToTheme({Color = 'Outline'})
                    
                    OptionItems["Inline"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = OptionItems["IndicatorOutline"].Instance,
                        Size = UDim2.new(1, 0, 1, 0),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Accent"]
                    }):AddToTheme({BackgroundColor3 = 'Accent'})
                    
                    Library:Create("UICorner", {
                        Name = "\0",
                        Parent = OptionItems["Inline"].Instance,
                        CornerRadius = IsMulti and UDim.new(0, 4) or UDim.new(1, 0)
                    })
                    
                    OptionItems["Check"] = Library:Create("ImageLabel", {
                        Name = "\0",
                        Parent = IsMulti and OptionItems["Inline"].Instance or OptionItems["Toggle"].Instance,
                        ImageColor3 = IsMulti and Library:GetContrastColor(Library.Theme["Accent"]) or Library.Theme["Accent"],
                        ImageTransparency = 1,
                        AnchorPoint = IsMulti and Vector2.new(0.5, 0.5) or Vector2.new(1, 0.5),
                        Image = "rbxassetid://133055463536692",
                        BackgroundTransparency = 1,
                        Position = IsMulti and UDim2.new(0.5, 0, 0.5, 0) or UDim2.new(1, -8, 0, OptionHeight / 2),
                        Size = UDim2.new(0, 10, 0, 10),
                        BorderSizePixel = 0
                    }):AddToTheme({ImageColor3 = IsMulti and (function() return Library:GetContrastColor(Library.Theme["Accent"]) end) or 'Accent'})
                end

                local OptionData = {
                    Button = OptionItems["Toggle"],
                    Text = OptionItems["Text"],
                    Name = Value,
                    IsSelected = false,
                    IsMulti = IsMulti,
                    SearchVisible = true
                }

                OptionItems["Toggle"]:OnHover(function()
                    if not Dropdown.IsOpen then return end
                    OptionItems["RowBg"]:Tween({BackgroundTransparency = OptionData.IsSelected and 0.35 or 0.55})
                    if not OptionData.IsSelected then
                        OptionItems["Text"]:Tween({TextColor3 = Library.Theme.Text})
                    end
                end, function()
                    if not Dropdown.IsOpen then return end
                    OptionItems["RowBg"]:Tween({BackgroundTransparency = OptionData.IsSelected and 0.45 or 1})
                    if not OptionData.IsSelected then
                        OptionItems["Text"]:Tween({TextColor3 = Library.Theme["Inactive Text"]})
                    end
                end)
                
                function OptionData:ToggleState(State)
                    if State == "Active" then 
                        OptionItems["Text"]:ChangeItemTheme({TextColor3 = "Text"})
                        OptionItems["IndStroke"]:ChangeItemTheme({Color = "Accent"})

                        if OptionData.SearchVisible then
                            OptionItems["Text"]:Tween({TextColor3 = Library.Theme.Text})
                            if IsMulti then
                                OptionItems["IndStroke"]:Tween({Color = Library.Theme.Accent})
                            end
                            OptionItems["Inline"]:Tween({BackgroundTransparency = 0})
                            OptionItems["Check"]:Tween({ImageTransparency = 0})
                            OptionItems["RowBg"]:Tween({BackgroundTransparency = 0.45})
                        else
                            OptionItems["Text"].Instance.TextColor3 = Library.Theme.Text
                            if IsMulti then
                                OptionItems["IndStroke"].Instance.Color = Library.Theme.Accent
                            end
                            OptionItems["Inline"].Instance.BackgroundTransparency = 0
                        end
                    else
                        OptionItems["Text"]:ChangeItemTheme({TextColor3 = "Inactive Text"})
                        OptionItems["IndStroke"]:ChangeItemTheme({Color = "Outline"})

                        if OptionData.SearchVisible then
                            OptionItems["Text"]:Tween({TextColor3 = Library.Theme["Inactive Text"]})
                            if IsMulti then
                                OptionItems["IndStroke"]:Tween({Color = Library.Theme.Outline})
                            end
                            OptionItems["Inline"]:Tween({BackgroundTransparency = 1})
                            OptionItems["Check"]:Tween({ImageTransparency = 1})
                            OptionItems["RowBg"]:Tween({BackgroundTransparency = 1})
                        else
                            OptionItems["Text"].Instance.TextColor3 = Library.Theme["Inactive Text"]
                            if IsMulti then
                                OptionItems["IndStroke"].Instance.Color = Library.Theme.Outline
                            end
                            OptionItems["Inline"].Instance.BackgroundTransparency = 1
                        end
                    end
                end

                function OptionData:SetSearchVisible(Visible)
                    SetOptionSearchVisible(OptionData, OptionItems, Visible)
                end

                function OptionData:Set()
                    if not Dropdown.IsOpen then return end 

                    OptionData.IsSelected = not OptionData.IsSelected

                    if Dropdown.Multi then 
                        local Index = table.find(Dropdown.Value, OptionData.Name)

                        if Index then 
                            table.remove(Dropdown.Value, Index)
                        else
                            table.insert(Dropdown.Value, OptionData.Name)
                        end

                        OptionData:ToggleState(Index and "Inactive" or "Active")

                        Flags[Dropdown.Flag] = Dropdown.Value

                        local HasMulti = #Dropdown.Value > 0
                        local TextFormat = HasMulti and table.concat(Dropdown.Value, ", ") or "..."
                        Items["Value"].Instance.Text = TextFormat
                        Items["Value"]:ChangeItemTheme({TextColor3 = HasMulti and "Text" or "Inactive Text"})
                        Items["Value"].Instance.TextColor3 = Library.Theme[HasMulti and "Text" or "Inactive Text"]
                    else
                        if OptionData.IsSelected then 
                            Dropdown.Value = OptionData.Name
                            Flags[Dropdown.Flag] = OptionData.Name

                            OptionData.IsSelected = true
                            OptionData:ToggleState("Active")

                            for Index, Value in Dropdown.Options do 
                                if Value ~= OptionData then
                                    Value.IsSelected = false 
                                    Value:ToggleState("Inactive")
                                end
                            end

                            Items["Value"].Instance.Text = OptionData.Name
                            Items["Value"]:ChangeItemTheme({TextColor3 = "Text"})
                            Items["Value"].Instance.TextColor3 = Library.Theme["Text"]
                        else
                            Dropdown.Value = nil
                            Flags[Dropdown.Flag] = nil

                            OptionData.IsSelected = false
                            OptionData:ToggleState("Inactive")

                            Items["Value"].Instance.Text = "..."
                            Items["Value"]:ChangeItemTheme({TextColor3 = "Inactive Text"})
                            Items["Value"].Instance.TextColor3 = Library.Theme["Inactive Text"]
                        end
                    end

                    Library:SafeCall(Dropdown.Callback, Dropdown.Value)
                end

                OptionData.Button:Connect("MouseButton1Down", function()
                    OptionData:Set()
                end)

                Dropdown.Options[OptionData.Name] = OptionData
                return OptionData
            end

            local function ComputeDropdownHeight(OnlyVisible)
                local Count = 0
                for _, OptionData in Dropdown.Options do
                    if not OnlyVisible or OptionData.SearchVisible then
                        Count += 1
                    end
                end
                local HeaderHeight = 52
                return math.clamp(HeaderHeight + math.max(1, Count) * OptionSlot, HeaderHeight + OptionSlot, Dropdown.MaxSize)
            end

            function Dropdown:Search(Query)
                SearchOptions(Dropdown.Options, Query, Items["Holder"])

                if not Dropdown.IsOpen then
                    return
                end

                Query = string.lower(tostring(Query or ""))
                local Scale = Library:GetScreenScale()
                local Width = math.round(Items["RealDropdown"].Instance.AbsoluteSize.X / Scale)
                local TargetHeight = ComputeDropdownHeight(Query ~= "")

                Items["Holder"]:Tween({ScrollBarImageTransparency = Query ~= "" and 1 or 0}, OptionSearchInfo)
                Items["OptionHolder"]:Tween({Size = UDim2.new(0, Width, 0, TargetHeight)}, OptionSearchInfo)
            end

            function Dropdown:Remove(Option)
                if Dropdown.Options[Option] then
                    Dropdown.Options[Option].Button.Instance:Destroy()
                    Dropdown.Options[Option] = nil
                end
            end

            function Dropdown:Refresh(List)
                for Index, Value in Dropdown.Options do 
                    Dropdown:Remove(Value.Name)
                end

                for Index, Value in List do 
                    Dropdown:Add(Value)
                end

                Dropdown:Search(Items["Search"].Instance.Text)
            end

            function Dropdown:SetText(Text)
                Items["Text"].Instance.Text = tostring(Text)
            end

            function Dropdown:SetVisibility(Bool)
                Items["Dropdown"].Instance.Visible = Bool 
            end

            local Debounce = false 
            local OptionHolder = Items["OptionHolder"].Instance
            local RealDropdown = Items["RealDropdown"].Instance

            local IsSettings = Dropdown.Section and Dropdown.Section.IsSettings

            function Dropdown:SetOpen(Bool)
                if Debounce then 
                    return 
                end

                Dropdown.IsOpen = Bool

                Debounce = true 

                local Scale = Library:GetScreenScale()
                local PopupW = math.round(RealDropdown.AbsoluteSize.X / Scale)
                local PopupH = ComputeDropdownHeight(false)
                local TargetPos, Flipped = Library:PopupPosition(RealDropdown, OptionHolder, 6, PopupW, PopupH)
                local SlideDelta = Flipped and 8 or -8
                
                if Dropdown.IsOpen then 
                    OptionHolder.Position = UDim2.fromOffset(TargetPos.X.Offset, TargetPos.Y.Offset + SlideDelta)
                    OptionHolder.Size = UDim2.new(0, PopupW, 0, PopupH)
                    
                    OptionHolder.Parent = Library.Holder.Instance
                    Items["OptionHolder"]:Tween({Position = TargetPos})
                    Items["Icon"]:Tween({Rotation = 180, TextColor3 = Library.Theme["Accent"]})
                    Items["DropStroke"]:ChangeItemTheme({Color = "Accent"})
                    Items["DropStroke"]:Tween({Color = Library.Theme["Accent"]})
                    
                    Items["OptionHolder"]:FadeDescendants(true, function()
                        Debounce = false 
                    end)

                    Library:RegisterOpenFrame(Dropdown, {
                        HoverItems = { Items["OptionHolder"], Items["RealDropdown"] },
                        AnchorInstance = RealDropdown,
                        PopupInstance = OptionHolder,
                    })
                else
                    Items["OptionHolder"]:Tween({Position = UDim2.fromOffset(TargetPos.X.Offset, TargetPos.Y.Offset + SlideDelta)})
                    Items["Icon"]:Tween({Rotation = 0, TextColor3 = Library.Theme["Inactive Text"]})
                    Items["DropStroke"]:ChangeItemTheme({Color = "Outline"})
                    Items["DropStroke"]:Tween({Color = Library.Theme["Outline"]})
                    Items["OptionHolder"]:FadeDescendants(false, function()
                        OptionHolder.Parent = Library.UnusedHolder.Instance
                        Items["Search"].Instance.Text = ""
                        Dropdown:Search("")
                        Debounce = false
                    end)

                    Library:CloseOpenFrameChildren(Dropdown)
                    Library:UnregisterOpenFrame(Dropdown)
                end

                local BaseZ = Dropdown.IsOpen and (not Params.Parent and Library.ZIndexOrder.OptionHolder or Library.ZIndexOrder.OptionHolder + 6) or 1
                local Descendants = OptionHolder:GetDescendants()
                table.insert(Descendants, OptionHolder)

                for Index, Value in Descendants do 
                    if Value.ClassName:find("UI") then
                        continue
                    end

                    if Value:GetAttribute("EXT_Shadow") then
                        Value.ZIndex = math.max(0, BaseZ - 1)
                    else
                        Value.ZIndex = BaseZ
                    end
                end
            end

            Items["OptionHolder"]:VisibleCheck()

            Library:RegisterOpenFrameTrigger(Items["RealDropdown"])

            Library:Connect(Items["Search"].Instance:GetPropertyChangedSignal("Text"), function()
                Dropdown:Search(Items["Search"].Instance.Text)
            end)

            Items["RealDropdown"]:Connect("MouseButton1Down", function()
                Dropdown:SetOpen(not Dropdown.IsOpen)
            end)

            for Index, Value in Dropdown.OptionItems do 
                Dropdown:Add(Value)
            end

            Dropdown:Set(Dropdown.Default)

            SetFlags[Dropdown.Flag] = function(Value)
                Dropdown:Set(Value)
            end

            return setmetatable(Dropdown, Library)
        end

        Library.Label = function(Self, Params)
            Params = Params or { }

            local Label = {
                Name = Params.Name or Params.name or "Label",

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,

                Items = { }
            }

            local Parent 

            if Params.Parent then 
                Parent = Params.Parent
            else
                Parent = Label.Section.Items["Content"]
            end

            local Items = { } do 
                Items["Label"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Parent.Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 24),
                    BorderSizePixel = 0
                })
                
                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Label"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Label.Name,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 0, 0.5, 0),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Text'})
                
                Items["SubElements"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Label"].Instance,
                    AnchorPoint = Vector2.new(1, 0),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(1, 0, 0, 0),
                    Size = UDim2.new(0, 0, 1, 0),
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.X
                })
                
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["SubElements"].Instance,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    FillDirection = Enum.FillDirection.Horizontal,
                    Padding = UDim.new(0, 6),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })          

                Label.Items = Items 
            end

            function Label:SetVisibility(Bool)
                Items["Label"].Instance.Visible = Bool 
            end

            function Label:SetText(Text)
                Items["Text"].Instance.Text = tostring(Text)
            end

            function Label:Colorpicker(Data)
                Data = Data or { }

                local Colorpicker = {
                    Flag = Data.Flag or Data.flag or (Data.Name or Data.name or Label.Name),
                    Default = Data.Default or Data.default or Color3.fromRGB(255, 255, 255),
                    Callback = Data.Callback or Data.callback or function() end,
                    Alpha = Data.Alpha or Data.alpha or 0,

                    Window = Label.Window,
                    Page = Label.Page,
                    Section = Label.Section,
                }

                local NewColorpicker, ColorpickerItems = Library:CreateColorpicker({
                    Parent = Items["SubElements"],
                    Page = Colorpicker.Page,
                    Section = Colorpicker.Section,
                    Flag = Colorpicker.Flag,
                    Default = Colorpicker.Default,
                    Callback = Colorpicker.Callback,
                    Alpha = Colorpicker.Alpha
                })

                return NewColorpicker
            end

            function Label:Keybind(Data)
                Data = Data or { }

                local Keybind = {
                    Name = Data.Name or Data.name or Label.Name,
                    Flag = Data.Flag or Data.flag or (Data.Name or Data.name or Label.Name),
                    Default = Data.Default or Data.default or Enum.KeyCode.E,
                    Callback = Data.Callback or Data.callback or function() end,
                    Mode = Data.Mode or Data.mode or "Toggle",

                    Window = Label.Window,
                    Page = Label.Page,
                    Section = Label.Section,
                }

                local NewKeybind, KeybindItems = Library:CreateKeybind({
                    Parent = Items["SubElements"],
                    Name = Keybind.Name,
                    Page = Keybind.Page,
                    Section = Keybind.Section,
                    Flag = Keybind.Flag,
                    Default = Keybind.Default,
                    Mode = Keybind.Mode,
                    Callback = Keybind.Callback
                })

                return NewKeybind
            end

            Label:SetText(Label.Name)

            return setmetatable(Label, Library)
        end

        Library.Textbox = function(Self, Params)
            Params = Params or { }

            local Textbox = {
                Name = Params.Name or Params.name or "Textbox",
                Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
                Default = Params.Default or Params.default or "",
                Callback = Params.Callback or Params.callback or function() end,
                Finished = Params.Finished or Params.finished or false,
                Placeholder = Params.Placeholder or Params.placeholder or "",
                Numeric = Params.Numeric or Params.numeric or false,

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,
                Value = "",

                Items = { },
            }

            local Parent 

            if Params.Parent then 
                Parent = Params.Parent
            else
                Parent = Textbox.Section.Items["Content"]
            end

            local Items = { } do 
                Items["Textbox"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Parent.Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 54),
                    BorderSizePixel = 0
                })
                
                Items["Text"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.Font,
                    TextSize = Library.FontSize,
                    Parent = Items["Textbox"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Textbox.Name,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Text'})
                
                Items["Background"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Textbox"].Instance,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                    Size = UDim2.new(1, 0, 0, 32),
                    ClipsDescendants = true,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({BackgroundColor3 = 'Background'})
                Library:AddSurfaceSheen(Items["Background"].Instance)

                Items["BackgroundOutline"] = Items["Background"]
                
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    CornerRadius = UDim.new(0, 8)
                })

                Items["Stroke"] = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Background"].Instance,
                    Color = Library.Theme["Outline"],
                    Thickness = 1,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                
                Items["Input"] = Library:Create("TextBox", {
                    Name = "\0",
                    FontFace = Library.FontRegular,
                    TextSize = Library.FontSize - 1,
                    Parent = Items["Background"].Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    PlaceholderColor3 = Library.Theme["Inactive Text"],
                    PlaceholderText = Textbox.Placeholder,
                    Size = UDim2.new(1, -20, 1, 0),
                    TextColor3 = Library.Theme["Text"],
                    Text = "",
                    Position = UDim2.new(0, 10, 0.5, 0),
                    CursorPosition = -1,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    ClearTextOnFocus = false
                }):AddToTheme({TextColor3 = 'Text'})                

                Textbox.Items = Items
            end

            Items["Background"]:OnHover(function()
                if Items["Input"].Instance:IsFocused() then return end
                Items["Background"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]})
                Items["Stroke"]:Tween({Color = Library.Theme["Inactive Text"]})
            end, function()
                if Items["Input"].Instance:IsFocused() then return end
                Items["Background"]:Tween({BackgroundColor3 = Library.Theme.Background})
                Items["Stroke"]:Tween({Color = Library.Theme["Outline"]})
            end)

            function Textbox:SetVisibility(Bool)
                Items["Textbox"].Instance.Visible = Bool
            end

            function Textbox:SetText(Text)
                Items["Text"].Instance.Text = tostring(Text)
            end

            function Textbox:Set(Value)
                if Textbox.Numeric then
                    if (not tonumber(Value)) and string.len(tostring(Value)) > 0 then
                        Value = Textbox.Value
                    end
                end

                Textbox.Value = Value
                Items["Input"].Instance.Text = Value
                Flags[Textbox.Flag] = Value

                Library:SafeCall(Textbox.Callback, Value)
            end

            Items["Input"]:Connect("Focused", function()
                Items["Stroke"]:ChangeItemTheme({Color = "Accent"})
                Items["Stroke"]:Tween({Color = Library.Theme["Accent"]})
                Items["Background"]:Tween({BackgroundColor3 = Library.Theme["Hovered Element"]})
            end)

            Items["Input"]:Connect("FocusLost", function(PressedEnterQuestionMark)
                if Textbox.Finished then
                    if PressedEnterQuestionMark then
                        Textbox:Set(Items["Input"].Instance.Text)
                    end
                end

                Items["Stroke"]:ChangeItemTheme({Color = "Outline"})
                Items["Stroke"]:Tween({Color = Library.Theme["Outline"]})
                Items["Background"]:Tween({BackgroundColor3 = Library.Theme["Background"]})
            end)

            if not Textbox.Finished then
                Library:Connect(Items["Input"].Instance:GetPropertyChangedSignal("Text"), function()
                    Textbox:Set(Items["Input"].Instance.Text)
                end)
            end

            Textbox:Set(Textbox.Default)

            SetFlags[Textbox.Flag] = function(Value)
                Textbox:Set(Value)
            end
            
            return setmetatable(Textbox, Library)
        end

        Library.Divider = function(Self)
            local Items = { } do 
                Items["Divider"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Self.Items.Content.Instance,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 12),
                    BorderSizePixel = 0
                })
                
                Items["RealDivider"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Divider"].Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 0, 0.5, 0),
                    Size = UDim2.new(1, 0, 0, 1),
                    BackgroundTransparency = 0.25,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({BackgroundColor3 = 'Outline'})

                Library:Create("UIGradient", {
                    Name = "\0",
                    Parent = Items["RealDivider"].Instance,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(0.15, 0.25),
                        NumberSequenceKeypoint.new(0.85, 0.25),
                        NumberSequenceKeypoint.new(1, 1)
                    })
                })
            end
            
            return Items
        end

        Library.ListBox = function(Self, Params)
            Params = Params or { }

            local List = {
                Name = Params.Name or Params.name or "ListBox",
                OptionItems = Params.Items or Params.items or { },
                Flag = Params.Flag or Params.flag or (Params.Name or Params.name),
                Default = Params.Default or Params.default or "",
                Callback = Params.Callback or Params.callback or function() end,
                Multi = Params.Multi or Params.multi or false,
                Height = Params.Height or Params.height or Params.MaxSize or Params.maxsize or 225,

                Window = Self.Window,
                Page = Self.Page,
                Section = Self,

                Value = { },
                Options = { },
                Items = { }
            }

            local Parent 

            if Params.Parent then 
                Parent = Params.Parent
            else
                Parent = List.Section.Items["Content"]
            end

            local Items = { } do 
                Items["List"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Parent.Instance,
                    BackgroundColor3 = Library.Theme["Background"],
                    Size = UDim2.new(1, 0, 0, List.Height),
                    ClipsDescendants = true,
                    BorderSizePixel = 0
                }):AddToTheme({BackgroundColor3 = 'Background'})
                Library:AddSurfaceSheen(Items["List"].Instance)

                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["List"].Instance,
                    CornerRadius = UDim.new(0, 9)
                })

                Items["ListStroke"] = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["List"].Instance,
                    Color = Library.Theme["Outline"],
                    Thickness = 1,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})

                Items["TopInline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["List"].Instance,
                    Size = UDim2.new(1, 0, 0, 36),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Tab"]
                }):AddToTheme({BackgroundColor3 = 'Tab'})
                Library:AddSurfaceSheen(Items["TopInline"].Instance)

                Items["TopOutline"] = Items["TopInline"]
                
                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["TopInline"].Instance,
                    TopLeftRadius = UDim.new(0, 9),
                    TopRightRadius = UDim.new(0, 9),
                    BottomRightRadius = UDim.new(0, 0),
                    BottomLeftRadius = UDim.new(0, 0)
                })

                Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["TopInline"].Instance,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({BackgroundColor3 = 'Outline'})
                
                Items["Icon"] = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = Items["TopInline"].Instance,
                    ImageColor3 = Library.Theme["Inactive Text"],
                    AnchorPoint = Vector2.new(0, 0.5),
                    Image = "rbxassetid://132783180980031",
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 10, 0.5, 0),
                    Size = UDim2.new(0, 14, 0, 14),
                    BorderSizePixel = 0
                }):AddToTheme({ImageColor3 = 'Inactive Text'})
                
                Items["Input"] = Library:Create("TextBox", {
                    Name = "\0",
                    FontFace = Library.FontRegular,
                    TextSize = Library.FontSize - 1,
                    Parent = Items["TopInline"].Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    PlaceholderColor3 = Library.Theme["Inactive Text"],
                    PlaceholderText = "Search...",
                    TextColor3 = Library.Theme["Text"],
                    Text = "",
                    Position = UDim2.new(0, 30, 0.5, 0),
                    Size = UDim2.new(1, -40, 1, 0),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    ClearTextOnFocus = false,
                    ClipsDescendants = true
                }):AddToTheme({TextColor3 = 'Text'})

                Items["Input"]:Connect("Focused", function()
                    Items["ListStroke"]:ChangeItemTheme({Color = "Accent"})
                    Items["ListStroke"]:Tween({Color = Library.Theme["Accent"]})
                    Items["Icon"]:Tween({ImageColor3 = Library.Theme["Accent"]})
                end)

                Items["Input"]:Connect("FocusLost", function()
                    Items["ListStroke"]:ChangeItemTheme({Color = "Outline"})
                    Items["ListStroke"]:Tween({Color = Library.Theme["Outline"]})
                    Items["Icon"]:Tween({ImageColor3 = Library.Theme["Inactive Text"]})
                end)
                
                Items["Inline"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["List"].Instance,
                    Position = UDim2.new(0, 0, 0, 36),
                    Size = UDim2.new(1, 0, 1, -36),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0
                })

                Items["InlineOutline"] = Items["Inline"]
                
                Items["Holder"] = Library:Create("ScrollingFrame", {
                    Name = "\0",
                    Parent = Items["Inline"].Instance,
                    Active = true,
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    BorderSizePixel = 0,
                    CanvasSize = UDim2.new(0, 0, 0, 0),
                    ScrollBarImageColor3 = Library.Theme["Accent"],
                    MidImage = "rbxassetid://103256802537537",
                    ScrollBarThickness = 2,
                    Size = UDim2.new(1, -12, 1, -12),
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 6, 0, 6),
                    BottomImage = "rbxassetid://103256802537537",
                    TopImage = "rbxassetid://103256802537537"
                }):AddToTheme({ScrollBarImageColor3 = 'Accent'})

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Holder"].Instance,
                    PaddingRight = UDim.new(0, 4)
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Holder"].Instance,
                    Padding = UDim.new(0, 0),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                List.Items = Items 
            end

            local UpdateSearchBarSize = function() end

            function List:Set(Value)
                if List.Multi then 
                    if type(Value) ~= "table" then 
                        return
                    end

                    List.Value = Value

                    for Index, Value in Value do
                        local OptionData = List.Options[Value]
                         
                        if not OptionData then
                            continue
                        end

                        OptionData.IsSelected = true 
                        OptionData:ToggleState("Active")
                    end

                    Flags[List.Flag] = Value
                else
                    if not List.Options[Value] then
                        return
                    end

                    local OptionData = List.Options[Value]

                    List.Value = Value

                    for Index, Value in List.Options do
                        if Value ~= OptionData then
                            Value.IsSelected = false 
                            Value:ToggleState("Inactive")
                        else
                            Value.IsSelected = true 
                            Value:ToggleState("Active")
                        end
                    end

                    Flags[List.Flag] = Value
                end

                Library:SafeCall(List.Callback, List.Value)
            end

            function List:Add(Value)
                local IsMulti = List.Multi == true
                local OptionItems = { } do 
                    OptionItems["Toggle"] = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = Library.FontSize,
                        Parent = Items["Holder"].Instance,
                        TextColor3 = Color3.fromRGB(0, 0, 0),
                        Text = "",
                        AutoButtonColor = false,
                        BackgroundTransparency = 1,
                        ClipsDescendants = true,
                        Size = UDim2.new(1, 0, 0, OptionSlot),
                        BorderSizePixel = 0
                    })

                    OptionItems["RowBg"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = OptionItems["Toggle"].Instance,
                        Size = UDim2.new(1, 0, 0, OptionHeight),
                        BackgroundColor3 = Library.Theme["Tab"],
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0
                    }):AddToTheme({BackgroundColor3 = 'Tab'})
                    Library:Create("UICorner", { Name = "\0", Parent = OptionItems["RowBg"].Instance, CornerRadius = UDim.new(0, 6) })
                    
                    OptionItems["Text"] = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.FontRegular,
                        TextSize = Library.FontSize - 1,
                        Parent = OptionItems["Toggle"].Instance,
                        TextColor3 = Library.Theme["Inactive Text"],
                        Text = Value,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, IsMulti and 28 or 14, 0, OptionHeight / 2),
                        Size = UDim2.new(1, IsMulti and -34 or -36, 0, OptionHeight),
                        TextTruncate = Enum.TextTruncate.AtEnd,
                        BackgroundTransparency = 1,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        BorderSizePixel = 0
                    }):AddToTheme({TextColor3 = 'Inactive Text'})
                    
                    OptionItems["IndicatorOutline"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = OptionItems["Toggle"].Instance,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, IsMulti and 6 or 5, 0, OptionHeight / 2),
                        Size = IsMulti and UDim2.new(0, 15, 0, 15) or UDim2.new(0, 3, 0, 14),
                        BackgroundTransparency = IsMulti and 0 or 1,
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Inline"]
                    }):AddToTheme({BackgroundColor3 = 'Inline'})

                    OptionItems["Indicator"] = OptionItems["IndicatorOutline"]
                    
                    Library:Create("UICorner", {
                        Name = "\0",
                        Parent = OptionItems["IndicatorOutline"].Instance,
                        CornerRadius = IsMulti and UDim.new(0, 4) or UDim.new(1, 0)
                    })

                    OptionItems["IndStroke"] = Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = OptionItems["IndicatorOutline"].Instance,
                        Color = Library.Theme["Outline"],
                        Transparency = IsMulti and 0 or 1,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    }):AddToTheme({Color = 'Outline'})
                    
                    OptionItems["Inline"] = Library:Create("Frame", {
                        Name = "\0",
                        Parent = OptionItems["IndicatorOutline"].Instance,
                        Size = UDim2.new(1, 0, 1, 0),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Accent"]
                    }):AddToTheme({BackgroundColor3 = 'Accent'})
                    
                    Library:Create("UICorner", {
                        Name = "\0",
                        Parent = OptionItems["Inline"].Instance,
                        CornerRadius = IsMulti and UDim.new(0, 4) or UDim.new(1, 0)
                    })
                    
                    OptionItems["Check"] = Library:Create("ImageLabel", {
                        Name = "\0",
                        Parent = IsMulti and OptionItems["Inline"].Instance or OptionItems["Toggle"].Instance,
                        ImageColor3 = IsMulti and Library:GetContrastColor(Library.Theme["Accent"]) or Library.Theme["Accent"],
                        ImageTransparency = 1,
                        AnchorPoint = IsMulti and Vector2.new(0.5, 0.5) or Vector2.new(1, 0.5),
                        Image = "rbxassetid://133055463536692",
                        BackgroundTransparency = 1,
                        Position = IsMulti and UDim2.new(0.5, 0, 0.5, 0) or UDim2.new(1, -8, 0, OptionHeight / 2),
                        Size = UDim2.new(0, 10, 0, 10),
                        BorderSizePixel = 0
                    }):AddToTheme({ImageColor3 = IsMulti and (function() return Library:GetContrastColor(Library.Theme["Accent"]) end) or 'Accent'})
                end

                local OptionData = {
                    Button = OptionItems["Toggle"],
                    Text = OptionItems["Text"],
                    Name = Value,
                    IsSelected = false,
                    IsMulti = IsMulti,
                    SearchVisible = true
                }

                OptionItems["Toggle"]:OnHover(function()
                    OptionItems["RowBg"]:Tween({BackgroundTransparency = OptionData.IsSelected and 0.35 or 0.55})
                    if not OptionData.IsSelected then
                        OptionItems["Text"]:Tween({TextColor3 = Library.Theme.Text})
                    end
                end, function()
                    OptionItems["RowBg"]:Tween({BackgroundTransparency = OptionData.IsSelected and 0.45 or 1})
                    if not OptionData.IsSelected then
                        OptionItems["Text"]:Tween({TextColor3 = Library.Theme["Inactive Text"]})
                    end
                end)
                
                function OptionData:ToggleState(State)
                    if State == "Active" then 
                        OptionItems["Text"]:ChangeItemTheme({TextColor3 = "Text"})
                        OptionItems["IndStroke"]:ChangeItemTheme({Color = "Accent"})

                        if OptionData.SearchVisible then
                            OptionItems["Text"]:Tween({TextColor3 = Library.Theme.Text})
                            if IsMulti then
                                OptionItems["IndStroke"]:Tween({Color = Library.Theme.Accent})
                            end
                            OptionItems["Inline"]:Tween({BackgroundTransparency = 0})
                            OptionItems["Check"]:Tween({ImageTransparency = 0})
                            OptionItems["RowBg"]:Tween({BackgroundTransparency = 0.45})
                        else
                            OptionItems["Text"].Instance.TextColor3 = Library.Theme.Text
                            if IsMulti then
                                OptionItems["IndStroke"].Instance.Color = Library.Theme.Accent
                            end
                            OptionItems["Inline"].Instance.BackgroundTransparency = 0
                        end
                    else
                        OptionItems["Text"]:ChangeItemTheme({TextColor3 = "Inactive Text"})
                        OptionItems["IndStroke"]:ChangeItemTheme({Color = "Outline"})

                        if OptionData.SearchVisible then
                            OptionItems["Text"]:Tween({TextColor3 = Library.Theme["Inactive Text"]})
                            if IsMulti then
                                OptionItems["IndStroke"]:Tween({Color = Library.Theme.Outline})
                            end
                            OptionItems["Inline"]:Tween({BackgroundTransparency = 1})
                            OptionItems["Check"]:Tween({ImageTransparency = 1})
                            OptionItems["RowBg"]:Tween({BackgroundTransparency = 1})
                        else
                            OptionItems["Text"].Instance.TextColor3 = Library.Theme["Inactive Text"]
                            if IsMulti then
                                OptionItems["IndStroke"].Instance.Color = Library.Theme.Outline
                            end
                            OptionItems["Inline"].Instance.BackgroundTransparency = 1
                        end
                    end
                end

                function OptionData:SetSearchVisible(Visible)
                    SetOptionSearchVisible(OptionData, OptionItems, Visible)
                end

                function OptionData:Set()
                    OptionData.IsSelected = not OptionData.IsSelected

                    if List.Multi then 
                        local Index = table.find(List.Value, OptionData.Name)

                        if Index then 
                            table.remove(List.Value, Index)
                        else
                            table.insert(List.Value, OptionData.Name)
                        end

                        OptionData:ToggleState(Index and "Inactive" or "Active")

                        Flags[List.Flag] = List.Value
                    else
                        if OptionData.IsSelected then 
                            List.Value = OptionData.Name
                            Flags[List.Flag] = OptionData.Name

                            OptionData.IsSelected = true
                            OptionData:ToggleState("Active")

                            for Index, Value in List.Options do 
                                if Value ~= OptionData then
                                    Value.IsSelected = false 
                                    Value:ToggleState("Inactive")
                                end
                            end
                        else
                            List.Value = nil
                            Flags[List.Flag] = nil

                            OptionData.IsSelected = false
                            OptionData:ToggleState("Inactive")
                        end
                    end

                    Library:SafeCall(List.Callback, List.Value)
                end

                OptionData.Button:Connect("MouseButton1Down", function()
                    OptionData:Set()
                end)

                List.Options[OptionData.Name] = OptionData
                return OptionData
            end

            function List:Search(Query)
                SearchOptions(List.Options, Query, Items["Holder"])
            end

            function List:Remove(Option)
                if List.Options[Option] then
                    List.Options[Option].Button.Instance:Destroy()
                    List.Options[Option] = nil
                end
            end

            function List:Refresh(ListItems)
                for Index, Value in List.Options do 
                    List:Remove(Value.Name)
                end

                for Index, Value in ListItems do 
                    List:Add(Value)
                end

                List:Search(Items["Input"].Instance.Text)
            end

            function List:SetVisibility(Bool)
                Items["List"].Instance.Visible = Bool 
            end

            Library:Connect(Items["Input"].Instance:GetPropertyChangedSignal("Text"), function()
                UpdateSearchBarSize(false)
                List:Search(Items["Input"].Instance.Text)
            end)

            for Index, Value in List.OptionItems do 
                List:Add(Value)
            end

            List:Set(List.Default)

            SetFlags[List.Flag] = function(Value)
                List:Set(Value)
            end

            return setmetatable(List, Library)
        end

        Library.GlobalChat = function(Self, Params)
            Params = Params or { }

            local TextService = game:GetService("TextService")
            local EnvTable = (typeof(getgenv) == "function" and getgenv()) or { }
            local GlobalOverride = (type(rawget(EnvTable, "GlobalChatConfig")) == "table" and rawget(EnvTable, "GlobalChatConfig")) or { }
            local BaseCfg = Library.GlobalChatConfig or { }

            local _Url = tostring(Params.Url or Params.url or GlobalOverride.Url or BaseCfg.Url or "")
            local _ApiKey = tostring(Params.ApiKey or Params.apiKey or GlobalOverride.ApiKey or BaseCfg.ApiKey or "")

            local RawDiscordId = tostring(
                Params.DiscordId or Params.discordId
                or GlobalOverride.DiscordId or GlobalOverride.discordId
                or rawget(EnvTable, "LRM_LinkedDiscordID")
                or (LRM_LinkedDiscordID ~= nil and LRM_LinkedDiscordID)
                or ""
            )
            RawDiscordId = string.gsub(RawDiscordId, "%s+", "")
            if not string.match(RawDiscordId, "^%d+$") or #RawDiscordId < 17 then
                RawDiscordId = ""
            end

            local Chat = {
                Name = Params.Name or Params.name or "Global Chat",
                Icon = Params.Icon or Params.icon or "rbxassetid://138216071763228",
                PollInterval = Params.PollInterval or GlobalOverride.PollInterval or BaseCfg.PollInterval or 2.5,
                MaxMessages = Params.MaxMessages or GlobalOverride.MaxMessages or BaseCfg.MaxMessages or 80,
                AutoConnect = Params.AutoConnect ~= nil and Params.AutoConnect or (GlobalOverride.AutoConnect ~= nil and GlobalOverride.AutoConnect or (BaseCfg.AutoConnect ~= false)),

                Window = Self,
                Connected = false,
                Mode = "OFFLINE",
                OnlineCount = 0,
                LastMessageId = 0,
                LastSendTime = 0,
                Disposed = false,
                Socket = nil,
                IsOwner = Params.IsOwner == true,
                DiscordId = RawDiscordId,
                SelfProfile = nil,
                SeenIds = { },
                RenderedRows = { },
                LastRenderedMeta = nil,
                Items = { },
            }

            Self._GlobalChatCreated = true

            local DEFAULT_AVATAR = "rbxassetid://128193498106197"
            local LocalUserId = (LocalPlayer and LocalPlayer.UserId) or 0
            local ClientId = (RawDiscordId ~= "" and ("dc-" .. RawDiscordId))
                or (LocalUserId > 0 and ("rbx-" .. tostring(LocalUserId)))
                or ("rbx-anon-" .. tostring(math.random(100000, 999999)))

            local EmojiCatalog = {
                { code = "1f602", char = "😂", name = "joy", cat = "Faces", kw = "laugh cry tears lol lmao" },
                { code = "1f923", char = "🤣", name = "rofl", cat = "Faces", kw = "laugh rolling floor lmao" },
                { code = "1f480", char = "💀", name = "skull", cat = "Faces", kw = "dead skeleton bruh rip" },
                { code = "1f62d", char = "😭", name = "sob", cat = "Faces", kw = "cry sad tears bawling" },
                { code = "1f525", char = "🔥", name = "fire", cat = "Vibes", kw = "lit hot flame gas" },
                { code = "1f4af", char = "💯", name = "100", cat = "Vibes", kw = "hundred facts real" },
                { code = "2764",  char = "❤️", name = "heart", cat = "Vibes", kw = "love red" },
                { code = "1f494", char = "💔", name = "broken_heart", cat = "Vibes", kw = "heartbreak sad" },
                { code = "1f440", char = "👀", name = "eyes", cat = "Faces", kw = "look watch peek" },
                { code = "1f64f", char = "🙏", name = "pray", cat = "Hands", kw = "please thanksamen" },
                { code = "1f60e", char = "😎", name = "sunglasses", cat = "Faces", kw = "cool chill gangsta" },
                { code = "1f60f", char = "😏", name = "smirk", cat = "Faces", kw = "sly grin" },
                { code = "1f608", char = "😈", name = "smiling_imp", cat = "Faces", kw = "devil demon evil devious" },
                { code = "1f921", char = "🤡", name = "clown", cat = "Faces", kw = "circus goofy" },
                { code = "1f5ff", char = "🗿", name = "moyai", cat = "Faces", kw = "stone bruh Chad" },
                { code = "1fae1", char = "🫡", name = "salute", cat = "Faces", kw = "respect sir yes" },
                { code = "1f92b", char = "🤫", name = "shush", cat = "Faces", kw = "quiet secret mewing" },
                { code = "1f914", char = "🤔", name = "thinking", cat = "Faces", kw = "hmm wonder" },
                { code = "1f976", char = "🥶", name = "cold", cat = "Faces", kw = "ice freeze sheesh" },
                { code = "1f975", char = "🥵", name = "hot", cat = "Faces", kw = "sweat heat" },
                { code = "1f621", char = "😡", name = "angry", cat = "Faces", kw = "mad rage" },
                { code = "1f97a", char = "🥺", name = "pleading", cat = "Faces", kw = "beg puppy" },
                { code = "1f605", char = "😅", name = "sweat_smile", cat = "Faces", kw = "nervous phew" },
                { code = "1f609", char = "😉", name = "wink", cat = "Faces", kw = "blink" },
                { code = "1f44d", char = "👍", name = "thumbsup", cat = "Hands", kw = "+1 yes ok good" },
                { code = "1f44e", char = "👎", name = "thumbsdown", cat = "Hands", kw = "-1 no bad" },
                { code = "1f44f", char = "👏", name = "clap", cat = "Hands", kw = "applause bravo" },
                { code = "1f44b", char = "👋", name = "wave", cat = "Hands", kw = "hi hello bye" },
                { code = "1f44c", char = "👌", name = "ok_hand", cat = "Hands", kw = "ok nice clean" },
                { code = "1f4aa", char = "💪", name = "muscle", cat = "Hands", kw = "strong flex" },
                { code = "1f451", char = "👑", name = "crown", cat = "Vibes", kw = "king owner boss" },
                { code = "1f4b8", char = "💸", name = "money", cat = "Vibes", kw = "cash rich bread" },
                { code = "1f410", char = "🐐", name = "goat", cat = "Vibes", kw = "greatest" },
                { code = "1f9e2", char = "🧢", name = "cap", cat = "Vibes", kw = "lie hat nocap" },
                { code = "26a1",  char = "⚡", name = "zap", cat = "Vibes", kw = "lightning bolt fast" },
                { code = "2728",  char = "✨", name = "sparkles", cat = "Vibes", kw = "shine clean stars" },
                { code = "1f680", char = "🚀", name = "rocket", cat = "Vibes", kw = "launch moon" },
                { code = "1f3c6", char = "🏆", name = "trophy", cat = "Vibes", kw = "win gg champ" },
                { code = "2705",  char = "✅", name = "check", cat = "Vibes", kw = "done yes valid" },
                { code = "274c",  char = "❌", name = "x", cat = "Vibes", kw = "no wrong cancel" },
            }

            local EmojiMap = {
                [":+1:"] = "👍",
                [":-1:"] = "👎",
                [":devil:"] = "😈",
                [":ok:"] = "👌",
                [":gg:"] = "🏆",
                [":cry:"] = "😢",
                [":star:"] = "⭐",
                [":warning:"] = "⚠️",
                [":angel:"] = "😇",
                [":peace:"] = "✌️",
                [":laughing:"] = "😆",
                [":wink2:"] = "😜",
            }
            local CharToEmojiEntry = { }
            for _, Entry in ipairs(EmojiCatalog) do
                EmojiMap[":" .. Entry.name .. ":"] = Entry.char
                CharToEmojiEntry[Entry.char] = Entry
                local Stripped = string.gsub(Entry.char, "\239\184\143", "")
                if Stripped ~= "" then
                    CharToEmojiEntry[Stripped] = Entry
                end
            end

            local function ReplaceEmojis(Str)
                if type(Str) ~= "string" or not string.find(Str, ":", 1, true) then
                    return Str
                end
                return (string.gsub(Str, ":[%w_%+%-]+:", function(Token)
                    return EmojiMap[string.lower(Token)] or Token
                end))
            end

            -- Extract 1-3 Jumbo Discord Emojis if message contains ONLY supported emojis & spaces
            local function ParseJumboEmojis(Str)
                if type(Str) ~= "string" then return nil end
                local Trimmed = string.gsub(Str, "%s+", "")
                if Trimmed == "" or #Trimmed > 24 then return nil end
                local Found = { }
                local Pos = 1
                local Len = #Trimmed
                while Pos <= Len do
                    local Matched = nil
                    for _, Entry in ipairs(EmojiCatalog) do
                        local EChar = Entry.char
                        if string.sub(Trimmed, Pos, Pos + #EChar - 1) == EChar then
                            Matched = Entry
                            Pos += #EChar
                            break
                        end
                        local Stripped = string.gsub(EChar, "\239\184\143", "")
                        if Stripped ~= EChar and Stripped ~= "" and string.sub(Trimmed, Pos, Pos + #Stripped - 1) == Stripped then
                            Matched = Entry
                            Pos += #Stripped
                            break
                        end
                    end
                    if not Matched then
                        return nil
                    end
                    Found[#Found + 1] = Matched
                    if #Found > 3 then
                        return nil
                    end
                end
                return #Found > 0 and Found or nil
            end

            local function ParseHexColor(Hex, Fallback)
                if type(Hex) ~= "string" or #Hex < 6 then return Fallback end
                local Clean = string.gsub(Hex, "^#", "")
                if #Clean ~= 6 then return Fallback end
                local R = tonumber(string.sub(Clean, 1, 2), 16)
                local G = tonumber(string.sub(Clean, 3, 4), 16)
                local B = tonumber(string.sub(Clean, 5, 6), 16)
                if not R or not G or not B then return Fallback end
                return Color3.fromRGB(R, G, B)
            end

            local function GetIdentity()
                if typeof(getgenv) == "function" and getgenv().StreamerModeEnabled then
                    return "Streamer", "Streamer"
                end
                local UName = (LocalPlayer and LocalPlayer.Name) or "Player"
                local DName = (LocalPlayer and LocalPlayer.DisplayName) or UName
                return UName, DName
            end

            local function NormalizeBaseUrl(Raw)
                if type(Raw) ~= "string" then return "" end
                Raw = string.gsub(Raw, "^%s+", "")
                Raw = string.gsub(Raw, "%s+$", "")
                Raw = string.gsub(Raw, "/+$", "")
                return Raw
            end

            local function ToWebSocketUrl(HttpUrl)
                if string.sub(HttpUrl, 1, 8) == "https://" then
                    return "wss://" .. string.sub(HttpUrl, 9)
                elseif string.sub(HttpUrl, 1, 7) == "http://" then
                    return "ws://" .. string.sub(HttpUrl, 8)
                end
                return HttpUrl
            end

            local function GetRequestFn()
                return (typeof(request) == "function" and request)
                    or (typeof(http_request) == "function" and http_request)
                    or (syn and typeof(syn.request) == "function" and syn.request)
                    or (http and typeof(http.request) == "function" and http.request)
                    or nil
            end

            local function GetWebSocketConnect()
                if WebSocket and typeof(WebSocket.connect) == "function" then
                    return WebSocket.connect
                elseif websocket and typeof(websocket.connect) == "function" then
                    return websocket.connect
                elseif syn and syn.websocket and typeof(syn.websocket.connect) == "function" then
                    return syn.websocket.connect
                elseif fluxus and fluxus.websocket and typeof(fluxus.websocket.connect) == "function" then
                    return fluxus.websocket.connect
                end
                return nil
            end

            local function GetCustomAssetFn()
                return (typeof(getcustomasset) == "function" and getcustomasset)
                    or (typeof(getsynasset) == "function" and getsynasset)
                    or nil
            end

            local AvatarAssetCache = { }
            local AvatarWaiters = { }
            local AvatarDirReady = false
            local AvatarDir = Library.Directory .. Library.Folders.Assets .. "/ChatAvatars"
            local EmojiDir = Library.Directory .. Library.Folders.Assets .. "/ChatEmojis"

            local function EnsureAvatarDir()
                if AvatarDirReady then return true end
                if typeof(isfolder) ~= "function" or typeof(makefolder) ~= "function" then
                    return false
                end
                pcall(function()
                    if not isfolder(Library.Directory) then makefolder(Library.Directory) end
                    local AssetsPath = Library.Directory .. Library.Folders.Assets
                    if not isfolder(AssetsPath) then makefolder(AssetsPath) end
                    if not isfolder(AvatarDir) then makefolder(AvatarDir) end
                    if not isfolder(EmojiDir) then makefolder(EmojiDir) end
                    AvatarDirReady = true
                end)
                return AvatarDirReady
            end

            -- Pure-Luau Base64 decoder for embedded 48x48 anti-aliased Lucide smile vector PNG
            local function DecodeBase64(Data)
                if crypt and typeof(crypt.base64decode) == "function" then
                    local Ok, Dec = pcall(crypt.base64decode, Data)
                    if Ok and type(Dec) == "string" and #Dec > 0 then return Dec end
                end
                local Alpha = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
                local Map = { }
                for i = 1, #Alpha do Map[string.byte(Alpha, i)] = i - 1 end
                local Out = { }
                local Len = #Data
                for i = 1, Len, 4 do
                    local c1, c2, c3, c4 = string.byte(Data, i, i + 3)
                    local v1, v2 = Map[c1] or 0, Map[c2] or 0
                    local v3, v4 = Map[c3] or 0, Map[c4] or 0
                    local n = v1 * 262144 + v2 * 4096 + v3 * 64 + v4
                    Out[#Out + 1] = string.char(bit32.band(bit32.rshift(n, 16), 255))
                    if c3 and c3 ~= 61 then
                        Out[#Out + 1] = string.char(bit32.band(bit32.rshift(n, 8), 255))
                    end
                    if c4 and c4 ~= 61 then
                        Out[#Out + 1] = string.char(bit32.band(n, 255))
                    end
                end
                return table.concat(Out)
            end

            local LUCIDE_SMILE_B64 = "iVBORw0KGgoAAAANSUhEUgAAADAAAAAwCAYAAABXAvmHAAABsElEQVR42u1ZUQ3EIAydBCRMwkmohEmYhEnAySRMAhKQcBImYcclXHIhHbRlcAcZSf8o4bWP8ijDcRxDyzbcAG4A/wNAOZucaWfmxLSfo/4JwOw3xx3G+/4MwOJsP/LH7teqBuDhzDKiTM2O9WsXBTAnNvDmOET8wc+JBWAuBWCNRBkEmYRIdtarAWCbfwo3jgF5SkFIabNdWQr9WpuETpQDK06vwLBMP3IAWCTypW/XDSkOIgALwnlVAYBCzsQiARBeUlBR4wBy2bEAzEiprC3UDOVAU50hQTXDlAMUH6AE8YyD1EO0ULkq9AmLiKIAmAInzUizEVAj5qODuRMFgGbSp2QGIBVMSoSu4HOOTzRbVwAobVkADKFe6ww1SvE1pQCMQXRGxuY5vqYUhSBDJ22MQlHsDChEbqwCxbknNBYbQE4Z/WRiPKENpvkvL6Ociyz21LRfj3orfDqKLjKOlEiBiA0K3URSgivmuH0iah9ILOZy5LT66tTtwaY/nThVQ043/6Dp4knZ/KO+i7ZK842tLlqLXTR3u2ivd/HB0cUXUzeffN18s94/9TeAlgG8AHC99V/+/oCsAAAAAElFTkSuQmCC"
            local CachedSmileIconAsset = nil

            local function GetSmileIconAsset()
                if CachedSmileIconAsset ~= nil then
                    return CachedSmileIconAsset ~= "FAIL" and CachedSmileIconAsset or nil
                end
                local CustomAsset = GetCustomAssetFn()
                if CustomAsset and typeof(writefile) == "function" and EnsureAvatarDir() then
                    local IconPath = EmojiDir .. "/_lucide_smile_v1.png"
                    local HasFile = (typeof(isfile) == "function" and pcall(isfile, IconPath) and isfile(IconPath))
                    if not HasFile then
                        local OkDec, Bytes = pcall(DecodeBase64, LUCIDE_SMILE_B64)
                        if OkDec and type(Bytes) == "string" and #Bytes > 100 then
                            HasFile = pcall(writefile, IconPath, Bytes)
                        end
                    end
                    if HasFile then
                        local OkAsset, AssetId = pcall(CustomAsset, IconPath)
                        if OkAsset and type(AssetId) == "string" and #AssetId > 0 then
                            CachedSmileIconAsset = AssetId
                            return AssetId
                        end
                    end
                end
                CachedSmileIconAsset = "FAIL"
                return nil
            end

            -- High-res Discord Twemoji 72x72 PNG loader with disk cache & throttled queue
            local EmojiAssetCache = { }
            local EmojiWaiters = { }
            local EmojiQueue = { }
            local ActiveEmojiWorkers = 0

            local function PumpEmojiQueue()
                while ActiveEmojiWorkers < 5 and #EmojiQueue > 0 do
                    local Code = table.remove(EmojiQueue, 1)
                    ActiveEmojiWorkers += 1
                    task.spawn(function()
                        local ResolvedAsset = nil
                        local CustomAsset = GetCustomAssetFn()
                        if CustomAsset and typeof(writefile) == "function" and EnsureAvatarDir() then
                            local FilePath = EmojiDir .. "/" .. Code .. ".png"
                            local HasFile = (typeof(isfile) == "function" and pcall(isfile, FilePath) and isfile(FilePath))
                            if not HasFile then
                                local Url = "https://cdn.jsdelivr.net/gh/jdecked/twemoji@latest/assets/72x72/" .. Code .. ".png"
                                local Bytes = nil
                                local ReqFn = GetRequestFn()
                                if ReqFn then
                                    local Ok, Res = pcall(ReqFn, { Url = Url, Method = "GET" })
                                    if Ok and type(Res) == "table" and tonumber(Res.StatusCode) == 200 and type(Res.Body) == "string" and #Res.Body > 64 then
                                        Bytes = Res.Body
                                    end
                                else
                                    local Ok, Body = pcall(game.HttpGet, game, Url)
                                    if Ok and type(Body) == "string" and #Body > 64 then
                                        Bytes = Body
                                    end
                                end
                                if Bytes and pcall(writefile, FilePath, Bytes) then
                                    HasFile = true
                                end
                            end
                            if HasFile then
                                local OkAsset, AssetId = pcall(CustomAsset, FilePath)
                                if OkAsset and type(AssetId) == "string" and #AssetId > 0 then
                                    ResolvedAsset = AssetId
                                end
                            end
                        end

                        EmojiAssetCache[Code] = ResolvedAsset or "FAIL"
                        local Targets = EmojiWaiters[Code]
                        EmojiWaiters[Code] = nil

                        if ResolvedAsset and Targets then
                            for _, Pair in ipairs(Targets) do
                                local Img, Txt = Pair[1], Pair[2]
                                if Img and Img.Parent then
                                    Img.Image = ResolvedAsset
                                    Img.Visible = true
                                end
                                if Txt and Txt.Parent then
                                    Txt.Visible = false
                                end
                            end
                        end

                        ActiveEmojiWorkers -= 1
                        PumpEmojiQueue()
                    end)
                end
            end

            local function ApplyTwemojiAsync(ImageInst, FallbackTextInst, Code)
                if not ImageInst or type(Code) ~= "string" or Code == "" then return end
                local Cached = EmojiAssetCache[Code]
                if Cached then
                    if Cached ~= "FAIL" then
                        ImageInst.Image = Cached
                        ImageInst.Visible = true
                        if FallbackTextInst then FallbackTextInst.Visible = false end
                    end
                    return
                end
                if EmojiWaiters[Code] then
                    table.insert(EmojiWaiters[Code], { ImageInst, FallbackTextInst })
                    return
                end
                EmojiWaiters[Code] = { { ImageInst, FallbackTextInst } }
                table.insert(EmojiQueue, Code)
                PumpEmojiQueue()
            end

            local function FallbackAvatarFor(UserId)
                local Uid = tonumber(UserId) or 0
                if Uid > 0 then
                    return string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", Uid)
                end
                return DEFAULT_AVATAR
            end

            local function UrlToSafeFilename(Url)
                local Clean = string.gsub(Url, "^https?://", "")
                Clean = string.gsub(Clean, "%?.*$", "")
                Clean = string.gsub(Clean, "[^%w_%-]", "_")
                if #Clean > 72 then
                    Clean = string.sub(Clean, #Clean - 71)
                end
                return Clean .. ".png"
            end

            local function ApplyAvatarAsync(ImageLabelInst, AvatarUrl, UserId)
                if not ImageLabelInst then return end
                local Fallback = FallbackAvatarFor(UserId)
                ImageLabelInst.Image = Fallback

                if type(AvatarUrl) ~= "string" or not string.match(AvatarUrl, "^https?://") then
                    return
                end

                local Cached = AvatarAssetCache[AvatarUrl]
                if Cached then
                    if Cached ~= "FAIL" and ImageLabelInst.Parent then
                        ImageLabelInst.Image = Cached
                    end
                    return
                end

                if AvatarWaiters[AvatarUrl] then
                    table.insert(AvatarWaiters[AvatarUrl], ImageLabelInst)
                    return
                end

                AvatarWaiters[AvatarUrl] = { ImageLabelInst }

                task.spawn(function()
                    local ResolvedAsset = nil
                    local CustomAsset = GetCustomAssetFn()

                    if CustomAsset and typeof(writefile) == "function" and EnsureAvatarDir() then
                        local FilePath = AvatarDir .. "/" .. UrlToSafeFilename(AvatarUrl)
                        local HasFile = (typeof(isfile) == "function" and pcall(isfile, FilePath) and isfile(FilePath))

                        if not HasFile then
                            local Bytes = nil
                            local ReqFn = GetRequestFn()
                            if ReqFn then
                                local Ok, Res = pcall(ReqFn, {
                                    Url = AvatarUrl,
                                    Method = "GET",
                                    Headers = { ["Accept"] = "image/png,image/*;q=0.8" },
                                })
                                if Ok and type(Res) == "table" and tonumber(Res.StatusCode) == 200 and type(Res.Body) == "string" and #Res.Body > 64 then
                                    Bytes = Res.Body
                                end
                            else
                                local Ok, Body = pcall(function()
                                    return game:HttpGet(AvatarUrl)
                                end)
                                if Ok and type(Body) == "string" and #Body > 64 then
                                    Bytes = Body
                                end
                            end

                            if Bytes then
                                local WroteOk = pcall(writefile, FilePath, Bytes)
                                if WroteOk then
                                    HasFile = true
                                end
                            end
                        end

                        if HasFile then
                            local AssetOk, AssetId = pcall(CustomAsset, FilePath)
                            if AssetOk and type(AssetId) == "string" and #AssetId > 0 then
                                ResolvedAsset = AssetId
                            end
                        end
                    end

                    AvatarAssetCache[AvatarUrl] = ResolvedAsset or "FAIL"
                    local Targets = AvatarWaiters[AvatarUrl]
                    AvatarWaiters[AvatarUrl] = nil

                    if ResolvedAsset and Targets then
                        for _, Img in ipairs(Targets) do
                            if Img and Img.Parent then
                                Img.Image = ResolvedAsset
                            end
                        end
                    end
                end)
            end

            local function ApiRequest(Method, Path, BodyTable)
                local BaseUrl = NormalizeBaseUrl(_Url)
                if BaseUrl == "" then
                    return false, 0, { error = "Global Chat URL is not configured." }
                end

                local ReqFn = GetRequestFn()
                if not ReqFn then
                    return false, 0, { error = "HTTP request API unavailable in this environment." }
                end

                local Headers = {
                    ["Accept"] = "application/json",
                    ["X-API-Key"] = _ApiKey,
                }

                local BodyStr = nil
                if BodyTable ~= nil then
                    Headers["Content-Type"] = "application/json"
                    BodyStr = HttpService:JSONEncode(BodyTable)
                end

                local Ok, Res = pcall(ReqFn, {
                    Url = BaseUrl .. Path,
                    Method = Method,
                    Headers = Headers,
                    Body = BodyStr,
                })

                if not Ok or type(Res) ~= "table" then
                    return false, 0, { error = "Network request failed." }
                end

                local Status = tonumber(Res.StatusCode) or 0
                local Decoded = nil
                if type(Res.Body) == "string" and #Res.Body > 0 then
                    local DecOk, Data = pcall(function()
                        return HttpService:JSONDecode(Res.Body)
                    end)
                    if DecOk and type(Data) == "table" then
                        Decoded = Data
                    end
                end

                local Success = Status >= 200 and Status < 300
                return Success, Status, Decoded or { error = "HTTP " .. tostring(Status) }
            end

            local ChatPage = Self:Page({ Name = Chat.Name, Icon = Chat.Icon })
            Chat.Page = ChatPage
            ChatPage.ColumnsData = { }

            for _, Child in ChatPage.Items["Page"].Instance:GetChildren() do
                Child:Destroy()
            end

            local Items = { } do
                Items["Card"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = ChatPage.Items["Page"].Instance,
                    Position = UDim2.new(0, 12, 0, 10),
                    Size = UDim2.new(1, -24, 1, -20),
                    ClipsDescendants = true,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Inline"]
                }):AddToTheme({BackgroundColor3 = 'Inline'})
                Library:AddSurfaceSheen(Items["Card"].Instance)
                Library:AddTopHighlight(Items["Card"].Instance, 12, 0.92, 2)

                Library:Create("UICorner", {
                    Name = "\0",
                    Parent = Items["Card"].Instance,
                    CornerRadius = UDim.new(0, 11)
                })

                local ChatCardStroke = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["Card"].Instance,
                    Color = Library.Theme["Outline"],
                    Transparency = 0.2,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                Library:AddStrokeGradient(ChatCardStroke.Instance)

                -- Keep Card bottom inset clear of Window status footer even when external wrappers resize Content
                local function SyncChatCardBounds()
                    local CardInst = Items["Card"] and Items["Card"].Instance
                    if not CardInst or not CardInst.Parent then return end
                    local ExtraBottom = 0
                    local WinItems = Self and Self.Items
                    local MainInst = WinItems and WinItems["MainFrame"] and WinItems["MainFrame"].Instance
                    local ContentInst = WinItems and WinItems["Content"] and WinItems["Content"].Instance
                    local BottomInst = WinItems and WinItems["Bottom"] and WinItems["Bottom"].Instance
                    if MainInst and ContentInst and BottomInst and BottomInst.Visible then
                        local Scale = Library:GetScreenScale()
                        local FooterTop = (MainInst.AbsolutePosition.Y + MainInst.AbsoluteSize.Y) - BottomInst.AbsoluteSize.Y
                        local ContentBottom = ContentInst.AbsolutePosition.Y + ContentInst.AbsoluteSize.Y
                        ExtraBottom = math.clamp(math.round((ContentBottom - FooterTop) / Scale), 0, 48)
                    end
                    CardInst.Position = UDim2.new(0, 12, 0, 10)
                    CardInst.Size = UDim2.new(1, -24, 1, -(20 + ExtraBottom))
                end
                task.defer(SyncChatCardBounds)
                if Self and Self.Items then
                    if Self.Items["MainFrame"] and Self.Items["MainFrame"].Instance then
                        Library:Connect(Self.Items["MainFrame"].Instance:GetPropertyChangedSignal("AbsoluteSize"), SyncChatCardBounds)
                    end
                    if Self.Items["Content"] and Self.Items["Content"].Instance then
                        Library:Connect(Self.Items["Content"].Instance:GetPropertyChangedSignal("AbsoluteSize"), SyncChatCardBounds)
                    end
                end
                Library:Connect(ChatPage.Items["Page"].Instance:GetPropertyChangedSignal("AbsoluteSize"), SyncChatCardBounds)

                -- Sleek Channel Topbar
                Items["Header"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Card"].Instance,
                    Size = UDim2.new(1, 0, 0, 48),
                    BackgroundColor3 = Library.Theme["Background"],
                    BackgroundTransparency = 0.45,
                    BorderSizePixel = 0
                }):AddToTheme({BackgroundColor3 = 'Background'})

                Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Header"].Instance,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({BackgroundColor3 = 'Outline'})

                local HeaderLeft = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Header"].Instance,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 14, 0, 0),
                    Size = UDim2.new(0.55, 0, 1, 0),
                    BorderSizePixel = 0
                })

                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = HeaderLeft.Instance,
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 10),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                local ChannelBadge = Library:Create("Frame", {
                    Name = "\0",
                    Parent = HeaderLeft.Instance,
                    Size = UDim2.new(0, 28, 0, 28),
                    LayoutOrder = 1,
                    BackgroundTransparency = 0.86,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                Library:Create("UICorner", { Name = "\0", Parent = ChannelBadge.Instance, CornerRadius = UDim.new(0, 8) })
                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = ChannelBadge.Instance,
                    Color = Library.Theme["Accent"],
                    Transparency = 0.72,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Accent'})

                Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = ChannelBadge.Instance,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = UDim2.new(0, 14, 0, 14),
                    BackgroundTransparency = 1,
                    Image = Chat.Icon,
                    ImageColor3 = Library.Theme["Accent"],
                    BorderSizePixel = 0
                }):AddToTheme({ImageColor3 = 'Accent'})

                Items["Title"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontSemiBold,
                    TextSize = Library.FontSize,
                    Parent = HeaderLeft.Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = Chat.Name,
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Text'})

                local PresencePill = Library:Create("Frame", {
                    Name = "\0",
                    Parent = HeaderLeft.Instance,
                    Size = UDim2.new(0, 0, 0, 22),
                    AutomaticSize = Enum.AutomaticSize.X,
                    LayoutOrder = 3,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({BackgroundColor3 = 'Background'})
                Library:Create("UICorner", { Name = "\0", Parent = PresencePill.Instance, CornerRadius = UDim.new(1, 0) })
                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = PresencePill.Instance,
                    Color = Library.Theme["Outline"],
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = PresencePill.Instance,
                    PaddingLeft = UDim.new(0, 8),
                    PaddingRight = UDim.new(0, 9)
                })
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = PresencePill.Instance,
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 6),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Items["StatusHalo"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = PresencePill.Instance,
                    Size = UDim2.new(0, 10, 0, 10),
                    LayoutOrder = 1,
                    BackgroundTransparency = 0.8,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Inactive Text"]
                })
                Library:Create("UICorner", { Name = "\0", Parent = Items["StatusHalo"].Instance, CornerRadius = UDim.new(1, 0) })

                Items["StatusDot"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["StatusHalo"].Instance,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = UDim2.new(0, 5, 0, 5),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Inactive Text"]
                })
                Library:Create("UICorner", { Name = "\0", Parent = Items["StatusDot"].Instance, CornerRadius = UDim.new(1, 0) })

                Items["OnlineText"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontMedium,
                    TextSize = Library.FontSize - 3,
                    Parent = PresencePill.Instance,
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = "0 online",
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Inactive Text'})

                -- Right Header Cluster: Self Identity Chip + Reconnect Pill Button
                local HeaderRight = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Header"].Instance,
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -14, 0.5, 0),
                    Size = UDim2.new(0, 0, 0, 28),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0
                })
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = HeaderRight.Instance,
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Right,
                    Padding = UDim.new(0, 8),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                local _, InitDName = GetIdentity()
                Items["SelfChip"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = HeaderRight.Instance,
                    Size = UDim2.new(0, 0, 0, 26),
                    AutomaticSize = Enum.AutomaticSize.X,
                    LayoutOrder = 1,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({BackgroundColor3 = 'Background'})
                Library:Create("UICorner", { Name = "\0", Parent = Items["SelfChip"].Instance, CornerRadius = UDim.new(1, 0) })
                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["SelfChip"].Instance,
                    Color = Library.Theme["Outline"],
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["SelfChip"].Instance,
                    PaddingLeft = UDim.new(0, 5),
                    PaddingRight = UDim.new(0, 9)
                })
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["SelfChip"].Instance,
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 6),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Items["SelfAvatar"] = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = Items["SelfChip"].Instance,
                    Size = UDim2.new(0, 18, 0, 18),
                    LayoutOrder = 1,
                    ScaleType = Enum.ScaleType.Crop,
                    BackgroundColor3 = Library.Theme["Inline"],
                    Image = FallbackAvatarFor(LocalUserId),
                    BorderSizePixel = 0
                }):AddToTheme({BackgroundColor3 = 'Inline'})
                Library:Create("UICorner", { Name = "\0", Parent = Items["SelfAvatar"].Instance, CornerRadius = UDim.new(1, 0) })

                Items["SelfName"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontMedium,
                    TextSize = Library.FontSize - 3,
                    Parent = Items["SelfChip"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = InitDName,
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY
                }):AddToTheme({TextColor3 = 'Text'})

                Items["SelfRole"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontBold,
                    TextSize = Library.FontSize - 5,
                    Parent = Items["SelfChip"].Instance,
                    Visible = Chat.IsOwner == true,
                    Text = "OWNER",
                    TextColor3 = Library.Theme["Accent"],
                    BackgroundColor3 = Library.Theme["Accent"],
                    BackgroundTransparency = 0.84,
                    Size = UDim2.new(0, 0, 0, 14),
                    AutomaticSize = Enum.AutomaticSize.X,
                    LayoutOrder = 3,
                    BorderSizePixel = 0
                }):AddToTheme({TextColor3 = 'Accent', BackgroundColor3 = 'Accent'})
                Library:Create("UICorner", { Name = "\0", Parent = Items["SelfRole"].Instance, CornerRadius = UDim.new(0, 4) })
                Library:Create("UIPadding", { Name = "\0", Parent = Items["SelfRole"].Instance, PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) })

                Items["ReconnectButton"] = Library:Create("TextButton", {
                    Name = "\0",
                    FontFace = Library.FontMedium,
                    TextSize = Library.FontSize - 3,
                    Parent = HeaderRight.Instance,
                    LayoutOrder = 2,
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = "Reconnect",
                    AutoButtonColor = false,
                    Size = UDim2.new(0, 0, 0, 26),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundColor3 = Library.Theme["Tab"],
                    BorderSizePixel = 0
                }):AddToTheme({TextColor3 = 'Inactive Text', BackgroundColor3 = 'Tab'})
                Library:Create("UICorner", { Name = "\0", Parent = Items["ReconnectButton"].Instance, CornerRadius = UDim.new(0, 7) })
                Library:Create("UIPadding", { Name = "\0", Parent = Items["ReconnectButton"].Instance, PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) })
                local ReconnectStroke = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["ReconnectButton"].Instance,
                    Color = Library.Theme["Outline"],
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})

                Items["ReconnectButton"]:OnHover(function()
                    Items["ReconnectButton"]:Tween({TextColor3 = Library.Theme["Text"], BackgroundColor3 = Library.Theme["Hovered Element"]})
                    ReconnectStroke:Tween({Color = Library.Theme["Accent"]})
                end, function()
                    Items["ReconnectButton"]:Tween({TextColor3 = Library.Theme["Inactive Text"], BackgroundColor3 = Library.Theme["Tab"]})
                    ReconnectStroke:Tween({Color = Library.Theme["Outline"]})
                end)

                -- Clean Message Feed + Centered Empty State
                Items["Messages"] = Library:Create("ScrollingFrame", {
                    Name = "\0",
                    Parent = Items["Card"].Instance,
                    Position = UDim2.new(0, 0, 0, 49),
                    Size = UDim2.new(1, 0, 1, -111),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Active = true,
                    CanvasSize = UDim2.new(0, 0, 0, 0),
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    ScrollBarThickness = 2,
                    ScrollBarImageTransparency = 0.25,
                    ScrollBarImageColor3 = Library.Theme["Accent"]
                }):AddToTheme({ScrollBarImageColor3 = 'Accent'})

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["Messages"].Instance,
                    PaddingTop = UDim.new(0, 10),
                    PaddingBottom = UDim.new(0, 12),
                    PaddingLeft = UDim.new(0, 12),
                    PaddingRight = UDim.new(0, 12)
                })

                Items["MessagesLayout"] = Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["Messages"].Instance,
                    Padding = UDim.new(0, 2),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Items["EmptyWrap"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Card"].Instance,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, -8),
                    Size = UDim2.new(0, 260, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0
                })
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["EmptyWrap"].Instance,
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    Padding = UDim.new(0, 6),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                local EmptyIconBox = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["EmptyWrap"].Instance,
                    Size = UDim2.new(0, 38, 0, 38),
                    LayoutOrder = 1,
                    BackgroundTransparency = 0.88,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                Library:Create("UICorner", { Name = "\0", Parent = EmptyIconBox.Instance, CornerRadius = UDim.new(0, 10) })
                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = EmptyIconBox.Instance,
                    Color = Library.Theme["Accent"],
                    Transparency = 0.75,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Accent'})
                Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = EmptyIconBox.Instance,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = UDim2.new(0, 18, 0, 18),
                    BackgroundTransparency = 1,
                    Image = Chat.Icon,
                    ImageColor3 = Library.Theme["Accent"],
                    BorderSizePixel = 0
                }):AddToTheme({ImageColor3 = 'Accent'})

                Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontSemiBold,
                    TextSize = Library.FontSize,
                    Parent = Items["EmptyWrap"].Instance,
                    TextColor3 = Library.Theme["Text"],
                    Text = "Global Chat",
                    LayoutOrder = 2,
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    BorderSizePixel = 0
                }):AddToTheme({TextColor3 = 'Text'})

                Items["EmptyState"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontRegular,
                    TextSize = Library.FontSize - 2,
                    Parent = Items["EmptyWrap"].Instance,
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = "Connecting...",
                    TextWrapped = true,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    LayoutOrder = 3,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    BorderSizePixel = 0
                }):AddToTheme({TextColor3 = 'Inactive Text'})

                -- Discord-Style Emoji Picker + Live :shortcode: Autocomplete
                local EmojiPickerOpen = false
                local EmojiAssetsHydrated = false
                local CurrentCategory = "All"
                local EmojiCells = { }

                Items["EmojiPanel"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Card"].Instance,
                    AnchorPoint = Vector2.new(1, 1),
                    Position = UDim2.new(1, -12, 1, -68),
                    Size = UDim2.new(0, 276, 0, 260),
                    Visible = false,
                    ZIndex = 24,
                    ClipsDescendants = true,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({BackgroundColor3 = 'Background'})
                Library:AddShadow(Items["EmojiPanel"].Instance, 10, 23)
                Library:AddSurfaceSheen(Items["EmojiPanel"].Instance)
                Library:Create("UICorner", { Name = "\0", Parent = Items["EmojiPanel"].Instance, CornerRadius = UDim.new(0, 10) })
                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["EmojiPanel"].Instance,
                    Color = Library.Theme["Outline"],
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})

                -- Picker Search Bar
                local EmojiSearchBox = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["EmojiPanel"].Instance,
                    Position = UDim2.new(0, 10, 0, 10),
                    Size = UDim2.new(1, -20, 0, 28),
                    ZIndex = 25,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Inline"]
                }):AddToTheme({BackgroundColor3 = 'Inline'})
                Library:Create("UICorner", { Name = "\0", Parent = EmojiSearchBox.Instance, CornerRadius = UDim.new(0, 6) })
                local EmojiSearchStroke = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = EmojiSearchBox.Instance,
                    Color = Library.Theme["Outline"],
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})

                Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = EmojiSearchBox.Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 8, 0.5, 0),
                    Size = UDim2.new(0, 12, 0, 12),
                    BackgroundTransparency = 1,
                    Image = "rbxassetid://132783180980031",
                    ImageColor3 = Library.Theme["Inactive Text"],
                    ZIndex = 26,
                    BorderSizePixel = 0
                }):AddToTheme({ImageColor3 = 'Inactive Text'})

                local EmojiSearchInput = Library:Create("TextBox", {
                    Name = "\0",
                    FontFace = Library.FontRegular,
                    TextSize = Library.FontSize - 2,
                    Parent = EmojiSearchBox.Instance,
                    Position = UDim2.new(0, 26, 0, 0),
                    Size = UDim2.new(1, -32, 1, 0),
                    PlaceholderColor3 = Library.Theme["Inactive Text"],
                    PlaceholderText = "Find emoji...",
                    TextColor3 = Library.Theme["Text"],
                    Text = "",
                    ClearTextOnFocus = false,
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    ZIndex = 26,
                    BorderSizePixel = 0
                }):AddToTheme({TextColor3 = 'Text'})

                EmojiSearchInput:Connect("Focused", function()
                    EmojiSearchStroke:ChangeItemTheme({Color = "Accent"})
                    EmojiSearchStroke:Tween({Color = Library.Theme["Accent"]})
                end)
                EmojiSearchInput:Connect("FocusLost", function()
                    EmojiSearchStroke:ChangeItemTheme({Color = "Outline"})
                    EmojiSearchStroke:Tween({Color = Library.Theme["Outline"]})
                end)

                -- Minimal Category Strip
                local CatStrip = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["EmojiPanel"].Instance,
                    Position = UDim2.new(0, 10, 0, 42),
                    Size = UDim2.new(1, -20, 0, 22),
                    BackgroundTransparency = 1,
                    ZIndex = 25,
                    BorderSizePixel = 0
                })
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = CatStrip.Instance,
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 12),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["EmojiPanel"].Instance,
                    Position = UDim2.new(0, 0, 0, 65),
                    Size = UDim2.new(1, 0, 0, 1),
                    ZIndex = 25,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({BackgroundColor3 = 'Outline'})

                local EmojiGrid = Library:Create("ScrollingFrame", {
                    Name = "\0",
                    Parent = Items["EmojiPanel"].Instance,
                    Position = UDim2.new(0, 8, 0, 70),
                    Size = UDim2.new(1, -16, 1, -104),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Active = true,
                    CanvasSize = UDim2.new(0, 0, 0, 0),
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    ScrollBarThickness = 2,
                    ScrollBarImageColor3 = Library.Theme["Accent"],
                    ZIndex = 25
                }):AddToTheme({ScrollBarImageColor3 = 'Accent'})

                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = EmojiGrid.Instance,
                    PaddingTop = UDim.new(0, 2),
                    PaddingBottom = UDim.new(0, 4)
                })

                Library:Create("UIGridLayout", {
                    Name = "\0",
                    Parent = EmojiGrid.Instance,
                    CellSize = UDim2.new(0, 36, 0, 34),
                    CellPadding = UDim2.new(0, 5, 0, 5),
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                -- Discord Hover Preview Footer
                local EmojiFooter = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["EmojiPanel"].Instance,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                    Size = UDim2.new(1, 0, 0, 30),
                    ZIndex = 25,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Inline"]
                }):AddToTheme({BackgroundColor3 = 'Inline'})

                Library:Create("Frame", {
                    Name = "\0",
                    Parent = EmojiFooter.Instance,
                    Size = UDim2.new(1, 0, 0, 1),
                    ZIndex = 26,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({BackgroundColor3 = 'Outline'})

                local FooterPreviewImg = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = EmojiFooter.Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 10, 0.5, 0),
                    Size = UDim2.new(0, 16, 0, 16),
                    Visible = false,
                    BackgroundTransparency = 1,
                    ZIndex = 26,
                    BorderSizePixel = 0
                })

                local FooterLabel = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontMono,
                    TextSize = Library.FontSize - 3,
                    Parent = EmojiFooter.Instance,
                    Position = UDim2.new(0, 10, 0, 0),
                    Size = UDim2.new(1, -20, 1, 0),
                    Text = "Select an emoji",
                    TextColor3 = Library.Theme["Inactive Text"],
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    ZIndex = 26,
                    BorderSizePixel = 0
                }):AddToTheme({TextColor3 = 'Inactive Text'})

                local function SetFooterPreview(Entry)
                    if not Entry then
                        FooterPreviewImg.Instance.Visible = false
                        FooterLabel.Instance.Position = UDim2.new(0, 10, 0, 0)
                        FooterLabel.Instance.Text = "Select an emoji"
                        FooterLabel:ChangeItemTheme({TextColor3 = "Inactive Text"})
                        FooterLabel.Instance.TextColor3 = Library.Theme["Inactive Text"]
                        return
                    end
                    local Cached = EmojiAssetCache[Entry.code]
                    if Cached and Cached ~= "FAIL" then
                        FooterPreviewImg.Instance.Image = Cached
                        FooterPreviewImg.Instance.Visible = true
                        FooterLabel.Instance.Position = UDim2.new(0, 32, 0, 0)
                    else
                        FooterPreviewImg.Instance.Visible = false
                        FooterLabel.Instance.Position = UDim2.new(0, 10, 0, 0)
                    end
                    FooterLabel.Instance.Text = ":" .. Entry.name .. ":"
                    FooterLabel:ChangeItemTheme({TextColor3 = "Text"})
                    FooterLabel.Instance.TextColor3 = Library.Theme["Text"]
                end

                local function RefreshEmojiFilter()
                    local Query = string.lower(string.gsub(EmojiSearchInput.Instance.Text or "", "^%s*(.-)%s*$", "%1"))
                    for _, Cell in ipairs(EmojiCells) do
                        local E = Cell.entry
                        local CatOk = (CurrentCategory == "All") or (E.cat == CurrentCategory)
                        local SearchOk = (Query == "")
                            or (string.find(E.name, Query, 1, true) ~= nil)
                            or (string.find(E.kw, Query, 1, true) ~= nil)
                        Cell.btn.Instance.Visible = (CatOk and SearchOk)
                    end
                    EmojiGrid.Instance.CanvasPosition = Vector2.zero
                end

                local CatButtons = { }
                for Idx, CatName in ipairs({ "All", "Faces", "Hands", "Vibes" }) do
                    local IsAct = (CatName == CurrentCategory)
                    local CBtn = Library:Create("TextButton", {
                        Name = "\0",
                        FontFace = Library.FontSemiBold,
                        TextSize = Library.FontSize - 3,
                        Parent = CatStrip.Instance,
                        Text = CatName,
                        TextColor3 = IsAct and Library.Theme["Text"] or Library.Theme["Inactive Text"],
                        AutoButtonColor = false,
                        LayoutOrder = Idx,
                        Size = UDim2.new(0, 0, 1, 0),
                        AutomaticSize = Enum.AutomaticSize.X,
                        BackgroundTransparency = 1,
                        ZIndex = 26,
                        BorderSizePixel = 0
                    }):AddToTheme({TextColor3 = IsAct and 'Text' or 'Inactive Text'})

                    local CBar = Library:Create("Frame", {
                        Name = "\0",
                        Parent = CBtn.Instance,
                        AnchorPoint = Vector2.new(0, 1),
                        Position = UDim2.new(0, 0, 1, 0),
                        Size = UDim2.new(1, 0, 0, 2),
                        BackgroundTransparency = IsAct and 0 or 1,
                        ZIndex = 26,
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Accent"]
                    }):AddToTheme({BackgroundColor3 = 'Accent'})
                    Library:Create("UICorner", { Name = "\0", Parent = CBar.Instance, CornerRadius = UDim.new(1, 0) })

                    CatButtons[CatName] = { btn = CBtn, bar = CBar }

                    CBtn:Connect("MouseButton1Down", function()
                        CurrentCategory = CatName
                        for Name, Data in pairs(CatButtons) do
                            local Active = (Name == CurrentCategory)
                            Data.btn:ChangeItemTheme({TextColor3 = Active and "Text" or "Inactive Text"})
                            Data.btn:Tween({TextColor3 = Active and Library.Theme["Text"] or Library.Theme["Inactive Text"]})
                            Data.bar:Tween({BackgroundTransparency = Active and 0 or 1})
                        end
                        RefreshEmojiFilter()
                    end)
                end

                Library:Connect(EmojiSearchInput.Instance:GetPropertyChangedSignal("Text"), RefreshEmojiFilter)

                -- Live :shortcode: Autocomplete Popover (above input left)
                local AutocompleteMatches = { }
                Items["AutocompletePanel"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Card"].Instance,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 12, 1, -68),
                    Size = UDim2.new(0, 212, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Visible = false,
                    ZIndex = 24,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({BackgroundColor3 = 'Background'})
                Library:Create("UICorner", { Name = "\0", Parent = Items["AutocompletePanel"].Instance, CornerRadius = UDim.new(0, 8) })
                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["AutocompletePanel"].Instance,
                    Color = Library.Theme["Outline"],
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Items["AutocompletePanel"].Instance,
                    PaddingTop = UDim.new(0, 4),
                    PaddingBottom = UDim.new(0, 4),
                    PaddingLeft = UDim.new(0, 4),
                    PaddingRight = UDim.new(0, 4)
                })
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = Items["AutocompletePanel"].Instance,
                    Padding = UDim.new(0, 2),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                local AutocompleteRows = { }
                for Slot = 1, 5 do
                    local ARow = Library:Create("TextButton", {
                        Name = "\0",
                        Parent = Items["AutocompletePanel"].Instance,
                        Size = UDim2.new(1, 0, 0, 26),
                        Text = "",
                        AutoButtonColor = false,
                        Visible = false,
                        LayoutOrder = Slot,
                        ZIndex = 25,
                        BorderSizePixel = 0,
                        BackgroundTransparency = (Slot == 1) and 0 or 1,
                        BackgroundColor3 = Library.Theme["Hovered Element"]
                    }):AddToTheme({BackgroundColor3 = 'Hovered Element'})
                    Library:Create("UICorner", { Name = "\0", Parent = ARow.Instance, CornerRadius = UDim.new(0, 6) })

                    local AImg = Library:Create("ImageLabel", {
                        Name = "\0",
                        Parent = ARow.Instance,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, 8, 0.5, 0),
                        Size = UDim2.new(0, 16, 0, 16),
                        Visible = false,
                        BackgroundTransparency = 1,
                        ZIndex = 26,
                        BorderSizePixel = 0
                    })
                    local AFallback = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = 13,
                        Parent = ARow.Instance,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, 8, 0.5, 0),
                        Size = UDim2.new(0, 16, 0, 16),
                        Text = "",
                        TextColor3 = Library.Theme["Text"],
                        BackgroundTransparency = 1,
                        ZIndex = 26,
                        BorderSizePixel = 0
                    }):AddToTheme({TextColor3 = 'Text'})

                    local AText = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.FontMono,
                        TextSize = Library.FontSize - 2,
                        Parent = ARow.Instance,
                        Position = UDim2.new(0, 30, 0, 0),
                        Size = UDim2.new(1, -36, 1, 0),
                        Text = "",
                        TextColor3 = Library.Theme["Text"],
                        BackgroundTransparency = 1,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        ZIndex = 26,
                        BorderSizePixel = 0
                    }):AddToTheme({TextColor3 = 'Text'})

                    ARow:OnHover(function()
                        ARow:Tween({BackgroundTransparency = 0})
                    end, function()
                        if Slot ~= 1 then
                            ARow:Tween({BackgroundTransparency = 1})
                        end
                    end)

                    AutocompleteRows[Slot] = { row = ARow, img = AImg, fb = AFallback, label = AText }
                end

                -- Docked Bottom Composer Bar
                local ComposerDock = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["Card"].Instance,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.new(0, 0, 1, 0),
                    Size = UDim2.new(1, 0, 0, 62),
                    BackgroundColor3 = Library.Theme["Background"],
                    BackgroundTransparency = 0.55,
                    BorderSizePixel = 0
                }):AddToTheme({BackgroundColor3 = 'Background'})

                Library:Create("Frame", {
                    Name = "\0",
                    Parent = ComposerDock.Instance,
                    Position = UDim2.new(0, 0, 0, 0),
                    Size = UDim2.new(1, 0, 0, 1),
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Outline"]
                }):AddToTheme({BackgroundColor3 = 'Outline'})

                Items["InputBox"] = Library:Create("Frame", {
                    Name = "\0",
                    Parent = ComposerDock.Instance,
                    AnchorPoint = Vector2.new(0, 0.5),
                    Position = UDim2.new(0, 12, 0.5, 0),
                    Size = UDim2.new(1, -24, 0, 42),
                    ClipsDescendants = true,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Background"]
                }):AddToTheme({BackgroundColor3 = 'Background'})
                Library:Create("UICorner", { Name = "\0", Parent = Items["InputBox"].Instance, CornerRadius = UDim.new(0, 10) })
                Items["InputStroke"] = Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Items["InputBox"].Instance,
                    Color = Library.Theme["Outline"],
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})

                Items["Input"] = Library:Create("TextBox", {
                    Name = "\0",
                    FontFace = Library.FontRegular,
                    TextSize = Library.FontSize - 1,
                    Parent = Items["InputBox"].Instance,
                    PlaceholderColor3 = Library.Theme["Inactive Text"],
                    PlaceholderText = "Message #global-chat...",
                    TextColor3 = Library.Theme["Text"],
                    Text = "",
                    Position = UDim2.new(0, 14, 0, 0),
                    Size = UDim2.new(1, -132, 1, 0),
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    ClearTextOnFocus = false,
                    BorderSizePixel = 0
                }):AddToTheme({TextColor3 = 'Text'})

                Items["CharCount"] = Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontMono,
                    TextSize = Library.FontSize - 4,
                    Parent = Items["InputBox"].Instance,
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -114, 0.5, 0),
                    TextColor3 = Library.Theme["Inactive Text"],
                    Text = "0/240",
                    Visible = false,
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    BorderSizePixel = 0
                }):AddToTheme({TextColor3 = 'Inactive Text'})

                local function ApplyAutocompleteChoice(Entry)
                    if not Entry then return end
                    local Cur = Items["Input"].Instance.Text or ""
                    local Replaced = string.gsub(Cur, ":[%w_%+%-]*$", Entry.char .. " ")
                    if #Replaced <= 240 then
                        Items["Input"].Instance.Text = Replaced
                        Items["Input"].Instance.CursorPosition = #Replaced + 1
                    end
                    Items["AutocompletePanel"].Instance.Visible = false
                    table.clear(AutocompleteMatches)
                end

                for Slot = 1, 5 do
                    AutocompleteRows[Slot].row:Connect("MouseButton1Down", function()
                        ApplyAutocompleteChoice(AutocompleteMatches[Slot])
                    end)
                end

                local function HydratePickerTwemojis()
                    if EmojiAssetsHydrated then return end
                    EmojiAssetsHydrated = true
                    for _, Cell in ipairs(EmojiCells) do
                        ApplyTwemojiAsync(Cell.img.Instance, Cell.fb.Instance, Cell.entry.code)
                    end
                end

                local function SetEmojiPickerOpen(State)
                    EmojiPickerOpen = State == true
                    Items["EmojiPanel"].Instance.Visible = EmojiPickerOpen
                    if EmojiPickerOpen then
                        Items["AutocompletePanel"].Instance.Visible = false
                        HydratePickerTwemojis()
                    else
                        SetFooterPreview(nil)
                    end
                    if Items["EmojiButton"] then
                        Items["EmojiButton"]:Tween({BackgroundTransparency = EmojiPickerOpen and 0 or 1})
                    end
                    if Items["EmojiIcon"] then
                        Items["EmojiIcon"]:ChangeItemTheme({ImageColor3 = EmojiPickerOpen and "Accent" or "Inactive Text"})
                        Items["EmojiIcon"]:Tween({ImageColor3 = EmojiPickerOpen and Library.Theme["Accent"] or Library.Theme["Inactive Text"]})
                    end
                end

                for Idx, Entry in ipairs(EmojiCatalog) do
                    local EBtn = Library:Create("TextButton", {
                        Name = "\0",
                        Parent = EmojiGrid.Instance,
                        Text = "",
                        AutoButtonColor = false,
                        LayoutOrder = Idx,
                        ZIndex = 26,
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        BackgroundColor3 = Library.Theme["Hovered Element"]
                    }):AddToTheme({BackgroundColor3 = 'Hovered Element'})
                    Library:Create("UICorner", { Name = "\0", Parent = EBtn.Instance, CornerRadius = UDim.new(0, 7) })

                    local EImg = Library:Create("ImageLabel", {
                        Name = "\0",
                        Parent = EBtn.Instance,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Size = UDim2.new(0, 21, 0, 21),
                        Visible = false,
                        BackgroundTransparency = 1,
                        ZIndex = 27,
                        BorderSizePixel = 0
                    })

                    local EFallback = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.Font,
                        TextSize = 16,
                        Parent = EBtn.Instance,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Size = UDim2.new(1, 0, 1, 0),
                        Text = Entry.char,
                        TextColor3 = Library.Theme["Text"],
                        BackgroundTransparency = 1,
                        ZIndex = 27,
                        BorderSizePixel = 0
                    }):AddToTheme({TextColor3 = 'Text'})

                    EBtn:OnHover(function()
                        EBtn:Tween({BackgroundTransparency = 0})
                        EImg:Tween({Size = UDim2.new(0, 24, 0, 24)})
                        SetFooterPreview(Entry)
                    end, function()
                        EBtn:Tween({BackgroundTransparency = 1})
                        EImg:Tween({Size = UDim2.new(0, 21, 0, 21)})
                    end)

                    EBtn:Connect("MouseButton1Down", function()
                        local Cur = Items["Input"].Instance.Text or ""
                        if #Cur + #Entry.char <= 240 then
                            Items["Input"].Instance.Text = Cur .. Entry.char
                            Items["Input"].Instance.CursorPosition = #Items["Input"].Instance.Text + 1
                        end
                    end)

                    EmojiCells[Idx] = { entry = Entry, btn = EBtn, img = EImg, fb = EFallback }
                end

                -- Monochrome Lucide Vector Smile Button (never a yellow text emoji)
                Items["EmojiButton"] = Library:Create("TextButton", {
                    Name = "\0",
                    Parent = Items["InputBox"].Instance,
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -78, 0.5, 0),
                    Size = UDim2.new(0, 30, 0, 30),
                    Text = "",
                    AutoButtonColor = false,
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    BackgroundColor3 = Library.Theme["Hovered Element"]
                }):AddToTheme({BackgroundColor3 = 'Hovered Element'})
                Library:Create("UICorner", { Name = "\0", Parent = Items["EmojiButton"].Instance, CornerRadius = UDim.new(0, 8) })

                local SmileAsset = GetSmileIconAsset()
                if SmileAsset then
                    Items["EmojiIcon"] = Library:Create("ImageLabel", {
                        Name = "\0",
                        Parent = Items["EmojiButton"].Instance,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Size = UDim2.new(0, 16, 0, 16),
                        BackgroundTransparency = 1,
                        Image = SmileAsset,
                        ImageColor3 = Library.Theme["Inactive Text"],
                        BorderSizePixel = 0
                    }):AddToTheme({ImageColor3 = 'Inactive Text'})
                else
                    -- Geometric monochrome vector fallback when getcustomasset is unavailable
                    local VecFace = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Items["EmojiButton"].Instance,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Position = UDim2.new(0.5, 0, 0.5, 0),
                        Size = UDim2.new(0, 15, 0, 15),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0
                    })
                    Library:Create("UICorner", { Name = "\0", Parent = VecFace.Instance, CornerRadius = UDim.new(1, 0) })
                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = VecFace.Instance,
                        Color = Library.Theme["Inactive Text"],
                        Thickness = 1.4,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    }):AddToTheme({Color = 'Inactive Text'})
                    for _, EyeX in ipairs({ 4, 9 }) do
                        local Eye = Library:Create("Frame", {
                            Name = "\0",
                            Parent = VecFace.Instance,
                            Position = UDim2.new(0, EyeX, 0, 4),
                            Size = UDim2.new(0, 2, 0, 2),
                            BorderSizePixel = 0,
                            BackgroundColor3 = Library.Theme["Inactive Text"]
                        }):AddToTheme({BackgroundColor3 = 'Inactive Text'})
                        Library:Create("UICorner", { Name = "\0", Parent = Eye.Instance, CornerRadius = UDim.new(1, 0) })
                    end
                    local Mouth = Library:Create("Frame", {
                        Name = "\0",
                        Parent = VecFace.Instance,
                        AnchorPoint = Vector2.new(0.5, 0),
                        Position = UDim2.new(0.5, 0, 0, 9),
                        Size = UDim2.new(0, 6, 0, 2),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Inactive Text"]
                    }):AddToTheme({BackgroundColor3 = 'Inactive Text'})
                    Library:Create("UICorner", { Name = "\0", Parent = Mouth.Instance, CornerRadius = UDim.new(1, 0) })
                end

                Items["EmojiButton"]:OnHover(function()
                    Items["EmojiButton"]:Tween({BackgroundTransparency = 0})
                    if Items["EmojiIcon"] and not EmojiPickerOpen then
                        Items["EmojiIcon"]:Tween({ImageColor3 = Library.Theme["Text"]})
                    end
                end, function()
                    if not EmojiPickerOpen then
                        Items["EmojiButton"]:Tween({BackgroundTransparency = 1})
                        if Items["EmojiIcon"] then
                            Items["EmojiIcon"]:Tween({ImageColor3 = Library.Theme["Inactive Text"]})
                        end
                    end
                end)

                Items["EmojiButton"]:Connect("MouseButton1Down", function()
                    SetEmojiPickerOpen(not EmojiPickerOpen)
                end)

                -- Close picker when clicking outside
                Library:Connect(UserInputService.InputBegan, function(InputObj)
                    if not EmojiPickerOpen then return end
                    if InputObj.UserInputType ~= Enum.UserInputType.MouseButton1 and InputObj.UserInputType ~= Enum.UserInputType.Touch then
                        return
                    end
                    if Items["EmojiPanel"]:IsMouseOverFrame() or Items["EmojiButton"]:IsMouseOverFrame() then
                        return
                    end
                    SetEmojiPickerOpen(false)
                end)

                Items["Input"]:Connect("Focused", function()
                    Items["InputStroke"]:ChangeItemTheme({Color = "Accent"})
                    Items["InputStroke"]:Tween({Color = Library.Theme["Accent"]})
                end)

                Items["Input"]:Connect("FocusLost", function(EnterPressed)
                    Items["InputStroke"]:ChangeItemTheme({Color = "Outline"})
                    Items["InputStroke"]:Tween({Color = Library.Theme["Outline"]})
                    if EnterPressed then
                        SetEmojiPickerOpen(false)
                        Items["AutocompletePanel"].Instance.Visible = false
                        local Text = Items["Input"].Instance.Text
                        if Text and #string.gsub(Text, "%s+", "") > 0 then
                            Chat:Send(Text)
                        end
                    else
                        task.delay(0.12, function()
                            if Items["AutocompletePanel"] and Items["AutocompletePanel"].Instance.Parent then
                                Items["AutocompletePanel"].Instance.Visible = false
                            end
                        end)
                    end
                end)

                -- Tab key completes top :shortcode: match while typing
                Library:Connect(UserInputService.InputBegan, function(InputObj)
                    if InputObj.KeyCode == Enum.KeyCode.Tab and Items["Input"].Instance:IsFocused() and #AutocompleteMatches > 0 then
                        task.defer(function()
                            local Cleaned = string.gsub(Items["Input"].Instance.Text, "\t", "")
                            Items["Input"].Instance.Text = Cleaned
                            ApplyAutocompleteChoice(AutocompleteMatches[1])
                        end)
                    end
                end)

                Library:Connect(Items["Input"].Instance:GetPropertyChangedSignal("Text"), function()
                    local Current = Items["Input"].Instance.Text
                    if #Current > 240 then
                        Current = string.sub(Current, 1, 240)
                        Items["Input"].Instance.Text = Current
                    end

                    if Items["CharCount"] then
                        local Len = #Current
                        Items["CharCount"].Instance.Visible = (Len >= 160)
                        if Len >= 160 then
                            Items["CharCount"].Instance.Text = tostring(Len) .. "/240"
                            Items["CharCount"].Instance.TextColor3 = (Len >= 225) and Color3.fromRGB(245, 158, 11) or Library.Theme["Inactive Text"]
                        end
                    end

                    -- Update live :shortcode: autocomplete
                    local Partial = string.match(Current, ":([%w_%+%-]+)$")
                    table.clear(AutocompleteMatches)
                    if Partial and #Partial >= 2 and not EmojiPickerOpen then
                        local LowerP = string.lower(Partial)
                        for _, Entry in ipairs(EmojiCatalog) do
                            if string.sub(Entry.name, 1, #LowerP) == LowerP or string.find(Entry.name, LowerP, 1, true) then
                                AutocompleteMatches[#AutocompleteMatches + 1] = Entry
                                if #AutocompleteMatches >= 5 then break end
                            end
                        end
                    end

                    if #AutocompleteMatches > 0 then
                        for Slot = 1, 5 do
                            local RowUi = AutocompleteRows[Slot]
                            local Match = AutocompleteMatches[Slot]
                            if Match then
                                RowUi.row.Instance.Visible = true
                                RowUi.label.Instance.Text = ":" .. Match.name .. ":"
                                RowUi.fb.Instance.Text = Match.char
                                RowUi.fb.Instance.Visible = true
                                RowUi.img.Instance.Visible = false
                                ApplyTwemojiAsync(RowUi.img.Instance, RowUi.fb.Instance, Match.code)
                            else
                                RowUi.row.Instance.Visible = false
                            end
                        end
                        Items["AutocompletePanel"].Instance.Visible = true
                    else
                        Items["AutocompletePanel"].Instance.Visible = false
                    end
                end)

                Items["SendButton"] = Library:Create("TextButton", {
                    Name = "\0",
                    Parent = Items["InputBox"].Instance,
                    AnchorPoint = Vector2.new(1, 0.5),
                    Position = UDim2.new(1, -6, 0.5, 0),
                    Size = UDim2.new(0, 66, 0, 30),
                    Text = "",
                    AutoButtonColor = false,
                    BorderSizePixel = 0,
                    BackgroundColor3 = Library.Theme["Accent"]
                }):AddToTheme({BackgroundColor3 = 'Accent'})
                Library:Create("UICorner", { Name = "\0", Parent = Items["SendButton"].Instance, CornerRadius = UDim.new(0, 8) })

                local SendInner = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Items["SendButton"].Instance,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = UDim2.new(0, 0, 1, 0),
                    AutomaticSize = Enum.AutomaticSize.X,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0
                })
                Library:Create("UIListLayout", {
                    Name = "\0",
                    Parent = SendInner.Instance,
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 5),
                    SortOrder = Enum.SortOrder.LayoutOrder
                })

                Items["SendIcon"] = Library:Create("ImageLabel", {
                    Name = "\0",
                    Parent = SendInner.Instance,
                    LayoutOrder = 1,
                    Image = "rbxassetid://77568172255959",
                    ImageColor3 = Library:GetContrastColor(Library.Theme["Accent"]),
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0, 12, 0, 12),
                    BorderSizePixel = 0
                }):AddToTheme({ImageColor3 = function() return Library:GetContrastColor(Library.Theme["Accent"]) end})

                Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontSemiBold,
                    TextSize = Library.FontSize - 2,
                    Parent = SendInner.Instance,
                    LayoutOrder = 2,
                    Text = "Send",
                    TextColor3 = Library:GetContrastColor(Library.Theme["Accent"]),
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    BorderSizePixel = 0
                }):AddToTheme({TextColor3 = function() return Library:GetContrastColor(Library.Theme["Accent"]) end})

                Items["SendButton"]:OnHover(function()
                    Items["SendButton"]:Tween({BackgroundTransparency = 0.16})
                end, function()
                    Items["SendButton"]:Tween({BackgroundTransparency = 0})
                end)

                Chat._CloseEmojiPicker = function()
                    SetEmojiPickerOpen(false)
                end

                Chat.Items = Items
            end

            local function UpdateSelfProfileUI(Profile)
                if type(Profile) ~= "table" then return end
                Chat.SelfProfile = Profile
                if Profile.isOwner == true then
                    Chat.IsOwner = true
                end
                if Items["SelfName"] and Items["SelfName"].Instance.Parent then
                    local Disp = tostring(Profile.displayName or Profile.username or "")
                    if Disp ~= "" then
                        Items["SelfName"].Instance.Text = Disp
                    end
                end
                if Items["SelfAvatar"] and Items["SelfAvatar"].Instance.Parent and type(Profile.avatarUrl) == "string" and Profile.avatarUrl ~= "" then
                    ApplyAvatarAsync(Items["SelfAvatar"].Instance, Profile.avatarUrl, LocalUserId)
                end
                if Items["SelfRole"] and Items["SelfRole"].Instance.Parent then
                    local RoleStr = tostring(Profile.role or (Chat.IsOwner and "OWNER" or ""))
                    if RoleStr ~= "" then
                        local RCol = ParseHexColor(Profile.roleColor, Library.Theme["Accent"])
                        Items["SelfRole"].Instance.Text = string.upper(RoleStr)
                        Items["SelfRole"].Instance.TextColor3 = RCol
                        Items["SelfRole"].Instance.BackgroundColor3 = RCol
                        Items["SelfRole"].Instance.Visible = true
                    end
                end
            end

            local function SetStatus(Mode, DotColor, EmptyHint)
                Chat.Mode = Mode
                if Items["StatusDot"] and Items["StatusDot"].Instance.Parent then
                    Items["StatusDot"]:Tween({BackgroundColor3 = DotColor})
                end
                if Items["StatusHalo"] and Items["StatusHalo"].Instance.Parent then
                    Items["StatusHalo"]:Tween({BackgroundColor3 = DotColor})
                end
                if Items["OnlineText"] and Items["OnlineText"].Instance.Parent then
                    local IsLive = (Mode == "LIVE" or Mode == "POLL")
                    Items["OnlineText"]:ChangeItemTheme({TextColor3 = IsLive and "Text" or "Inactive Text"})
                    Items["OnlineText"]:Tween({TextColor3 = Library.Theme[IsLive and "Text" or "Inactive Text"]})
                end
                if EmptyHint and Items["EmptyState"] and Items["EmptyState"].Instance.Parent and #Chat.RenderedRows == 0 then
                    Items["EmptyState"].Instance.Text = EmptyHint
                end
            end

            function Chat:SetOnlineCount(Count)
                Chat.OnlineCount = math.max(0, tonumber(Count) or 0)
                if Items["OnlineText"] and Items["OnlineText"].Instance.Parent then
                    Items["OnlineText"].Instance.Text = string.format("%d online", Chat.OnlineCount)
                end
            end

            local function ScrollToBottom(Instant)
                task.defer(function()
                    local Scroller = Items["Messages"] and Items["Messages"].Instance
                    local Layout = Items["MessagesLayout"] and Items["MessagesLayout"].Instance
                    if not Scroller or not Layout or not Scroller.Parent then return end
                    local TargetY = math.max(0, Layout.AbsoluteContentSize.Y + 24 - Scroller.AbsoluteSize.Y)
                    if Instant then
                        Scroller.CanvasPosition = Vector2.new(0, TargetY)
                    else
                        Items["Messages"]:Tween({CanvasPosition = Vector2.new(0, TargetY)}, TweenInfo.new(0.18, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                    end
                end)
            end

            local function FormatTimestamp(Ms)
                local Secs = tonumber(Ms)
                if not Secs or Secs <= 0 then
                    return os.date("%H:%M")
                end
                if Secs > 1e11 then
                    Secs = math.floor(Secs / 1000)
                end
                return os.date("%H:%M", Secs)
            end

            local function ClearFeed(NoticeText)
                for _, Row in ipairs(Chat.RenderedRows) do
                    if Row and Row.Instance and Row.Instance.Parent then
                        Row.Instance:Destroy()
                    end
                end
                table.clear(Chat.RenderedRows)
                table.clear(Chat.SeenIds)
                Chat.LastRenderedMeta = nil
                Chat.LastMessageId = 0
                if Items["EmptyWrap"] and Items["EmptyWrap"].Instance.Parent then
                    Items["EmptyWrap"].Instance.Visible = true
                end
                if Items["EmptyState"] and Items["EmptyState"].Instance.Parent then
                    Items["EmptyState"].Instance.Visible = true
                    Items["EmptyState"].Instance.Text = NoticeText or "Chat cleared."
                end
            end

            local function RenderSystemNotice(NoticeText)
                if type(NoticeText) ~= "string" or NoticeText == "" then return end
                local Scroller = Items["Messages"] and Items["Messages"].Instance
                if not Scroller or not Scroller.Parent then return end

                if Items["EmptyWrap"] and Items["EmptyWrap"].Instance.Parent then
                    Items["EmptyWrap"].Instance.Visible = false
                end

                Chat.LastRenderedMeta = nil

                local Row = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Scroller,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    LayoutOrder = (Chat.LastMessageId > 0 and Chat.LastMessageId + 1) or (#Chat.RenderedRows + 1),
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0
                })
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Row.Instance,
                    PaddingTop = UDim.new(0, 4),
                    PaddingBottom = UDim.new(0, 4)
                })

                local Pill = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Row.Instance,
                    AnchorPoint = Vector2.new(0.5, 0),
                    Position = UDim2.new(0.5, 0, 0, 0),
                    Size = UDim2.new(1, -16, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = Library.Theme["Background"],
                    BackgroundTransparency = 0.3,
                    BorderSizePixel = 0
                }):AddToTheme({BackgroundColor3 = 'Background'})
                Library:Create("UICorner", { Name = "\0", Parent = Pill.Instance, CornerRadius = UDim.new(0, 7) })
                Library:Create("UIStroke", {
                    Name = "\0",
                    Parent = Pill.Instance,
                    Color = Library.Theme["Outline"],
                    Transparency = 0.35,
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                }):AddToTheme({Color = 'Outline'})
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = Pill.Instance,
                    PaddingTop = UDim.new(0, 6),
                    PaddingBottom = UDim.new(0, 6),
                    PaddingLeft = UDim.new(0, 12),
                    PaddingRight = UDim.new(0, 12)
                })

                Library:Create("TextLabel", {
                    Name = "\0",
                    FontFace = Library.FontRegular,
                    TextSize = Library.FontSize - 2,
                    Parent = Pill.Instance,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Text = NoticeText,
                    TextWrapped = true,
                    TextColor3 = Library.Theme["Inactive Text"],
                    BackgroundTransparency = 1,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    BorderSizePixel = 0
                }):AddToTheme({TextColor3 = 'Inactive Text'})

                table.insert(Chat.RenderedRows, Row)
                ScrollToBottom(false)
            end

            local function RenderMessage(Msg, AnimateIn)
                if type(Msg) ~= "table" then return end
                local MsgId = tonumber(Msg.id)
                if MsgId then
                    if Chat.SeenIds[MsgId] then
                        return
                    end
                    Chat.SeenIds[MsgId] = true
                    if MsgId > Chat.LastMessageId then
                        Chat.LastMessageId = MsgId
                    end
                end

                local RawContent = tostring(Msg.content or "")
                if RawContent == "" then return end
                local Content = ReplaceEmojis(RawContent)

                if Items["EmptyWrap"] and Items["EmptyWrap"].Instance.Parent then
                    Items["EmptyWrap"].Instance.Visible = false
                end

                local Scroller = Items["Messages"].Instance
                local Layout = Items["MessagesLayout"].Instance
                local NearBottom = (Layout.AbsoluteContentSize.Y - (Scroller.CanvasPosition.Y + Scroller.AbsoluteSize.Y)) < 110

                local MsgDiscordId = tostring(Msg.discordId or "")
                local MsgClientId = tostring(Msg.clientId or "")
                local MsgUserId = tonumber(Msg.userId) or 0
                local MsgRole = tostring(Msg.role or "")
                local MsgRoleColor = ParseHexColor(Msg.roleColor, Library.Theme["Accent"])
                local IsAnnouncement = Msg.isAnnouncement == true
                local CreatedAtMs = tonumber(Msg.createdAt) or (os.time() * 1000)

                local IsSelf = (MsgClientId ~= "" and MsgClientId == ClientId)
                    or (Chat.DiscordId ~= "" and MsgDiscordId ~= "" and MsgDiscordId == Chat.DiscordId)
                    or (LocalUserId > 0 and MsgUserId == LocalUserId)

                local SenderDisplay = tostring(Msg.displayName or Msg.username or "Player")
                local SenderUser = tostring(Msg.username or SenderDisplay)
                local SenderKey = (MsgDiscordId ~= "" and ("dc:" .. MsgDiscordId))
                    or (MsgClientId ~= "" and MsgClientId)
                    or (MsgUserId > 0 and ("rbx:" .. tostring(MsgUserId)))
                    or SenderUser

                -- Minimal Left-Accented Announcement Callout
                if IsAnnouncement then
                    Chat.LastRenderedMeta = nil

                    local Row = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Scroller,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                        LayoutOrder = MsgId or (#Chat.RenderedRows + 1),
                        BorderSizePixel = 0
                    })
                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Row.Instance,
                        PaddingTop = UDim.new(0, 6),
                        PaddingBottom = UDim.new(0, 6)
                    })

                    local Banner = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Row.Instance,
                        Size = UDim2.new(1, 0, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                        ClipsDescendants = true,
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Background"]
                    }):AddToTheme({BackgroundColor3 = 'Background'})
                    Library:Create("UICorner", { Name = "\0", Parent = Banner.Instance, CornerRadius = UDim.new(0, 9) })
                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = Banner.Instance,
                        Color = Library.Theme["Accent"],
                        Transparency = 0.58,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    }):AddToTheme({Color = 'Accent'})

                    local LeftBar = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Banner.Instance,
                        Size = UDim2.new(0, 3, 1, 0),
                        BorderSizePixel = 0,
                        BackgroundColor3 = Library.Theme["Accent"]
                    }):AddToTheme({BackgroundColor3 = 'Accent'})

                    local BannerBody = Library:Create("Frame", {
                        Name = "\0",
                        Parent = Banner.Instance,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                        BorderSizePixel = 0
                    })
                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = BannerBody.Instance,
                        PaddingTop = UDim.new(0, 9),
                        PaddingBottom = UDim.new(0, 9),
                        PaddingLeft = UDim.new(0, 14),
                        PaddingRight = UDim.new(0, 12)
                    })
                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = BannerBody.Instance,
                        Padding = UDim.new(0, 4),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    local AnnMeta = Library:Create("Frame", {
                        Name = "\0",
                        Parent = BannerBody.Instance,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 16),
                        LayoutOrder = 1,
                        BorderSizePixel = 0
                    })
                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = AnnMeta.Instance,
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0, 6),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    local AnnTag = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.FontBold,
                        TextSize = Library.FontSize - 5,
                        Parent = AnnMeta.Instance,
                        Text = "ANNOUNCEMENT",
                        TextColor3 = Library.Theme["Accent"],
                        BackgroundColor3 = Library.Theme["Accent"],
                        BackgroundTransparency = 0.84,
                        Size = UDim2.new(0, 0, 0, 15),
                        AutomaticSize = Enum.AutomaticSize.X,
                        LayoutOrder = 1,
                        BorderSizePixel = 0
                    }):AddToTheme({TextColor3 = 'Accent', BackgroundColor3 = 'Accent'})
                    Library:Create("UICorner", { Name = "\0", Parent = AnnTag.Instance, CornerRadius = UDim.new(0, 4) })
                    Library:Create("UIPadding", { Name = "\0", Parent = AnnTag.Instance, PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5) })

                    Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.FontSemiBold,
                        TextSize = Library.FontSize - 3,
                        Parent = AnnMeta.Instance,
                        Text = SenderDisplay,
                        TextColor3 = Library.Theme["Text"],
                        BackgroundTransparency = 1,
                        LayoutOrder = 2,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        BorderSizePixel = 0
                    }):AddToTheme({TextColor3 = 'Text'})

                    Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.FontMono,
                        TextSize = Library.FontSize - 4,
                        Parent = AnnMeta.Instance,
                        Text = FormatTimestamp(CreatedAtMs),
                        TextColor3 = Library.Theme["Inactive Text"],
                        BackgroundTransparency = 1,
                        LayoutOrder = 3,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        BorderSizePixel = 0
                    }):AddToTheme({TextColor3 = 'Inactive Text'})

                    Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.FontMedium,
                        TextSize = Library.FontSize - 1,
                        Parent = BannerBody.Instance,
                        Text = Content,
                        TextColor3 = Library.Theme["Text"],
                        TextWrapped = true,
                        LineHeight = 1.16,
                        Size = UDim2.new(1, 0, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                        LayoutOrder = 2,
                        BackgroundTransparency = 1,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        BorderSizePixel = 0
                    }):AddToTheme({TextColor3 = 'Text'})

                    table.insert(Chat.RenderedRows, Row)
                    while #Chat.RenderedRows > Chat.MaxMessages do
                        local Oldest = table.remove(Chat.RenderedRows, 1)
                        if Oldest and Oldest.Instance and Oldest.Instance.Parent then
                            Oldest.Instance:Destroy()
                        end
                    end
                    if NearBottom or IsSelf then ScrollToBottom(not AnimateIn) end
                    return
                end

                -- Clean Flat Discord-Style Row (grouped consecutive messages)
                local Prev = Chat.LastRenderedMeta
                local IsFirstRow = (#Chat.RenderedRows == 0)
                local IsGrouped = (Prev ~= nil)
                    and (Prev.key == SenderKey)
                    and (math.abs(CreatedAtMs - Prev.at) <= 120000)

                Chat.LastRenderedMeta = { key = SenderKey, at = CreatedAtMs }

                local Row = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Scroller,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    LayoutOrder = MsgId or (#Chat.RenderedRows + 1),
                    BorderSizePixel = 0
                })

                if not IsGrouped and not IsFirstRow then
                    Library:Create("UIPadding", {
                        Name = "\0",
                        Parent = Row.Instance,
                        PaddingTop = UDim.new(0, 8)
                    })
                end

                local RowSurface = Library:Create("Frame", {
                    Name = "\0",
                    Parent = Row.Instance,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    BackgroundColor3 = Library.Theme["Tab"],
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0
                }):AddToTheme({BackgroundColor3 = 'Tab'})
                Library:Create("UICorner", { Name = "\0", Parent = RowSurface.Instance, CornerRadius = UDim.new(0, 8) })
                Library:Create("UIPadding", {
                    Name = "\0",
                    Parent = RowSurface.Instance,
                    PaddingTop = UDim.new(0, IsGrouped and 2 or 5),
                    PaddingBottom = UDim.new(0, IsGrouped and 2 or 5),
                    PaddingLeft = UDim.new(0, 6),
                    PaddingRight = UDim.new(0, 8)
                })

                local HoverTimeLabel = nil
                RowSurface:OnHover(function()
                    RowSurface:Tween({BackgroundTransparency = 0.52}, TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                    if HoverTimeLabel then
                        HoverTimeLabel:Tween({TextTransparency = 0.25}, TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                    end
                end, function()
                    RowSurface:Tween({BackgroundTransparency = 1}, TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                    if HoverTimeLabel then
                        HoverTimeLabel:Tween({TextTransparency = 1}, TweenInfo.new(0.14, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                    end
                end)

                local JumboList = ParseJumboEmojis(Content)

                local function BuildMessageContent(ParentInst, LeftOffset, LayoutOrd)
                    if JumboList then
                        local JumboRow = Library:Create("Frame", {
                            Name = "\0",
                            Parent = ParentInst,
                            Position = UDim2.new(0, LeftOffset, 0, 0),
                            Size = UDim2.new(1, -LeftOffset, 0, 30),
                            LayoutOrder = LayoutOrd or 1,
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0
                        })
                        Library:Create("UIListLayout", {
                            Name = "\0",
                            Parent = JumboRow.Instance,
                            FillDirection = Enum.FillDirection.Horizontal,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            Padding = UDim.new(0, 6),
                            SortOrder = Enum.SortOrder.LayoutOrder
                        })
                        for JIdx, Entry in ipairs(JumboList) do
                            local JSlot = Library:Create("Frame", {
                                Name = "\0",
                                Parent = JumboRow.Instance,
                                Size = UDim2.new(0, 28, 0, 28),
                                LayoutOrder = JIdx,
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0
                            })
                            local JImg = Library:Create("ImageLabel", {
                                Name = "\0",
                                Parent = JSlot.Instance,
                                Size = UDim2.new(1, 0, 1, 0),
                                Visible = false,
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0
                            })
                            local JFb = Library:Create("TextLabel", {
                                Name = "\0",
                                FontFace = Library.FontRegular,
                                TextSize = 21,
                                Parent = JSlot.Instance,
                                Size = UDim2.new(1, 0, 1, 0),
                                Text = Entry.char,
                                TextColor3 = Library.Theme["Text"],
                                BackgroundTransparency = 1,
                                BorderSizePixel = 0
                            }):AddToTheme({TextColor3 = 'Text'})
                            ApplyTwemojiAsync(JImg.Instance, JFb.Instance, Entry.code)
                        end
                        return
                    end

                    local BodyText = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.FontRegular,
                        TextSize = Library.FontSize - 1,
                        Parent = ParentInst,
                        Position = UDim2.new(0, LeftOffset, 0, 0),
                        Size = UDim2.new(1, -LeftOffset, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                        LayoutOrder = LayoutOrd or 1,
                        TextColor3 = Library.Theme["Text"],
                        TextTransparency = AnimateIn and 0.55 or 0.04,
                        LineHeight = 1.18,
                        Text = Content,
                        RichText = false,
                        TextWrapped = true,
                        BackgroundTransparency = 1,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextYAlignment = Enum.TextYAlignment.Top,
                        BorderSizePixel = 0
                    }):AddToTheme({TextColor3 = 'Text'})

                    if AnimateIn then
                        BodyText:Tween({TextTransparency = 0.04}, TweenInfo.new(0.15, Enum.EasingStyle.Quart, Enum.EasingDirection.Out))
                    end
                end

                if IsGrouped then
                    HoverTimeLabel = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.FontMono,
                        TextSize = Library.FontSize - 5,
                        Parent = RowSurface.Instance,
                        Position = UDim2.new(0, 0, 0, 3),
                        Size = UDim2.new(0, 38, 0, 14),
                        Text = FormatTimestamp(CreatedAtMs),
                        TextColor3 = Library.Theme["Inactive Text"],
                        TextTransparency = 1,
                        BackgroundTransparency = 1,
                        TextXAlignment = Enum.TextXAlignment.Right,
                        BorderSizePixel = 0
                    }):AddToTheme({TextColor3 = 'Inactive Text'})
                    BuildMessageContent(RowSurface.Instance, 46, 1)
                else
                    local AvatarWrap = Library:Create("Frame", {
                        Name = "\0",
                        Parent = RowSurface.Instance,
                        Position = UDim2.new(0, 0, 0, 1),
                        Size = UDim2.new(0, 34, 0, 34),
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0
                    })

                    local AvatarImg = Library:Create("ImageLabel", {
                        Name = "\0",
                        Parent = AvatarWrap.Instance,
                        Size = UDim2.new(1, 0, 1, 0),
                        BackgroundColor3 = Library.Theme["Background"],
                        ScaleType = Enum.ScaleType.Crop,
                        BorderSizePixel = 0
                    }):AddToTheme({BackgroundColor3 = 'Background'})
                    Library:Create("UICorner", { Name = "\0", Parent = AvatarImg.Instance, CornerRadius = UDim.new(1, 0) })
                    local AvatarRing = Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = AvatarImg.Instance,
                        Color = (MsgRole ~= "" and MsgRoleColor) or Library.Theme["Outline"],
                        Transparency = (MsgRole ~= "") and 0.45 or 0.25,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    })
                    if MsgRole == "" then
                        AvatarRing:AddToTheme({Color = 'Outline'})
                    end
                    ApplyAvatarAsync(AvatarImg.Instance, Msg.avatarUrl, MsgUserId)

                    local AvatarOnlineDot = Library:Create("Frame", {
                        Name = "\0",
                        Parent = AvatarWrap.Instance,
                        AnchorPoint = Vector2.new(1, 1),
                        Position = UDim2.new(1, 0, 1, 0),
                        Size = UDim2.new(0, 9, 0, 9),
                        BackgroundColor3 = Color3.fromRGB(52, 211, 153),
                        BorderSizePixel = 0,
                        ZIndex = 2
                    })
                    Library:Create("UICorner", { Name = "\0", Parent = AvatarOnlineDot.Instance, CornerRadius = UDim.new(1, 0) })
                    Library:Create("UIStroke", {
                        Name = "\0",
                        Parent = AvatarOnlineDot.Instance,
                        Color = Library.Theme["Inline"],
                        Thickness = 2,
                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    }):AddToTheme({Color = 'Inline'})

                    local MsgColumn = Library:Create("Frame", {
                        Name = "\0",
                        Parent = RowSurface.Instance,
                        BackgroundTransparency = 1,
                        Position = UDim2.new(0, 46, 0, 0),
                        Size = UDim2.new(1, -46, 0, 0),
                        AutomaticSize = Enum.AutomaticSize.Y,
                        BorderSizePixel = 0
                    })
                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = MsgColumn.Instance,
                        FillDirection = Enum.FillDirection.Vertical,
                        Padding = UDim.new(0, 3),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    local MetaRow = Library:Create("Frame", {
                        Name = "\0",
                        Parent = MsgColumn.Instance,
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 17),
                        LayoutOrder = 1,
                        BorderSizePixel = 0
                    })
                    Library:Create("UIListLayout", {
                        Name = "\0",
                        Parent = MetaRow.Instance,
                        FillDirection = Enum.FillDirection.Horizontal,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0, 6),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })

                    local NameLabel = Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.FontSemiBold,
                        TextSize = Library.FontSize - 1,
                        Parent = MetaRow.Instance,
                        TextColor3 = (MsgRole ~= "" and MsgRoleColor) or (IsSelf and Library.Theme["Accent"]) or Library.Theme["Text"],
                        Text = SenderDisplay,
                        RichText = false,
                        LayoutOrder = 1,
                        BackgroundTransparency = 1,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        BorderSizePixel = 0
                    })
                    if MsgRole == "" then
                        NameLabel:AddToTheme({TextColor3 = IsSelf and 'Accent' or 'Text'})
                    end

                    if SenderUser ~= "" and string.lower(SenderUser) ~= string.lower(SenderDisplay) then
                        Library:Create("TextLabel", {
                            Name = "\0",
                            FontFace = Library.FontRegular,
                            TextSize = Library.FontSize - 3,
                            Parent = MetaRow.Instance,
                            TextColor3 = Library.Theme["Inactive Text"],
                            TextTransparency = 0.25,
                            Text = "@" .. SenderUser,
                            LayoutOrder = 2,
                            BackgroundTransparency = 1,
                            AutomaticSize = Enum.AutomaticSize.XY,
                            BorderSizePixel = 0
                        }):AddToTheme({TextColor3 = 'Inactive Text'})
                    end

                    if MsgRole ~= "" then
                        local Badge = Library:Create("TextLabel", {
                            Name = "\0",
                            FontFace = Library.FontBold,
                            TextSize = Library.FontSize - 5,
                            Parent = MetaRow.Instance,
                            Text = string.upper(MsgRole),
                            TextColor3 = MsgRoleColor,
                            BackgroundColor3 = MsgRoleColor,
                            BackgroundTransparency = 0.85,
                            Size = UDim2.new(0, 0, 0, 15),
                            AutomaticSize = Enum.AutomaticSize.X,
                            LayoutOrder = 3,
                            BorderSizePixel = 0
                        })
                        Library:Create("UICorner", { Name = "\0", Parent = Badge.Instance, CornerRadius = UDim.new(0, 4) })
                        Library:Create("UIPadding", { Name = "\0", Parent = Badge.Instance, PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5) })
                        Library:Create("UIStroke", {
                            Name = "\0",
                            Parent = Badge.Instance,
                            Color = MsgRoleColor,
                            Transparency = 0.62,
                            ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                        })
                    end

                    Library:Create("TextLabel", {
                        Name = "\0",
                        FontFace = Library.FontMono,
                        TextSize = Library.FontSize - 4,
                        Parent = MetaRow.Instance,
                        TextColor3 = Library.Theme["Inactive Text"],
                        TextTransparency = 0.2,
                        Text = FormatTimestamp(CreatedAtMs),
                        LayoutOrder = 4,
                        BackgroundTransparency = 1,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        BorderSizePixel = 0
                    }):AddToTheme({TextColor3 = 'Inactive Text'})

                    BuildMessageContent(MsgColumn.Instance, 0, 2)
                end

                table.insert(Chat.RenderedRows, Row)
                while #Chat.RenderedRows > Chat.MaxMessages do
                    local Oldest = table.remove(Chat.RenderedRows, 1)
                    if Oldest and Oldest.Instance and Oldest.Instance.Parent then
                        Oldest.Instance:Destroy()
                    end
                end

                if NearBottom or IsSelf then
                    ScrollToBottom(not AnimateIn)
                end
            end

            local function CloseSocket()
                if Chat.Socket then
                    pcall(function()
                        Chat.Socket:Close()
                    end)
                    Chat.Socket = nil
                end
            end

            local ActiveSession = 0

            local function FetchSelfProfileHttp()
                if Chat.DiscordId == "" then return end
                task.spawn(function()
                    local UName, DName = GetIdentity()
                    local Path = string.format(
                        "/profile?discordId=%s&username=%s&displayName=%s",
                        HttpService:UrlEncode(Chat.DiscordId),
                        HttpService:UrlEncode(UName),
                        HttpService:UrlEncode(DName)
                    )
                    local Ok, _, Data = ApiRequest("GET", Path, nil)
                    if Ok and type(Data) == "table" and type(Data.profile) == "table" then
                        UpdateSelfProfileUI(Data.profile)
                    end
                end)
            end

            local function StartHttpPolling(SessionId)
                SetStatus("POLL", Color3.fromRGB(52, 211, 153), "No messages yet — say hello!")
                FetchSelfProfileHttp()

                Library:Thread(function()
                    local FirstBatch = true
                    while not Chat.Disposed and SessionId == ActiveSession do
                        local Query = string.format(
                            "/messages?since=%d&limit=60&clientId=%s",
                            Chat.LastMessageId,
                            HttpService:UrlEncode(ClientId)
                        )
                        local Ok, Status, Data = ApiRequest("GET", Query, nil)

                        if Chat.Disposed or SessionId ~= ActiveSession then
                            return
                        end

                        if Ok and type(Data) == "table" then
                            Chat.Connected = true
                            SetStatus("POLL", Color3.fromRGB(52, 211, 153), "No messages yet — say hello!")
                            if Data.online ~= nil then
                                Chat:SetOnlineCount(Data.online)
                            end
                            if type(Data.messages) == "table" then
                                for _, Msg in ipairs(Data.messages) do
                                    RenderMessage(Msg, not FirstBatch)
                                end
                                FirstBatch = false
                            end
                        elseif Status == 401 then
                            Chat.Connected = false
                            SetStatus("AUTH ERR", Color3.fromRGB(239, 68, 68), "Invalid Global Chat API key (401 Unauthorized).")
                            return
                        else
                            Chat.Connected = false
                            SetStatus("RETRY", Color3.fromRGB(245, 158, 11), "Unable to reach Global Chat API — retrying...")
                        end

                        task.wait(math.max(1.2, tonumber(Chat.PollInterval) or 2.5))
                    end
                end)
            end

            function Chat:Disconnect()
                ActiveSession += 1
                Chat.Connected = false
                CloseSocket()

                local BaseUrl = NormalizeBaseUrl(_Url)
                if BaseUrl ~= "" and _ApiKey ~= "" then
                    task.spawn(function()
                        ApiRequest("POST", "/leave", { clientId = ClientId })
                    end)
                end

                SetStatus("OFFLINE", Library.Theme["Inactive Text"])
            end

            function Chat:Connect()
                if Chat.Disposed then return end

                ActiveSession += 1
                local SessionId = ActiveSession
                Chat.Connected = false
                CloseSocket()

                local BaseUrl = NormalizeBaseUrl(_Url)
                if BaseUrl == "" or _ApiKey == "" then
                    SetStatus("SETUP", Color3.fromRGB(245, 158, 11), "Set GlobalChatConfig.Url & ApiKey to connect.")
                    return
                end

                SetStatus("SYNCING", Color3.fromRGB(245, 158, 11), "Connecting to Global Chat...")

                Library:Thread(function()
                    local WsConnect = GetWebSocketConnect()
                    if WsConnect then
                        local UName, DName = GetIdentity()
                        local WsUrl = string.format(
                            "%s/ws?key=%s&clientId=%s&userId=%d&discordId=%s&username=%s&displayName=%s",
                            ToWebSocketUrl(BaseUrl),
                            HttpService:UrlEncode(_ApiKey),
                            HttpService:UrlEncode(ClientId),
                            LocalUserId,
                            HttpService:UrlEncode(Chat.DiscordId),
                            HttpService:UrlEncode(UName),
                            HttpService:UrlEncode(DName)
                        )

                        local Ok, Sock = pcall(WsConnect, WsUrl)
                        if Chat.Disposed or SessionId ~= ActiveSession then
                            if Ok and Sock then pcall(function() Sock:Close() end) end
                            return
                        end

                        if Ok and Sock then
                            Chat.Socket = Sock
                            Chat.Connected = true
                            SetStatus("LIVE", Color3.fromRGB(52, 211, 153), "No messages yet — say hello!")

                            local MsgSignal = Sock.OnMessage or Sock.MessageReceived
                            if MsgSignal then
                                MsgSignal:Connect(function(Raw)
                                    if Chat.Disposed or SessionId ~= ActiveSession then return end
                                    if Raw == "pong" then return end

                                    local DecOk, Payload = pcall(function()
                                        return HttpService:JSONDecode(Raw)
                                    end)
                                    if not DecOk or type(Payload) ~= "table" then return end

                                    if Payload.online ~= nil then
                                        Chat:SetOnlineCount(Payload.online)
                                    end

                                    if Payload.type == "init" then
                                        if type(Payload.self) == "table" then
                                            UpdateSelfProfileUI(Payload.self)
                                        end
                                        if type(Payload.messages) == "table" then
                                            for _, Msg in ipairs(Payload.messages) do
                                                RenderMessage(Msg, false)
                                            end
                                            ScrollToBottom(true)
                                        end
                                    elseif Payload.type == "message" and type(Payload.message) == "table" then
                                        RenderMessage(Payload.message, true)
                                    elseif Payload.type == "purge" then
                                        local ByName = tostring(Payload.by or "Owner")
                                        ClearFeed("Chat cleared by " .. ByName .. ".")
                                    elseif Payload.type == "notice" and Payload.message then
                                        RenderSystemNotice(tostring(Payload.message))
                                    elseif Payload.type == "error" and Payload.error then
                                        Library:Notification({
                                            Name = "Global Chat",
                                            Description = tostring(Payload.error),
                                            Duration = 3,
                                            Color = Color3.fromRGB(239, 68, 68)
                                        })
                                    end
                                end)
                            end

                            local CloseSignal = Sock.OnClose or Sock.Closed
                            if CloseSignal then
                                CloseSignal:Connect(function()
                                    if Chat.Disposed or SessionId ~= ActiveSession then return end
                                    Chat.Socket = nil
                                    Chat.Connected = false
                                    SetStatus("RETRY", Color3.fromRGB(245, 158, 11), "Connection closed — switching to HTTP polling...")
                                    task.delay(1.5, function()
                                        if not Chat.Disposed and SessionId == ActiveSession then
                                            StartHttpPolling(SessionId)
                                        end
                                    end)
                                end)
                            end

                            Library:Thread(function()
                                while not Chat.Disposed and SessionId == ActiveSession and Chat.Socket == Sock do
                                    task.wait(25)
                                    if Chat.Disposed or SessionId ~= ActiveSession or Chat.Socket ~= Sock then break end
                                    local PingOk = pcall(function()
                                        Sock:Send("ping")
                                    end)
                                    if not PingOk then break end
                                end
                            end)

                            return
                        end
                    end

                    StartHttpPolling(SessionId)
                end)
            end

            function Chat:Send(RawText)
                local Clean = string.gsub(tostring(RawText or ""), "^%s+", "")
                Clean = string.gsub(Clean, "%s+$", "")
                if Clean == "" then return end

                local BaseUrl = NormalizeBaseUrl(_Url)
                if BaseUrl == "" or _ApiKey == "" then
                    Library:Notification({
                        Name = "Global Chat",
                        Description = "Configure GlobalChatConfig.Url and ApiKey first.",
                        Duration = 3,
                        Color = Color3.fromRGB(245, 158, 11)
                    })
                    return
                end

                local Now = os.clock()
                if not Chat.IsOwner and (Now - Chat.LastSendTime < 1.2) then
                    Library:Notification({
                        Name = "Global Chat",
                        Description = "Slow down — wait a moment before sending again.",
                        Duration = 2,
                        Color = Color3.fromRGB(245, 158, 11)
                    })
                    return
                end
                Chat.LastSendTime = Now

                if Chat._CloseEmojiPicker then Chat._CloseEmojiPicker() end
                Items["Input"].Instance.Text = ""
                local UName, DName = GetIdentity()
                local Outgoing = string.sub(ReplaceEmojis(Clean), 1, 240)

                if Chat.Socket then
                    local SentOk = pcall(function()
                        Chat.Socket:Send(HttpService:JSONEncode({
                            type = "send",
                            content = Outgoing,
                            username = UName,
                            displayName = DName,
                        }))
                    end)
                    if SentOk then
                        return
                    end
                    CloseSocket()
                end

                task.spawn(function()
                    local Ok, Status, Data = ApiRequest("POST", "/messages", {
                        clientId = ClientId,
                        userId = LocalUserId,
                        discordId = Chat.DiscordId,
                        username = UName,
                        displayName = DName,
                        content = Outgoing,
                    })

                    if Ok and type(Data) == "table" then
                        if Data.online ~= nil then
                            Chat:SetOnlineCount(Data.online)
                        end
                        if Data.notice then
                            RenderSystemNotice(tostring(Data.notice))
                        end
                        if type(Data.message) == "table" then
                            RenderMessage(Data.message, true)
                        end
                    else
                        local ErrMsg = (type(Data) == "table" and Data.error) or ("Failed to send (HTTP " .. tostring(Status) .. ")")
                        Library:Notification({
                            Name = "Global Chat",
                            Description = tostring(ErrMsg),
                            Duration = 3,
                            Color = Color3.fromRGB(239, 68, 68)
                        })
                    end
                end)
            end

            function Chat:Configure(NewUrl, NewApiKey)
                _Url = tostring(NewUrl or "")
                _ApiKey = tostring(NewApiKey or "")
                Chat:Connect()
            end

            Items["SendButton"]:Connect("MouseButton1Down", function()
                Chat:Send(Items["Input"].Instance.Text)
            end)

            Items["ReconnectButton"]:Connect("MouseButton1Down", function()
                Chat:Connect()
            end)

            local PrevCleanup = Library.GlobalChatCleanup
            Library.GlobalChatCleanup = function()
                Chat.Disposed = true
                Chat:Disconnect()
                if PrevCleanup then
                    pcall(PrevCleanup)
                end
            end

            if Chat.AutoConnect then
                Chat:Connect()
            end

            Self.GlobalChat = Chat
            return setmetatable(Chat, Library)
        end

        Library.Init = function(Self)
            local GlobalOverride = (typeof(getgenv) == "function" and type(getgenv().GlobalChatConfig) == "table" and getgenv().GlobalChatConfig) or { }
            local HasChatUrl = (type(GlobalOverride.Url) == "string" and GlobalOverride.Url ~= "") or (Library.GlobalChatConfig and type(Library.GlobalChatConfig.Url) == "string" and Library.GlobalChatConfig.Url ~= "")
            if Library.GlobalChatConfig and Library.GlobalChatConfig.Enabled and HasChatUrl and not Self._GlobalChatCreated then
                Self:GlobalChat()
            end

            local SettingsPage = Self:Page({Name = "Settings", Icon = "rbxassetid://71354798783833"})

            local ConfigName
            local ConfigSelected
            local ConfigsFolder = Library.Directory .. Library.Folders.Configs .. "/"

            local Notify = function(Name, Description, Color)
                Library:Notification({
                    Name = Name,
                    Description = Description or "",
                    Duration = 3,
                    Color = Color or Library.Theme.Accent
                })
            end

            local SuccessColor = Color3.fromRGB(52, 255, 126)
            local ErrorColor = Color3.fromRGB(255, 80, 80)

            do -- Profiles
                local ConfigsSection = SettingsPage:Section({Name = "Profiles", Side = 1})

                local ConfigsList = ConfigsSection:ListBox({
                    Flag = "Configs",
                    Items = { },
                    Multi = false,
                    Height = 200,
                    Callback = function(Value)
                        ConfigSelected = Value
                    end
                })

                ConfigsSection:Textbox({
                    Name = "Config name",
                    Flag = "ConfigName",
                    Placeholder = "Config name",
                    Callback = function(Value)
                        ConfigName = Value
                    end
                })

                ConfigsSection:Button({
                    Name = "Create",
                    Callback = function()
                        if not ConfigName or ConfigName == "" then
                            Notify("Error", "Config name can't be empty.", ErrorColor)
                            return
                        end

                        if isfile(ConfigsFolder .. ConfigName .. ".json") then
                            Notify("Error", 'Config "' .. ConfigName .. '" already exists.', ErrorColor)
                            return
                        end

                        writefile(ConfigsFolder .. ConfigName .. ".json", Library:GetConfig())
                        Library:GetConfigsList(ConfigsList)
                        Notify("Success", 'Created config "' .. ConfigName .. '".', SuccessColor)
                    end
                })

                ConfigsSection:Button({
                    Name = "Load",
                    Callback = function()
                        if not ConfigSelected or ConfigSelected == "" then
                            Notify("Error", "No config selected.", ErrorColor)
                            return
                        end

                        if not isfile(ConfigsFolder .. ConfigSelected .. ".json") then
                            Notify("Error", 'Config "' .. ConfigSelected .. '" does not exist.', ErrorColor)
                            return
                        end

                        local Success, Error = Library:LoadConfig(readfile(ConfigsFolder .. ConfigSelected .. ".json"))

                        if Success then
                            Notify("Success", 'Loaded config "' .. ConfigSelected .. '".', SuccessColor)
                        else
                            Notify("Error", "Failed to load config:\n" .. tostring(Error), ErrorColor)
                        end
                    end
                })

                ConfigsSection:Button({
                    Name = "Delete",
                    Callback = function()
                        if not ConfigSelected or ConfigSelected == "" then
                            Notify("Error", "No config selected.", ErrorColor)
                            return
                        end

                        if not isfile(ConfigsFolder .. ConfigSelected .. ".json") then
                            Notify("Error", 'Config "' .. ConfigSelected .. '" does not exist.', ErrorColor)
                            return
                        end

                        delfile(ConfigsFolder .. ConfigSelected .. ".json")
                        ConfigSelected = nil
                        Library:GetConfigsList(ConfigsList)
                        Notify("Success", "Deleted config.", SuccessColor)
                    end
                })

                ConfigsSection:Button({
                    Name = "Overwrite",
                    Callback = function()
                        if not ConfigSelected or ConfigSelected == "" then
                            Notify("Error", "No config selected.", ErrorColor)
                            return
                        end

                        if not isfile(ConfigsFolder .. ConfigSelected .. ".json") then
                            Notify("Error", 'Config "' .. ConfigSelected .. '" does not exist.', ErrorColor)
                            return
                        end

                        writefile(ConfigsFolder .. ConfigSelected .. ".json", Library:GetConfig())
                        Notify("Success", 'Overwrote config "' .. ConfigSelected .. '".', SuccessColor)
                    end
                })

                Library:GetConfigsList(ConfigsList)
            end

            do -- Autoload
                local AutoloadSection = SettingsPage:Section({Name = "Autoload", Side = 1})

                AutoloadSection:Button({
                    Name = "Set selected as autoload",
                    Callback = function()
                        if not ConfigSelected or ConfigSelected == "" then
                            Notify("Error", "No config selected.", ErrorColor)
                            return
                        end

                        if not isfile(ConfigsFolder .. ConfigSelected .. ".json") then
                            Notify("Error", 'Config "' .. ConfigSelected .. '" does not exist.', ErrorColor)
                            return
                        end

                        writefile(Library.Directory .. "/autoload.json", readfile(ConfigsFolder .. ConfigSelected .. ".json"))
                        Notify("Success", 'Set "' .. ConfigSelected .. '" as autoload.', SuccessColor)
                    end
                })

                AutoloadSection:Button({
                    Name = "Clear autoload",
                    Callback = function()
                        writefile(Library.Directory .. "/autoload.json", "")
                        Notify("Success", "Cleared autoload.", SuccessColor)
                    end
                })
            end

            do -- Theming
                local ThemingSection = SettingsPage:Section({Name = "Theming", Side = 2})
                local ThemeReady = false

                ThemingSection:Dropdown({
                    Name = "Theme",
                    Flag = "SelectedTheme",
                    Items = Library.ThemeOrder,
                    Default = "Preset",
                    Callback = function(Value)
                        if not Library:ApplyTheme(Value) then
                            return
                        end

                        if ThemeReady and not Library._LoadingConfig then
                            Notify("Theme", 'Applied "' .. Value .. '" theme.', SuccessColor)
                        end
                    end
                })

                ThemeReady = true
                ThemingSection:Divider()

                for Index, Value in Library.Theme do
                    ThemingSection:Label({Name = Index}):Colorpicker({
                        Name = Index,
                        Flag = Index .. "Theming",
                        Default = Value,
                        Callback = function(Color)
                            Library.Theme[Index] = Color
                            Library:ChangeTheme(Index, Color)
                        end
                    })
                end
            end

            do -- Menu
                local MenuSection = SettingsPage:Section({Name = "Menu", Side = 2})

                MenuSection:Label({Name = "Menu Keybind"}):Keybind({
                    Name = "Menu Keybind",
                    Flag = "MenuKeybind",
                    Default = Enum.KeyCode.RightShift,
                    Mode = "Toggle",
                    Callback = function()
                        if Library.Flags["MenuKeybind"] and Library.Flags["MenuKeybind"].Key then
                            Library.MenuKeybind = Library.Flags["MenuKeybind"].Key
                            if Self.UpdateKeybindHint then
                                Self:UpdateKeybindHint()
                            end
                        end
                    end
                })

                if Self.Watermark then
                    MenuSection:Toggle({
                        Name = "Watermark",
                        Flag = "Watermark",
                        Default = true,
                        Callback = function(Value)
                            Self.Watermark:SetVisibility(Value)
                        end
                    })
                end

                if Self.KeybindList then
                    MenuSection:Toggle({
                        Name = "Keybind List",
                        Flag = "KeybindList",
                        Default = true,
                        Callback = function(Value)
                            Self.KeybindList:SetVisibility(Value)
                        end
                    })
                end

                if type(rawget(Self, "ESPPreview")) == "table" then
                    MenuSection:Toggle({
                        Name = "ESP Preview",
                        Flag = "ESPPreview",
                        Default = true,
                        Callback = function(Value)
                            Self.ESPPreview:SetVisibility(Value)
                        end
                    })
                end

                MenuSection:Divider()

                MenuSection:Button({
                    Name = "Unload",
                    Callback = function()
                        Notify("Unloading", "Library is being unloaded.", Library.Theme.Accent)
                        task.delay(0.35, function()
                            Library:Exit()
                        end)
                    end
                })
            end

            do -- Utilities
                local ExtraSection = SettingsPage:Section({Name = "Utilities", Side = 1})

                local StreamerSession = 0
                local StreamerConns = { }

                local function CleanupStreamerConns()
                    for _, Conn in ipairs(StreamerConns) do
                        pcall(function() Conn:Disconnect() end)
                    end
                    table.clear(StreamerConns)
                end

                ExtraSection:Toggle({
                    Name = "Streamer / Anonymous Mode",
                    Flag = "UI_AnonymousMode",
                    Default = false,
                    Callback = function(state)
                        StreamerSession += 1
                        local MySession = StreamerSession
                        getgenv().StreamerModeEnabled = state
                        CleanupStreamerConns()
                        if not state then return end
                        task.spawn(function()
                            local lp = Players.LocalPlayer
                            if not lp then return end
                            local name, displayName = lp.Name, lp.DisplayName
                            local roots, watched = setmetatable({}, { __mode = "k" }), setmetatable({}, { __mode = "k" })
                            local function isText(v) local c = v.ClassName; return c == "TextLabel" or c == "TextButton" or c == "TextBox" end
                            local function censor(v)
                                local text = v.Text
                                if text and (text:find(name, 1, true) or text:find(displayName, 1, true)) then
                                    v.Text = text:gsub(name, "Streamer", 1):gsub(displayName, "Streamer", 1)
                                end
                            end
                            local function uncensor(v)
                                local text = v.Text
                                if text and text:find("Streamer", 1, true) then v.Text = text:gsub("Streamer", displayName) end
                            end
                            local function watch(root)
                                if not root or roots[root] or StreamerSession ~= MySession then return end
                                roots[root] = true
                                for _, v in root:GetDescendants() do
                                    if isText(v) and not watched[v] then
                                        watched[v] = true
                                        censor(v)
                                        table.insert(StreamerConns, v:GetPropertyChangedSignal("Text"):Connect(function()
                                            if getgenv().StreamerModeEnabled and StreamerSession == MySession then censor(v) end
                                        end))
                                    end
                                end
                                table.insert(StreamerConns, root.ChildAdded:Connect(function(child)
                                    if StreamerSession == MySession then
                                        task.defer(function() watch(child) end)
                                    end
                                end))
                            end
                            local pg = lp:WaitForChild("PlayerGui", 10)
                            if pg and StreamerSession == MySession then watch(pg) end
                            local cg = (typeof(gethui) == "function" and select(2, pcall(gethui))) or CoreGui
                            if typeof(cg) == "Instance" and StreamerSession == MySession then pcall(watch, cg) end
                            while getgenv().StreamerModeEnabled and StreamerSession == MySession do
                                for _, p in Players:GetPlayers() do if p.Character then pcall(watch, p.Character) end end
                                task.wait(2)
                            end
                            CleanupStreamerConns()
                            for v in watched do if v.Parent then pcall(uncensor, v) end end
                        end)
                    end
                })

                ExtraSection:Button({
                    Name = "Copy Discord Link",
                    Callback = function()
                        if typeof(setclipboard) == "function" then
                            setclipboard("https://discord.gg/XFcesXdeb")
                            Notify("Discord", "Copied Discord link to clipboard!", SuccessColor)
                        end
                    end
                })
            end

            do -- Server
                local ServerSection = SettingsPage:Section({Name = "Server", Side = 2})
                local TeleportService = game:GetService("TeleportService")

                local function requestAPI(url)
                    local reqFn = (typeof(request) == "function" and request)
                        or (typeof(http_request) == "function" and http_request)
                        or (syn and typeof(syn.request) == "function" and syn.request)
                        or (http and typeof(http.request) == "function" and http.request)
                    if reqFn then
                        local ok, res = pcall(reqFn, { Url = url, Method = "GET", Headers = { ["Accept"] = "application/json" } })
                        if ok and type(res) == "table" and type(res.Body) == "string" and #res.Body > 2 then
                            if not res.StatusCode or (res.StatusCode >= 200 and res.StatusCode < 300) then
                                return res.Body
                            end
                        end
                    end
                    local okGet, body = pcall(function() return game:HttpGet(url) end)
                    if okGet and type(body) == "string" and #body > 2 then return body end
                    return nil
                end

                local function getServers(sortOrder, maxPages)
                    sortOrder, maxPages = sortOrder or "Desc", maxPages or 1
                    for _, proxy in { "games.roblox.com", "games.roproxy.com", "games.proxy.rblx.trade" } do
                        local allServers, cursor, pageCount = {}, "", 0
                        while pageCount < maxPages do
                            pageCount += 1
                            local url = `https://{proxy}/v1/games/{game.PlaceId}/servers/Public?sortOrder={sortOrder}&limit=100&excludeFullGames=true` .. (cursor ~= "" and `&cursor={cursor}` or "")
                            local body = requestAPI(url)
                            local ok, data = false, nil
                            if type(body) == "string" and body ~= "" then
                                ok, data = pcall(function() return HttpService:JSONDecode(body) end)
                            end
                            if ok and type(data) == "table" and type(data.data) == "table" then
                                for _, s in data.data do table.insert(allServers, s) end
                                if type(data.nextPageCursor) == "string" and data.nextPageCursor ~= "" then cursor = data.nextPageCursor else break end
                            else
                                break
                            end
                        end
                        if #allServers > 0 then return allServers end
                    end
                    return nil
                end

                local function teleportTo(jobId)
                    local ok, err = pcall(function()
                        TeleportService:TeleportToPlaceInstance(game.PlaceId, jobId, LocalPlayer)
                    end)
                    if not ok then
                        Notify("Server", `Teleport failed: {err}`, ErrorColor)
                    end
                end

                ServerSection:Button({
                    Name = "Rejoin Server",
                    Callback = function()
                        pcall(function()
                            Notify("Server", "Rejoining server...", Library.Theme.Accent)
                            if #Players:GetPlayers() <= 1 then
                                LocalPlayer:Kick("\nRejoining...")
                                task.wait()
                                TeleportService:Teleport(game.PlaceId, LocalPlayer)
                            else
                                TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
                            end
                        end)
                    end
                })

                ServerSection:Button({
                    Name = "Join Lowest Ping Server",
                    Callback = function()
                        task.spawn(function()
                            Notify("Server", "Scanning for lowest ping server...", Library.Theme.Accent)
                            local servers = getServers("Desc", 3)
                            local bestServer, lowestPing = nil, math.huge
                            if servers then
                                for _, s in servers do
                                    if s.id ~= game.JobId and type(s.playing) == "number" and s.playing > 0 and s.playing < s.maxPlayers then
                                        local ping = tonumber(s.ping)
                                        if ping and ping > 0 and ping < lowestPing then lowestPing, bestServer = ping, s end
                                    end
                                end
                                if not bestServer then
                                    local highestFps = 0
                                    for _, s in servers do
                                        if s.id ~= game.JobId and type(s.playing) == "number" and s.playing > 0 and s.playing < s.maxPlayers then
                                            local fps = tonumber(s.fps) or 60
                                            if fps > highestFps then highestFps, bestServer = fps, s end
                                        end
                                    end
                                end
                            end
                            if bestServer then
                                local pingInfo = lowestPing ~= math.huge and `{math.floor(lowestPing)}ms ping` or "optimal connection"
                                Notify("Server", `Found server: {pingInfo} ({bestServer.playing}/{bestServer.maxPlayers}). Teleporting...`, SuccessColor)
                                task.wait(0.5)
                                teleportTo(bestServer.id)
                            else
                                Notify("Server", "Failed to find lowest ping server!", ErrorColor)
                            end
                        end)
                    end
                })

                ServerSection:Button({
                    Name = "Server Hop",
                    Callback = function()
                        task.spawn(function()
                            Notify("Server", "Searching for new server...", Library.Theme.Accent)
                            local servers = getServers("Desc")
                            if servers then
                                local valid = {}
                                for _, s in servers do
                                    if s.id ~= game.JobId and type(s.playing) == "number" and type(s.maxPlayers) == "number" and s.playing < s.maxPlayers then
                                        table.insert(valid, s)
                                    end
                                end
                                if #valid > 0 then
                                    teleportTo(valid[math.random(1, #valid)].id)
                                else
                                    Notify("Server", "No other servers found!", ErrorColor)
                                end
                            else
                                Notify("Server", "API request failed!", ErrorColor)
                            end
                        end)
                    end
                })

                ServerSection:Button({
                    Name = "Join Lowest Player Server",
                    Callback = function()
                        task.spawn(function()
                            Notify("Server", "Searching for lowest player server...", Library.Theme.Accent)
                            local servers = getServers("Asc")
                            local lowest = nil
                            if servers then
                                for _, s in servers do
                                    if s.id ~= game.JobId and type(s.playing) == "number" and s.playing > 0 and s.playing < s.maxPlayers then
                                        lowest = s
                                        break
                                    end
                                end
                            end
                            if lowest then
                                teleportTo(lowest.id)
                            else
                                Notify("Server", "Failed to find lowest player server!", ErrorColor)
                            end
                        end)
                    end
                })
            end

            local AutoloadContent = readfile(Library.Directory .. "/autoload.json")

            if AutoloadContent ~= "" then
                local Success, Error = Library:LoadConfig(AutoloadContent)

                if Success then
                    Notify("Autoload", "Loaded autoload config.", SuccessColor)
                else
                    Notify("Autoload", "Failed to load autoload:\n" .. tostring(Error), ErrorColor)
                end
            end
        end
    end
end

getgenv().Library = Library
return Library
