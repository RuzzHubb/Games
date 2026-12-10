local v2 = loadstring(game:HttpGet("https://sirius.menu/rayfield"))():CreateWindow({
	Name = "RuzHub - 99 nights",
	LoadingTitle = "Loading Optimized Hub...",
	LoadingSubtitle = "by Zombie",
	Theme = "Dark",
	ToggleUIKeybind = "K"
})
local v3 = v2:CreateTab("Auto Farm", 4483362458)
local Troll = v2:CreateTab("Troll", 4483362458)
local t1 = {
	value1 = v2:CreateTab("Bring", 4483362458)
}
local Hostile = v2:CreateTab("Hostile", 4483362458)
local v6 = v2:CreateTab("Neutral & Passive", 4483362458)
local v7 = v2:CreateTab("Items & Food", 4483362458)
local v8 = v2:CreateTab("ESP Settings", 4483362458)
local Player = v2:CreateTab("Player", 4483362458)

t1.value2 = game:GetService("Players")
t1.value3 = game:GetService("Workspace")
t1.value4 = game:GetService("RunService")
t1.value5 = t1.value2.LocalPlayer
t1.value6 = game:GetService("ReplicatedStorage")
t1.value7 = game:GetService("VirtualInputManager")
t1.value8 = workspace.CurrentCamera
t1.value9 = t1.value6:FindFirstChild("RemoteEvents")

if t1.value9 then
	t1.value9 = t1.value9:FindFirstChild("ToolDamageObject")
end

t1.value10 = {
	["Old Axe"] = 1,
	["Good Axe"] = 2,
	["Ice Axe"] = 3,
	["Strong Axe"] = 4,
	Chainsaw = 5,
	["Freezing Axe"] = 6,
	["Admin Axe"] = 7
}
t1.value11 = false
t1.value12 = 30
t1.value13 = 0.3
t1.value14 = {
	Fuel = true,
	Scrap = true,
	Weapons = true,
	Ammo = true,
	Tools = true,
	Armor = true,
	Warm = true,
	Food = true,
	Materials = true,
	Keys = true
}
t1.value15 = nil
t1.value16 = {
	["Old Sack"] = 5,
	["Good Sack"] = 15,
	["Infernal Sack"] = 20,
	["Giant Sack"] = 25,
	["Admin Sack"] = 99999
}
t1.value17 = false
t1.value18 = Color3.fromRGB(0, 255, 255)
t1.value19 = false
t1.value20 = 16
t1.value21 = false
t1.value22 = 50
t1.value23 = false
t1.value24 = 50
t1.value25 = nil
t1.value26 = nil
t1.value15 = nil

function t1.value27(p1)
	t1.value23 = p1

	local Character = t1.value5.Character

	if not Character then
		return
	end

	local Humanoid = Character:FindFirstChildOfClass("Humanoid")
	local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

	if not (Humanoid and HumanoidRootPart) then
		return
	end

	if t1.value23 then
		Humanoid.PlatformStand = true
		t1.value15 = Instance.new("BodyGyro")
		t1.value15.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
		t1.value15.P = 90000
		t1.value15.D = 1000
		t1.value15.Parent = HumanoidRootPart
		t1.value26 = Instance.new("BodyVelocity")
		t1.value26.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
		t1.value26.P = 50000
		t1.value26.Parent = HumanoidRootPart
		t1.value25 = t1.value4.RenderStepped:Connect(function()
			if not (not Character.Parent or Humanoid.Health <= 0) then
				local CurrentCamera = workspace.CurrentCamera

				if CurrentCamera then
					local MoveDirection = Humanoid.MoveDirection

					if MoveDirection.Magnitude > 0.01 then
						local v15 = CurrentCamera.CFrame:VectorToObjectSpace(MoveDirection)
						local X = v15.X
						local Z = v15.Z
						local LookVector = CurrentCamera.CFrame.LookVector
						local v19 = CurrentCamera.CFrame.RightVector * X + LookVector * -Z

						if v19.Magnitude > 0.01 then
							t1.value26.Velocity = v19.Unit * t1.value24
						else
							t1.value26.Velocity = Vector3.zero
						end
					else
						t1.value26.Velocity = Vector3.zero
					end

					t1.value15.CFrame = CurrentCamera.CFrame

					return
				else
					return
				end
			end

			if t1.value25 then
				t1.value25:Disconnect()
			end

			if t1.value26 then
				t1.value26:Destroy()
			end

			if not t1.value15 then
				Humanoid.PlatformStand = false

				return
			end

			t1.value15:Destroy()
			Humanoid.PlatformStand = false
		end)

		return
	end

	if t1.value25 then
		t1.value25:Disconnect()
	end

	if t1.value26 then
		t1.value26:Destroy()
	end

	if t1.value15 then
		t1.value15:Destroy()
	end

	if not Humanoid then
		return
	end

	Humanoid.PlatformStand = false
end

t1.value5.CharacterAdded:Connect(function(_)
	if not t1.value23 then
		return
	end

	t1.value27(false)
	task.wait(1)
	t1.value27(true)
end)
t1.value28 = false
t1.value29 = "Old Axe"
t1.value30 = 5
t1.value31 = nil
t1.value32 = false
t1.value33 = nil
t1.value34 = false
t1.value35 = 0
t1.value36 = 0.4

function t1.value37()
	local Character = t1.value5.Character

	if Character then
		local Humanoid = Character:FindFirstChild("Humanoid")

		if Humanoid then
			if t1.value19 then
				Humanoid.WalkSpeed = t1.value20

				return
			else
				Humanoid.WalkSpeed = 16

				return
			end
		else
			return
		end
	end
end
function t1.value38()
	local Character = t1.value5.Character

	if Character then
		local Humanoid = Character:FindFirstChild("Humanoid")

		if Humanoid then
			if t1.value21 then
				Humanoid.JumpPower = t1.value22
				Humanoid.UseJumpPower = true

				return
			else
				Humanoid.JumpPower = 50
				Humanoid.UseJumpPower = true

				return
			end
		else
			return
		end
	end
end

t1.value5.CharacterAdded:Connect(function()
	task.wait(0.5)
	t1.value37()
	t1.value38()
end)
t1.value39 = false

local function v24()
	local Character = t1.value5.Character

	if Character then
		local Head = Character:FindFirstChild("Head") or Character:FindFirstChild("HumanoidRootPart")

		if Head then
			local AutoLootDebugTag = Head:FindFirstChild("AutoLootDebugTag")

			if AutoLootDebugTag then
				return AutoLootDebugTag
			else
				local BillboardGui = Instance.new("BillboardGui")

				BillboardGui.Name = "AutoLootDebugTag"
				BillboardGui.Adornee = Head
				BillboardGui.Size = UDim2.new(0, 200, 0, 50)
				BillboardGui.StudsOffset = Vector3.new(0, 4.5, 0)
				BillboardGui.AlwaysOnTop = true
				BillboardGui.Parent = Head

				local TextLabel = Instance.new("TextLabel")

				TextLabel.Name = "DebugLabel"
				TextLabel.Size = UDim2.new(1, 0, 1, 0)
				TextLabel.BackgroundTransparency = 1
				TextLabel.TextScaled = true
				TextLabel.Font = Enum.Font.Code
				TextLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
				TextLabel.TextStrokeTransparency = 0
				TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
				TextLabel.Text = "AutoLoot: Initializing..."
				TextLabel.Visible = t1.value39
				TextLabel.Parent = BillboardGui

				return BillboardGui
			end
		else
			return nil
		end
	else
		return nil
	end
end

t1.value40 = nil
t1.value40 = {}

