local gui = script.Parent
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")

-- ===== CONFIG =====
local CORRECT_KEY = "Sh1neDz"

-- ===== BLUR =====
local blur = Instance.new("BlurEffect")
blur.Size = 0
blur.Parent = Lighting

-- ===== COLORS =====
local NEON = Color3.fromRGB(0,255,255)
local DARK = Color3.fromRGB(10,10,15)

-- ===== KEY SYSTEM =====
local keyFrame = Instance.new("Frame")
keyFrame.Size = UDim2.new(0, 260, 0, 160)
keyFrame.Position = UDim2.new(0.5, -130, 0.5, -80)
keyFrame.BackgroundColor3 = DARK
keyFrame.Parent = gui

Instance.new("UICorner", keyFrame)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1,0,0,30)
title.Text = "ENTER KEY"
title.TextColor3 = NEON
title.BackgroundTransparency = 1
title.Parent = keyFrame

local box = Instance.new("TextBox")
box.Size = UDim2.new(0.8,0,0,40)
box.Position = UDim2.new(0.1,0,0.35,0)
box.PlaceholderText = "Input key..."
box.Text = ""
box.TextColor3 = NEON
box.BackgroundColor3 = Color3.fromRGB(20,20,25)
box.Parent = keyFrame

local login = Instance.new("TextButton")
login.Size = UDim2.new(0.8,0,0,40)
login.Position = UDim2.new(0.1,0,0.7,0)
login.Text = "LOGIN"
login.BackgroundColor3 = DARK
login.TextColor3 = NEON
login.Parent = keyFrame

-- ===== BUBBLE =====
local bubble = Instance.new("TextButton")
bubble.Size = UDim2.new(0, 60, 0, 60)
bubble.Position = UDim2.new(0, 80, 0, 120)
bubble.BackgroundColor3 = DARK
bubble.Text = "≡"
bubble.TextScaled = true
bubble.TextColor3 = NEON
bubble.Visible = false
bubble.Parent = gui

Instance.new("UICorner", bubble).CornerRadius = UDim.new(1,0)

local bStroke = Instance.new("UIStroke", bubble)
bStroke.Color = NEON
bStroke.Thickness = 2

-- ===== MENU =====
local menu = Instance.new("Frame")
menu.Size = UDim2.new(0,0,0,0)
menu.Position = UDim2.new(0.5,0,0.5,0)
menu.AnchorPoint = Vector2.new(0.5,0.5)
menu.BackgroundColor3 = DARK
menu.Visible = false
menu.Parent = gui

Instance.new("UICorner", menu)

local stroke = Instance.new("UIStroke", menu)
stroke.Color = NEON

-- ===== FUNCTIONS =====
local function openMenu()
	menu.Visible = true

	TweenService:Create(menu, TweenInfo.new(0.25, Enum.EasingStyle.Back), {
		Size = UDim2.new(0,280,0,340)
	}):Play()

	TweenService:Create(blur, TweenInfo.new(0.3), {
		Size = 18
	}):Play()
end

function closeMenu()
	TweenService:Create(menu, TweenInfo.new(0.2), {
		Size = UDim2.new(0,0,0,0)
	}):Play()

	TweenService:Create(blur, TweenInfo.new(0.2), {
		Size = 0
	}):Play()

	task.wait(0.2)
	menu.Visible = false
end

-- ===== LOGIN LOGIC =====
login.MouseButton1Click:Connect(function()
	if box.Text == CORRECT_KEY then
		keyFrame:Destroy()
		bubble.Visible = true
	else
		box.Text = "Sai key!"
	end
end)

-- ===== BUTTONS =====
local layout = Instance.new("UIListLayout", menu)
layout.Padding = UDim.new(0,10)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
layout.VerticalAlignment = Enum.VerticalAlignment.Center

local function createBtn(text)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(0.8,0,0,45)
	btn.Text = text
	btn.BackgroundColor3 = DARK
	btn.TextColor3 = NEON
	btn.Parent = menu

	Instance.new("UICorner", btn)

	local s = Instance.new("UIStroke", btn)
	s.Color = NEON

	btn.MouseEnter:Connect(function()
		TweenService:Create(s, TweenInfo.new(0.2), {Thickness = 3}):Play()
	end)

	btn.MouseLeave:Connect(function()
		TweenService:Create(s, TweenInfo.new(0.2), {Thickness = 1}):Play()
	end)

	return btn
end

createBtn("Start").MouseButton1Click:Connect(function()
	print("Start")
end)

createBtn("Options").MouseButton1Click:Connect(function()
	print("Options")
end)

createBtn("Exit").MouseButton1Click:Connect(function()
	closeMenu()
end)

-- ===== TOGGLE =====
bubble.MouseButton1Click:Connect(function()
	if menu.Visible then
		closeMenu()
	else
		openMenu()
	end
end)

-- ===== DRAG =====
local dragging = false

bubble.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true
	end
end)

bubble.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = false
	end
end)

UIS.InputChanged:Connect(function(input)
	if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
		bubble.Position = UDim2.new(0, input.Position.X, 0, input.Position.Y)
	end
end)

-- ===== KEY (E) =====
UIS.InputBegan:Connect(function(input, gpe)
	if gpe then return end
	if input.KeyCode == Enum.KeyCode.E and bubble.Visible then
		if menu.Visible then
			closeMenu()
		else
			openMenu()
		end
	end
end)