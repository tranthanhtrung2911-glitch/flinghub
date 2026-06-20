local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local localPlayer = Players.LocalPlayer
local playerGui = localPlayer:WaitForChild("PlayerGui")

----------------------------------------------------------------
-- 0. KHỞI TẠO ÂM THANH
----------------------------------------------------------------
local function createSound(id, volume)
	local sound = Instance.new("Sound")
	sound.SoundId = "rbxassetid://" .. tostring(id)
	sound.Volume = volume or 0.5
	sound.Parent = game:GetService("SoundService")
	return sound
end

local soundMenu = createSound(12221990, 0.6)
local soundFling = createSound(54190783, 0.7)
local soundHover = createSound(6895079683, 0.3)

----------------------------------------------------------------
-- 1. GIAO DIỆN GUI CHUẨN VIỀN ĐEN (KÉO THẢ TỰ DO)
----------------------------------------------------------------
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "DtexWalkFlingUltimate"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local toggleButton = Instance.new("TextButton")
toggleButton.Name = "ToggleButton"
toggleButton.Size = UDim2.new(0, 110, 0, 36)
toggleButton.Position = UDim2.new(0, 20, 0, 20)
toggleButton.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
toggleButton.TextColor3 = Color3.fromRGB(240, 240, 240)
toggleButton.TextSize = 14
toggleButton.Font = Enum.Font.GothamBold
toggleButton.Text = "Mở Menu"
toggleButton.Active = true
toggleButton.Parent = screenGui

local toggleCorner = Instance.new("UICorner")
toggleCorner.CornerRadius = UDim.new(0, 6)
toggleCorner.Parent = toggleButton

local toggleStroke = Instance.new("UIStroke")
toggleStroke.Thickness = 1.5
toggleStroke.Color = Color3.fromRGB(0, 0, 0)
toggleStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
toggleStroke.Parent = toggleButton

local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 260, 0, 200)
mainFrame.Position = UDim2.new(0.5, -130, 0.5, -100)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
mainFrame.BackgroundTransparency = 1
mainFrame.Visible = false
mainFrame.Active = true
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

local frameCorner = Instance.new("UICorner")
frameCorner.CornerRadius = UDim.new(0, 10)
frameCorner.Parent = mainFrame

local frameStroke = Instance.new("UIStroke")
frameStroke.Thickness = 2
frameStroke.Color = Color3.fromRGB(0, 0, 0)
frameStroke.Transparency = 1
frameStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
frameStroke.Parent = mainFrame

local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "TitleLabel"
titleLabel.Size = UDim2.new(1, 0, 0, 35)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "dtex fling"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextSize = 18
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextTransparency = 1
titleLabel.Parent = mainFrame

local flingButton = Instance.new("TextButton")
flingButton.Name = "FlingButton"
flingButton.Size = UDim2.new(0, 210, 0, 44)
flingButton.Position = UDim2.new(0.5, -105, 0, 50)
flingButton.BackgroundColor3 = Color3.fromRGB(150, 25, 25)
flingButton.TextColor3 = Color3.fromRGB(255, 255, 255)
flingButton.TextSize = 20
flingButton.Font = Enum.Font.GothamBold
flingButton.Text = "TẮT"
flingButton.BackgroundTransparency = 1
flingButton.TextTransparency = 1
flingButton.Parent = mainFrame

local buttonCorner = Instance.new("UICorner")
buttonCorner.CornerRadius = UDim.new(0, 8)
buttonCorner.Parent = flingButton

local buttonStroke = Instance.new("UIStroke")
buttonStroke.Thickness = 1.5
buttonStroke.Color = Color3.fromRGB(0, 0, 0)
buttonStroke.Transparency = 1
buttonStroke.Parent = flingButton

local powerLabel = Instance.new("TextLabel")
powerLabel.Name = "PowerLabel"
powerLabel.Size = UDim2.new(1, 0, 0, 25)
powerLabel.Position = UDim2.new(0, 0, 0, 110)
powerLabel.BackgroundTransparency = 1
powerLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
powerLabel.TextSize = 14
powerLabel.Font = Enum.Font.GothamBold
powerLabel.Text = "Fling Power: 41663"
powerLabel.TextTransparency = 1
powerLabel.Parent = mainFrame

local sliderBar = Instance.new("Frame")
sliderBar.Name = "SliderBar"
sliderBar.Size = UDim2.new(0, 210, 0, 10)
sliderBar.Position = UDim2.new(0.5, -105, 0, 150)
sliderBar.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
sliderBar.BackgroundTransparency = 1
sliderBar.Parent = mainFrame