function t1.value41(p2)
	if p2 == t1.value5 then
		return
	end

	local Character = p2.Character

	if not Character then
		return
	end

	if not t1.value40[p2] then
		v34 = Instance.new("Highlight")
		v34.Parent = Character
		v34.FillColor = t1.value18
		v34.FillTransparency = 0.3
		v34.OutlineColor = t1.value18
		v34.OutlineTransparency = 0.1
		v34.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		v35 = Instance.new("BillboardGui")
		v35.Parent = Character
		v35.Adornee = Character:FindFirstChild("Head") or Character
		v35.Size = UDim2.new(0, 150, 0, 50)
		v35.StudsOffset = Vector3.new(0, 3, 0)
		v35.AlwaysOnTop = true
		v36 = Instance.new("TextLabel")
		v36.Parent = v35
		v36.Size = UDim2.new(1, 0, 1, 0)
		v36.BackgroundTransparency = 1
		v36.TextScaled = true
		v36.Font = Enum.Font.SourceSansBold
		v36.TextStrokeTransparency = 0
		v36.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
		v36.Text = string.format("%s\n[%s]", p2.Name, p2.DisplayName or "")
		v36.TextColor3 = t1.value18
		t1.value40[p2] = {
			Highlight = v34,
			Billboard = v35,
			Label = v36
		}

		return
	end

	local v31 = t1.value40[p2]

	if v31.Highlight then
		v31.Highlight:Destroy()
	end

	if v31.Billboard then
		v31.Billboard:Destroy()
	end

	t1.value40[p2] = nil

	local Highlight = Instance.new("Highlight")

	Highlight.Parent = Character
	Highlight.FillColor = t1.value18
	Highlight.FillTransparency = 0.3
	Highlight.OutlineColor = t1.value18
	Highlight.OutlineTransparency = 0.1
	Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

	local BillboardGui = Instance.new("BillboardGui")

	BillboardGui.Parent = Character
	BillboardGui.Adornee = Character:FindFirstChild("Head") or Character
	BillboardGui.Size = UDim2.new(0, 150, 0, 50)
	BillboardGui.StudsOffset = Vector3.new(0, 3, 0)
	BillboardGui.AlwaysOnTop = true

	local TextLabel = Instance.new("TextLabel")

	TextLabel.Parent = BillboardGui
	TextLabel.Size = UDim2.new(1, 0, 1, 0)
	TextLabel.BackgroundTransparency = 1
	TextLabel.TextScaled = true
	TextLabel.Font = Enum.Font.SourceSansBold
	TextLabel.TextStrokeTransparency = 0
	TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
	TextLabel.Text = string.format("%s\n[%s]", p2.Name, p2.DisplayName or "")
	TextLabel.TextColor3 = t1.value18
	t1.value40[p2] = {
		Highlight = Highlight,
		Billboard = BillboardGui,
		Label = TextLabel
	}
end

t1.value42 = nil

function t1.value42(p3)
	if not t1.value40[p3] then
		return
	end

	if t1.value40[p3].Highlight then
		t1.value40[p3].Highlight:Destroy()
	end

	if t1.value40[p3].Billboard then
		t1.value40[p3].Billboard:Destroy()
	end

	t1.value40[p3] = nil
end
function t1.value43()
	if t1.value17 then
		local pairs_ = pairs
		local value2 = t1.value2

		for _, player in pairs_(value2.GetPlayers(value2)) do
			if player ~= t1.value5 then
				if player.Character then
					if t1.value40[player] then
						if t1.value40[player].Highlight then
							t1.value40[player].Highlight.FillColor = t1.value18
							t1.value40[player].Highlight.OutlineColor = t1.value18
						end

						if t1.value40[player].Label then
							t1.value40[player].Label.TextColor3 = t1.value18
						end
					else
						t1.value41(player)
					end
				else
					t1.value42(player)
				end
			end
		end
	else
		for k, _ in pairs(t1.value40) do
			t1.value42(k)
		end
	end
end

t1.value2.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function()
		if not t1.value17 then
			return
		end

		task.wait(0.5)
		t1.value41(player)
	end)
end)
t1.value2.PlayerRemoving:Connect(function(player)
	t1.value42(player)
end)
t1.value4.RenderStepped:Connect(function()
	if not t1.value17 then
		return
	end

	t1.value43()
end)
t1.value44 = 500
t1.value45 = true
t1.value46 = {
	Hostile = false,
	Neutral = false,
	Passive = false,
	Traders = false,
	Children = false,
	Tools = false,
	Weapons = false,
	Armor = false,
	Food = false,
	Materials = false,
	Keys = false,
	SmallTree = false,
	BigTree = false,
	Chest = false,
	Fuel = false,
	Scrap = false,
	Ammo = false,
	Warm = false
}
t1.value47 = {
	Hostile = Color3.fromRGB(255, 0, 0),
	Neutral = Color3.fromRGB(255, 255, 0),
	Passive = Color3.fromRGB(0, 255, 0),
	Traders = Color3.fromRGB(0, 255, 255),
	Children = Color3.fromRGB(255, 105, 180),
	Tools = Color3.fromRGB(139, 69, 19),
	Weapons = Color3.fromRGB(255, 69, 0),
	Armor = Color3.fromRGB(138, 43, 226),
	Food = Color3.fromRGB(50, 205, 50),
	Materials = Color3.fromRGB(210, 180, 140),
	Keys = Color3.fromRGB(255, 215, 0),
	SmallTree = Color3.fromRGB(0, 255, 0),
	BigTree = Color3.fromRGB(34, 139, 34),
	Chest = Color3.fromRGB(255, 165, 0),
	Fuel = Color3.fromRGB(255, 140, 0),
	Scrap = Color3.fromRGB(192, 192, 192),
	Ammo = Color3.fromRGB(255, 0, 255),
	Warm = Color3.fromRGB(0, 206, 209)
}
t1.value48 = {
	Wolf = true,
	["Alpha Wolf"] = true,
	Bear = true,
	["Polar Bear"] = true,
	["Arctic Fox"] = true,
	Scorpion = true,
	Boar = true,
	Frog = true,
	["Meteor Crab"] = true,
	Hellephant = true,
	Cultist = true,
	["Brute Cultist"] = true,
	["Crossbow Cultist"] = true,
	["Darkstring Cultist"] = true,
	["Juggernaut Cultist"] = true,
	["Cultist King"] = true,
	Alien = true,
	["Alien Elite"] = true,
	["The Deer"] = true,
	["The Bat"] = true,
	["The Cat"] = true,
	["The Owl"] = true,
	["The Ram"] = true,
	["Evil Bunny"] = true,
	["Shadow Cultist"] = true
}
t1.value49 = {
	Mammoth = true,
	["Mossy Mammoth"] = true
}
t1.value50 = {
	Bunny = true,
	Horse = true,
	Turkey = true,
	Chick = true,
	Kiwi = true
}
t1.value51 = {
	["Pelt Trader"] = true,
	["Furniture Trader"] = true,
	Fairy = true,
	["Tool Trader"] = true
}
t1.value52 = {
	["Dino Kid"] = true,
	["Squid Kid"] = true,
	["Kraken Kid"] = true,
	["Koala Kid"] = true
}
t1.value53 = {}

local function v41(p4)
	if t1.value39 then
		local Character = t1.value5.Character

		if not Character then
			return
		end

		local Head = Character:FindFirstChild("Head") or Character:FindFirstChild("HumanoidRootPart")

		if not Head then
			return
		end

		local AutoLootDebugTag = Head:FindFirstChild("AutoLootDebugTag")
		local DebugLabel

		if AutoLootDebugTag then
			DebugLabel = AutoLootDebugTag:FindFirstChild("DebugLabel")
		else
			DebugLabel = AutoLootDebugTag
		end

		if DebugLabel then
			AutoLootDebugTag.DebugLabel.Visible = true
			AutoLootDebugTag.DebugLabel.Text = p4

			return
		end

		local v46 = v24()
		local DebugLabel2

		if v46 then
			DebugLabel2 = v46:FindFirstChild("DebugLabel")
		else
			DebugLabel2 = v46
		end

		if not DebugLabel2 then
			return
		end

		v46.DebugLabel.Visible = true
		v46.DebugLabel.Text = p4
	else
		local Character = t1.value5.Character

		if not Character then
			return
		end

		local Head = Character:FindFirstChild("Head") or Character:FindFirstChild("HumanoidRootPart")
		local AutoLootDebugTag

		if Head then
			AutoLootDebugTag = Head:FindFirstChild("AutoLootDebugTag")
		else
			AutoLootDebugTag = Head
		end

		if not AutoLootDebugTag then
			return
		end

		Head.AutoLootDebugTag.DebugLabel.Visible = false
	end
end

local t2 = {
	"Old Axe",
	"Good Axe",
	"Strong Axe",
	"Chainsaw",
	"Freezing Axe"
}

