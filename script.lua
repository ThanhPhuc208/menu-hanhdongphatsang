local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Root = Character:WaitForChild("HumanoidRootPart")

local Gui = Instance.new("ScreenGui")
Gui.Name = "AuraMenu"
Gui.ResetOnSpawn = false
Gui.Parent = Player:WaitForChild("PlayerGui")

local PButton = Instance.new("TextButton")
PButton.Size = UDim2.new(0,60,0,60)
PButton.Position = UDim2.new(0,20,0.5,-30)
PButton.Text = "P"
PButton.TextScaled = true
PButton.BackgroundColor3 = Color3.fromRGB(0,170,255)
PButton.TextColor3 = Color3.new(1,1,1)
PButton.Parent = Gui
PButton.Active = true
PButton.Draggable = true

local CornerP = Instance.new("UICorner")
CornerP.CornerRadius = UDim.new(1,0)
CornerP.Parent = PButton

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0,250,0,220)
Frame.Position = UDim2.new(0,90,0.5,-110)
Frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
Frame.Visible = false
Frame.Active = true
Frame.Draggable = true
Frame.Parent = Gui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0,12)
Corner.Parent = Frame

local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0,5)
Layout.Parent = Frame

local function NewButton(Text)
	local B = Instance.new("TextButton")
	B.Size = UDim2.new(1,-10,0,45)
	B.Position = UDim2.new(0,5,0,0)
	B.Text = Text
	B.BackgroundColor3 = Color3.fromRGB(40,40,40)
	B.TextColor3 = Color3.new(1,1,1)
	B.Parent = Frame

	local C = Instance.new("UICorner")
	C.CornerRadius = UDim.new(0,8)
	C.Parent = B

	return B
end

local AuraBtn = NewButton("🌈 Rainbow Aura OFF")
local LightBtn = NewButton("💙 Blue Light OFF")
local ParticleBtn = NewButton("✨ Particles OFF")
local RingBtn = NewButton("⭕ Magic Ring OFF")

PButton.MouseButton1Click:Connect(function()
	Frame.Visible = not Frame.Visible
end)

local AuraOn = false
local AuraPart

AuraBtn.MouseButton1Click:Connect(function()
	AuraOn = not AuraOn

	if AuraOn then
		AuraBtn.Text = "🌈 Rainbow Aura ON"

		AuraPart = Instance.new("Part")
		AuraPart.Shape = Enum.PartType.Ball
		AuraPart.Material = Enum.Material.Neon
		AuraPart.Transparency = 0.5
		AuraPart.Size = Vector3.new(7,7,7)
		AuraPart.Anchored = true
		AuraPart.CanCollide = false
		AuraPart.Parent = workspace

		task.spawn(function()
			while AuraOn and AuraPart do
				AuraPart.Position = Root.Position
				AuraPart.Color = Color3.fromHSV((tick()%5)/5,1,1)
				task.wait()
			end
		end)
	else
		AuraBtn.Text = "🌈 Rainbow Aura OFF"
		if AuraPart then AuraPart:Destroy() end
	end
end)

local LightOn = false
local Light

LightBtn.MouseButton1Click:Connect(function()
	LightOn = not LightOn

	if LightOn then
		LightBtn.Text = "💙 Blue Light ON"

		Light = Instance.new("PointLight")
		Light.Color = Color3.fromRGB(0,170,255)
		Light.Brightness = 4
		Light.Range = 25
		Light.Parent = Root
	else
		LightBtn.Text = "💙 Blue Light OFF"
		if Light then Light:Destroy() end
	end
end)

local ParticleOn = false
local Particle

ParticleBtn.MouseButton1Click:Connect(function()
	ParticleOn = not ParticleOn

	if ParticleOn then
		ParticleBtn.Text = "✨ Particles ON"

		Particle = Instance.new("ParticleEmitter")
		Particle.Rate = 40
		Particle.Speed = NumberRange.new(1,3)
		Particle.Lifetime = NumberRange.new(1,2)
		Particle.Parent = Root
	else
		ParticleBtn.Text = "✨ Particles OFF"
		if Particle then Particle:Destroy() end
	end
end)

local RingOn = false
local Ring

RingBtn.MouseButton1Click:Connect(function()
	RingOn = not RingOn

	if RingOn then
		RingBtn.Text = "⭕ Magic Ring ON"

		Ring = Instance.new("Part")
		Ring.Anchored = true
		Ring.CanCollide = false
		Ring.Material = Enum.Material.Neon
		Ring.Size = Vector3.new(5,0.2,5)
		Ring.Parent = workspace

		task.spawn(function()
			while RingOn and Ring do
				Ring.Position = Root.Position - Vector3.new(0,2.8,0)
				Ring.Orientation = Vector3.new(0,tick()*120,0)
				Ring.Color = Color3.fromHSV((tick()%5)/5,1,1)
				task.wait()
			end
		end)
	else
		RingBtn.Text = "⭕ Magic Ring OFF"
		if Ring then Ring:Destroy() end
	end
end)
