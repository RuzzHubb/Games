-- RuzHub | 99 Nights in the Forest

local Window = loadstring(game:HttpGet("https://sirius.menu/rayfield"))():CreateWindow({
	Name = "RuzHub - 99 nights",
	LoadingTitle = "in Beta",
	LoadingSubtitle = "by Zoombie",
	Theme = "Dark",
	ToggleUIKeybind = "K"
})
local AutoFarmTab = Window:CreateTab("Auto Farm", 4483362458)
local TrollTab = Window:CreateTab("Troll", 4483362458)
local Config = {
	BringTab = Window:CreateTab("Bring", 4483362458)
}
local HostileTab = Window:CreateTab("Hostile", 4483362458)
local EntityTab = Window:CreateTab("Neutral & Passive", 4483362458)
local ItemsTab = Window:CreateTab("Items & Food", 4483362458)
local ESPSettingsTab = Window:CreateTab("ESP Settings", 4483362458)
local PlayerTab = Window:CreateTab("Player", 4483362458)

Config.Players = game:GetService("Players")
Config.Workspace = game:GetService("Workspace")
Config.RunService = game:GetService("RunService")
Config.LocalPlayer = Config.Players.LocalPlayer
Config.ReplicatedStorage = game:GetService("ReplicatedStorage")
Config.VirtualInput = game:GetService("VirtualInputManager")
Config.Camera = workspace.CurrentCamera
Config.ToolDamageRemote = Config.ReplicatedStorage:FindFirstChild("RemoteEvents")

if Config.ToolDamageRemote then
	Config.ToolDamageRemote = Config.ToolDamageRemote:FindFirstChild("ToolDamageObject")
end