for i = 1, 6 do
	t1.value53["Item Chest" .. i] = true
end

for i = 1, 4 do
	t1.value53["StoneChest" .. i] = true
end

for i = 1, 4 do
	t1.value53["Volcanic Chest" .. i] = true
end

t1.value54 = {
	Fuel = {
		"Coal",
		"Fuel Canister",
		"Oil Barrel",
		"Log",
		"Super Log"
	},
	Scrap = {
		"Bolt",
		"Sheet Metal",
		"Old Radio",
		"Broken Microwave",
		"Washing Machine",
		"Metal Chair",
		"Tyre",
		"UFO Component",
		"UFO Junk",
		"Old Car Engine",
		"Broken Fan",
		"Cultist Experiment",
		"Cultist Prototype",
		"UFO Scrap"
	},
	Weapons = {
		"Spear",
		"Revolver",
		"Rifle",
		"Poison Spear",
		"Laser Sword",
		"Great Sword",
		"Katana",
		"Kunai",
		"Morningstar",
		"Warhammer",
		"Shadow Dagger",
		"Infernal Sword",
		"Ice Sword",
		"Wildfire Sword",
		"Bow",
		"Crossbow",
		"Raygun",
		"Laser Sword",
		"Laser Cannon",
		"Carrot Darts"
	},
	Ammo = {
		"Revolver Ammo",
		"Rifle Ammo",
		"Shotgun Ammo",
		"Fuel Canister",
		"Oil Barrel"
	},
	Tools = {
		"Old Sack",
		"Good Sack",
		"Giant Sack",
		"Infernal Sack",
		"Admin Sack",
		"Old Axe",
		"Good Axe",
		"Ice Axe",
		"Strong Axe",
		"Chainsaw",
		"Freezing Axe",
		"Fishing Rod",
		"Old Taming Flute",
		"Good Taiming Flute",
		"Strong Taiming Flute",
		"Old Flashlight",
		"Strong Flashlight",
		"Trim Kit",
		"Old Rod",
		"Good Rod",
		"Strong Rod",
		"Teleporter"
	},
	Armor = {
		"Leather Body",
		"Poison Armor",
		"Iron Armor",
		"Frog Boots",
		"Obsidiron Boots",
		"Thorn Body",
		"Riot Shield",
		"Obsidiron Body",
		"Vampire Cloak",
		"Alien Armor"
	},
	Warm = {
		"Earmuffs",
		"Beanie",
		"Arctic Fox Hat",
		"Polar Bear Hat",
		"Mammoth Helmet"
	},
	Food = {
		"Carrot",
		"Morsel",
		"Morsel?",
		"Cooked Morsel",
		"Steak",
		"Cooked Steak",
		"Ribs",
		"Cooked Ribs",
		"Wolf Meat",
		"Bear Meat",
		"Turkey Leg",
		"Mackerel",
		"Cooked Mackerel",
		"Salmon",
		"Cooked Salmon",
		"Lava Eel",
		"Stew",
		"Pumpkin",
		"Corn",
		"Mushroom",
		"Apple",
		"Blueberry",
		"Berry",
		"Chili",
		"Hearty Stew"
	},
	Materials = {
		"Bunny Foot",
		"Gem of the Forest Fragment",
		"Wolf Pelt",
		"Alpha Wolf Pelt",
		"Bear Pelt",
		"Polar Bear Pelt",
		"Arctic Fox Pelt",
		"Scorpion Shell",
		"Mammoth Tusk",
		"Shard",
		"Cultist King Antler"
	},
	Keys = {
		"Red Key",
		"Blue Key",
		"Yellow Key",
		"Grey Key",
		"Crystal Skull Key",
		"Coins Stack"
	},
	Neutral = { "Mammoth", "Mossy Mammoth" },
	Passive = {
		"Bunny",
		"Horse",
		"Turkey",
		"Chick",
		"Kiwi"
	},
	Traders = {
		"Pelt Trader",
		"Furniture Trader",
		"Fairy",
		"Tool Trader"
	},
	Children = {
		"Dino Kid",
		"Squid Kid",
		"Kraken Kid",
		"Koala Kid"
	}
}
t1.value55 = {}

for k, v in pairs(t1.value54) do
	t1.value55[k] = v[1]
end

t1.value56 = nil

function t1.value56(p5)
	if p5:IsA("Model") then
		return p5.PrimaryPart or p5:FindFirstChildWhichIsA("BasePart", true)
	elseif p5:IsA("BasePart") then
		return p5
	else
		return nil
	end
end

t1.value57 = nil

function t1.value57(p6)
	local t3 = {}
	local Items = t1.value3:FindFirstChild("Items")
	local Map = t1.value3:FindFirstChild("Map")
	local isModel, v61

	if not Map then
		for _, v in ipairs({ Items, Map }) do
			if v then
				for _, child in ipairs(v.GetChildren(v)) do
					isModel = child:IsA("Model")

					if isModel then
						isModel = child.Name == p6
					end

					if isModel then
						v61 = t1.value56(child)

						if v61 then
							table.insert(t3, {
								obj = child,
								rootPart = v61
							})
						end
					end
				end
			end
		end

		return t3
	end

	Map = t1.value3.Map:FindFirstChild("Items")

	for _, v in ipairs({ Items, Map }) do
		if v then
			for _, child in ipairs(v.GetChildren(v)) do
				isModel = child:IsA("Model")

				if isModel then
					isModel = child.Name == p6
				end

				if isModel then
					v61 = t1.value56(child)

					if v61 then
						table.insert(t3, {
							obj = child,
							rootPart = v61
						})
					end
				end
			end
		end
	end

	return t3
end
function t1.value58(p7)
	if not p7 or p7 == "" then
		return
	end

	local Character = t1.value5.Character

	if not (Character and Character:FindFirstChild("HumanoidRootPart")) then
		return
	end

	local v71 = Character.HumanoidRootPart.Position + Vector3.new(0, 3, 0)
	local v72 = t1.value57(p7)

	if #v72 == 0 then
		return
	end

	for _, v in ipairs(v72) do
		pcall(function()
			local isModel = v.obj:IsA("Model")

			if not isModel then
				if isModel then
					v.obj:SetPrimaryPartCFrame(CFrame.new(v71))
				else
					v.rootPart.CFrame = CFrame.new(v71)
				end

				return
			end

			isModel = v.obj.PrimaryPart

			if isModel then
				v.obj:SetPrimaryPartCFrame(CFrame.new(v71))
			else
				v.rootPart.CFrame = CFrame.new(v71)
			end
		end)
		task.wait(0.1)
	end
end
function t1.value59()
	local Character = t1.value5.Character

	if not (Character and Character:FindFirstChild("HumanoidRootPart")) then
		return
	end

	local Position = Character.HumanoidRootPart.Position
	local n1 = 3
	local n2 = 80
	local t4 = {}
	local Items = t1.value3:FindFirstChild("Items")
	local Map = t1.value3:FindFirstChild("Map")

	if Map then
		Map = t1.value3.Map:FindFirstChild("Items")
	end

	local t5 = { Items, Map }
	local v84, v85, v86 = pairs(t1.value54)
	local t6 = {}

	while true do
		local v88, v89 = v84(v85, v86)

		if not v88 then
			break
		end

		v86 = v88

		for _, v in ipairs(v89) do
			t6[v] = v88
		end
	end

	local v92, v93, v94 = ipairs(t5)

	while true do
		local v95

		v94, v95 = v92(v93, v94)

		if not v94 then
			break
		end

		if v95 then
			for _, child in ipairs(v95.GetChildren(v95)) do
				if child:IsA("Model") then
					local v98 = string.lower(child.Name)
					local v99 = not string.find(v98, "chest")

					if v99 then
						v99 = not string.find(v98, "bush")

						if v99 then
							v99 = not string.find(v98, "grass")

							if v99 then
								v99 = not string.find(v98, "flower")

								if v99 then
									v99 = not string.find(v98, "rock")

									if v99 then
										v99 = not string.find(v98, "stone")

										if v99 then
											v99 = not string.find(v98, "bee")

											if v99 then
												v99 = not string.find(v98, "tree")
											end
										end
									end
								end
							end
						end
					end

					if v99 then
						local v100 = t1.value56(child)

						if v100 then
							local v101 = t6[child.Name] or "Other"

							table.insert(t4, {
								obj = child,
								rootPart = v100,
								category = v101,
								name = child.Name
							})
						end
					end
				end
			end
		end
	end

	if #t4 == 0 then
		return
	end

	local v102 = #t4

	for i, v in ipairs(t4) do
		local v105 = i / v102
		local v106 = n1 + (n2 - n1) * v105
		local math_ = math
		local v108 = i * 2.5
		local v109 = math_.cos(v108)
		local math_2 = math
		local v111 = v109 * v106
		local v112 = math_2.sin(v108)
		local Vector3_ = Vector3
		local v114 = v112 * v106
		local v115 = Position + Vector3_.new(v111, 3, v114)

		pcall(function()
			local isModel = v.obj:IsA("Model")

			if not isModel then
				if isModel then
					v.obj:SetPrimaryPartCFrame(CFrame.new(v115))
				else
					v.rootPart.CFrame = CFrame.new(v115)
				end

				return
			end

			isModel = v.obj.PrimaryPart

			if isModel then
				v.obj:SetPrimaryPartCFrame(CFrame.new(v115))
			else
				v.rootPart.CFrame = CFrame.new(v115)
			end
		end)
		task.wait(0.1)
	end
