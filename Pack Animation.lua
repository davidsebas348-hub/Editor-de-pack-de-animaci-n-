local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local HttpService = game:GetService("HttpService")
local player = Players.LocalPlayer

-- PACKS DE EJEMPLO
local PACKS = {
	["Adidas Sports"] = {
		Walk=18537392113, Run=18537384940, Jump=18537380791, Fall=18537367238,
		Swim=18537389531, SwimIdle=18537387180, Climb=18537363391,
		Animation1=18537376492, Animation2=18537371272
	},
	["Adidas Community"] = {
		Walk=122150855457006, Run=82598234841035, Jump=75290611992385, Fall=98600215928904,
		Swim=133308483266208, SwimIdle=109346520324160, Climb=88763136693023,
		Animation1=122257458498464, Animation2=102357151005774
	},
	["Adidas Aura"] = {
		Walk=83842218823011, Run=118320322718866, Jump=109996626521204, Fall=95603166884636,
		Swim=134530128383903, SwimIdle=94922130551805, Climb=97824616490448,
		Animation1=110211186840347, Animation2=114191137265065
	},
	["Wicked Popular"] = {
		Walk=92072849924640, Run=72301599441680, Jump=104325245285198, Fall=121152442762481,
		Swim=99384245425157, SwimIdle=113199415118199, Climb=131326830509784,
		Animation1=118832222982049, Animation2=76049494037641
	},
	["Elder"] = {
		Walk=10921111375, Run=10921104374, Jump=10921107367, Fall=10921105765,
		Swim=10921108971, SwimIdle=10921110146, Climb=10921100400,
		Animation1=10921101664, Animation2=10921102574
	},
	["Zombie"] = {
		Walk=10921355261, Run=616163682, Jump=10921351278, Fall=10921350320,
		Swim=10921352344, SwimIdle=10921353442, Climb=10921343576,
		Animation1=10921344533, Animation2=10921345304
	},
	["Mage"] = {
		Walk=10921152678, Run=10921148209, Jump=10921149743, Fall=10921148939,
		Swim=10921150788, SwimIdle=10921151661, Climb=10921143404,
		Animation1=10921144709, Animation2=10921145797
	},
	["Catwalk Glam"] = {
		Walk=109168724482748, Run=81024476153754, Jump=116936326516985, Fall=92294537340807,
		Swim=134591743181628, SwimIdle=98854111361360, Climb=119377220967554,
		Animation1=133806214992291, Animation2=94970088341563
	},
	["Astronaut"] = {
		Walk=10921046031, Run=10921039308, Jump=10921042494, Fall=10921040576,
		Swim=10921044000, SwimIdle=10921045006, Climb=10921032124,
		Animation1=10921034824, Animation2=10921036806
	},
	['Wicked "Dancing Through Life"'] = {
		Walk=73718308412641, Run=135515454877967, Jump=78508480717326, Fall=78147885297412,
		Swim=110657013921774, SwimIdle=129183123083281, Climb=129447497744818,
		Animation1=92849173543269, Animation2=132238900951109
	},
	["Werewolf"] = {
		Walk=10921342074, Run=10921336997, Jump=nil, Fall=10921337907,
		Swim=10921340419, SwimIdle=10921341319, Climb=10921329322,
		Animation1=10921330408, Animation2=10921333667
	},
	["Superhero"] = {
		Walk=10921298616, Run=10921291831, Jump=10921294559, Fall=10921293373,
		Swim=10921295495, SwimIdle=10921297391, Climb=10921286911,
		Animation1=10921288909, Animation2=10921290167
	},
	["Toy"] = {
		Walk=10921312010, Run=10921306285, Jump=10921308158, Fall=10921307241,
		Swim=10921309319, SwimIdle=10921310341, Climb=10921300839,
		Animation1=10921301576, Animation2=nil
	},
	["No Boundaries"] = {
		Walk=18747074203, Run=18747070484, Jump=18747069148, Fall=18747062535,
		Swim=18747073181, SwimIdle=18747071682, Climb=18747060903,
		Animation1=18747067405, Animation2=18747063918
	},
	["NFL"] = {
		Walk=110358958299415, Run=117333533048078, Jump=119846112151352, Fall=129773241321032,
		Swim=132697394189921, SwimIdle=79090109939093, Climb=134630013742019,
		Animation1=92080889861410, Animation2=74451233229259
	},
	["Amazon Unboxed"] = {
		Walk=90478085024465, Run=134824450619865, Jump=121454505477205, Fall=94788218468396,
		Swim=105962919001086, SwimIdle=129126268464847, Climb=121145883950231,
		Animation1=98281136301627, Animation2=nil
	},
	["Vampire"] = {
		Walk=10921326949, Run=10921320299, Jump=10921322186, Fall=10921321317,
		Swim=10921324408, SwimIdle=10921325443, Climb=10921314188,
		Animation1=10921315373, Animation2=nil
	},
	["Ninja"] = {
		Run=656118852, Walk=656121766, Jump=656117878, Fall=656115606,
		Swim=656119721, SwimIdle=656121397, Climb=656114359,
		Idle={656117400,656118341,886742569}
	},
	["Robot"] = {
		Run=616091570, Walk=616095330, Jump=616090535, Fall=616087089,
		Swim=616092998, SwimIdle=616094091, Climb=616086039,
		Idle={616088211,616089559,885531463}
	},
	["Levitation"] = {
		Run=616010382, Walk=616013216, Jump=616008936, Fall=616005863,
		Swim=616011509, SwimIdle=616012453, Climb=616003713,
		Idle={616006778,616008087,886862142}
	},
	["Stylish"] = {
		Run=616140816, Walk=616146177, Jump=616139451, Fall=616134815,
		Swim=616143378, SwimIdle=616144772, Climb=616133594,
		Idle={616136790,616138447,886888594}
	},
	["Bubbly"] = {
		Run=910025107, Walk=910034870, Jump=910016857, Fall=910001910,
		Swim=910028158, SwimIdle=910030921, Climb=909997997,
		Idle={910004836,910009958,1018536639}
	},
	["Cartoon"] = {
		Run=742638842, Walk=742640026, Jump=742637942, Fall=742637151,
		Swim=742639220, SwimIdle=742639812, Climb=742636889,
		Idle={742637544,742638445,885477856}
	},
}

