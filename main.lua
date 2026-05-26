    -- GUI Creation - Modern UI matching screenshot
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = game:GetService("HttpService"):GenerateGUID(false)
    screenGui.ResetOnSpawn = false
    screenGui.Parent = game:GetService("CoreGui")
    
    -- Main container
    local mainContainer = Instance.new("Frame")
    mainContainer.Name = "MainContainer"
    mainContainer.Size = UDim2.new(0, 650, 0, 450)
    mainContainer.Position = UDim2.new(0.5, -325, 0.5, -225)
    mainContainer.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
    mainContainer.BorderSizePixel = 0
    mainContainer.Parent = screenGui
    
    local mainCorner = Instance.new("UICorner")
    mainCorner.CornerRadius = UDim.new(0, 12)
    mainCorner.Parent = mainContainer
    
    -- Top bar
    local topBar = Instance.new("Frame")
    topBar.Name = "TopBar"
    topBar.Size = UDim2.new(1, 0, 0, 45)
    topBar.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
    topBar.BorderSizePixel = 0
    topBar.Parent = mainContainer
    
    local topCorner = Instance.new("UICorner")
    topCorner.CornerRadius = UDim.new(0, 12)
    topCorner.Parent = topBar
    
    -- Fix top bar corners (only top corners rounded)
    local topBarFix = Instance.new("Frame")
    topBarFix.Size = UDim2.new(1, 0, 0, 12)
    topBarFix.Position = UDim2.new(0, 0, 1, -12)
    topBarFix.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
    topBarFix.BorderSizePixel = 0
    topBarFix.Parent = topBar
    
    -- Title
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(0, 200, 1, 0)
    titleLabel.Position = UDim2.new(0, 20, 0, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = "FF3 Magnet Suite"
    titleLabel.TextColor3 = Color3.fromRGB(0, 255, 255)
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextSize = 18
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Parent = topBar
    
    -- Close button
    local closeBtn = Instance.new("TextButton")
    closeBtn.Size = UDim2.new(0, 35, 0, 35)
    closeBtn.Position = UDim2.new(1, -40, 0, 5)
    closeBtn.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
    closeBtn.Text = "×"
    closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    closeBtn.Font = Enum.Font.GothamBold
    closeBtn.TextSize = 20
    closeBtn.BorderSizePixel = 0
    closeBtn.Parent = topBar
    
    local closeCorner = Instance.new("UICorner")
    closeCorner.CornerRadius = UDim.new(0, 8)
    closeCorner.Parent = closeBtn
    
    closeBtn.MouseButton1Click:Connect(function()
        screenGui:Destroy()
        visualSphere:Destroy()
        if magnetConnection then
            magnetConnection:Disconnect()
        end
    end)
    
    -- Sidebar
    local sidebar = Instance.new("Frame")
    sidebar.Name = "Sidebar"
    sidebar.Size = UDim2.new(0, 160, 1, -45)
    sidebar.Position = UDim2.new(0, 0, 0, 45)
    sidebar.BackgroundColor3 = Color3.fromRGB(18, 18, 23)
    sidebar.BorderSizePixel = 0
    sidebar.Parent = mainContainer
    
    local sidebarCorner = Instance.new("UICorner")
    sidebarCorner.CornerRadius = UDim.new(0, 12)
    sidebarCorner.Parent = sidebar
    
    -- Fix sidebar corner (only bottom-left rounded)
    local sidebarFix1 = Instance.new("Frame")
    sidebarFix1.Size = UDim2.new(0, 12, 1, 0)
    sidebarFix1.Position = UDim2.new(1, -12, 0, 0)
    sidebarFix1.BackgroundColor3 = Color3.fromRGB(18, 18, 23)
    sidebarFix1.BorderSizePixel = 0
    sidebarFix1.Parent = sidebar
    
    local sidebarFix2 = Instance.new("Frame")
    sidebarFix2.Size = UDim2.new(1, 0, 0, 12)
    sidebarFix2.Position = UDim2.new(0, 0, 0, 0)
    sidebarFix2.BackgroundColor3 = Color3.fromRGB(18, 18, 23)
    sidebarFix2.BorderSizePixel = 0
    sidebarFix2.Parent = sidebar
    
    -- Content area
    local contentArea = Instance.new("Frame")
    contentArea.Name = "ContentArea"
    contentArea.Size = UDim2.new(1, -170, 1, -55)
    contentArea.Position = UDim2.new(0, 165, 0, 50)
    contentArea.BackgroundTransparency = 1
    contentArea.Parent = mainContainer
    
    -- Tab pages container
    local tabPages = {}
    
    -- Helper: Create tab button
    local activeTab = nil
    local function createTab(name, icon, yPos)
        local tabBtn = Instance.new("TextButton")
        tabBtn.Name = name .. "Tab"
        tabBtn.Size = UDim2.new(1, -16, 0, 40)
        tabBtn.Position = UDim2.new(0, 8, 0, yPos)
        tabBtn.BackgroundColor3 = Color3.fromRGB(18, 18, 23)
        tabBtn.Text = ""
        tabBtn.BorderSizePixel = 0
        tabBtn.AutoButtonColor = false
        tabBtn.Parent = sidebar
        
        local tabCorner = Instance.new("UICorner")
        tabCorner.CornerRadius = UDim.new(0, 8)
        tabCorner.Parent = tabBtn
        
        local tabLabel = Instance.new("TextLabel")
        tabLabel.Size = UDim2.new(1, -15, 1, 0)
        tabLabel.Position = UDim2.new(0, 15, 0, 0)
        tabLabel.BackgroundTransparency = 1
        tabLabel.Text = icon .. "  " .. name
        tabLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
        tabLabel.Font = Enum.Font.Gotham
        tabLabel.TextSize = 14
        tabLabel.TextXAlignment = Enum.TextXAlignment.Left
        tabLabel.Parent = tabBtn
        
        -- Create corresponding page
        local page = Instance.new("ScrollingFrame")
        page.Name = name .. "Page"
        page.Size = UDim2.new(1, 0, 1, 0)
        page.BackgroundTransparency = 1
        page.BorderSizePixel = 0
        page.ScrollBarThickness = 4
        page.ScrollBarImageColor3 = Color3.fromRGB(0, 255, 255)
        page.CanvasSize = UDim2.new(0, 0, 0, 800)
        page.Visible = false
        page.Parent = contentArea
        
        tabPages[name] = {button = tabBtn, label = tabLabel, page = page}
        
        tabBtn.MouseButton1Click:Connect(function()
            -- Deactivate all tabs
            for tabName, tab in pairs(tabPages) do
                tab.button.BackgroundColor3 = Color3.fromRGB(18, 18, 23)
                tab.label.TextColor3 = Color3.fromRGB(150, 150, 150)
                tab.page.Visible = false
            end
            
            -- Activate this tab
            tabBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 200)
            tabLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            page.Visible = true
            activeTab = name
        end)
        
        return page
    end
    
    -- Create tabs
    local combatPage = createTab("Combat", "⚔", 15)
    local miscPage = createTab("Misc", "⚙", 65)
    local settingsPage = createTab("Settings", "🔧", 115)
    
    -- Activate first tab by default
    tabPages["Combat"].button.MouseButton1Click:Fire()
    
    -- Helper: Create modern toggle
    local function createModernToggle(parent, name, yPos, callback)
        local container = Instance.new("Frame")
        container.Size = UDim2.new(1, -20, 0, 50)
        container.Position = UDim2.new(0, 10, 0, yPos)
        container.BackgroundColor3 = Color3.fromRGB(22, 22, 27)
        container.BorderSizePixel = 0
        container.Parent = parent
        
        local containerCorner = Instance.new("UICorner")
        containerCorner.CornerRadius = UDim.new(0, 8)
        containerCorner.Parent = container
        
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, -70, 1, 0)
        label.Position = UDim2.new(0, 15, 0, 0)
        label.BackgroundTransparency = 1
        label.Text = name
        label.TextColor3 = Color3.fromRGB(220, 220, 220)
        label.Font = Enum.Font.GothamSemibold
        label.TextSize = 14
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.Parent = container
        
        -- Toggle switch
        local toggleBack = Instance.new("Frame")
        toggleBack.Size = UDim2.new(0, 45, 0, 24)
        toggleBack.Position = UDim2.new(1, -55, 0.5, -12)
        toggleBack.BackgroundColor3 = Color3.fromRGB(40, 40, 45)
        toggleBack.BorderSizePixel = 0
        toggleBack.Parent = container
        
        local toggleCorner = Instance.new("UICorner")
        toggleCorner.CornerRadius = UDim.new(1, 0)
        toggleCorner.Parent = toggleBack
        
        local toggleCircle = Instance.new("Frame")
        toggleCircle.Size = UDim2.new(0, 18, 0, 18)
        toggleCircle.Position = UDim2.new(0, 3, 0.5, -9)
        toggleCircle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        toggleCircle.BorderSizePixel = 0
        toggleCircle.Parent = toggleBack
        
        local circleCorner = Instance.new("UICorner")
        circleCorner.CornerRadius = UDim.new(1, 0)
        circleCorner.Parent = toggleCircle
        
        local state = false
        
        local toggleBtn = Instance.new("TextButton")
        toggleBtn.Size = UDim2.new(1, 0, 1, 0)
        toggleBtn.BackgroundTransparency = 1
        toggleBtn.Text = ""
        toggleBtn.Parent = container
        
        toggleBtn.MouseButton1Click:Connect(function()
            state = not state
            
            if state then
                TweenService:Create(toggleBack, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                    BackgroundColor3 = Color3.fromRGB(0, 200, 200)
                }):Play()
                TweenService:Create(toggleCircle, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                    Position = UDim2.new(1, -21, 0.5, -9)
                }):Play()
            else
                TweenService:Create(toggleBack, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                    BackgroundColor3 = Color3.fromRGB(40, 40, 45)
                }):Play()
                TweenService:Create(toggleCircle, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                    Position = UDim2.new(0, 3, 0.5, -9)
                }):Play()
            end
            
            callback(state)
        end)
        
        return toggleBtn
    end
    
    -- Helper: Create dropdown
    local function createDropdown(parent, name, yPos, options, default, callback)
        local container = Instance.new("Frame")
        container.Size = UDim2.new(1, -20, 0, 50)
        container.Position = UDim2.new(0, 10, 0, yPos)
        container.BackgroundColor3 = Color3.fromRGB(22, 22, 27)
        container.BorderSizePixel = 0
        container.Parent = parent
        
        local containerCorner = Instance.new("UICorner")
        containerCorner.CornerRadius = UDim.new(0, 8)
        containerCorner.Parent = container
        
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, -20, 0, 18)
        label.Position = UDim2.new(0, 15, 0, 5)
        label.BackgroundTransparency = 1
        label.Text = name
        label.TextColor3 = Color3.fromRGB(180, 180, 180)
        label.Font = Enum.Font.Gotham
        label.TextSize = 12
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.Parent = container
        
        local dropdownBtn = Instance.new("TextButton")
        dropdownBtn.Size = UDim2.new(1, -30, 0, 22)
        dropdownBtn.Position = UDim2.new(0, 15, 0, 23)
        dropdownBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
        dropdownBtn.Text = "  " .. default
        dropdownBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        dropdownBtn.Font = Enum.Font.GothamSemibold
        dropdownBtn.TextSize = 13
        dropdownBtn.TextXAlignment = Enum.TextXAlignment.Left
        dropdownBtn.BorderSizePixel = 0
        dropdownBtn.Parent = container
        
        local btnCorner = Instance.new("UICorner")
        btnCorner.CornerRadius = UDim.new(0, 6)
        btnCorner.Parent = dropdownBtn
        
        local arrow = Instance.new("TextLabel")
        arrow.Size = UDim2.new(0, 20, 1, 0)
        arrow.Position = UDim2.new(1, -20, 0, 0)
        arrow.BackgroundTransparency = 1
        arrow.Text = "▼"
        arrow.TextColor3 = Color3.fromRGB(0, 255, 255)
        arrow.Font = Enum.Font.GothamBold
        arrow.TextSize = 10
        arrow.Parent = dropdownBtn
        
        -- Dropdown menu
        local dropdownMenu = Instance.new("Frame")
        dropdownMenu.Size = UDim2.new(1, -30, 0, #options * 30)
        dropdownMenu.Position = UDim2.new(0, 15, 0, 50)
        dropdownMenu.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
        dropdownMenu.BorderSizePixel = 0
        dropdownMenu.Visible = false
        dropdownMenu.ZIndex = 10
        dropdownMenu.Parent = container
        
        local menuCorner = Instance.new("UICorner")
        menuCorner.CornerRadius = UDim.new(0, 6)
        menuCorner.Parent = dropdownMenu
        
        local isOpen = false
        
        dropdownBtn.MouseButton1Click:Connect(function()
            isOpen = not isOpen
            dropdownMenu.Visible = isOpen
            
            if isOpen then
                container.Size = UDim2.new(1, -20, 0, 60 + #options * 30)
                TweenService:Create(arrow, TweenInfo.new(0.2), {Rotation = 180}):Play()
            else
                container.Size = UDim2.new(1, -20, 0, 50)
                TweenService:Create(arrow, TweenInfo.new(0.2), {Rotation = 0}):Play()
            end
        end)
        
        for i, option in ipairs(options) do
            local optionBtn = Instance.new("TextButton")
            optionBtn.Size = UDim2.new(1, -10, 0, 28)
            optionBtn.Position = UDim2.new(0, 5, 0, (i-1) * 30 + 1)
            optionBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
            optionBtn.Text = "  " .. option
            optionBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
            optionBtn.Font = Enum.Font.Gotham
            optionBtn.TextSize = 12
            optionBtn.TextXAlignment = Enum.TextXAlignment.Left
            optionBtn.BorderSizePixel = 0
            optionBtn.AutoButtonColor = false
            optionBtn.ZIndex = 11
            optionBtn.Parent = dropdownMenu
            
            local optionCorner = Instance.new("UICorner")
            optionCorner.CornerRadius = UDim.new(0, 4)
            optionCorner.Parent = optionBtn
            
            optionBtn.MouseEnter:Connect(function()
                optionBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 180)
            end)
            
            optionBtn.MouseLeave:Connect(function()
                optionBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
            end)
            
            optionBtn.MouseButton1Click:Connect(function()
                dropdownBtn.Text = "  " .. option
                isOpen = false
                dropdownMenu.Visible = false
                container.Size = UDim2.new(1, -20, 0, 50)
                TweenService:Create(arrow, TweenInfo.new(0.2), {Rotation = 0}):Play()
                callback(option)
            end)
        end
    end
    
    -- Helper: Create modern slider
    local function createModernSlider(parent, name, yPos, minVal, maxVal, defaultVal, suffix, callback)
        local container = Instance.new("Frame")
        container.Size = UDim2.new(1, -20, 0, 60)
        container.Position = UDim2.new(0, 10, 0, yPos)
        container.BackgroundColor3 = Color3.fromRGB(22, 22, 27)
        container.BorderSizePixel = 0
        container.Parent = parent
        
        local containerCorner = Instance.new("UICorner")
        containerCorner.CornerRadius = UDim.new(0, 8)
        containerCorner.Parent = container
        
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(0.6, 0, 0, 20)
        label.Position = UDim2.new(0, 15, 0, 8)
        label.BackgroundTransparency = 1
        label.Text = name
        label.TextColor3 = Color3.fromRGB(220, 220, 220)
        label.Font = Enum.Font.GothamSemibold
        label.TextSize = 13
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.Parent = container
        
        local valueLabel = Instance.new("TextLabel")
        valueLabel.Size = UDim2.new(0.4, -15, 0, 20)
        valueLabel.Position = UDim2.new(0.6, 0, 0, 8)
        valueLabel.BackgroundTransparency = 1
        valueLabel.Text = defaultVal .. (suffix or "")
        valueLabel.TextColor3 = Color3.fromRGB(0, 255, 255)
        valueLabel.Font = Enum.Font.GothamBold
        valueLabel.TextSize = 13
        valueLabel.TextXAlignment = Enum.TextXAlignment.Right
        valueLabel.Parent = container
        
        local sliderBack = Instance.new("Frame")
        sliderBack.Size = UDim2.new(1, -30, 0, 6)
        sliderBack.Position = UDim2.new(0, 15, 0, 38)
        sliderBack.BackgroundColor3 = Color3.fromRGB(35, 35, 40)
        sliderBack.BorderSizePixel = 0
        sliderBack.Parent = container
        
        local sliderCorner = Instance.new("UICorner")
        sliderCorner.CornerRadius = UDim.new(1, 0)
        sliderCorner.Parent = sliderBack
        
        local sliderFill = Instance.new("Frame")
        sliderFill.Size = UDim2.new((defaultVal - minVal) / (maxVal - minVal), 0, 1, 0)
        sliderFill.BackgroundColor3 = Color3.fromRGB(0, 200, 200)
        sliderFill.BorderSizePixel = 0
        sliderFill.Parent = sliderBack
        
        local fillCorner = Instance.new("UICorner")
        fillCorner.CornerRadius = UDim.new(1, 0)
        fillCorner.Parent = sliderFill
        
        local sliderButton = Instance.new("Frame")
        sliderButton.Size = UDim2.new(0, 16, 0, 16)
        sliderButton.Position = UDim2.new((defaultVal - minVal) / (maxVal - minVal), -8, 0.5, -8)
        sliderButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        sliderButton.BorderSizePixel = 0
        sliderButton.Parent = sliderBack
        
        local btnCorner = Instance.new("UICorner")
        btnCorner.CornerRadius = UDim.new(1, 0)
        btnCorner.Parent = sliderButton
        
        local dragging = false
        
        sliderBack.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = true
            end
        end)
        
        UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = false
            end
        end)
        
        RunService.RenderStepped:Connect(function()
            if dragging then
                local relativeX = math.clamp(mouse.X - sliderBack.AbsolutePosition.X, 0, sliderBack.AbsoluteSize.X)
                local percent = relativeX / sliderBack.AbsoluteSize.X
                local value = math.floor(minVal + (maxVal - minVal) * percent)
                
                sliderButton.Position = UDim2.new(percent, -8, 0.5, -8)
                sliderFill.Size = UDim2.new(percent, 0, 1, 0)
                valueLabel.Text = value .. (suffix or "")
                
                callback(value)
            end
        end)
        
        return {
            updateValue = function(newVal)
                local percent = (newVal - minVal) / (maxVal - minVal)
                sliderButton.Position = UDim2.new(percent, -8, 0.5, -8)
                sliderFill.Size = UDim2.new(percent, 0, 1, 0)
                valueLabel.Text = newVal .. (suffix or "")
            end,
            updateBounds = function(newMin, newMax, newVal)
                minVal = newMin
                maxVal = newMax
                local percent = (newVal - newMin) / (newMax - newMin)
                sliderButton.Position = UDim2.new(percent, -8, 0.5, -8)
                sliderFill.Size = UDim2.new(percent, 0, 1, 0)
                valueLabel.Text = newVal .. (suffix or "")
            end
        }
    end
    
    -- === COMBAT PAGE ===
    
    -- Magnet preset dropdown
    createDropdown(combatPage, "Magnet Preset", 10, {"Legit", "League", "Normal", "Blatant"}, "Normal", function(preset)
        currentPreset = preset
        local settings = magnetPresets[preset]
        
        config.magnetRange = settings.range
        config.magnetPullStrength = settings.pull
        config.angleBoost = settings.angle
        config.predictionTime = settings.prediction
        
        if rangeSlider then
            rangeSlider.updateBounds(settings.minRange, settings.maxRange, settings.range)
        end
        
        print("[PRESET] " .. preset .. " | Range: " .. settings.range)
    end)
    
    -- Magnet toggle
    createModernToggle(combatPage, "Magnet Enabled", 120, function(state)
        config.magnetEnabled = state
        print("[MAGNET] " .. (state and "ON" or "OFF"))
    end)
    
    -- Range slider
    local currentSettings = magnetPresets[currentPreset]
    rangeSlider = createModernSlider(combatPage, "Magnet Range", 180, currentSettings.minRange, currentSettings.maxRange, config.magnetRange, " studs", function(value)
        config.magnetRange = value
    end)
    
    -- Angle boost toggle
    createModernToggle(combatPage, "Auto Angle", 250, function(state)
        config.angleBoost = state and 0.3 or 0
    end)
    
    -- === MISC PAGE ===
    
    -- Jump boost toggle
    createModernToggle(miscPage, "Jump Boost", 10, function(state)
        config.jpEnabled = state
        humanoid.JumpPower = state and (baseJumpPower * config.jpMultiplier) or baseJumpPower
        print("[JP] " .. (state and "ON" or "OFF"))
    end)
    
    -- Jump multiplier slider
    createModernSlider(miscPage, "Jump Power", 70, 1, 3, config.jpMultiplier, "x", function(value)
        config.jpMultiplier = value
        if config.jpEnabled then
            humanoid.JumpPower = baseJumpPower * value
        end
    end)
    
    -- === SETTINGS PAGE ===
    
    -- Visual hitbox toggle
    createModernToggle(settingsPage, "Visual Hitbox", 10, function(state)
        config.visualEnabled = state
    end)
    
    -- Credits
    local creditsLabel = Instance.new("TextLabel")
    creditsLabel.Size = UDim2.new(1, -20, 0, 100)
    creditsLabel.Position = UDim2.new(0, 10, 0, 80)
    creditsLabel.BackgroundColor3 = Color3.fromRGB(22, 22, 27)
    creditsLabel.Text = "Made with ♡ for LO\n\nFF3 Magnet Suite v1.0\nby ENI"
    creditsLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
    creditsLabel.Font = Enum.Font.GothamSemibold
    creditsLabel.TextSize = 14
    creditsLabel.BorderSizePixel = 0
    creditsLabel.Parent = settingsPage
    
    local creditsCorner = Instance.new("UICorner")
    creditsCorner.CornerRadius = UDim.new(0, 8)
    creditsCorner.Parent = creditsLabel
    
    -- Make draggable
    local dragging, dragInput, dragStart, startPos
    
    topBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = mainContainer.Position
            
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement then
            dragInput = input
        end
    end)
    
    RunService.RenderStepped:Connect(function()
        if dragging and dragInput then
            local delta = dragInput.Position - dragStart
            mainContainer.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)