end
function t1.value60()
	local ItemBag = t1.value5:FindFirstChild("ItemBag")

	if ItemBag then
		local GetChildren = ItemBag.GetChildren
		local n3 = 0

		for _, v in ipairs(GetChildren(ItemBag)) do
			if v:IsA("Model") or (v:IsA("BasePart") or v:IsA("Folder")) then
				local v122 = #v:GetChildren() > 0

				if v122 then
					v122 = v:IsA("Folder")
				end

				if v122 then
					n3 = n3 + #v:GetChildren()
				else
					n3 = n3 + 1
				end
			end
		end

		return n3
	else
		return 0
	end
end
function t1.value61()
	local Inventory = t1.value5:FindFirstChild("Inventory")

	if Inventory and t1.value5:FindFirstChild("ItemBag") then
		local v124, v125, v126 = pairs(t1.value16)
		local n4 = 0
		local v128 = nil

		while true do
			local v129

			v126, v129 = v124(v125, v126)

			if not v126 then
				break
			end

			local v130 = Inventory:FindFirstChild(v126)

			if v130 then
				v130 = n4 < v129
			end

			if v130 then
				v128 = v126
			else
				v129 = n4
			end

			n4 = v129
		end

		if v128 then
			local v131 = t1.value60()

			return Inventory:FindFirstChild(v128), v128, v131, n4
		else
			return nil, nil, 0, 0
		end
	else
		return nil, nil, 0, 0
	end
end
function t1.value62(p8)
	for k, v in pairs(t1.value14) do
		if v then
			local v134 = t1.value54[k]
		end

		if v then
			for _, v4 in ipairs(t1.value54[k]) do
				if v4 == p8 then
					return true
				end
			end
		end
	end

	return false
end
function t1.value63(p9)
	if t1.value48[p9] then
		return "Hostile"
	elseif t1.value49[p9] then
		return "Neutral"
	elseif t1.value50[p9] then
		return "Passive"
	elseif t1.value51[p9] then
		return "Traders"
	elseif t1.value52[p9] then
		return "Children"
	elseif t1.value53[p9] then
		return "Chest"
	else
		for k, v in pairs(t1.value54) do
			for _, v4 in ipairs(v) do
				if v4 == p9 then
					return k
				end
			end
		end

		return nil
	end
end
function t1.value64(p10)
	local isModel = p10:IsA("Model")
	local BasePart

	if isModel then
	elseif isModel then
		return p10.PrimaryPart.Position
	elseif p10:IsA("BasePart") then
		return p10.Position
	else
		BasePart = p10:IsA("Model") and p10:FindFirstChildWhichIsA("BasePart", true)

		if BasePart then
			return BasePart.Position
		else
			return nil
		end
	end

	isModel = p10.PrimaryPart

	if isModel then
		return p10.PrimaryPart.Position
	elseif p10:IsA("BasePart") then
		return p10.Position
	else
		BasePart = p10:IsA("Model") and p10:FindFirstChildWhichIsA("BasePart", true)

		if BasePart then
			return BasePart.Position
		else
			return nil
		end
	end
end

local RenderStepped = t1.value4.RenderStepped

RenderStepped.Connect(RenderStepped, function()
	local Character = t1.value5.Character

	if not (Character and Character:FindFirstChild("HumanoidRootPart")) then
		return
	end

	local HumanoidRootPart = Character.HumanoidRootPart
	local t7 = {}
	local Characters = t1.value3:FindFirstChild("Characters")

	if Characters then
		table.insert(t7, Characters)
	end

	local Items = t1.value3:FindFirstChild("Items")

	if Items then
		table.insert(t7, Items)
	end

	if t1.value3:FindFirstChild("Map") then
		local Map = t1.value3.Map

		if Map:FindFirstChild("Characters") then
			local Characters2 = Map.Characters

			table.insert(t7, Characters2)
		end

		if Map:FindFirstChild("Items") then
			local Items2 = Map.Items

			table.insert(t7, Items2)
		end
	end

	for _, v in ipairs(t7) do
		if v then
			for _, child in ipairs(v.GetChildren(v)) do
				if child:IsA("Model") then
					local v156 = t1.value63(child.Name)

					if v156 and t1.value46[v156] then
						local v157 = t1.value64(child)

						if v157 then
							local Magnitude = (HumanoidRootPart.Position - v157).Magnitude

							if t1.value44 < Magnitude then
								local GlobalESP_HL = child:FindFirstChild("GlobalESP_HL")

								if GlobalESP_HL then
									GlobalESP_HL:Destroy()
								end

								local GlobalESP_Tag = child:FindFirstChild("GlobalESP_Tag")

								if GlobalESP_Tag then
									GlobalESP_Tag:Destroy()
								end
							else
								local GlobalESP_HL = child:FindFirstChild("GlobalESP_HL")

								if not GlobalESP_HL then
									GlobalESP_HL = Instance.new("Highlight")
									GlobalESP_HL.Name = "GlobalESP_HL"
									GlobalESP_HL.Adornee = child
									GlobalESP_HL.Parent = child
									GlobalESP_HL.FillTransparency = 0.5
									GlobalESP_HL.OutlineTransparency = 0
								end

								GlobalESP_HL.FillColor = t1.value47[v156]
								GlobalESP_HL.OutlineColor = t1.value47[v156]

								local GlobalESP_Tag = child:FindFirstChild("GlobalESP_Tag")

								if t1.value45 then
									if not GlobalESP_Tag then
										GlobalESP_Tag = Instance.new("BillboardGui")
										GlobalESP_Tag.Name = "GlobalESP_Tag"
										GlobalESP_Tag.Adornee = child
										GlobalESP_Tag.Size = UDim2.new(0, 100, 0, 40)
										GlobalESP_Tag.StudsOffset = Vector3.new(0, 3, 0)
										GlobalESP_Tag.AlwaysOnTop = true
										GlobalESP_Tag.Parent = child

										local TextLabel = Instance.new("TextLabel")

										TextLabel.Name = "Label"
										TextLabel.Size = UDim2.new(1, 0, 1, 0)
										TextLabel.BackgroundTransparency = 1
										TextLabel.TextScaled = true
										TextLabel.Font = Enum.Font.SourceSansBold
										TextLabel.TextStrokeTransparency = 0
										TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
										TextLabel.Parent = GlobalESP_Tag
									end

									local Label = GlobalESP_Tag:FindFirstChild("Label")

									if Label then
										Label.Text = string.format("%s\n[%dm]", child.Name, (math.floor(Magnitude)))
										Label.TextColor3 = t1.value47[v156]
									end
								elseif GlobalESP_Tag then
									GlobalESP_Tag:Destroy()
								end
							end
						end
					else
						local GlobalESP_HL = child:FindFirstChild("GlobalESP_HL")

						if GlobalESP_HL then
							GlobalESP_HL:Destroy()
						end

						local GlobalESP_Tag = child:FindFirstChild("GlobalESP_Tag")

						if GlobalESP_Tag then
							GlobalESP_Tag:Destroy()
						end
					end
				end
			end
		end
	end

	if not (t1.value46.SmallTree or t1.value46.BigTree) then
		return
	end

	local Map = t1.value3:FindFirstChild("Map")

	if Map then
		Map = t1.value3.Map:FindFirstChild("Foliage")
	end

	if not Map then
		return
	end

	for _, child in ipairs(Map.GetChildren(Map)) do
		local v170 = child.Name == "Small Tree"
		local BigTree = string.find(child.Name, "TreeBig")
		local SmallTree

		if v170 then
			SmallTree = t1.value46.SmallTree
		else
			SmallTree = v170
		end

		if SmallTree then
			BigTree = SmallTree
		elseif BigTree then
			BigTree = t1.value46.BigTree
		end

		if BigTree then
			local Trunk = child:FindFirstChild("Trunk")

			if Trunk then
				local Position = Trunk.Position
				local Magnitude = (HumanoidRootPart.Position - Position).Magnitude

				if Magnitude <= t1.value44 then
					local SmallTree2

					if v170 then
						SmallTree2 = t1.value47.SmallTree
					else
						SmallTree2 = v170
					end

					local BigTree2 = SmallTree2 or t1.value47.BigTree
					local v178 = v170 and "Small Tree" or "Big Tree"
					local GlobalESP_HL = Trunk:FindFirstChild("GlobalESP_HL")

					if not GlobalESP_HL then
						GlobalESP_HL = Instance.new("Highlight")
						GlobalESP_HL.Name = "GlobalESP_HL"
						GlobalESP_HL.Adornee = Trunk
						GlobalESP_HL.Parent = Trunk
						GlobalESP_HL.FillTransparency = 0.5
						GlobalESP_HL.OutlineTransparency = 0
					end

					GlobalESP_HL.FillColor = BigTree2
					GlobalESP_HL.OutlineColor = BigTree2

					local GlobalESP_Tag = Trunk:FindFirstChild("GlobalESP_Tag")

					if t1.value45 then
						if not GlobalESP_Tag then
							GlobalESP_Tag = Instance.new("BillboardGui")
							GlobalESP_Tag.Name = "GlobalESP_Tag"
							GlobalESP_Tag.Adornee = Trunk
							GlobalESP_Tag.Size = UDim2.new(0, 100, 0, 40)
							GlobalESP_Tag.StudsOffset = Vector3.new(0, 3, 0)
							GlobalESP_Tag.AlwaysOnTop = true
							GlobalESP_Tag.Parent = Trunk

							local TextLabel = Instance.new("TextLabel")

							TextLabel.Name = "Label"
							TextLabel.Size = UDim2.new(1, 0, 1, 0)
							TextLabel.BackgroundTransparency = 1
							TextLabel.TextScaled = true
							TextLabel.Font = Enum.Font.SourceSansBold
							TextLabel.TextStrokeTransparency = 0
							TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
							TextLabel.Parent = GlobalESP_Tag
						end

						local Label = GlobalESP_Tag:FindFirstChild("Label")

						if Label then
							Label.Text = string.format("%s\n[%dm]", v178, (math.floor(Magnitude)))
							Label.TextColor3 = BigTree2
						end
					elseif GlobalESP_Tag then
						GlobalESP_Tag:Destroy()
					end
				else
					local GlobalESP_HL = Trunk:FindFirstChild("GlobalESP_HL")

					if GlobalESP_HL then
						GlobalESP_HL:Destroy()
					end

					local GlobalESP_Tag = Trunk:FindFirstChild("GlobalESP_Tag")

					if GlobalESP_Tag then
						GlobalESP_Tag:Destroy()
					end
				end
			end
		end
	end
end)