local animTypes = {"Walk","Run","Jump","Fall","Climb","Swim","SwimIdle","Animation1","Animation2"}
local packNames = {}
for name in pairs(PACKS) do table.insert(packNames,name) end
table.sort(packNames)

-- PERSISTENCIA
local ATTR_CUSTOM = "AnimPack_Custom"
local currentIndexes = {}
local saved = player:GetAttribute(ATTR_CUSTOM)
if saved then
	local ok, data = pcall(function() return HttpService:JSONDecode(saved) end)
	if ok and type(data)=="table" then
		for _, anim in ipairs(animTypes) do
			local name = data[anim]
			for i, n in ipairs(packNames) do
				if n==name then currentIndexes[anim]=i break end
			end
			if not currentIndexes[anim] then currentIndexes[anim]=1 end
		end
	else
		for _, anim in ipairs(animTypes) do currentIndexes[anim]=1 end
	end
else
	for _, anim in ipairs(animTypes) do currentIndexes[anim]=1 end
end

local function saveCurrent()
	local data = {}
	for _, anim in ipairs(animTypes) do
		data[anim] = packNames[currentIndexes[anim]]
	end
	player:SetAttribute(ATTR_CUSTOM, HttpService:JSONEncode(data))
end

-- SCREEN GUI
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AnimPackEditor"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

-- ICONO MOVIBLE
local icon = Instance.new("TextButton")
icon.Size = UDim2.new(0,40,0,40)
icon.Position = UDim2.new(0,20,0,20)
icon.Text = "🎮"
icon.Font = Enum.Font.GothamBold
icon.TextSize = 24
icon.BackgroundColor3 = Color3.fromRGB(35,35,35)
icon.TextColor3 = Color3.fromRGB(255,255,255)
icon.Parent = screenGui
Instance.new("UICorner",icon).CornerRadius = UDim.new(0,10)