Config.AxePriority = {
	["Old Axe"] = 1,
	["Good Axe"] = 2,
	["Ice Axe"] = 3,
	["Strong Axe"] = 4,
	Chainsaw = 5,
	["Freezing Axe"] = 6,
	["Admin Axe"] = 7
}
Config.AutoLootEnabled = false
Config.LootRange = 30
Config.LootDelay = 0.3
Config.LootCategories = {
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
Config.FlightGyro = nil
Config.SackCapacity = {
	["Old Sack"] = 5,
	["Good Sack"] = 15,
	["Infernal Sack"] = 20,
	["Giant Sack"] = 25,
	["Admin Sack"] = 99999
}
Config.PlayerESPEnabled = false
Config.PlayerESPColor = Color3.fromRGB(0, 255, 255)
Config.WalkSpeedEnabled = false
Config.CustomWalkSpeed = 16
Config.JumpPowerEnabled = false
Config.CustomJumpPower = 50
Config.FlightEnabled = false
Config.FlightSpeed = 50
Config.FlightConnection = nil
Config.FlightVelocity = nil
Config.FlightGyro = nil

function Config.SetFlight(p1)
	Config.FlightEnabled = p1

	local Character = Config.LocalPlayer.Character

	if not Character then
		return
	end

	local Humanoid = Character:FindFirstChildOfClass("Humanoid")
	local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

	if not (Humanoid and HumanoidRootPart) then
		return
	end

	if Config.FlightEnabled then
		Humanoid.PlatformStand = true
		Config.FlightGyro = Instance.new("BodyGyro")
		Config.FlightGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
		Config.FlightGyro.P = 90000
		Config.FlightGyro.D = 1000
		Config.FlightGyro.Parent = HumanoidRootPart
		Config.FlightVelocity = Instance.new("BodyVelocity")
		Config.FlightVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
		Config.FlightVelocity.P = 50000
		Config.FlightVelocity.Parent = HumanoidRootPart
		Config.FlightConnection = Config.RunService.RenderStepped:Connect(function()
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
							Config.FlightVelocity.Velocity = v19.Unit * Config.FlightSpeed
						else
							Config.FlightVelocity.Velocity = Vector3.zero
						end
					else
						Config.FlightVelocity.Velocity = Vector3.zero
					end

					Config.FlightGyro.CFrame = CurrentCamera.CFrame

					return
				else
					return
				end
			end

			if Config.FlightConnection then
				Config.FlightConnection:Disconnect()
			end

			if Config.FlightVelocity then
				Config.FlightVelocity:Destroy()
			end

			if not Config.FlightGyro then
				Humanoid.PlatformStand = false

				return
			end

			Config.FlightGyro:Destroy()
			Humanoid.PlatformStand = false
		end)

		return
	end

	if Config.FlightConnection then
		Config.FlightConnection:Disconnect()
	end

	if Config.FlightVelocity then
		Config.FlightVelocity:Destroy()
	end

	if Config.FlightGyro then
		Config.FlightGyro:Destroy()
	end

	if not Humanoid then
		return
	end

	Humanoid.PlatformStand = false
end

Config.LocalPlayer.CharacterAdded:Connect(function(_)
	if not Config.FlightEnabled then
		return
	end

	Config.SetFlight(false)
	task.wait(1)
	Config.SetFlight(true)
end)
Config.AutoChopEnabled = false
Config.SelectedAxe = "Old Axe"
Config.ChopRate = 5
Config.CurrentTree = nil
Config.AutoChop = false
Config.TargetTree = nil
Config.IsMovingToTree = false
Config.LastSwingTime = 0
Config.SwingInterval = 0.4

function Config.UpdateWalkSpeed()
	local Character = Config.LocalPlayer.Character

	if Character then
		local Humanoid = Character:FindFirstChild("Humanoid")

		if Humanoid then
			if Config.WalkSpeedEnabled then
				Humanoid.WalkSpeed = Config.CustomWalkSpeed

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
function Config.UpdateJumpPower()
	local Character = Config.LocalPlayer.Character

	if Character then
		local Humanoid = Character:FindFirstChild("Humanoid")

		if Humanoid then
			if Config.JumpPowerEnabled then
				Humanoid.JumpPower = Config.CustomJumpPower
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

Config.LocalPlayer.CharacterAdded:Connect(function()
	task.wait(0.5)
	Config.UpdateWalkSpeed()
	Config.UpdateJumpPower()
end)
Config.LootStatusEnabled = false

local function GetAutoLootTag()
	local Character = Config.LocalPlayer.Character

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
				TextLabel.Visible = Config.LootStatusEnabled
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

Config.PlayerHighlights = nil
Config.PlayerHighlights = {}

function Config.CreatePlayerESP(p2)
	if p2 == Config.LocalPlayer then
		return
	end

	local Character = p2.Character

	if not Character then
		return
	end

	if not Config.PlayerHighlights[p2] then
		v34 = Instance.new("Highlight")
		v34.Parent = Character
		v34.FillColor = Config.PlayerESPColor
		v34.FillTransparency = 0.3
		v34.OutlineColor = Config.PlayerESPColor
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
		v36.TextColor3 = Config.PlayerESPColor
		Config.PlayerHighlights[p2] = {
			Highlight = v34,
			Billboard = v35,
			Label = v36
		}

		return
	end

	local v31 = Config.PlayerHighlights[p2]

	if v31.Highlight then
		v31.Highlight:Destroy()
	end

	if v31.Billboard then
		v31.Billboard:Destroy()
	end

	Config.PlayerHighlights[p2] = nil

	local Highlight = Instance.new("Highlight")

	Highlight.Parent = Character
	Highlight.FillColor = Config.PlayerESPColor
	Highlight.FillTransparency = 0.3
	Highlight.OutlineColor = Config.PlayerESPColor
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
	TextLabel.TextColor3 = Config.PlayerESPColor
	Config.PlayerHighlights[p2] = {
		Highlight = Highlight,
		Billboard = BillboardGui,
		Label = TextLabel
	}
end

Config.RemovePlayerESP = nil

function Config.RemovePlayerESP(p3)
	if not Config.PlayerHighlights[p3] then
		return
	end

	if Config.PlayerHighlights[p3].Highlight then
		Config.PlayerHighlights[p3].Highlight:Destroy()
	end

	if Config.PlayerHighlights[p3].Billboard then
		Config.PlayerHighlights[p3].Billboard:Destroy()
	end

	Config.PlayerHighlights[p3] = nil
end
function Config.UpdatePlayerESP()
	if Config.PlayerESPEnabled then
		local pairs_ = pairs
		local value2 = Config.Players

		for _, player in pairs_(value2.GetPlayers(value2)) do
			if player ~= Config.LocalPlayer then
				if player.Character then
					if Config.PlayerHighlights[player] then
						if Config.PlayerHighlights[player].Highlight then
							Config.PlayerHighlights[player].Highlight.FillColor = Config.PlayerESPColor
							Config.PlayerHighlights[player].Highlight.OutlineColor = Config.PlayerESPColor
						end

						if Config.PlayerHighlights[player].Label then
							Config.PlayerHighlights[player].Label.TextColor3 = Config.PlayerESPColor
						end
					else
						Config.CreatePlayerESP(player)
					end
				else
					Config.RemovePlayerESP(player)
				end
			end
		end
	else
		for k, _ in pairs(Config.PlayerHighlights) do
			Config.RemovePlayerESP(k)
		end
	end
end

Config.Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function()
		if not Config.PlayerESPEnabled then
			return
		end

		task.wait(0.5)
		Config.CreatePlayerESP(player)
	end)
