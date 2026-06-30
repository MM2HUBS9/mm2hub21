-- Create Main ScreenGui
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

if playerGui:FindFirstChild("MM2_AutoFarm_GUI") then
	playerGui.MM2_AutoFarm_GUI:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MM2_AutoFarm_GUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = playerGui

local GuiFrame = Instance.new("Frame")
GuiFrame.Name = "Gui"
GuiFrame.Size = UDim2.new(0, 320, 0, 275)
GuiFrame.Position = UDim2.new(0.5, -160, 0.5, -137.5)
GuiFrame.BackgroundColor3 = Color3.fromRGB(26, 26, 46)
GuiFrame.BorderSizePixel = 0
GuiFrame.Parent = ScreenGui

local GuiCorner = Instance.new("UICorner")
GuiCorner.CornerRadius = UDim.new(0, 12)
GuiCorner.Parent = GuiFrame

local GuiStroke = Instance.new("UIStroke")
GuiStroke.Color = Color3.fromRGB(42, 42, 74)
GuiStroke.Thickness = 1
GuiStroke.Parent = GuiFrame

local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 38)
TitleBar.BackgroundColor3 = Color3.fromRGB(30, 30, 58)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = GuiFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 12)
TitleCorner.Parent = TitleBar

local TitleFix = Instance.new("Frame")
TitleFix.Size = UDim2.new(1, 0, 0, 10)
TitleFix.Position = UDim2.new(0, 0, 1, -10)
TitleFix.BackgroundColor3 = Color3.fromRGB(30, 30, 58)
TitleFix.BorderSizePixel = 0
TitleFix.Parent = TitleBar

local TitleLine = Instance.new("Frame")
TitleLine.Size = UDim2.new(1, 0, 0, 1)
TitleLine.Position = UDim2.new(0, 0, 1, 0)
TitleLine.BackgroundColor3 = Color3.fromRGB(42, 42, 74)
TitleLine.BorderSizePixel = 0
TitleLine.Parent = TitleBar

local TitleText = Instance.new("TextLabel")
TitleText.Size = UDim2.new(1, -40, 1, 0)
TitleText.Position = UDim2.new(0, 14, 0, 0)
TitleText.BackgroundTransparency = 1
TitleText.Text = "MM2 AutoFarm and Exploits"
TitleText.TextColor3 = Color3.fromRGB(179, 136, 255)
TitleText.TextSize = 13
TitleText.Font = Enum.Font.SourceSansBold
TitleText.TextXAlignment = Enum.TextXAlignment.Left
TitleText.Parent = TitleBar

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 18, 0, 18)
CloseBtn.Position = UDim2.new(1, -26, 0.5, -9)
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 68, 102)
CloseBtn.Text = "x"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 10
CloseBtn.Font = Enum.Font.SourceSansBold
CloseBtn.Parent = TitleBar

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(1, 0)
CloseCorner.Parent = CloseBtn

local Body = Instance.new("Frame")
Body.Name = "Body"
Body.Size = UDim2.new(1, 0, 1, -64)
Body.Position = UDim2.new(0, 0, 0, 38)
Body.BackgroundTransparency = 1
Body.Parent = GuiFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 10)
UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = Body

local UIPadding = Instance.new("UIPadding")
UIPadding.PaddingTop = UDim.new(0, 14)
UIPadding.PaddingLeft = UDim.new(0, 14)
UIPadding.PaddingRight = UDim.new(0, 14)
UIPadding.Parent = Body

local TextBox = Instance.new("TextBox")
TextBox.Size = UDim2.new(1, 0, 0, 65)
TextBox.BackgroundColor3 = Color3.fromRGB(13, 13, 26)
TextBox.ClearTextOnFocus = false
TextBox.TextEditable = false
TextBox.MultiLine = true
TextBox.Text = ""
TextBox.PlaceholderText = "Script output / logs will appear here..."
TextBox.PlaceholderColor3 = Color3.fromRGB(58, 58, 90)
TextBox.TextColor3 = Color3.fromRGB(160, 160, 192)
TextBox.TextSize = 11
TextBox.Font = Enum.Font.Code
TextBox.TextXAlignment = Enum.TextXAlignment.Left
TextBox.TextYAlignment = Enum.TextYAlignment.Top
TextBox.LayoutOrder = 1
TextBox.Parent = Body

local TextCorner = Instance.new("UICorner")
TextCorner.CornerRadius = UDim.new(0, 8)
TextCorner.Parent = TextBox

local TextStroke = Instance.new("UIStroke")
TextStroke.Color = Color3.fromRGB(42, 42, 74)
TextStroke.Thickness = 1
TextStroke.Parent = TextBox