function t1.value65()
	local Character = t1.value5.Character

	if not Character then
		return nil
	end

	local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return nil
	end

	local Map = t1.value3:FindFirstChild("Map")
	local n5, v189, isModel, trunk, isBasePart, Magnitude

	if Map then
	elseif Map then
		n5 = 777
		v189 = nil

		for _, child in pairs(Map.GetChildren(Map)) do
			isModel = child:IsA("Model")

			if isModel then
				isModel = child.Name == "Small Tree"
			end

			if isModel then
				trunk = child:FindFirstChild("trunk") or child:FindFirstChild("Trunk")

				if trunk then
					isBasePart = trunk:IsA("BasePart")
				else
					isBasePart = trunk
				end

				if isBasePart then
					Magnitude = (HumanoidRootPart.Position - trunk.Position).Magnitude

					if Magnitude <= n5 then
						n5 = Magnitude
						v189 = {
							Model = child,
							Trunk = trunk,
							Distance = Magnitude
						}
					end
				end
			end
		end

		return v189
	else
		return nil
	end

	Map = Map:FindFirstChild("Foliage")

	if Map then
		n5 = 777
		v189 = nil

		for _, child in pairs(Map.GetChildren(Map)) do
			isModel = child:IsA("Model")

			if isModel then
				isModel = child.Name == "Small Tree"
			end

			if isModel then
				trunk = child:FindFirstChild("trunk") or child:FindFirstChild("Trunk")

				if trunk then
					isBasePart = trunk:IsA("BasePart")
				else
					isBasePart = trunk
				end

				if isBasePart then
					Magnitude = (HumanoidRootPart.Position - trunk.Position).Magnitude

					if Magnitude <= n5 then
						n5 = Magnitude
						v189 = {
							Model = child,
							Trunk = trunk,
							Distance = Magnitude
						}
					end
				end
			end
		end

		return v189
	else
		return nil
	end
end

local function v198(p11)
	if p11 and p11.Trunk then
		local Character = t1.value5.Character

		if Character then
			local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

			if HumanoidRootPart then
				local Trunk = p11.Trunk
				local Position = Trunk.Position
				local Size = Trunk.Size
				local Unit = (HumanoidRootPart.Position - Position).Unit
				local v205 = Size.Z / 2 + 2
				local CFrame_ = CFrame
				local v207 = Position - Unit * v205

				HumanoidRootPart.CFrame = CFrame_.new(v207, Position)

				return true
			else
				return false
			end
		else
			return false
		end
	else
		return false
	end
end

function t1.value66(p12, p13)
	if not (t1.value9 and p13) then
		return
	end

	local trunk = p12:FindFirstChild("trunk") or p12:FindFirstChild("Trunk")

	if trunk then
		trunk = trunk.CFrame
	end

	if not trunk then
		local cFrameNew = CFrame.new
		local PrimaryPart = p12.PrimaryPart

		if PrimaryPart then
			PrimaryPart = p12.PrimaryPart.Position
		end

		trunk = cFrameNew(PrimaryPart or Vector3.new())
	end

	local debugId = nil

	local function v212()
		debugId = p12:GetDebugId()
	end

	debugId = ""

	local ok = pcall(v212)

	debugId = (not ok or debugId == "") and "1_11361222407" or debugId

	local function v215()
		t1.value9:InvokeServer(p12, p13, debugId, trunk, false)
	end

	pcall(v215)
end

local function v216()
	local Inventory = t1.value5:FindFirstChild("Inventory")

	if Inventory then
		local GetChildren = Inventory.GetChildren
		local n6 = -1
		local v220 = nil

		for _, v in pairs(GetChildren(Inventory)) do
			local v223 = t1.value10[v.Name]
			local v224

			if v223 then
				v224 = n6 < v223
			else
				v224 = v223
			end

			if v224 then
				v220 = v
				n6 = v223
			end
		end

		return v220
	else
		return nil
	end
end

task.spawn(function()
	while true do
		if t1.value28 then
			local function v225()
				local v227 = t1.value65()

				if not v227 then
					t1.value31 = nil
					task.wait(0.5)

					return
				end

				if not v198(v227) then
					task.wait(0.3)

					return
				end

				local v228 = nil

				if not t1.value29 then
					v226 = v228 or v216()

					if v226 then
						t1.value66(v227.Model, v226)
						t1.value31 = v227.Model
					else
						task.wait(0.3)
					end

					return
				end

				local Inventory = t1.value5:FindFirstChild("Inventory")

				if not Inventory then
					v226 = v228 or v216()

					if v226 then
						t1.value66(v227.Model, v226)
						t1.value31 = v227.Model
					else
						task.wait(0.3)
					end

					return
				end

				v228 = Inventory:FindFirstChild(t1.value29)

				local v229 = v228 or v216()

				if v229 then
					t1.value66(v227.Model, v229)
					t1.value31 = v227.Model
				else
					task.wait(0.3)
				end
			end

			pcall(v225)
		else
			t1.value31 = nil
		end

		task.wait(1 / t1.value30)
	end
end)