end)
Config.Players.PlayerRemoving:Connect(function(player)
	Config.RemovePlayerESP(player)
end)
Config.RunService.RenderStepped:Connect(function()
	if not Config.PlayerESPEnabled then
		return
	end

	Config.UpdatePlayerESP()
end)
Config.MaxESPDistance = 500
Config.ShowESPLabels = true
Config.ESPFilters = {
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
Config.ESPColors = {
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
Config.HostileEntities = {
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
Config.NeutralEntities = {
	Mammoth = true,
	["Mossy Mammoth"] = true
}
Config.PassiveEntities = {
	Bunny = true,
	Horse = true,
	Turkey = true,
	Chick = true,
	Kiwi = true
}
Config.TraderEntities = {
	["Pelt Trader"] = true,
	["Furniture Trader"] = true,
	Fairy = true,
	["Tool Trader"] = true
}
Config.ChildEntities = {
	["Dino Kid"] = true,
	["Squid Kid"] = true,
	["Kraken Kid"] = true,
	["Koala Kid"] = true
}
Config.ChestNames = {}

local function UpdateAutoLootStatus(p4)
	if Config.LootStatusEnabled then
		local Character = Config.LocalPlayer.Character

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

		local v46 = GetAutoLootTag()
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
		local Character = Config.LocalPlayer.Character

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
	Config.ChestNames["Item Chest" .. i] = true
end

for i = 1, 4 do
	Config.ChestNames["StoneChest" .. i] = true
end

for i = 1, 4 do
	Config.ChestNames["Volcanic Chest" .. i] = true
end

Config.ItemCategories = {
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
Config.SelectedBringItems = {}

for k, v in pairs(Config.ItemCategories) do
	Config.SelectedBringItems[k] = v[1]
end

Config.GetRootPart = nil

function Config.GetRootPart(p5)
	if p5:IsA("Model") then
		return p5.PrimaryPart or p5:FindFirstChildWhichIsA("BasePart", true)
	elseif p5:IsA("BasePart") then
		return p5
	else
		return nil
	end
end

Config.FindItems = nil

function Config.FindItems(p6)
	local t3 = {}
	local Items = Config.Workspace:FindFirstChild("Items")
	local Map = Config.Workspace:FindFirstChild("Map")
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
						v61 = Config.GetRootPart(child)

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

	Map = Config.Workspace.Map:FindFirstChild("Items")

	for _, v in ipairs({ Items, Map }) do
		if v then
			for _, child in ipairs(v.GetChildren(v)) do
				isModel = child:IsA("Model")

				if isModel then
					isModel = child.Name == p6
				end

				if isModel then
					v61 = Config.GetRootPart(child)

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
function Config.BringItem(p7)
	if not p7 or p7 == "" then
		return
	end

	local Character = Config.LocalPlayer.Character

	if not (Character and Character:FindFirstChild("HumanoidRootPart")) then
		return
	end

	local v71 = Character.HumanoidRootPart.Position + Vector3.new(0, 3, 0)
	local v72 = Config.FindItems(p7)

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
function Config.BringAllItems()
	local Character = Config.LocalPlayer.Character

	if not (Character and Character:FindFirstChild("HumanoidRootPart")) then
		return
	end

	local Position = Character.HumanoidRootPart.Position
	local n1 = 3
	local n2 = 80
	local t4 = {}
	local Items = Config.Workspace:FindFirstChild("Items")
	local Map = Config.Workspace:FindFirstChild("Map")

	if Map then
		Map = Config.Workspace.Map:FindFirstChild("Items")
	end

	local t5 = { Items, Map }
	local v84, v85, v86 = pairs(Config.ItemCategories)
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
						local v100 = Config.GetRootPart(child)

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
function Config.GetBagCount()
	local ItemBag = Config.LocalPlayer:FindFirstChild("ItemBag")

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
function Config.GetSackInfo()
	local Inventory = Config.LocalPlayer:FindFirstChild("Inventory")

	if Inventory and Config.LocalPlayer:FindFirstChild("ItemBag") then
		local v124, v125, v126 = pairs(Config.SackCapacity)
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
			local v131 = Config.GetBagCount()

			return Inventory:FindFirstChild(v128), v128, v131, n4
		else
			return nil, nil, 0, 0
		end
	else
		return nil, nil, 0, 0
	end
end
function Config.IsLootCategoryEnabled(p8)
	for k, v in pairs(Config.LootCategories) do
		if v then
			local v134 = Config.ItemCategories[k]
		end

		if v then
			for _, v4 in ipairs(Config.ItemCategories[k]) do
				if v4 == p8 then
					return true
				end
			end
		end
	end

	return false
end
function Config.GetEntityCategory(p9)
	if Config.HostileEntities[p9] then
		return "Hostile"
	elseif Config.NeutralEntities[p9] then
		return "Neutral"
	elseif Config.PassiveEntities[p9] then
		return "Passive"
	elseif Config.TraderEntities[p9] then
		return "Traders"
	elseif Config.ChildEntities[p9] then
		return "Children"
	elseif Config.ChestNames[p9] then
		return "Chest"
	else
		for k, v in pairs(Config.ItemCategories) do
			for _, v4 in ipairs(v) do
				if v4 == p9 then
					return k
				end
			end
		end

		return nil
	end
end
function Config.GetObjectPosition(p10)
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

local RenderStepped = Config.RunService.RenderStepped

RenderStepped.Connect(RenderStepped, function()
	local Character = Config.LocalPlayer.Character

	if not (Character and Character:FindFirstChild("HumanoidRootPart")) then
		return
	end

	local HumanoidRootPart = Character.HumanoidRootPart
	local t7 = {}
	local Characters = Config.Workspace:FindFirstChild("Characters")

	if Characters then
		table.insert(t7, Characters)
	end

	local Items = Config.Workspace:FindFirstChild("Items")

	if Items then
		table.insert(t7, Items)
	end

	if Config.Workspace:FindFirstChild("Map") then
		local Map = Config.Workspace.Map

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
					local v156 = Config.GetEntityCategory(child.Name)

					if v156 and Config.ESPFilters[v156] then
						local v157 = Config.GetObjectPosition(child)

						if v157 then
							local Magnitude = (HumanoidRootPart.Position - v157).Magnitude

							if Config.MaxESPDistance < Magnitude then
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

								GlobalESP_HL.FillColor = Config.ESPColors[v156]
								GlobalESP_HL.OutlineColor = Config.ESPColors[v156]

								local GlobalESP_Tag = child:FindFirstChild("GlobalESP_Tag")

								if Config.ShowESPLabels then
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
										Label.TextColor3 = Config.ESPColors[v156]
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

	if not (Config.ESPFilters.SmallTree or Config.ESPFilters.BigTree) then
		return
	end

	local Map = Config.Workspace:FindFirstChild("Map")

	if Map then
		Map = Config.Workspace.Map:FindFirstChild("Foliage")
	end

	if not Map then
		return
	end

	for _, child in ipairs(Map.GetChildren(Map)) do
		local v170 = child.Name == "Small Tree"
		local BigTree = string.find(child.Name, "TreeBig")
		local SmallTree

		if v170 then
			SmallTree = Config.ESPFilters.SmallTree
		else
			SmallTree = v170
		end

		if SmallTree then
			BigTree = SmallTree
		elseif BigTree then
			BigTree = Config.ESPFilters.BigTree
		end

		if BigTree then
			local Trunk = child:FindFirstChild("Trunk")

			if Trunk then
				local Position = Trunk.Position
				local Magnitude = (HumanoidRootPart.Position - Position).Magnitude

				if Magnitude <= Config.MaxESPDistance then
					local SmallTree2

					if v170 then
						SmallTree2 = Config.ESPColors.SmallTree
					else
						SmallTree2 = v170
					end

					local BigTree2 = SmallTree2 or Config.ESPColors.BigTree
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

					if Config.ShowESPLabels then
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

function Config.FindNearestTree()
	local Character = Config.LocalPlayer.Character

	if not Character then
		return nil
	end

	local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return nil
	end

	local Map = Config.Workspace:FindFirstChild("Map")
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

local function PositionBesideTree(p11)
	if p11 and p11.Trunk then
		local Character = Config.LocalPlayer.Character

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

function Config.DamageTree(p12, p13)
	if not (Config.ToolDamageRemote and p13) then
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
		Config.ToolDamageRemote:InvokeServer(p12, p13, debugId, trunk, false)
	end

	pcall(v215)
end

local function GetBestAvailableAxe()
	local Inventory = Config.LocalPlayer:FindFirstChild("Inventory")

	if Inventory then
		local GetChildren = Inventory.GetChildren
		local n6 = -1
		local v220 = nil

		for _, v in pairs(GetChildren(Inventory)) do
			local v223 = Config.AxePriority[v.Name]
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
		if Config.AutoChopEnabled then
			local function v225()
				local v227 = Config.FindNearestTree()

				if not v227 then
					Config.CurrentTree = nil
					task.wait(0.5)

					return
				end

				if not PositionBesideTree(v227) then
					task.wait(0.3)

					return
				end

				local v228 = nil

				if not Config.SelectedAxe then
					v226 = v228 or GetBestAvailableAxe()

					if v226 then
						Config.DamageTree(v227.Model, v226)
						Config.CurrentTree = v227.Model
					else
						task.wait(0.3)
					end

					return
				end

				local Inventory = Config.LocalPlayer:FindFirstChild("Inventory")

				if not Inventory then
					v226 = v228 or GetBestAvailableAxe()

					if v226 then
						Config.DamageTree(v227.Model, v226)
						Config.CurrentTree = v227.Model
					else
						task.wait(0.3)
					end

					return
				end

				v228 = Inventory:FindFirstChild(Config.SelectedAxe)

				local v229 = v228 or GetBestAvailableAxe()

				if v229 then
					Config.DamageTree(v227.Model, v229)
					Config.CurrentTree = v227.Model
				else
					task.wait(0.3)
				end
			end

			pcall(v225)
		else
			Config.CurrentTree = nil
		end

		task.wait(1 / Config.ChopRate)
	end
end)

function Config.WatchTreeRemoval()
	local Map = Config.Workspace:FindFirstChild("Map")

	if Map then
		Map = Map:FindFirstChild("Foliage")
	end

	if not Map then
		return
	end

	Map.DescendantRemoving:Connect(function(descendant)
		local _ = descendant == Config.CurrentTree
	end)
end

task.spawn(function()
	while true do
		local Map = Config.Workspace:FindFirstChild("Map")

		if Map then
			Map = Map:FindFirstChild("Foliage")
		end

		if Map then
			Config.WatchTreeRemoval()

			return
		end

		task.wait(1)
	end
end)
Config.GetSwingButton = nil

function Config.GetSwingButton()
	local PlayerGui = Config.LocalPlayer:FindFirstChild("PlayerGui")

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
function Config.IsSwingButtonVisible()
	local v236 = Config.GetSwingButton()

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
function Config.ClickSwingButton()
	local v239 = Config.GetSwingButton()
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
		Config.VirtualInput:SendMouseButtonEvent(v243, v244, 0, true, game, 0)
		task.wait(0.05)
		Config.VirtualInput:SendMouseButtonEvent(v243, v244, 0, false, game, 0)
	end

	pcall(v245)

	return true
end
function Config.IsFacingTree(p14)
	if p14 and Config.Camera then
		local Character = Config.LocalPlayer.Character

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

local function FindNearestSmallTree()
	local Character = Config.LocalPlayer.Character

	if not Character then
		return
	end

	local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

	if not HumanoidRootPart then
		return
	end

	local Map = Config.Workspace:FindFirstChild("Map")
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

			Config.TargetTree = value33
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

		Config.TargetTree = value33
	end
end

function Config.MoveToTree(p15)
	if p15 and p15.Trunk then
		local Character = Config.LocalPlayer.Character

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
		if Config.AutoChop then
			local function v273()
				FindNearestSmallTree()

				if not (Config.TargetTree and Config.TargetTree.Model.Parent) then
					Config.TargetTree = nil
					Config.IsMovingToTree = false
					task.wait(0.3)

					return
				end

				local Character = Config.LocalPlayer.Character

				if Character then
					Character = Character:FindFirstChild("HumanoidRootPart")
				end

				local Trunk

				if Character then
					Trunk = Config.TargetTree.Trunk
				else
					Trunk = Character
				end

				if Trunk and (Character.Position - Config.TargetTree.Trunk.Position).Magnitude > 10 then
					Config.MoveToTree(Config.TargetTree)
					Config.IsMovingToTree = true
					task.wait(0.2)

					return
				end

				if not Config.IsMovingToTree and Config.MoveToTree(Config.TargetTree) then
					Config.IsMovingToTree = true
				end

				local v276 = Config.IsFacingTree(Config.TargetTree.Trunk)
				local v277

				if v276 then
					v277 = Config.IsSwingButtonVisible()
				else
					v277 = v276
				end

				if v277 then
					local now = tick()

					if now - Config.LastSwingTime >= Config.SwingInterval and Config.ClickSwingButton() then
						Config.LastSwingTime = now

						return
					else
						return
					end
				end

				if v276 then
					return
				end

				Config.IsMovingToTree = false
			end

			pcall(v273)
		else
			Config.TargetTree = nil
			Config.IsMovingToTree = false
		end

		task.wait(0.1)
	end
end)
task.spawn(function()
	GetAutoLootTag()

	while true do
		if Config.AutoLootEnabled then
			pcall(function()
				local Character = Config.LocalPlayer.Character

				if not (Character and Character:FindFirstChild("HumanoidRootPart")) then
					UpdateAutoLootStatus("Status: No Character")

					return
				end

				local HumanoidRootPart = Character.HumanoidRootPart
				local v281, _, v283, v284 = Config.GetSackInfo()

				if not v281 then
					UpdateAutoLootStatus("Status: No Sack Found!")

					return
				end

				if v284 <= v283 then
					UpdateAutoLootStatus(string.format("Sack Full: [%d/%d]", v283, v284))

					return
				end

				local Items = Config.Workspace:FindFirstChild("Items")
				local Map = Config.Workspace:FindFirstChild("Map")

				if Map then
					Map = Config.Workspace.Map:FindFirstChild("Items")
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
								isModel = Config.IsLootCategoryEnabled(child.Name)
							end

							if isModel then
								local v296 = Config.GetRootPart(child)

								if v296 then
									local Magnitude = (HumanoidRootPart.Position - v296.Position).Magnitude

									if Magnitude <= Config.LootRange then
										v290 = true
										UpdateAutoLootStatus(string.format("Looting: %s (%.1fm)\nBag: %d/%d", child.Name, Magnitude, v283, v284))

										local v298, v299

										v298, v299, v283, v284 = Config.GetSackInfo()

										if v284 <= v283 then
											return
										end

										local RemoteEvents = Config.ReplicatedStorage:FindFirstChild("RemoteEvents")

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
												v283 = Config.GetBagCount()

												if v284 <= v283 then
													return
												end
											end
										end

										task.wait(Config.LootDelay)
									end
								end
							end
						end
					end
				end

				if v290 then
					return
				end

				UpdateAutoLootStatus(string.format("Scanning... [%d/%d]", v283, v284))
			end)
		else
			UpdateAutoLootStatus("Status: Disabled")
		end

		task.wait(Config.LootDelay)
	end
end)
AutoFarmTab:CreateSection("Auto Cut Trees")
AutoFarmTab.CreateToggle(AutoFarmTab, {
	Name = "Auto Cut (Mobile Button)",
	CurrentValue = false,
	Flag = "ToggleAutoCut",
	Callback = function(p16)
		Config.AutoChop = p16
	end
})
AutoFarmTab.CreateSlider(AutoFarmTab, {
	Name = "Swing Cooldown",
	Range = { 0.1, 1 },
	Increment = 0.05,
	Suffix = "Sec",
	CurrentValue = 0.4,
	Flag = "SliderSwingCooldown",
	Callback = function(p17)
		Config.SwingInterval = p17
	end
})
AutoFarmTab:CreateSection("Auto Loot Settings")
AutoFarmTab.CreateToggle(AutoFarmTab, {
	Name = "Enable Auto Loot (Nearby)",
	CurrentValue = false,
	Flag = "ToggleAutoLoot",
	Callback = function(p18)
		Config.AutoLootEnabled = p18
	end
})
AutoFarmTab.CreateToggle(AutoFarmTab, {
	Name = "Show Auto Loot Debug Text",
	CurrentValue = false,
	Flag = "ToggleAutoLootDebug",
	Callback = function(p19)
		Config.LootStatusEnabled = p19

		if p19 then
			return
		end

		UpdateAutoLootStatus("")
	end
})
AutoFarmTab.CreateSlider(AutoFarmTab, {
	Name = "Auto Loot Distance",
	Range = { 10, 1000 },
	Increment = 10,
	Suffix = "Studs",
	CurrentValue = 50,
	Flag = "SliderAutoLootDist",
	Callback = function(p20)
		Config.LootRange = p20
	end
})
AutoFarmTab:CreateSection("Auto Loot Categories")

for k, _ in pairs(Config.ItemCategories) do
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
		AutoFarmTab:CreateToggle({
			Name = "Loot: " .. k,
			CurrentValue = Config.LootCategories[k] or false,
			Flag = "LootCat_" .. k,
			Callback = function(p21)
				Config.LootCategories[k] = p21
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
		Config.AutoChopEnabled = p22
	end
})
Troll:CreateDropdown({
	Name = "Select Axe",
	Options = t2,
	CurrentOption = t2[1],
	Flag = "DropdownAxeSelect",
	Callback = function(p23)
		Config.SelectedAxe = p23[1]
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
		Config.ChopRate = p24
	end
})
Player:CreateSection("Player ESP")
PlayerTab.CreateToggle(Player, {
	Name = "Enable Player ESP",
	CurrentValue = false,
	Flag = "TogglePlayerESP",
	Callback = function(p25)
		Config.PlayerESPEnabled = p25

		if p25 then
			for _, player in pairs(Config.Players:GetPlayers()) do
				if player ~= Config.LocalPlayer then
					Config.CreatePlayerESP(player)
				end
			end
		else
			for k, _ in pairs(Config.PlayerHighlights) do
				Config.RemovePlayerESP(k)
			end
		end
	end
})
PlayerTab.CreateColorPicker(Player, {
	Name = "Player ESP Color",
	Color = Config.PlayerESPColor,
	Flag = "ColorPlayerESP",
	Callback = function(p26)
		for _, v in pairs(Config.PlayerHighlights) do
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
PlayerTab.CreateToggle(Player, {
	Name = "Enable Walk Speed",
	CurrentValue = false,
	Flag = "ToggleWalkSpeed",
	Callback = function(p27)
		Config.WalkSpeedEnabled = p27
		Config.UpdateWalkSpeed()
	end
})
PlayerTab.CreateSlider(Player, {
	Name = "Walk Speed Value",
	Range = { 16, 100 },
	Increment = 1,
	Suffix = "Speed",
	CurrentValue = 16,
	Flag = "SliderWalkSpeed",
	Callback = function(p28)
		Config.CustomWalkSpeed = p28

		if not Config.WalkSpeedEnabled then
			return
		end

		Config.UpdateWalkSpeed()
	end
})
PlayerTab.CreateToggle(Player, {
	Name = "Enable Jump Power",
	CurrentValue = false,
	Flag = "ToggleJumpPower",
	Callback = function(p29)
		Config.JumpPowerEnabled = p29
		Config.UpdateJumpPower()
	end
})
PlayerTab.CreateSlider(Player, {
	Name = "Jump Power Value",
	Range = { 50, 300 },
	Increment = 5,
	Suffix = "Jump",
	CurrentValue = 50,
	Flag = "SliderJumpPower",
	Callback = function(p30)
		Config.CustomJumpPower = p30

		if not Config.JumpPowerEnabled then
			return
		end

		Config.UpdateJumpPower()
	end
})
Player:CreateSection("Fly Settings (Mobile)")
PlayerTab.CreateToggle(Player, {
	Name = "Enable Fly",
	CurrentValue = false,
	Flag = "ToggleFly",
	Callback = function(p31)
		Config.SetFlight(p31)
	end
})
PlayerTab.CreateSlider(Player, {
	Name = "Fly Speed",
	Range = { 10, 150 },
	Increment = 5,
	Suffix = "Studs/s",
	CurrentValue = 50,
	Flag = "SliderFlySpeed",
	Callback = function(p32)
		Config.FlightSpeed = p32
	end
})

local function CreateBringSection(p33, p34)
	Config.BringTab:CreateSection(p33)

	local value1 = Config.BringTab
	local v316 = "Select " .. p33

	value1.CreateDropdown(value1, {
		Name = v316,
		Options = Config.ItemCategories[p34],
		CurrentOption = Config.ItemCategories[p34][1],
		Flag = "Dropdown_" .. p34,
		Callback = function(p35)
			Config.SelectedBringItems[p34] = p35[1]
		end
	})

	local value12 = Config.BringTab

	local function v318()
		local v319 = Config.SelectedBringItems[p34] or Config.ItemCategories[p34][1]

		Config.BringItem(v319)
	end

	value12.CreateButton(value12, {
		Name = "Bring " .. p33,
		Callback = v318
	})
end

CreateBringSection("Fuel (Coal, Oil, Gasoline)", "Fuel")
CreateBringSection("Scrap & Parts", "Scrap")
CreateBringSection("Weapons", "Weapons")
CreateBringSection("Ammo & Bullets", "Ammo")
CreateBringSection("Tools & Sacks", "Tools")
CreateBringSection("Armor", "Armor")
CreateBringSection("Warm Clothing", "Warm")
CreateBringSection("Food & Plants", "Food")
CreateBringSection("Materials & Loot", "Materials")
CreateBringSection("Keys & Currency", "Keys")
CreateBringSection("Neutral Entities", "Neutral")
CreateBringSection("Passive Entities", "Passive")
CreateBringSection("NPC Traders", "Traders")
CreateBringSection("Missing Children", "Children")
Config.BringTab:CreateSection("Global Bring")

local value1 = Config.BringTab

value1.CreateButton(value1, {
	Name = "Bring All Items (With Priority)",
	Callback = function()
		Config.BringAllItems()
	end
})
Hostile:CreateSection("Hostile Entities")
HostileTab.CreateToggle(Hostile, {
	Name = "ESP Hostile",
	CurrentValue = false,
	Flag = "ToggleHostile",
	Callback = function(p36)
		Config.ESPFilters.Hostile = p36
	end
})

local t8 = {
	Name = "Hostile Color",
	Color = Config.ESPColors.Hostile,
	Flag = "ColorHostile",
	Callback = function(p37)
		Config.ESPColors.Hostile = p37
	end
}

HostileTab.CreateColorPicker(Hostile, t8)
EntityTab:CreateSection("Neutral & Passive Entities")
EntityTab.CreateToggle(EntityTab, {
	Name = "ESP Neutral",
	CurrentValue = false,
	Flag = "ToggleNeutral",
	Callback = function(p38)
		Config.ESPFilters.Neutral = p38
	end
})
EntityTab.CreateToggle(EntityTab, {
	Name = "ESP Passive",
	CurrentValue = false,
	Flag = "TogglePassive",
	Callback = function(p39)
		Config.ESPFilters.Passive = p39
	end
})
EntityTab:CreateToggle({
	Name = "ESP NPC Traders & Children",
	CurrentValue = false,
	Flag = "ToggleTraders",
	Callback = function(p40)
		Config.ESPFilters.Traders = p40
		Config.ESPFilters.Children = p40
	end
})
EntityTab.CreateColorPicker(EntityTab, {
	Name = "Neutral Color",
	Color = Config.ESPColors.Neutral,
	Flag = "ColorNeutral",
	Callback = function(p41)
		Config.ESPColors.Neutral = p41
	end
})

local t9 = {
	Name = "Passive Color",
	Color = Config.ESPColors.Passive,
	Flag = "ColorPassive",
	Callback = function(p42)
		Config.ESPColors.Passive = p42
	end
}

EntityTab.CreateColorPicker(EntityTab, t9)
ItemsTab:CreateSection("Equipment & Loot")
ItemsTab:CreateToggle({
	Name = "ESP Tools & Sacks",
	CurrentValue = false,
	Flag = "ToggleTools",
	Callback = function(p43)
		Config.ESPFilters.Tools = p43
	end
})
ItemsTab.CreateToggle(ItemsTab, {
	Name = "ESP Weapons & Ranged",
	CurrentValue = false,
	Flag = "ToggleWeapons",
	Callback = function(p44)
		Config.ESPFilters.Weapons = p44
	end
})
ItemsTab.CreateToggle(ItemsTab, {
	Name = "ESP Armor",
	CurrentValue = false,
	Flag = "ToggleArmor",
	Callback = function(p45)
		Config.ESPFilters.Armor = p45
	end
})
ItemsTab.CreateToggle(ItemsTab, {
	Name = "ESP Warm Clothing",
	CurrentValue = false,
	Flag = "ToggleWarm",
	Callback = function(p46)
		Config.ESPFilters.Warm = p46
	end
})
ItemsTab:CreateSection("Resources")
ItemsTab.CreateToggle(ItemsTab, {
	Name = "ESP Fuel (Coal, Oil, Gasoline)",
	CurrentValue = false,
	Flag = "ToggleFuel",
	Callback = function(p47)
		Config.ESPFilters.Fuel = p47
	end
})
ItemsTab.CreateToggle(ItemsTab, {
	Name = "ESP Scrap & Parts",
	CurrentValue = false,
	Flag = "ToggleScrap",
	Callback = function(p48)
		Config.ESPFilters.Scrap = p48
	end
})
ItemsTab:CreateToggle({
	Name = "ESP Ammo & Bullets",
	CurrentValue = false,
	Flag = "ToggleAmmo",
	Callback = function(p49)
		Config.ESPFilters.Ammo = p49
	end
})
ItemsTab:CreateSection("Food & Materials")
ItemsTab.CreateToggle(ItemsTab, {
	Name = "ESP Food & Plants",
	CurrentValue = false,
	Flag = "ToggleFood",
	Callback = function(p50)
		Config.ESPFilters.Food = p50
	end
})
ItemsTab.CreateToggle(ItemsTab, {
	Name = "ESP Materials & Loot",
	CurrentValue = false,
	Flag = "ToggleMaterials",
	Callback = function(p51)
		Config.ESPFilters.Materials = p51
	end
})
ItemsTab:CreateToggle({
	Name = "ESP Keys & Currency",
	CurrentValue = false,
	Flag = "ToggleKeys",
	Callback = function(p52)
		Config.ESPFilters.Keys = p52
	end
})
ItemsTab:CreateSection("Trees")
ItemsTab.CreateToggle(ItemsTab, {
	Name = "ESP Small Trees",
	CurrentValue = false,
	Flag = "ToggleSmallTree",
	Callback = function(p53)
		Config.ESPFilters.SmallTree = p53

		if p53 then
			return
		end

		local Map = Config.Workspace:FindFirstChild("Map")

		if Map then
			Map = Config.Workspace.Map:FindFirstChild("Foliage")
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
ItemsTab.CreateToggle(ItemsTab, {
	Name = "ESP Big Trees",
	CurrentValue = false,
	Flag = "ToggleBigTree",
	Callback = function(p54)
		Config.ESPFilters.BigTree = p54

		if p54 then
			return
		end

		local Map = Config.Workspace:FindFirstChild("Map")

		if Map then
			Map = Config.Workspace.Map:FindFirstChild("Foliage")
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
ItemsTab:CreateSection("Chests")
ItemsTab.CreateToggle(ItemsTab, {
	Name = "ESP Chests",
	CurrentValue = false,
	Flag = "ToggleChest",
	Callback = function(p55)
		Config.ESPFilters.Chest = p55

		if p55 then
			return
		end

		local Items = Config.Workspace:FindFirstChild("Items")
		local Map = Config.Workspace:FindFirstChild("Map")

		if Map then
			Map = Config.Workspace.Map:FindFirstChild("Items")
		end

		for _, v in ipairs({ Items, Map }) do
			if v then
				for _, child in ipairs(v.GetChildren(v)) do
					local isModel = child:IsA("Model")

					if isModel then
						isModel = Config.ChestNames[child.Name]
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
	Color = Config.ESPColors.Chest,
	Flag = "ColorChest",
	Callback = function(p56)
		Config.ESPColors.Chest = p56
	end
}

ItemsTab.CreateColorPicker(ItemsTab, t10)
ESPSettingsTab:CreateSection("General Settings")
ESPSettingsTab:CreateSlider({
	Name = "Max Distance",
	Range = { 50, 2000 },
	Increment = 50,
	Suffix = "Studs",
	CurrentValue = 500,
	Flag = "SliderMaxDistance",
	Callback = function(p57)
		Config.MaxESPDistance = p57
	end
})
ESPSettingsTab.CreateToggle(ESPSettingsTab, {
	Name = "Show Item/Entity Name & Distance",
	CurrentValue = true,
	Flag = "ToggleShowText",
	Callback = function(p58)
		Config.ShowESPLabels = p58
	end
})