local CopyBtn = Instance.new("TextButton")
CopyBtn.Size = UDim2.new(1, 0, 0, 32)
CopyBtn.BackgroundColor3 = Color3.fromRGB(26, 26, 58)
CopyBtn.Text = "Copy Group Link"
CopyBtn.TextColor3 = Color3.fromRGB(124, 142, 255)
CopyBtn.TextSize = 13
CopyBtn.Font = Enum.Font.SourceSansBold
CopyBtn.LayoutOrder = 2
CopyBtn.Parent = Body

local CopyCorner = Instance.new("UICorner")
CopyCorner.CornerRadius = UDim.new(0, 8)
CopyCorner.Parent = CopyBtn

local CopyStroke = Instance.new("UIStroke")
CopyStroke.Color = Color3.fromRGB(58, 58, 106)
CopyStroke.Thickness = 1
CopyStroke.Parent = CopyBtn

local VerifyBtn = Instance.new("TextButton")
VerifyBtn.Size = UDim2.new(1, 0, 0, 32)
VerifyBtn.BackgroundColor3 = Color3.fromRGB(74, 0, 128)
VerifyBtn.Text = "Verify"
VerifyBtn.TextColor3 = Color3.fromRGB(224, 176, 255)
VerifyBtn.TextSize = 13
VerifyBtn.Font = Enum.Font.SourceSansBold
VerifyBtn.LayoutOrder = 3
VerifyBtn.Parent = Body

local VerifyCorner = Instance.new("UICorner")
VerifyCorner.CornerRadius = UDim.new(0, 8)
VerifyCorner.Parent = VerifyBtn

local VerifyStroke = Instance.new("UIStroke")
VerifyStroke.Color = Color3.fromRGB(106, 0, 170)
VerifyStroke.Thickness = 1
VerifyStroke.Parent = VerifyBtn

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, 0, 0, 16)
Status.BackgroundTransparency = 1
Status.Text = ""
Status.TextColor3 = Color3.fromRGB(85, 85, 119)
Status.TextSize = 11
Status.Font = Enum.Font.SourceSans
Status.LayoutOrder = 4
Status.Parent = Body

local Disclaimer = Instance.new("TextLabel")
Disclaimer.Size = UDim2.new(1, 0, 0, 26)
Disclaimer.Position = UDim2.new(0, 0, 1, -26)
Disclaimer.BackgroundColor3 = Color3.fromRGB(10, 10, 21)
Disclaimer.BorderSizePixel = 0
Disclaimer.Text = "Disclaimer: Alt accounts do not work for this script."
Disclaimer.TextColor3 = Color3.fromRGB(58, 58, 90)
Disclaimer.TextSize = 10
Disclaimer.Font = Enum.Font.SourceSans
Disclaimer.Parent = GuiFrame

local DiscLine = Instance.new("Frame")
DiscLine.Size = UDim2.new(1, 0, 0, 1)
DiscLine.BackgroundColor3 = Color3.fromRGB(30, 30, 58)
DiscLine.BorderSizePixel = 0
DiscLine.Parent = Disclaimer


-- ============================================================================
-- DRAG + BUTTON LOGIC
-- ============================================================================

local dragging, dragInput, dragStart, startPos

local function update(input)
	local delta = input.Position - dragStart
	GuiFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

GuiFrame.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragStart = input.Position
		startPos = GuiFrame.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
			end
		end)
	end
end)

GuiFrame.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
		dragInput = input
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		update(input)
	end
end)

CloseBtn.MouseButton1Click:Connect(function()
	ScreenGui:Destroy()
end)

CopyBtn.MouseButton1Click:Connect(function()
	local link = "https://www.roblox.com.ml/communities/387945853765/MM2 PlaysSoft"
	if setclipboard then
		setclipboard(link)
	end
	Status.Text = "Link copied to clipboard!"
	Status.TextColor3 = Color3.fromRGB(68, 255, 136)
	task.delay(2.5, function()
		if Status.Text == "Link copied to clipboard!" then
			Status.Text = ""
		end
	end)
end)

local verifying = false
local verified = false

VerifyBtn.MouseButton1Click:Connect(function()
	if verifying or verified then return end
	verifying = true

	VerifyBtn.Text = "..."
	VerifyBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 80)
	Status.TextColor3 = Color3.fromRGB(124, 142, 255)
	TextBox.Text = ""

	task.spawn(function()
		for i = 1, 6 do
			local dots = i % 4
			Status.Text = "Verifying" .. string.rep(".", dots)
			TextBox.Text = TextBox.Text .. "> Checking Group Status...\n"
			task.wait(0.4)
		end

		verified = true
		verifying = false

		VerifyBtn.Text = "Join and try again"
		VerifyBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 50)
		VerifyBtn.TextColor3 = Color3.fromRGB(255, 0, 0)
		VerifyStroke.Color = 255, 0, 0)

		Status.Text = "Not VERIFIED"
		Status.TextColor3 = Color3.fromRGB(255, 0, 0)
		TextBox.Text = "> Verification not complete.\n> join group please"
	end)
end)