function t1.value67()
	local Map = t1.value3:FindFirstChild("Map")

	if Map then
		Map = Map:FindFirstChild("Foliage")
	end

	if not Map then
		return
	end

	Map.DescendantRemoving:Connect(function(descendant)
		local _ = descendant == t1.value31
	end)
end

task.spawn(function()
	while true do
		local Map = t1.value3:FindFirstChild("Map")

		if Map then
			Map = Map:FindFirstChild("Foliage")
		end

		if Map then
			t1.value67()

			return
		end

		task.wait(1)
	end
end)
t1.value68 = nil

function t1.value68()
	local PlayerGui = t1.value5:FindFirstChild("PlayerGui")

	if PlayerGui then
		local MobileButtons = PlayerGui:FindFirstChild("MobileButtons")

		if MobileButtons then
			local Frame = MobileButtons:FindFirstChild("Frame")

			if Frame then
				return Frame.FindFirstChild(Frame, "Button3")
			else
				return nil
			end
		else
			return nil
		end
	else
		return nil
	end
end
function t1.value69()
	local v236 = t1.value68()

	if v236 then
		if v236.Visible then
			local TextLabel = v236:FindFirstChild("TextLabel")

			if TextLabel then
				local Text = TextLabel.Text or ""

				return string.find(Text, "Swing") or string.find(Text, "swing")
			else
				return false
			end
		else
			return false
		end
	else
		return false
	end
end
function t1.value70()
	local v239 = t1.value68()
	local Visible

	if v239 then
		Visible = v239.Visible
	else
		Visible = v239
	end

	if not Visible then
		return false
	end

	local AbsolutePosition = v239.AbsolutePosition
	local AbsoluteSize = v239.AbsoluteSize
	local v243 = AbsolutePosition.X + AbsoluteSize.X / 2
	local v244 = AbsolutePosition.Y + AbsoluteSize.Y / 2

	local function v245()
		t1.value7:SendMouseButtonEvent(v243, v244, 0, true, game, 0)
		task.wait(0.05)
		t1.value7:SendMouseButtonEvent(v243, v244, 0, false, game, 0)
	end

	pcall(v245)

	return true
end
function t1.value71(p14)
	if p14 and t1.value8 then
		local Character = t1.value5.Character

		if Character then
			local Head = Character:FindFirstChild("Head")

			if Head then
				return Head.CFrame.LookVector:Dot((p14.Position - Head.Position).Unit) > 0.866
			else
				return false
			end
		else
			return false
		end
	else
		return false
	end
end

local function v248()
	local Character = t1.value5.Character

	if not Character then
		return
	end

	local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return
	end

	local Map = t1.value3:FindFirstChild("Map")
	local huge, GetChildren, value33, isModel, Trunk, isBasePart, Magnitude

	if not Map then
		if Map then
			huge = math.huge
			GetChildren = Map.GetChildren
			value33 = nil

			for _, v in pairs(GetChildren(Map)) do
				isModel = v:IsA("Model")

				if isModel then
					isModel = v.Name == "Small Tree"
				end

				if isModel then
					Trunk = v:FindFirstChild("Trunk") or v:FindFirstChild("trunk")

					if Trunk then
						isBasePart = Trunk:IsA("BasePart")
					else
						isBasePart = Trunk
					end

					if isBasePart then
						Magnitude = (HumanoidRootPart.Position - Trunk.Position).Magnitude

						if Magnitude < huge then
							huge = Magnitude
							value33 = {
								Model = v,
								Trunk = Trunk,
								Distance = Magnitude
							}
						end
					end
				end
			end

			t1.value33 = value33
		end

		return
	end

	Map = Map:FindFirstChild("Foliage")

	if Map then
		huge = math.huge
		GetChildren = Map.GetChildren
		value33 = nil

		for _, v in pairs(GetChildren(Map)) do
			isModel = v:IsA("Model")

			if isModel then
				isModel = v.Name == "Small Tree"
			end

			if isModel then
				Trunk = v:FindFirstChild("Trunk") or v:FindFirstChild("trunk")

				if Trunk then
					isBasePart = Trunk:IsA("BasePart")
				else
					isBasePart = Trunk
				end

				if isBasePart then
					Magnitude = (HumanoidRootPart.Position - Trunk.Position).Magnitude

					if Magnitude < huge then
						huge = Magnitude
						value33 = {
							Model = v,
							Trunk = Trunk,
							Distance = Magnitude
						}
					end
				end
			end
		end

		t1.value33 = value33
	end
end

function t1.value72(p15)
	if p15 and p15.Trunk then
		local Character = t1.value5.Character

		if Character then
			local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

			if HumanoidRootPart then
				local Trunk = p15.Trunk
				local Position = Trunk.Position
				local Size = Trunk.Size
				local Unit = (Position - HumanoidRootPart.Position).Unit
				local v269 = Size.Z / 2 + 3
				local Vector3_ = Vector3
				local v271 = Position - Unit * v269
				local vector3 = Vector3_.new(v271.X, Position.Y, v271.Z)

				HumanoidRootPart.CFrame = CFrame.new(vector3, Vector3.new(Position.X, vector3.Y, Position.Z))

				return true
			else
				return false
			end
		else
			return false
		end
	else
		return false
	end
end