local sliderBarCorner = Instance.new("UICorner")
sliderBarCorner.CornerRadius = UDim.new(1, 0)
sliderBarCorner.Parent = sliderBar

local sliderBarStroke = Instance.new("UIStroke")
sliderBarStroke.Thickness = 1
sliderBarStroke.Color = Color3.fromRGB(0, 0, 0)
sliderBarStroke.Transparency = 1
sliderBarStroke.Parent = sliderBar

local sliderButton = Instance.new("TextButton")
sliderButton.Name = "SliderButton"
sliderButton.Size = UDim2.new(0, 18, 0, 18)
sliderButton.Position = UDim2.new(0.4, -9, 0.5, -9)
sliderButton.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
sliderButton.Text = ""
sliderButton.BackgroundTransparency = 1
sliderButton.Parent = sliderBar

local sliderBtnCorner = Instance.new("UICorner")
sliderBtnCorner.CornerRadius = UDim.new(1, 0)
sliderBtnCorner.Parent = sliderButton

local sliderBtnStroke = Instance.new("UIStroke")
sliderBtnStroke.Thickness = 1
sliderBtnStroke.Color = Color3.fromRGB(0, 0, 0)
sliderBtnStroke.Transparency = 1
sliderBtnStroke.Parent = sliderButton

----------------------------------------------------------------
-- 2. TWEEN ANIMATION + CLICK SOUNDS
----------------------------------------------------------------
local isMenuOpen = false
local menuTweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

local function toggleMenuAnimate()
	isMenuOpen = not isMenuOpen
	toggleButton.Text = isMenuOpen and "Ẩn Menu" or "Mở Menu"
	soundMenu:Play()
	
	if isMenuOpen then
		mainFrame.Visible = true
		mainFrame.Size = UDim2.new(0, 220, 0, 170)
		TweenService:Create(mainFrame, menuTweenInfo, {BackgroundTransparency = 0, Size = UDim2.new(0, 260, 0, 200)}):Play()
		TweenService:Create(frameStroke, menuTweenInfo, {Transparency = 0}):Play()
		TweenService:Create(titleLabel, menuTweenInfo, {TextTransparency = 0}):Play()
		TweenService:Create(flingButton, menuTweenInfo, {BackgroundTransparency = 0, TextTransparency = 0}):Play()
		TweenService:Create(buttonStroke, menuTweenInfo, {Transparency = 0}):Play()
		TweenService:Create(powerLabel, menuTweenInfo, {TextTransparency = 0}):Play()
		TweenService:Create(sliderBar, menuTweenInfo, {BackgroundTransparency = 0}):Play()
		TweenService:Create(sliderBarStroke, menuTweenInfo, {Transparency = 0}):Play()
		TweenService:Create(sliderButton, menuTweenInfo, {BackgroundTransparency = 0}):Play()
		TweenService:Create(sliderBtnStroke, menuTweenInfo, {Transparency = 0}):Play()
	else
		local fadeTweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		local fadeTween = TweenService:Create(mainFrame, fadeTweenInfo, {BackgroundTransparency = 1, Size = UDim2.new(0, 220, 0, 170)})
		TweenService:Create(frameStroke, fadeTweenInfo, {Transparency = 1}):Play()
		TweenService:Create(titleLabel, fadeTweenInfo, {TextTransparency = 1}):Play()
		TweenService:Create(flingButton, fadeTweenInfo, {BackgroundTransparency = 1, TextTransparency = 1}):Play()
		TweenService:Create(buttonStroke, fadeTweenInfo, {Transparency = 1}):Play()
		TweenService:Create(powerLabel, fadeTweenInfo, {TextTransparency = 1}):Play()
		TweenService:Create(sliderBar, fadeTweenInfo, {BackgroundTransparency = 1}):Play()
		TweenService:Create(sliderBarStroke, fadeTweenInfo, {Transparency = 1}):Play()
		TweenService:Create(sliderButton, fadeTweenInfo, {BackgroundTransparency = 1}):Play()
		TweenService:Create(sliderBtnStroke, fadeTweenInfo, {Transparency = 1}):Play()
		
		fadeTween.Completed:Connect(function()
			if not isMenuOpen then 
				mainFrame.Visible = false 
				mainFrame.Size = UDim2.new(0, 260, 0, 200)
			end
		end)
		fadeTween:Play()
	end
end