-- GUI PRINCIPAL
local gui = Instance.new("Frame")
gui.Size = UDim2.new(0,420,0,50 + #animTypes*40 + 50)
gui.Position = UDim2.new(0.5,-210,0.5,-(#animTypes*20))
gui.BackgroundColor3 = Color3.fromRGB(25,25,25)
gui.Visible = false
gui.Parent = screenGui
Instance.new("UICorner",gui).CornerRadius = UDim.new(0,12)

-- FUNCION DE DRAG GENERAL (PC + MÓVIL)
local function makeDraggable(frame)
	local dragging, dragStart, startPos
	frame.InputBegan:Connect(function(input)
		if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = frame.Position
		end
	end)
	frame.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset+delta.X, startPos.Y.Scale, startPos.Y.Offset+delta.Y)
		end
	end)
	UserInputService.InputEnded:Connect(function(input)
		if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
			dragging=false
		end
	end)
end

makeDraggable(icon)
makeDraggable(gui)

-- TOGGLE GUI
icon.Activated:Connect(function()
	gui.Visible = not gui.Visible
end)

-- FILAS DE ANIMACIÓN
local labels = {}
for i, anim in ipairs(animTypes) do
	local y = 10 + (i-1)*40

	-- Label con el tipo de animación
	local typeLabel = Instance.new("TextLabel")
	typeLabel.Size = UDim2.new(0,100,0,32)
	typeLabel.Position = UDim2.new(0,10,0,y)
	typeLabel.BackgroundTransparency = 1
	typeLabel.TextColor3 = Color3.fromRGB(255,255,255)
	typeLabel.Font = Enum.Font.GothamBold
	typeLabel.TextSize = 14
	typeLabel.Text = anim
	typeLabel.TextXAlignment = Enum.TextXAlignment.Left
	typeLabel.Parent = gui

	-- Label con el nombre de la animación actual
	local animLabel = Instance.new("TextLabel")
	animLabel.Size = UDim2.new(0,180,0,32)
	animLabel.Position = UDim2.new(0,120,0,y)
	animLabel.BackgroundColor3 = Color3.fromRGB(40,40,40)
	animLabel.TextColor3 = Color3.fromRGB(255,255,255)
	animLabel.Font = Enum.Font.Gotham
	animLabel.TextSize = 14
	animLabel.Text = packNames[currentIndexes[anim]]
	animLabel.Parent = gui
	labels[anim] = animLabel

	-- Botones < >
	local leftBtn = Instance.new("TextButton")
	leftBtn.Size = UDim2.new(0,30,0,32)
	leftBtn.Position = UDim2.new(0,310,0,y)
	leftBtn.Text = "<"
	leftBtn.Font = Enum.Font.GothamBold
	leftBtn.TextSize = 18
	leftBtn.TextColor3 = Color3.fromRGB(255,255,255)
	leftBtn.BackgroundColor3 = Color3.fromRGB(60,60,60)
	leftBtn.Parent = gui
	Instance.new("UICorner",leftBtn).CornerRadius = UDim.new(0,6)

	local rightBtn = Instance.new("TextButton")
	rightBtn.Size = UDim2.new(0,30,0,32)
	rightBtn.Position = UDim2.new(0,350,0,y)
	rightBtn.Text = ">"
	rightBtn.Font = Enum.Font.GothamBold
	rightBtn.TextSize = 18
	rightBtn.TextColor3 = Color3.fromRGB(255,255,255)
	rightBtn.BackgroundColor3 = Color3.fromRGB(60,60,60)
	rightBtn.Parent = gui
	Instance.new("UICorner",rightBtn).CornerRadius = UDim.new(0,6)

	leftBtn.Activated:Connect(function()
		currentIndexes[anim] = currentIndexes[anim]-1
		if currentIndexes[anim]<1 then currentIndexes[anim]=#packNames end
		animLabel.Text = packNames[currentIndexes[anim]]
		saveCurrent()
	end)
	rightBtn.Activated:Connect(function()
		currentIndexes[anim] = currentIndexes[anim]+1
		if currentIndexes[anim]>#packNames then currentIndexes[anim]=1 end
		animLabel.Text = packNames[currentIndexes[anim]]
		saveCurrent()
	end)
end

-- BOTÓN PROBAR
local testBtn = Instance.new("TextButton")
testBtn.Size = UDim2.new(0,120,0,36)
testBtn.Position = UDim2.new(0,150,0,gui.Size.Y.Offset-40)
testBtn.Text = "Probar Animaciones"
testBtn.Font = Enum.Font.GothamBold
testBtn.TextSize = 16
testBtn.TextColor3 = Color3.fromRGB(255,255,255)
testBtn.BackgroundColor3 = Color3.fromRGB(150,50,50)
testBtn.Parent = gui
Instance.new("UICorner",testBtn).CornerRadius = UDim.new(0,6)

-- FUNCIONES DE ANIMACIÓN
local function ensureAnim(folder, name)
	local a = folder:FindFirstChild(name)
	if not a then
		a = Instance.new("Animation")
		a.Name = name
		a.Parent = folder
	end
	return a
end

local function setAnim(animObj, id)
	if animObj and id then
		animObj.AnimationId = "rbxassetid://" .. tostring(id)
	end
end

local function stopAllTracks(hum)
	if not hum then return end
	for _, t in ipairs(hum:GetPlayingAnimationTracks()) do
		pcall(function() t:Stop(0) end)
	end
end

local function applyAnims()
	local char = player.Character
	if not char then return end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local animate = char:FindFirstChild("Animate")
	if not hum or not animate then return end

	stopAllTracks(hum)

	local walkObj = ensureAnim(animate:FindFirstChild("walk") or animate, "WalkAnim")
	local runObj = ensureAnim(animate:FindFirstChild("run") or animate, "RunAnim")
	local jumpObj = ensureAnim(animate:FindFirstChild("jump") or animate, "JumpAnim")
	local fallObj = ensureAnim(animate:FindFirstChild("fall") or animate, "FallAnim")
	local climbObj = ensureAnim(animate:FindFirstChild("climb") or animate, "ClimbAnim")
	local swimObj = ensureAnim(animate:FindFirstChild("swim") or animate, "Swim")
	local swimIdleObj = ensureAnim(animate:FindFirstChild("swimidle") or animate, "SwimIdle")
	local idleFolder = animate:FindFirstChild("idle")
	local anim1 = idleFolder and ensureAnim(idleFolder,"Animation1")
	local anim2 = idleFolder and ensureAnim(idleFolder,"Animation2")

	setAnim(walkObj, PACKS[packNames[currentIndexes["Walk"]]]["Walk"])
	setAnim(runObj, PACKS[packNames[currentIndexes["Run"]]]["Run"])
	setAnim(jumpObj, PACKS[packNames[currentIndexes["Jump"]]]["Jump"])
	setAnim(fallObj, PACKS[packNames[currentIndexes["Fall"]]]["Fall"])
	setAnim(climbObj, PACKS[packNames[currentIndexes["Climb"]]]["Climb"])
	setAnim(swimObj, PACKS[packNames[currentIndexes["Swim"]]]["Swim"])
	setAnim(swimIdleObj, PACKS[packNames[currentIndexes["SwimIdle"]]]["SwimIdle"])
	if anim1 then setAnim(anim1, PACKS[packNames[currentIndexes["Animation1"]]]["Animation1"]) end
	if anim2 then setAnim(anim2, PACKS[packNames[currentIndexes["Animation2"]]]["Animation2"]) end

	animate.Disabled = true
	task.wait(0.05)
	animate.Disabled = false
end

testBtn.Activated:Connect(applyAnims)