task.spawn(function()
	while true do
		if t1.value32 then
			local function v273()
				v248()

				if not (t1.value33 and t1.value33.Model.Parent) then
					t1.value33 = nil
					t1.value34 = false
					task.wait(0.3)

					return
				end

				local Character = t1.value5.Character

				if Character then
					Character = Character:FindFirstChild("HumanoidRootPart")
				end

				local Trunk

				if Character then
					Trunk = t1.value33.Trunk
				else
					Trunk = Character
				end

				if Trunk and (Character.Position - t1.value33.Trunk.Position).Magnitude > 10 then
					t1.value72(t1.value33)
					t1.value34 = true
					task.wait(0.2)

					return
				end

				if not t1.value34 and t1.value72(t1.value33) then
					t1.value34 = true
				end

				local v276 = t1.value71(t1.value33.Trunk)
				local v277

				if v276 then
					v277 = t1.value69()
				else
					v277 = v276
				end

				if v277 then
					local now = tick()

					if now - t1.value35 >= t1.value36 and t1.value70() then
						t1.value35 = now

						return
					else
						return
					end
				end

				if v276 then
					return
				end

				t1.value34 = false
			end

			pcall(v273)
		else
			t1.value33 = nil
			t1.value34 = false
		end

		task.wait(0.1)
	end
end)
task.spawn(function()
	v24()

	while true do
		if t1.value11 then
			pcall(function()
				local Character = t1.value5.Character

				if not (Character and Character:FindFirstChild("HumanoidRootPart")) then
					v41("Status: No Character")

					return
				end

				local HumanoidRootPart = Character.HumanoidRootPart
				local v281, _, v283, v284 = t1.value61()

				if not v281 then
					v41("Status: No Sack Found!")

					return
				end

				if v284 <= v283 then
					v41(string.format("Sack Full: [%d/%d]", v283, v284))

					return
				end

				local Items = t1.value3:FindFirstChild("Items")
				local Map = t1.value3:FindFirstChild("Map")

				if Map then
					Map = t1.value3.Map:FindFirstChild("Items")
				end

				local v287, v288, v289 = ipairs({ Items, Map })
				local v290 = false

				while true do
					local v291

					v289, v291 = v287(v288, v289)

					if not v289 then
						break
					end

					if v291 then
						local children = v291:GetChildren()

						for _, child in ipairs(children) do
							local isModel = child:IsA("Model")

							if isModel then
								isModel = t1.value62(child.Name)
							end

							if isModel then
								local v296 = t1.value56(child)

								if v296 then
									local Magnitude = (HumanoidRootPart.Position - v296.Position).Magnitude

									if Magnitude <= t1.value12 then
										v290 = true
										v41(string.format("Looting: %s (%.1fm)\nBag: %d/%d", child.Name, Magnitude, v283, v284))

										local v298, v299

										v298, v299, v283, v284 = t1.value61()

										if v284 <= v283 then
											return
										end

										local RemoteEvents = t1.value6:FindFirstChild("RemoteEvents")

										if RemoteEvents then
											local RequestStartDraggingItem = RemoteEvents:FindFirstChild("RequestStartDraggingItem")
											local RequestBagStoreItem = RemoteEvents:FindFirstChild("RequestBagStoreItem")
											local StopDraggingItem = RemoteEvents:FindFirstChild("StopDraggingItem")
											local v304

											if RequestStartDraggingItem then
												v304 = RequestBagStoreItem and StopDraggingItem
											else
												v304 = RequestStartDraggingItem
											end

											if v304 then
												RequestStartDraggingItem:FireServer(child)
												task.wait(0.1)
												RequestBagStoreItem:InvokeServer(v281, child)
												task.wait(0.05)
												StopDraggingItem:FireServer(child)
												task.wait(0.05)
												v283 = t1.value60()

												if v284 <= v283 then
													return
												end
											end
										end

										task.wait(t1.value13)
									end
								end
							end
						end
					end
				end

				if v290 then
					return
				end

				v41(string.format("Scanning... [%d/%d]", v283, v284))
			end)
		else
			v41("Status: Disabled")
		end

		task.wait(t1.value13)
	end
end)
v3:CreateSection("Auto Cut Trees")
v3.CreateToggle(v3, {
	Name = "Auto Cut (Mobile Button)",
	CurrentValue = false,
	Flag = "ToggleAutoCut",
	Callback = function(p16)
		t1.value32 = p16
	end
})
v3.CreateSlider(v3, {
	Name = "Swing Cooldown",
	Range = { 0.1, 1 },
	Increment = 0.05,
	Suffix = "Sec",
	CurrentValue = 0.4,
	Flag = "SliderSwingCooldown",
	Callback = function(p17)
		t1.value36 = p17
	end
})
v3:CreateSection("Auto Loot Settings")
v3.CreateToggle(v3, {
	Name = "Enable Auto Loot (Nearby)",
	CurrentValue = false,
	Flag = "ToggleAutoLoot",
	Callback = function(p18)
		t1.value11 = p18
	end
})
v3.CreateToggle(v3, {
	Name = "Show Auto Loot Debug Text",
	CurrentValue = false,
	Flag = "ToggleAutoLootDebug",
	Callback = function(p19)
		t1.value39 = p19

		if p19 then
			return
		end

		v41("")
	end
})
v3.CreateSlider(v3, {
	Name = "Auto Loot Distance",
	Range = { 10, 1000 },
	Increment = 10,
	Suffix = "Studs",
	CurrentValue = 50,
	Flag = "SliderAutoLootDist",
	Callback = function(p20)
		t1.value12 = p20
	end
})
v3:CreateSection("Auto Loot Categories")

for k, _ in pairs(t1.value54) do
	local v307 = k ~= "Neutral"

	if v307 then
		v307 = k ~= "Passive"

		if v307 then
			v307 = k ~= "Traders"

			if v307 then
				v307 = k ~= "Children"
			end
		end
	end

	if v307 then
		v3:CreateToggle({
			Name = "Loot: " .. k,
			CurrentValue = t1.value14[k] or false,
			Flag = "LootCat_" .. k,
			Callback = function(p21)
				t1.value14[k] = p21
			end
		})
	end
end

Troll:CreateSection("Auto Cut Trees")
Troll:CreateToggle({
	Name = "Cut All Trees (Teleport & Spam)",
	CurrentValue = false,
	Flag = "ToggleCutTrees",
	Callback = function(p22)
		t1.value28 = p22
	end
})
Troll:CreateDropdown({
	Name = "Select Axe",
	Options = t2,
	CurrentOption = t2[1],
	Flag = "DropdownAxeSelect",
	Callback = function(p23)
		t1.value29 = p23[1]
	end
})
Troll.CreateSlider(Troll, {
	Name = "Spam Speed",
	Range = { 1, 20 },
	Increment = 1,
	Suffix = "Per Sec",
	CurrentValue = 5,
	Flag = "SliderCutSpeed",
	Callback = function(p24)
		t1.value30 = p24
	end
})
Player:CreateSection("Player ESP")
Player.CreateToggle(Player, {
	Name = "Enable Player ESP",
	CurrentValue = false,
	Flag = "TogglePlayerESP",
	Callback = function(p25)
		t1.value17 = p25

		if p25 then
			for _, player in pairs(t1.value2:GetPlayers()) do
				if player ~= t1.value5 then
					t1.value41(player)
				end
			end
		else
			for k, _ in pairs(t1.value40) do
				t1.value42(k)
			end
		end
	end
})
Player.CreateColorPicker(Player, {
	Name = "Player ESP Color",
	Color = t1.value18,
	Flag = "ColorPlayerESP",
	Callback = function(p26)
		for _, v in pairs(t1.value40) do
			if v.Highlight then
				v.Highlight.FillColor = p26
				v.Highlight.OutlineColor = p26
			end

			if v.Label then
				v.Label.TextColor3 = p26
			end
		end
	end
})
Player:CreateSection("Movement")
Player.CreateToggle(Player, {
	Name = "Enable Walk Speed",
	CurrentValue = false,
	Flag = "ToggleWalkSpeed",
	Callback = function(p27)
		t1.value19 = p27
		t1.value37()
	end
})
Player.CreateSlider(Player, {
	Name = "Walk Speed Value",
	Range = { 16, 100 },
	Increment = 1,
	Suffix = "Speed",
	CurrentValue = 16,
	Flag = "SliderWalkSpeed",
	Callback = function(p28)
		t1.value20 = p28

		if not t1.value19 then
			return
		end

		t1.value37()
	end
})
Player.CreateToggle(Player, {
	Name = "Enable Jump Power",
	CurrentValue = false,
	Flag = "ToggleJumpPower",
	Callback = function(p29)
		t1.value21 = p29
		t1.value38()
	end
})
Player.CreateSlider(Player, {
	Name = "Jump Power Value",
	Range = { 50, 300 },
	Increment = 5,
	Suffix = "Jump",
	CurrentValue = 50,
	Flag = "SliderJumpPower",
	Callback = function(p30)
		t1.value22 = p30

		if not t1.value21 then
			return
		end

		t1.value38()
	end
})
Player:CreateSection("Fly Settings (Mobile)")
Player.CreateToggle(Player, {
	Name = "Enable Fly",
	CurrentValue = false,
	Flag = "ToggleFly",
	Callback = function(p31)
		t1.value27(p31)
	end
})
Player.CreateSlider(Player, {
	Name = "Fly Speed",
	Range = { 10, 150 },
	Increment = 5,
	Suffix = "Studs/s",
	CurrentValue = 50,
	Flag = "SliderFlySpeed",
	Callback = function(p32)
		t1.value24 = p32
	end
})

local function v314(p33, p34)
	t1.value1:CreateSection(p33)

	local value1 = t1.value1
	local v316 = "Select " .. p33

	value1.CreateDropdown(value1, {
		Name = v316,
		Options = t1.value54[p34],
		CurrentOption = t1.value54[p34][1],
		Flag = "Dropdown_" .. p34,
		Callback = function(p35)
			t1.value55[p34] = p35[1]
		end
	})

	local value12 = t1.value1

	local function v318()
		local v319 = t1.value55[p34] or t1.value54[p34][1]

		t1.value58(v319)
	end

	value12.CreateButton(value12, {
		Name = "Bring " .. p33,
		Callback = v318
	})
end

v314("Fuel (Coal, Oil, Gasoline)", "Fuel")
v314("Scrap & Parts", "Scrap")
v314("Weapons", "Weapons")
v314("Ammo & Bullets", "Ammo")
v314("Tools & Sacks", "Tools")
v314("Armor", "Armor")
v314("Warm Clothing", "Warm")
v314("Food & Plants", "Food")
v314("Materials & Loot", "Materials")
v314("Keys & Currency", "Keys")
v314("Neutral Entities", "Neutral")
v314("Passive Entities", "Passive")
v314("NPC Traders", "Traders")
v314("Missing Children", "Children")
t1.value1:CreateSection("Global Bring")

