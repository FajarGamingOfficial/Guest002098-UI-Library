local Library = {}

function Library:CreateWindow(customConfig)
    --==================== SERVICES ====================--
    local UserInputService = game:GetService("UserInputService")
    local TweenService = game:GetService("TweenService")
    local CoreGui = game:GetService("CoreGui")
    local Players = game:GetService("Players")
    local LocalPlayer = Players.LocalPlayer

    --==================== KONFIGURASI TEMA ====================--
    local CurrentTheme = {
        Bg          = Color3.fromRGB(18, 18, 24),
        Panel       = Color3.fromRGB(26, 26, 34),
        Element     = Color3.fromRGB(34, 34, 44),
        Text        = Color3.fromRGB(235, 235, 245),
        SubText     = Color3.fromRGB(150, 150, 165),
        Stroke      = Color3.fromRGB(45, 45, 58),
        Accent      = Color3.fromRGB(255, 255, 255),
    }

    local Config = {
        Title       = customConfig.Title or "Guest002098",
        Subtitle    = customConfig.Subtitle or "v1.0 • modern ui",
        Font        = Enum.Font.GothamMedium,
        FontBold    = Enum.Font.GothamBold,
        Size        = UDim2.fromOffset(420, 280),
    }

    --==================== HELPER ====================--
    local function new(class, props)
        local inst = Instance.new(class)
        for k, v in pairs(props or {}) do inst[k] = v end
        return inst
    end
    local function corner(parent, radius) return new("UICorner", { CornerRadius = UDim.new(0, radius or 6), Parent = parent }) end
    local function stroke(parent, color, thickness) return new("UIStroke", { Color = color or CurrentTheme.Stroke, Thickness = thickness or 1, Parent = parent }) end
    local function tween(inst, props, time) 
        local t = TweenService:Create(inst, TweenInfo.new(time or 0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props)
        t:Play() return t
    end

    --==================== ROOT GUI ====================--
    if CoreGui:FindFirstChild("Guest002098_UI") then CoreGui.Guest002098_UI:Destroy() end

    local ScreenGui = new("ScreenGui", {
        Name = "Guest002098_UI",
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    })

    local ok = pcall(function() ScreenGui.Parent = CoreGui end)
    if not ok then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

    --==================== MAIN WINDOW ====================--
    local Window = new("Frame", {
        Name = "Window",
        Size = Config.Size,
        Position = UDim2.new(0.5, -Config.Size.X.Offset/2, 0.5, -Config.Size.Y.Offset/2),
        BackgroundColor3 = CurrentTheme.Bg,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Parent = ScreenGui,
    })
    corner(Window, 10)
    stroke(Window, CurrentTheme.Stroke, 1)

    -- Header
    local Header = new("Frame", {
        Name = "Header",
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundColor3 = CurrentTheme.Panel,
        BorderSizePixel = 0,
        Parent = Window,
    })
    corner(Header, 10)
    new("Frame", { Size = UDim2.new(1, 0, 0, 10), Position = UDim2.new(0, 0, 1, -10), BackgroundColor3 = CurrentTheme.Panel, BorderSizePixel = 0, Parent = Header })
    new("Frame", { Size = UDim2.new(1, 0, 0, 2), Position = UDim2.new(0, 0, 1, -2), BackgroundColor3 = CurrentTheme.Accent, BorderSizePixel = 0, Parent = Header })

    -- JUDUL
    new("TextLabel", {
        Size = UDim2.new(0, 180, 0, 18), Position = UDim2.new(0, 15, 0, 6),
        BackgroundTransparency = 1, Text = Config.Title, TextColor3 = CurrentTheme.Text,
        Font = Config.FontBold, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, Parent = Header,
    })

    new("TextLabel", {
        Size = UDim2.new(0, 150, 0, 12), Position = UDim2.new(0, 15, 0, 23),
        BackgroundTransparency = 1, Text = Config.Subtitle, TextColor3 = CurrentTheme.SubText,
        Font = Config.Font, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left, Parent = Header,
    })

    -- Tombol Minimize (X)
    local MinimizeBtn = new("TextButton", {
        Size = UDim2.fromOffset(22, 22), Position = UDim2.new(1, -30, 0, 9),
        BackgroundColor3 = CurrentTheme.Element, Text = "×", TextColor3 = CurrentTheme.SubText,
        Font = Config.FontBold, TextSize = 14, AutoButtonColor = false, Parent = Header,
    })
    corner(MinimizeBtn, 4)
    MinimizeBtn.MouseEnter:Connect(function() tween(MinimizeBtn, { BackgroundColor3 = Color3.fromRGB(220, 50, 50), TextColor3 = Color3.new(1,1,1) }) end)
    MinimizeBtn.MouseLeave:Connect(function() tween(MinimizeBtn, { BackgroundColor3 = CurrentTheme.Element, TextColor3 = CurrentTheme.SubText }) end)

    --==================== SIDEBAR & PROFILE ====================--
    local Sidebar = new("Frame", {
        Name = "Sidebar", 
        Size = UDim2.new(0, 120, 1, -40),
        Position = UDim2.new(0, 0, 0, 40),
        BackgroundColor3 = CurrentTheme.Panel, 
        BorderSizePixel = 0, 
        Parent = Window,
    })

    local success, thumbnail = pcall(function() return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100) end)

    -- Avatar Profil
    local Avatar = new("ImageLabel", {
        Size = UDim2.fromOffset(30, 30),
        Position = UDim2.new(0, 10, 0, 8), 
        BackgroundColor3 = CurrentTheme.Element, 
        Image = success and thumbnail or "rbxassetid://0", 
        Parent = Sidebar,
    })
    corner(Avatar, 15)
    stroke(Avatar, CurrentTheme.Accent, 1.5)

    -- NAMA & USERNAME (PERMANEN DI-BLUR)
    new("TextLabel", {
        Size = UDim2.new(1, -60, 0, 14),
        Position = UDim2.new(0, 48, 0, 8),
        BackgroundTransparency = 1, 
        Text = "••••••••", 
        TextColor3 = CurrentTheme.SubText, 
        Font = Config.FontBold, 
        TextSize = 11, 
        TextXAlignment = Enum.TextXAlignment.Left, 
        Parent = Sidebar,
    })

    new("TextLabel", {
        Size = UDim2.new(1, -60, 0, 10), 
        Position = UDim2.new(0, 48, 0, 22),
        BackgroundTransparency = 1, 
        Text = "••••••••", 
        TextColor3 = CurrentTheme.SubText,
        Font = Config.Font, 
        TextSize = 9, 
        TextXAlignment = Enum.TextXAlignment.Left, 
        Parent = Sidebar,
    })

    -- Garis pemisah di bawah profil
    new("Frame", {
        Size = UDim2.new(1, -20, 0, 1),
        Position = UDim2.new(0, 10, 0, 48),
        BackgroundColor3 = CurrentTheme.Stroke,
        BorderSizePixel = 0,
        Parent = Sidebar,
    })

    --==================== AREA KONTEN ====================--
    local Content = new("Frame", {
        Name = "Content", 
        Size = UDim2.new(1, -130, 1, -56),
        Position = UDim2.new(0, 130, 0, 46),
        BackgroundColor3 = CurrentTheme.Bg, 
        Parent = Window,
    })
    corner(Content, 6)
    stroke(Content, CurrentTheme.Stroke, 1)

    local Tabs = {}
    local ActiveTab = nil
    local TabButtons = {}

    --==================== FUNGSI CREATE TAB ====================--
    local function CreateTab(name)
        local btn = new("TextButton", {
            Size = UDim2.new(1, -20, 0, 28),
            Position = UDim2.new(0, 10, 0, 60 + (#TabButtons * 32)),
            BackgroundColor3 = CurrentTheme.Element, 
            BackgroundTransparency = 1, 
            Text = name,
            TextColor3 = CurrentTheme.SubText, 
            Font = Config.Font, 
            TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Left, 
            AutoButtonColor = false, 
            Parent = Sidebar,
        })
        corner(btn, 6)
        new("UIPadding", { PaddingLeft = UDim.new(0, 10), Parent = btn })

        local indicator = new("Frame", {
            Size = UDim2.new(0, 2, 0, 0), 
            Position = UDim2.new(0, -10, 0.5, 0), 
            AnchorPoint = Vector2.new(0, 0.5),
            BackgroundColor3 = CurrentTheme.Accent, 
            BorderSizePixel = 0, 
            Parent = btn,
        })
        corner(indicator, 2)

        local scroll = new("ScrollingFrame", {
            Size = UDim2.fromScale(1, 1), 
            BackgroundTransparency = 1, 
            BorderSizePixel = 0,
            ScrollBarThickness = 3, 
            ScrollBarImageColor3 = CurrentTheme.Element,
            CanvasSize = UDim2.new(0, 0, 0, 0), 
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            Visible = false, 
            Parent = Content,
        })
        new("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6), Parent = scroll })
        new("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 6), Parent = scroll })

        Tabs[name] = scroll
        table.insert(TabButtons, btn)

        local function select()
            if ActiveTab == name then return end
            ActiveTab = name
            
            for n, s in pairs(Tabs) do
                if n == name then
                    s.Visible = true
                    s.Position = UDim2.new(0, 15, 0, 0)
                    tween(s, { Position = UDim2.new(0, 0, 0, 0) }, 0.2)
                else
                    s.Visible = false
                end
            end
            
            for _, b in pairs(TabButtons) do
                local isActive = (b.Text == name)
                tween(b, { TextColor3 = isActive and CurrentTheme.Text or CurrentTheme.SubText, BackgroundTransparency = isActive and 0 or 1 })
                local ind = b:FindFirstChildOfClass("Frame")
                if ind then tween(ind, { Size = isActive and UDim2.new(0, 2, 0, 14) or UDim2.new(0, 2, 0, 0) }) end
            end
        end

        btn.MouseButton1Click:Connect(select)
        btn.MouseEnter:Connect(function() if ActiveTab ~= name then tween(btn, { BackgroundTransparency = 0.5, TextColor3 = CurrentTheme.Text }) end end)
        btn.MouseLeave:Connect(function() if ActiveTab ~= name then tween(btn, { BackgroundTransparency = 1, TextColor3 = CurrentTheme.SubText }) end end)
        
        -- KEMBALIKAN OBJECT TAB AGAR BISA DITAMBAHKAN ELEMEN
        local TabObject = {}
        
        -- FUNGSI TAMBAHAN: TOMBOL
        function TabObject:AddButton(text, callback)
            local btn = new("TextButton", {
                Size = UDim2.new(1, 0, 0, 30),
                BackgroundColor3 = CurrentTheme.Element,
                Text = text,
                TextColor3 = CurrentTheme.Text,
                Font = Config.Font,
                TextSize = 11,
                AutoButtonColor = false,
                Parent = scroll,
            })
            corner(btn, 4)
            stroke(btn, CurrentTheme.Stroke, 1)
            
            btn.MouseEnter:Connect(function() tween(btn, { BackgroundColor3 = CurrentTheme.Accent, TextColor3 = CurrentTheme.Bg }) end)
            btn.MouseLeave:Connect(function() tween(btn, { BackgroundColor3 = CurrentTheme.Element, TextColor3 = CurrentTheme.Text }) end)
            btn.MouseButton1Click:Connect(function()
                if callback then callback() end
            end)
        end

        -- FUNGSI TAMBAHAN: TOGGLE
        function TabObject:AddToggle(text, default, callback)
            local isOn = default or false
            local toggleFrame = new("Frame", {
                Size = UDim2.new(1, 0, 0, 30),
                BackgroundColor3 = CurrentTheme.Element,
                Parent = scroll,
            })
            corner(toggleFrame, 4)
            stroke(toggleFrame, CurrentTheme.Stroke, 1)

            new("TextLabel", {
                Size = UDim2.new(1, -50, 1, 0),
                Position = UDim2.new(0, 10, 0, 0),
                BackgroundTransparency = 1,
                Text = text,
                TextColor3 = CurrentTheme.Text,
                Font = Config.Font,
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = toggleFrame,
            })

            local toggleBtn = new("TextButton", {
                Size = UDim2.fromOffset(36, 18),
                Position = UDim2.new(1, -46, 0.5, -9),
                BackgroundColor3 = isOn and CurrentTheme.Accent or CurrentTheme.Bg,
                Text = "",
                AutoButtonColor = false,
                Parent = toggleFrame,
            })
            corner(toggleBtn, 9)
            stroke(toggleBtn, CurrentTheme.Stroke, 1)

            local circle = new("Frame", {
                Size = UDim2.fromOffset(14, 14),
                Position = isOn and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7),
                BackgroundColor3 = isOn and CurrentTheme.Bg or CurrentTheme.SubText,
                Parent = toggleBtn,
            })
            corner(circle, 7)

            toggleBtn.MouseButton1Click:Connect(function()
                isOn = not isOn
                tween(toggleBtn, { BackgroundColor3 = isOn and CurrentTheme.Accent or CurrentTheme.Bg })
                tween(circle, { 
                    Position = isOn and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7),
                    BackgroundColor3 = isOn and CurrentTheme.Bg or CurrentTheme.SubText
                })
                if callback then callback(isOn) end
            end)
        end

        -- FUNGSI TAMBAHAN: SLIDER
        function TabObject:AddSlider(text, min, max, default, callback)
            local sliderFrame = new("Frame", {
                Size = UDim2.new(1, 0, 0, 40),
                BackgroundColor3 = CurrentTheme.Element,
                Parent = scroll,
            })
            corner(sliderFrame, 4)
            stroke(sliderFrame, CurrentTheme.Stroke, 1)

            new("TextLabel", {
                Size = UDim2.new(1, -20, 0, 15),
                Position = UDim2.new(0, 10, 0, 5),
                BackgroundTransparency = 1,
                Text = text .. ": " .. tostring(default),
                TextColor3 = CurrentTheme.Text,
                Font = Config.Font,
                TextSize = 11,
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = sliderFrame,
            })

            local bar = new("Frame", {
                Size = UDim2.new(1, -20, 0, 4),
                Position = UDim2.new(0, 10, 0, 25),
                BackgroundColor3 = CurrentTheme.Bg,
                Parent = sliderFrame,
            })
            corner(bar, 2)

            local fill = new("Frame", {
                Size = UDim2.new((default - min) / (max - min), 0, 1, 0),
                BackgroundColor3 = CurrentTheme.Accent,
                Parent = bar,
            })
            corner(fill, 2)

            local dragging = false
            bar.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = true
                    local percent = math.clamp((input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
                    fill.Size = UDim2.new(percent, 0, 1, 0)
                    local val = math.floor(min + ((max - min) * percent))
                    sliderFrame:FindFirstChildOfClass("TextLabel").Text = text .. ": " .. tostring(val)
                    if callback then callback(val) end
                end
            end)
            UserInputService.InputChanged:Connect(function(input)
                if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    local percent = math.clamp((input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
                    fill.Size = UDim2.new(percent, 0, 1, 0)
                    local val = math.floor(min + ((max - min) * percent))
                    sliderFrame:FindFirstChildOfClass("TextLabel").Text = text .. ": " .. tostring(val)
                    if callback then callback(val) end
                end
            end)
            UserInputService.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = false
                end
            end)
        end

        return TabObject
    end

    --==================== ANIMASI MINIMIZE KE AVATAR ====================--
    local MinimizedIcon = new("ImageButton", {
        Size = UDim2.fromOffset(0, 0),
        Position = UDim2.new(0, 15, 1, -75), 
        BackgroundColor3 = CurrentTheme.Panel,
        Image = success and thumbnail or "rbxassetid://0", 
        Visible = false, 
        Parent = ScreenGui, 
        ZIndex = 999,
        AutoButtonColor = false
    })
    corner(MinimizedIcon, 22)
    stroke(MinimizedIcon, CurrentTheme.Accent, 2)

    local isMinimized = false
    local defaultSize = Config.Size
    local defaultPos = Window.Position

    MinimizeBtn.MouseButton1Click:Connect(function()
        if isMinimized then return end
        isMinimized = true
        
        tween(Window, { Size = UDim2.fromOffset(0, 0), BackgroundTransparency = 1 }, 0.2)
        task.wait(0.2)
        Window.Visible = false
        Window.BackgroundTransparency = 0
        Window.Size = defaultSize
        
        MinimizedIcon.Visible = true
        MinimizedIcon.Size = UDim2.fromOffset(0, 0)
        tween(MinimizedIcon, { Size = UDim2.fromOffset(45, 45) }, 0.2)
    end)

    MinimizedIcon.MouseButton1Click:Connect(function()
        if not isMinimized then return end
        
        tween(MinimizedIcon, { Size = UDim2.fromOffset(0, 0) }, 0.15)
        task.wait(0.15)
        MinimizedIcon.Visible = false
        
        Window.Visible = true
        Window.Size = UDim2.fromOffset(0, 0)
        Window.Position = defaultPos
        tween(Window, { Size = defaultSize }, 0.2)
        
        task.wait(0.2)
        isMinimized = false
    end)

    --==================== DRAG WINDOW ====================--
    local dragging, dragStart, startPos
    Header.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = Window.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            Window.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    --==================== INISIALISASI TAB DEFAULT ====================--
    local selectMain = CreateTab("MAIN")
    local selectVisual = CreateTab("VISUAL")
    selectMain()

    --==================== RETURN OBJECT ====================--
    return {
        Window = Window,
        ScreenGui = ScreenGui,
        CreateTab = CreateTab,
        Tabs = Tabs,
    }
end

return Library