toggleButton.MouseButton1Click:Connect(toggleMenuAnimate)
toggleButton.MouseEnter:Connect(function() soundHover:Play() end)
flingButton.MouseEnter:Connect(function() soundHover:Play() end)

----------------------------------------------------------------
-- 3. KÉO THẢ TỰ DO CHO CẢ HAI KHUNG KHÔNG LO VƯỚNG
----------------------------------------------------------------
local function makeDraggable(guiObject)
	local dragging = false
	local dragInput, dragStart, startPos

	guiObject.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = guiObject.Position
			
			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)

	guiObject.InputChanged:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
			dragInput = input
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if input == dragInput and dragging then
			local delta = input.Position - dragStart
			guiObject.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
end

makeDraggable(mainFrame)
makeDraggable(toggleButton)

----------------------------------------------------------------
-- 4. ĐIỀU KHÌEN THANH SLIDER POWER
----------------------------------------------------------------
local flingActive = false
local minPower = 5000
local maxPower = 150000 
local currentPower = 41663

local draggingSlider = false

sliderButton.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingSlider = true
	end
end)

UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		draggingSlider = false
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
		local barAbsolutePosition = sliderBar.AbsolutePosition.X
		local barAbsoluteSize = sliderBar.AbsoluteSize.X
		local mouseX = input.Position.X
		
		local percentage = math.clamp((mouseX - barAbsolutePosition) / barAbsoluteSize, 0, 1)
		sliderButton.Position = UDim2.new(percentage, -9, 0.5, -9)
		
		currentPower = math.floor(minPower + (percentage * (maxPower - minPower)))
		powerLabel.Text = "Fling Power: " .. tostring(currentPower)
	end
end)

----------------------------------------------------------------
-- 5. LOGIC WALK FLING ĐỘC QUYỀN (SỬ DỤNG PART ẢO - KHÔNG LỖI CƠ THỂ)
----------------------------------------------------------------
local flingPart = nil

local function removeFlingPart()
	if flingPart then
		flingPart:Destroy()
		flingPart = nil
	end
end

flingButton.MouseButton1Click:Connect(function()
	flingActive = not flingActive
	soundFling:Play()
	
	if flingActive then
		flingButton.Text = "BẬT"
		TweenService:Create(flingButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(25, 150, 25)}):Play()
	else
		flingButton.Text = "TẮT"
		TweenService:Create(flingButton, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(150, 25, 25)}):Play()
		removeFlingPart()
	end
end)

RunService.Heartbeat:Connect(function()
	local character = localPlayer.Character
	if not character then return end
	
	local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if not humanoidRootPart or not humanoid then return end

	if flingActive then
		-- Khóa nhân vật của bạn chạy nhảy đứng thẳng hoàn toàn bình thường 100%
		humanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
		humanoidRootPart.AssemblyLinearVelocity = Vector3.new(humanoidRootPart.AssemblyLinearVelocity.X, humanoidRootPart.AssemblyLinearVelocity.Y, humanoidRootPart.AssemblyLinearVelocity.Z)
		humanoid:ChangeState(Enum.HumanoidStateType.Running)

		-- Tạo Khối Part Ảo mang lực đẩy cực đại bám theo bạn
		if not flingPart or not flingPart.Parent then
			removeFlingPart()
			flingPart = Instance.new("Part")
			flingPart.Name = "DtexFlingOrb"
			flingPart.Size = Vector3.new(4, 4, 4) -- Vùng quét va chạm xung quanh bạn
			flingPart.Transparency = 1 -- Tàng hình hoàn toàn
			flingPart.CanCollide = false
			flingPart.Massless = true
			flingPart.Parent = character
			
			-- Hàn gắn Part ảo vào ngay vị trí của HumanoidRootPart
			local weld = Instance.new("Weld")
			weld.Part0 = humanoidRootPart
			weld.Part1 = flingPart
			weld.C0 = CFrame.new(0, 0, 0)
			weld.Parent = flingPart
		end

		-- Bơm xung lực xoáy và tuyến tính liên tục vào Khối Part Ảo
		-- Người khác chạm trúng part này sẽ bị dính Network Ownership dội lực bay mất, còn bạn hoàn toàn không chịu tác động
		flingPart.AssemblyAngularVelocity = Vector3.new(0, currentPower * 3, 0)
		flingPart.AssemblyLinearVelocity = Vector3.new(currentPower, currentPower, currentPower)
	end
end)

localPlayer.CharacterRemoving:Connect(removeFlingPart)