local value1 = t1.value1

value1.CreateButton(value1, {
	Name = "Bring All Items (With Priority)",
	Callback = function()
		t1.value59()
	end
})
Hostile:CreateSection("Hostile Entities")
Hostile.CreateToggle(Hostile, {
	Name = "ESP Hostile",
	CurrentValue = false,
	Flag = "ToggleHostile",
	Callback = function(p36)
		t1.value46.Hostile = p36
	end
})

local t8 = {
	Name = "Hostile Color",
	Color = t1.value47.Hostile,
	Flag = "ColorHostile",
	Callback = function(p37)
		t1.value47.Hostile = p37
	end
}

Hostile.CreateColorPicker(Hostile, t8)
v6:CreateSection("Neutral & Passive Entities")
v6.CreateToggle(v6, {
	Name = "ESP Neutral",
	CurrentValue = false,
	Flag = "ToggleNeutral",
	Callback = function(p38)
		t1.value46.Neutral = p38
	end
})
v6.CreateToggle(v6, {
	Name = "ESP Passive",
	CurrentValue = false,
	Flag = "TogglePassive",
	Callback = function(p39)
		t1.value46.Passive = p39
	end
})
v6:CreateToggle({
	Name = "ESP NPC Traders & Children",
	CurrentValue = false,
	Flag = "ToggleTraders",
	Callback = function(p40)
		t1.value46.Traders = p40
		t1.value46.Children = p40
	end
})
v6.CreateColorPicker(v6, {
	Name = "Neutral Color",
	Color = t1.value47.Neutral,
	Flag = "ColorNeutral",
	Callback = function(p41)
		t1.value47.Neutral = p41
	end
})

local t9 = {
	Name = "Passive Color",
	Color = t1.value47.Passive,
	Flag = "ColorPassive",
	Callback = function(p42)
		t1.value47.Passive = p42
	end
}

v6.CreateColorPicker(v6, t9)
v7:CreateSection("Equipment & Loot")
v7:CreateToggle({
	Name = "ESP Tools & Sacks",
	CurrentValue = false,
	Flag = "ToggleTools",
	Callback = function(p43)
		t1.value46.Tools = p43
	end
})
v7.CreateToggle(v7, {
	Name = "ESP Weapons & Ranged",
	CurrentValue = false,
	Flag = "ToggleWeapons",
	Callback = function(p44)
		t1.value46.Weapons = p44
	end
})
v7.CreateToggle(v7, {
	Name = "ESP Armor",
	CurrentValue = false,
	Flag = "ToggleArmor",
	Callback = function(p45)
		t1.value46.Armor = p45
	end
})
v7.CreateToggle(v7, {
	Name = "ESP Warm Clothing",
	CurrentValue = false,
	Flag = "ToggleWarm",
	Callback = function(p46)
		t1.value46.Warm = p46
	end
})
v7:CreateSection("Resources")
v7.CreateToggle(v7, {
	Name = "ESP Fuel (Coal, Oil, Gasoline)",
	CurrentValue = false,
	Flag = "ToggleFuel",
	Callback = function(p47)
		t1.value46.Fuel = p47
	end
})
v7.CreateToggle(v7, {
	Name = "ESP Scrap & Parts",
	CurrentValue = false,
	Flag = "ToggleScrap",
	Callback = function(p48)
		t1.value46.Scrap = p48
	end
})
v7:CreateToggle({
	Name = "ESP Ammo & Bullets",
	CurrentValue = false,
	Flag = "ToggleAmmo",
	Callback = function(p49)
		t1.value46.Ammo = p49
	end
})
v7:CreateSection("Food & Materials")
v7.CreateToggle(v7, {
	Name = "ESP Food & Plants",
	CurrentValue = false,
	Flag = "ToggleFood",
	Callback = function(p50)
		t1.value46.Food = p50
	end
})
v7.CreateToggle(v7, {
	Name = "ESP Materials & Loot",
	CurrentValue = false,
	Flag = "ToggleMaterials",
	Callback = function(p51)
		t1.value46.Materials = p51
	end
})
v7:CreateToggle({
	Name = "ESP Keys & Currency",
	CurrentValue = false,
	Flag = "ToggleKeys",
	Callback = function(p52)
		t1.value46.Keys = p52
	end
})
v7:CreateSection("Trees")
v7.CreateToggle(v7, {
	Name = "ESP Small Trees",
	CurrentValue = false,
	Flag = "ToggleSmallTree",
	Callback = function(p53)
		t1.value46.SmallTree = p53

		if p53 then
			return
		end

		local Map = t1.value3:FindFirstChild("Map")

		if Map then
			Map = t1.value3.Map:FindFirstChild("Foliage")
		end

		if not Map then
			return
		end

		local GetChildren = Map.GetChildren

		for _, v in ipairs(GetChildren(Map)) do
			if v.Name == "Small Tree" then
				local Trunk = v:FindFirstChild("Trunk")

				if Trunk then
					local GlobalESP_HL = Trunk:FindFirstChild("GlobalESP_HL")

					if GlobalESP_HL then
						GlobalESP_HL:Destroy()
					end

					local GlobalESP_Tag = Trunk:FindFirstChild("GlobalESP_Tag")

					if GlobalESP_Tag then
						GlobalESP_Tag:Destroy()
					end
				end
			end
		end
	end
})
v7.CreateToggle(v7, {
	Name = "ESP Big Trees",
	CurrentValue = false,
	Flag = "ToggleBigTree",
	Callback = function(p54)
		t1.value46.BigTree = p54

		if p54 then
			return
		end

		local Map = t1.value3:FindFirstChild("Map")

		if Map then
			Map = t1.value3.Map:FindFirstChild("Foliage")
		end

		if not Map then
			return
		end

		for _, child in ipairs(Map:GetChildren()) do
			if string.find(child.Name, "TreeBig") then
				local Trunk = child:FindFirstChild("Trunk")

				if Trunk then
					local GlobalESP_HL = Trunk:FindFirstChild("GlobalESP_HL")

					if GlobalESP_HL then
						GlobalESP_HL:Destroy()
					end

					local GlobalESP_Tag = Trunk:FindFirstChild("GlobalESP_Tag")

					if GlobalESP_Tag then
						GlobalESP_Tag:Destroy()
					end
				end
			end
		end
	end
})
v7:CreateSection("Chests")
v7.CreateToggle(v7, {
	Name = "ESP Chests",
	CurrentValue = false,
	Flag = "ToggleChest",
	Callback = function(p55)
		t1.value46.Chest = p55

		if p55 then
			return
		end

		local Items = t1.value3:FindFirstChild("Items")
		local Map = t1.value3:FindFirstChild("Map")

		if Map then
			Map = t1.value3.Map:FindFirstChild("Items")
		end

		for _, v in ipairs({ Items, Map }) do
			if v then
				for _, child in ipairs(v.GetChildren(v)) do
					local isModel = child:IsA("Model")

					if isModel then
						isModel = t1.value53[child.Name]
					end

					if isModel then
						local GlobalESP_HL = child:FindFirstChild("GlobalESP_HL")

						if GlobalESP_HL then
							GlobalESP_HL:Destroy()
						end

						local GlobalESP_Tag = child:FindFirstChild("GlobalESP_Tag")

						if GlobalESP_Tag then
							GlobalESP_Tag:Destroy()
						end
					end
				end
			end
		end
	end
})

local t10 = {
	Name = "Chests Color",
	Color = t1.value47.Chest,
	Flag = "ColorChest",
	Callback = function(p56)
		t1.value47.Chest = p56
	end
}

v7.CreateColorPicker(v7, t10)
v8:CreateSection("General Settings")
v8:CreateSlider({
	Name = "Max Distance",
	Range = { 50, 2000 },
	Increment = 50,
	Suffix = "Studs",
	CurrentValue = 500,
	Flag = "SliderMaxDistance",
	Callback = function(p57)
		t1.value44 = p57
	end
})
v8.CreateToggle(v8, {
	Name = "Show Item/Entity Name & Distance",
	CurrentValue = true,
	Flag = "ToggleShowText",
	Callback = function(p58)
		t1.value45 = p58
	end
})
