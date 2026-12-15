
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

local Library = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/RuzzHubb/Ui/refs/heads/main/Library.lua"
))()

local CONFIG = {
    Title = "RuzHub",
    Subtitle = "by: Zoombie",
    Credit = "Made by Zoombie",
    ToggleKey = Enum.KeyCode.G,
    Loading = false,
    Icon = "https://i.postimg.cc/L5pc48gW/ruzhub.png"
}


local function GetIcon(value)
    value = tostring(value or "")

    if value:match("^%d+$") then
        return "rbxassetid://" .. value
    end

    if value:match("^rbxassetid://%d+$") then
        return value
    end

    if value:match("^https?://") then
        local getAsset = getcustomasset or getsynasset

        if getAsset and writefile then
            local success, data = pcall(function()
                return game:HttpGet(value)
            end)

            if success and data and #data > 0 then
                local file = "RuzHubIcon.png"

                local saved = pcall(writefile, file, data)

                if saved then
                    local loaded, asset = pcall(getAsset, file)

                    if loaded then
                        return asset
                    end
                end
            end
        end
    end

    return value
end


local Window = Library:CreateWindow({
    Title = CONFIG.Title,
    Subtitle = CONFIG.Subtitle,
    Credit = CONFIG.Credit,
    ToggleKey = CONFIG.ToggleKey,
    Loading = CONFIG.Loading,
    Icon = GetIcon(CONFIG.Icon)
})

local Main = Window:CreateTab("Main", "activity")
local Aim = Window:CreateTab("Aimbot", "crosshair")
local PlayerTab = Window:CreateTab("Player", "user")
local Esp = Window:CreateTab("Esp", "eye")
local Flings = Window:CreateTab("Flings", "wind")
local Misc = Window:CreateTab("Misc", "settings")

local State = {
    WalkSpeed = 16,
    JumpPower = 50,
    FlySpeed = 50,
    AimFOV = 150,
    Smoothness = 15,
    AimPart = "Head",
    TeamCheck = true,
    WallCheck = true,
    Prediction = 0.12,
    Aimbot = false,
    ShowFOV = true,
    ESP = false,
    Names = false,
    Health = false,
    Distance = false,
    Tracers = false,
    Noclip = false,
    InfiniteJump = false,
    Fly = false,
    Fullbright = false,
    Spinbot = false,
    Orbit = false,
    AntiAFK = false
}

local Connections = {}
local ESPObjects = {}
local CollisionCache = {}
local SelectedPlayer = nil
local OrbitAngle = 0
local OriginalPosition = nil
local FlyInput = {
    Forward = false,
    Backward = false,
    Left = false,
    Right = false,
    Up = false,
    Down = false
}

local OriginalLighting = {
    Brightness = Lighting.Brightness,
    ClockTime = Lighting.ClockTime,
    FogEnd = Lighting.FogEnd,
    GlobalShadows = Lighting.GlobalShadows
}

local function Notify(message)
    Window:Notify({
        Title = "RuzHub",
        Text = message,
        Duration = 3
    })
end

local function Character()
    return LocalPlayer.Character
end

local function Humanoid(player)
    local character = player.Character
    return character and character:FindFirstChildOfClass("Humanoid")
end

local function Root(player)
    local character = player.Character
    return character and character:FindFirstChild("HumanoidRootPart")
end

local function Alive(player)
    local humanoid = Humanoid(player)
    return humanoid and humanoid.Health > 0
end

local function IsEnemy(player)
    if player == LocalPlayer then
        return false
    end

    if State.TeamCheck and LocalPlayer.Team and player.Team then
        return LocalPlayer.Team ~= player.Team
    end

    return true
end

local function GetPlayers()
    local result = {}

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            table.insert(result, player.Name)
        end
    end

    table.sort(result)

    return result
end

local function RefreshPlayerDropdown()
    if PlayerDropdown then
        PlayerDropdown.SetOptions(GetPlayers())
    end

    if TargetDropdown then
        TargetDropdown.SetOptions(GetPlayers())
    end
end

local function HasWallCheck(target)
    local character = Character()

    if not character or not target then
        return false
    end

    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {character}
    params.IgnoreWater = true

    local origin = Camera.CFrame.Position
    local direction = target.Position - origin
    local result = workspace:Raycast(origin, direction, params)

    if not result then
        return false
    end

    return not result.Instance:IsDescendantOf(target.Parent)
end

local function GetClosestTarget()
    local closest = nil
    local shortest = State.AimFOV
    local center = Camera.ViewportSize / 2

    for _, player in ipairs(Players:GetPlayers()) do
        if IsEnemy(player) and Alive(player) then
            local character = player.Character
            local part = character and character:FindFirstChild(State.AimPart)

            if part and (not State.WallCheck or not HasWallCheck(part)) then
                local position, visible = Camera:WorldToViewportPoint(part.Position)

                if visible and position.Z > 0 then
                    local distance = (
                        Vector2.new(position.X, position.Y) - center
                    ).Magnitude

                    if distance < shortest then
                        closest = part
                        shortest = distance
                    end
                end
            end
        end
    end

    return closest
end

local Overlay = Instance.new("ScreenGui")
Overlay.Name = "RuzHubOverlay"
Overlay.ResetOnSpawn = false
Overlay.IgnoreGuiInset = true
Overlay.DisplayOrder = 9998

pcall(function()
    Overlay.Parent = gethui and gethui() or LocalPlayer:WaitForChild("PlayerGui")
end)

if not Overlay.Parent then
    Overlay.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local FOVCircle = Instance.new("Frame")
FOVCircle.Name = "FOV"
FOVCircle.AnchorPoint = Vector2.new(0.5, 0.5)
FOVCircle.BackgroundTransparency = 1
FOVCircle.Size = UDim2.fromOffset(State.AimFOV * 2, State.AimFOV * 2)
FOVCircle.Parent = Overlay

local FOVCorner = Instance.new("UICorner")
FOVCorner.CornerRadius = UDim.new(1, 0)
FOVCorner.Parent = FOVCircle

local FOVStroke = Instance.new("UIStroke")
FOVStroke.Color = Color3.fromRGB(70, 216, 214)
FOVStroke.Thickness = 1.5
FOVStroke.Parent = FOVCircle

local function CreateLine()
    local line = Instance.new("Frame")
    line.Name = "Tracer"
    line.AnchorPoint = Vector2.new(0.5, 0.5)
    line.BorderSizePixel = 0
    line.BackgroundColor3 = Color3.fromRGB(70, 216, 214)
    line.Visible = false
    line.Parent = Overlay
    return line
end

local function UpdateLine(line, from, to)
    local difference = to - from

    line.Position = UDim2.fromOffset(
        (from.X + to.X) / 2,
        (from.Y + to.Y) / 2
    )

    line.Size = UDim2.fromOffset(
        difference.Magnitude,
        2
    )

    line.Rotation = math.deg(
        math.atan2(difference.Y, difference.X)
    )

    line.Visible = true
end

local function ClearESP(player)
    local objects = ESPObjects[player]

    if not objects then
        return
    end

    if objects.Highlight then
        objects.Highlight:Destroy()
    end

    if objects.Billboard then
        objects.Billboard:Destroy()
    end

    if objects.Tracer then
        objects.Tracer:Destroy()
    end

    ESPObjects[player] = nil
end

local function CreateESP(player)
    if player == LocalPlayer or ESPObjects[player] then
        return
    end

    local character = player.Character

    if not character then
        return
    end

    local root = character:FindFirstChild("HumanoidRootPart")

    if not root then
        return
    end

    local objects = {}

    local highlight = Instance.new("Highlight")
    highlight.Name = "RuzHubHighlight"
    highlight.Adornee = character
    highlight.FillColor = Color3.fromRGB(70, 216, 214)
    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    highlight.FillTransparency = 0.7
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Enabled = State.ESP
    highlight.Parent = Overlay

    objects.Highlight = highlight

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "RuzHubPlayerInfo"
    billboard.Adornee = root
    billboard.Size = UDim2.fromOffset(200, 45)
    billboard.StudsOffset = Vector3.new(0, 3, 0)
    billboard.AlwaysOnTop = true
    billboard.Enabled = State.Names or State.Health or State.Distance
    billboard.Parent = Overlay

    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextStrokeTransparency = 0
    label.Font = Enum.Font.GothamBold
    label.TextSize = 13
    label.Parent = billboard

    objects.Billboard = billboard
    objects.Label = label
    objects.Tracer = CreateLine()

    ESPObjects[player] = objects
end

local function RefreshESP()
    for player in pairs(ESPObjects) do
        ClearESP(player)
    end

    if not (
        State.ESP or State.Names or State.Health
        or State.Distance or State.Tracers
    ) then
        return
    end

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            CreateESP(player)
        end
    end
end

local function UpdateESP()
    local center = Camera.ViewportSize / 2

    for player, objects in pairs(ESPObjects) do
        if not player.Character or not Root(player) or not Alive(player) then
            ClearESP(player)
            continue
        end

        local root = Root(player)
        local humanoid = Humanoid(player)
        local position, visible = Camera:WorldToViewportPoint(root.Position)

        local valid = visible and position.Z > 0 and IsEnemy(player)

        objects.Highlight.Enabled = State.ESP and valid

        objects.Billboard.Enabled = valid and (
            State.Names or State.Health or State.Distance
        )

        if valid then
            local info = {}

            if State.Names then
                table.insert(info, player.DisplayName)
            end

            if State.Health and humanoid then
                table.insert(info, "HP: " .. math.floor(humanoid.Health))
            end

            if State.Distance then
                local distance = (
                    Camera.CFrame.Position - root.Position
                ).Magnitude

                table.insert(info, math.floor(distance) .. "m")
            end

            objects.Label.Text = table.concat(info, " | ")
        end

        if State.Tracers and valid then
            UpdateLine(
                objects.Tracer,
                center,
                Vector2.new(position.X, position.Y)
            )
        else
            objects.Tracer.Visible = false
        end
    end
end

local function SetNoclip(value)
    State.Noclip = value

    if Connections.Noclip then
        Connections.Noclip:Disconnect()
        Connections.Noclip = nil
    end

    if not value then
        for part, original in pairs(CollisionCache) do
            if part and part.Parent then
                part.CanCollide = original
            end
        end

        table.clear(CollisionCache)
        return
    end

    Connections.Noclip = RunService.Stepped:Connect(function()
        local character = Character()

        if not character then
            return
        end

        for _, part in ipairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                if CollisionCache[part] == nil then
                    CollisionCache[part] = part.CanCollide
                end

                part.CanCollide = false
            end
        end
    end)
end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local AntiFlingConnection

local function SetAntiFling(enabled)
    if AntiFlingConnection then
        AntiFlingConnection:Disconnect()
        AntiFlingConnection = nil
    end

    State.AntiFling = enabled

    if not enabled then
        return
    end

    AntiFlingConnection = RunService.Stepped:Connect(function()
        local character = LocalPlayer.Character
        if not character then return end

        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                local target = player.Character

                if target then
                    for _, part in ipairs(target:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.CanCollide = false
                        end
                    end
                end
            end
        end
    end)
end

local function SetFly(value)
    State.Fly = value

    if Connections.Fly then
        Connections.Fly:Disconnect()
        Connections.Fly = nil
    end

    local root = Root(LocalPlayer)
    local humanoid = Humanoid(LocalPlayer)

    if not root or not humanoid then
        State.Fly = false
        return
    end

    local oldVelocity = root:FindFirstChild("RuzHubVelocity")
    local oldGyro = root:FindFirstChild("RuzHubGyro")

    if oldVelocity then
        oldVelocity:Destroy()
    end

    if oldGyro then
        oldGyro:Destroy()
    end

    if not value then
        humanoid.PlatformStand = false
        return
    end

    local velocity = Instance.new("BodyVelocity")
    velocity.Name = "RuzHubVelocity"
    velocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
    velocity.Velocity = Vector3.zero
    velocity.Parent = root

    local gyro = Instance.new("BodyGyro")
    gyro.Name = "RuzHubGyro"
    gyro.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
    gyro.P = 10000
    gyro.Parent = root

    humanoid.PlatformStand = true

    Connections.Fly = RunService.RenderStepped:Connect(function()
        if not root.Parent or not State.Fly then
            return
        end

        local camera = workspace.CurrentCamera
        local direction = Vector3.zero

        if UIS:IsKeyDown(Enum.KeyCode.W) or FlyInput.Forward then
            direction += camera.CFrame.LookVector
        end

        if UIS:IsKeyDown(Enum.KeyCode.S) or FlyInput.Backward then
            direction -= camera.CFrame.LookVector
        end

        if UIS:IsKeyDown(Enum.KeyCode.A) or FlyInput.Left then
            direction -= camera.CFrame.RightVector
        end

        if UIS:IsKeyDown(Enum.KeyCode.D) or FlyInput.Right then
            direction += camera.CFrame.RightVector
        end

        if UIS:IsKeyDown(Enum.KeyCode.Space) or FlyInput.Up then
            direction += Vector3.yAxis
        end

        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) or FlyInput.Down then
            direction -= Vector3.yAxis
        end

        velocity.Velocity = direction.Magnitude > 0
            and direction.Unit * State.FlySpeed
            or Vector3.zero

        gyro.CFrame = camera.CFrame
    end)
end

local function CreateMobileControls()
    local gui = Instance.new("ScreenGui")
    gui.Name = "RuzHubMobileControls"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 9997
    gui.Enabled = false

    gui.Parent = Overlay.Parent

    local function MakeButton(name, position, size, action)
        local button = Instance.new("TextButton")
        button.Name = name
        button.Position = position
        button.Size = size
        button.BackgroundColor3 = Color3.fromRGB(14, 42, 64)
        button.BackgroundTransparency = 0.15
        button.Text = name
        button.TextColor3 = Color3.new(1, 1, 1)
        button.TextSize = 16
        button.Font = Enum.Font.GothamBold
        button.Parent = gui

        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(1, 0)
        corner.Parent = button

        local stroke = Instance.new("UIStroke")
        stroke.Color = Color3.fromRGB(70, 216, 214)
        stroke.Parent = button

        button.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Touch
                or input.UserInputType == Enum.UserInputType.MouseButton1 then
                FlyInput[action] = true
            end
        end)

        button.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Touch
                or input.UserInputType == Enum.UserInputType.MouseButton1 then
                FlyInput[action] = false
            end
        end)

        return button
    end

    MakeButton("W", UDim2.new(0, 95, 1, -190), UDim2.fromOffset(55, 55), "Forward")
    MakeButton("S", UDim2.new(0, 95, 1, -75), UDim2.fromOffset(55, 55), "Backward")
    MakeButton("A", UDim2.new(0, 35, 1, -130), UDim2.fromOffset(55, 55), "Left")
    MakeButton("D", UDim2.new(0, 155, 1, -130), UDim2.fromOffset(55, 55), "Right")
    MakeButton("UP", UDim2.new(1, -125, 1, -160), UDim2.fromOffset(55, 55), "Up")
    MakeButton("DOWN", UDim2.new(1, -65, 1, -95), UDim2.fromOffset(55, 55), "Down")

    return gui
end

local MobileControls = CreateMobileControls()

local function SetFullbright(value)
    State.Fullbright = value

    if value then
        Lighting.Brightness = 3
        Lighting.ClockTime = 14
        Lighting.FogEnd = 100000
        Lighting.GlobalShadows = false
    else
        Lighting.Brightness = OriginalLighting.Brightness
        Lighting.ClockTime = OriginalLighting.ClockTime
        Lighting.FogEnd = OriginalLighting.FogEnd
        Lighting.GlobalShadows = OriginalLighting.GlobalShadows
    end
end



local SpinObject
local SpinCharacter
local SpinProperties = {}
local SpinPreviousNoclip = false

local function SetSpinbot(value)
    State.Spinbot = value

    if SpinObject then
        SpinObject:Destroy()
        SpinObject = nil
    end

    if not value then
        if Connections.SpinbotDied then
            Connections.SpinbotDied:Disconnect()
            Connections.SpinbotDied = nil
        end

        local root = SpinCharacter and SpinCharacter:FindFirstChild("HumanoidRootPart")

        if root then
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
        end

        for part, properties in pairs(SpinProperties) do
            if part and part.Parent then
                part.Massless = properties.Massless
                part.CustomPhysicalProperties = properties.Physics
            end
        end

        table.clear(SpinProperties)

        SpinCharacter = nil
        SetNoclip(SpinPreviousNoclip)

        return
    end

    local character = Character()
    local root = Root(LocalPlayer)
    local humanoid = Humanoid(LocalPlayer)

    if not character or not root or not humanoid then
        State.Spinbot = false
        return
    end

    SpinPreviousNoclip = State.Noclip or false

    SetNoclip(true)
    SpinCharacter = character

    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") then
            SpinProperties[part] = {
                Massless = part.Massless,
                Physics = part.CustomPhysicalProperties
            }

            part.Massless = true
        end
    end

    local angular = Instance.new("BodyAngularVelocity")
    angular.Name = "RuzHubSpin"
    angular.AngularVelocity = Vector3.new(0, 99999, 0)
    angular.MaxTorque = Vector3.new(0, math.huge, 0)
    angular.P = math.huge
    angular.Parent = root

    SpinObject = angular

    if Connections.SpinbotDied then
        Connections.SpinbotDied:Disconnect()
    end

    Connections.SpinbotDied = humanoid.Died:Connect(function()
        SetSpinbot(false)
    end)
end


local FollowTarget
local FollowPosition
local FollowActive = false

local function SetSpinBotPersonNearby(value)
    State.SpinBotPersonNearby = value

    if Connections.SpinBotPersonNearby then
        Connections.SpinBotPersonNearby:Disconnect()
        Connections.SpinBotPersonNearby = nil
    end

    if not value then
        FollowActive = false
        FollowTarget = nil
        FollowPosition = nil
        SetSpinbot(false)
        return
    end

    local root = Root(LocalPlayer)

    if not root then
        State.SpinBotPersonNearby = false
        return
    end

    local closestPlayer
    local shortestDistance = math.huge

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local targetRoot = Root(player)

            if targetRoot then
                local distance = (root.Position - targetRoot.Position).Magnitude

                if distance < shortestDistance then
                    shortestDistance = distance
                    closestPlayer = player
                end
            end
        end
    end

    if not closestPlayer then
        State.SpinBotPersonNearby = false
        return
    end

    FollowTarget = closestPlayer

    local targetRoot = Root(FollowTarget)

    if not targetRoot then
        State.SpinBotPersonNearby = false
        return
    end

    FollowPosition = targetRoot.CFrame
    FollowActive = true

    root.CFrame = FollowPosition

    SetSpinbot(true)

    Connections.SpinBotPersonNearby = RunService.Heartbeat:Connect(function()
        if not State.SpinBotPersonNearby or not FollowActive then
            return
        end

        local currentRoot = Root(LocalPlayer)
        local target = Root(FollowTarget)

        if not currentRoot or not target then
            SetSpinBotPersonNearby(false)
            return
        end

        local distanceFromStart = (target.Position - FollowPosition.Position).Magnitude

        if distanceFromStart > 15 then
            currentRoot.CFrame = FollowPosition
            FollowActive = false
            return
        end

        currentRoot.CFrame = target.CFrame
    end)
end


local function SetOrbit(value)
    State.Orbit = value

    if Connections.Orbit then
        Connections.Orbit:Disconnect()
        Connections.Orbit = nil
    end

    if not value then
        if OriginalPosition then
            local root = Root(LocalPlayer)

            if root then
                root.CFrame = OriginalPosition
            end

            OriginalPosition = nil
        end

        return
    end

    if not SelectedPlayer then
        State.Orbit = false
        Notify("Select a player first")
        return
    end

    local target = Players:FindFirstChild(SelectedPlayer)
    local targetRoot = target and Root(target)
    local ownRoot = Root(LocalPlayer)

    if not targetRoot or not ownRoot then
        State.Orbit = false
        return
    end

    OriginalPosition = ownRoot.CFrame
    OrbitAngle = 0

    Connections.Orbit = RunService.Heartbeat:Connect(function(dt)
        if not State.Orbit then
            return
        end

        target = Players:FindFirstChild(SelectedPlayer)

        local targetRootNow = target and Root(target)
        ownRoot = Root(LocalPlayer)

        if not targetRootNow or not ownRoot then
            return
        end

        OrbitAngle += dt * (State.OrbitSpeed or 4)

        local radius = 5
        local offset = Vector3.new(
            math.cos(OrbitAngle) * radius,
            0,
            math.sin(OrbitAngle) * radius
        )

        ownRoot.CFrame = CFrame.lookAt(
            targetRootNow.Position + offset,
            targetRootNow.Position
        )
    end)
end

Main:Section("Movement")

Main:Toggle({
    Name = "Infinite Jump",
    Desc = "Jump repeatedly",
    Default = false,
    Callback = function(value)
        State.InfiniteJump = value
    end
})

Main:Toggle({
    Name = "Noclip",
    Desc = "Walk through objects",
    Default = false,
    Callback = SetNoclip
})

Main:Toggle({
    Name = "Fly",
    Desc = "Fly using keyboard or mobile controls",
    Default = false,
    Callback = function(value)
        SetFly(value)
        MobileControls.Enabled = value and UIS.TouchEnabled
    end
})

Main:Slider({
    Name = "Fly Speed",
    Desc = "Adjust flight speed",
    Min = 10,
    Max = 250,
    Default = 50,
    Step = 5,
    Callback = function(value)
        State.FlySpeed = value
    end
})

Main:Slider({
    Name = "Walk Speed",
    Desc = "Adjust movement speed",
    Min = 16,
    Max = 250,
    Default = 16,
    Callback = function(value)
        State.WalkSpeed = value

        local humanoid = Humanoid(LocalPlayer)

        if humanoid then
            humanoid.WalkSpeed = value
        end
    end
})

Main:Slider({
    Name = "Jump Power",
    Desc = "Adjust jump strength",
    Min = 50,
    Max = 250,
    Default = 50,
    Callback = function(value)
        State.JumpPower = value

        local humanoid = Humanoid(LocalPlayer)

        if humanoid then
            humanoid.UseJumpPower = true
            humanoid.JumpPower = value
        end
    end
})

Aim:Section("Aim Settings")

Aim:Toggle({
    Name = "Enable Aimbot",
    Desc = "Automatically track the closest target",
    Default = false,
    Callback = function(value)
        State.Aimbot = value
    end
})

Aim:Toggle({
    Name = "Show FOV",
    Desc = "Display the aiming radius",
    Default = true,
    Callback = function(value)
        State.ShowFOV = value
        FOVCircle.Visible = value
    end
})

Aim:Toggle({
    Name = "Team Check",
    Desc = "Ignore teammates",
    Default = true,
    Callback = function(value)
        State.TeamCheck = value
    end
})

Aim:Toggle({
    Name = "Wall Check",
    Desc = "Ignore targets behind walls",
    Default = true,
    Callback = function(value)
        State.WallCheck = value
    end
})

Aim:Dropdown({
    Name = "Target Part",
    Desc = "Choose target body part",
    Options = {"Head", "HumanoidRootPart", "UpperTorso", "LowerTorso"},
    Default = "Head",
    Callback = function(value)
        State.AimPart = value
    end
})

Aim:Slider({
    Name = "FOV Radius",
    Desc = "Adjust the aiming radius",
    Min = 25,
    Max = 500,
    Default = 150,
    Callback = function(value)
        State.AimFOV = value
        FOVCircle.Size = UDim2.fromOffset(value * 2, value * 2)
    end
})

Aim:Slider({
    Name = "Smoothness",
    Desc = "Adjust camera tracking",
    Min = 1,
    Max = 100,
    Default = 15,
    Callback = function(value)
        State.Smoothness = value
    end
})

Aim:Slider({
    Name = "Prediction",
    Desc = "Lead moving targets",
    Min = 0,
    Max = 0.5,
    Default = 0.12,
    Step = 0.01,
    Callback = function(value)
        State.Prediction = value
    end
})

PlayerTab:Section("Character")

PlayerTab:Button({
    Name = "Sit",
    Desc = "Sit down",
    Action = "Sit",
    Callback = function()
        local humanoid = Humanoid(LocalPlayer)

        if humanoid then
            humanoid.Sit = true
        end
    end
})

PlayerTab:Button({
    Name = "Stand",
    Desc = "Stand up",
    Action = "Stand",
    Callback = function()
        local humanoid = Humanoid(LocalPlayer)

        if humanoid then
            humanoid.Sit = false
        end
    end
})

PlayerTab:Section("Player Selection")

local PlayerDropdown = PlayerTab:Dropdown({
    Name = "Select Player",
    Desc = "Choose a player",
    Options = GetPlayers(),
    Default = "",
    Callback = function(value)
        SelectedPlayer = value
    end
})

PlayerTab:Button({
    Name = "Teleport To Player",
    Desc = "Teleport near the selected player",
    Action = "Teleport",
    Callback = function()
        local target = SelectedPlayer and Players:FindFirstChild(SelectedPlayer)
        local targetRoot = target and Root(target)
        local ownRoot = Root(LocalPlayer)

        if targetRoot and ownRoot then
            ownRoot.CFrame = targetRoot.CFrame * CFrame.new(0, 0, 4)
        else
            Notify("Player unavailable")
        end
    end
})

Esp:Section("Visuals")

Esp:Toggle({
    Name = "Player Highlight",
    Desc = "Highlight other players",
    Default = false,
    Callback = function(value)
        State.ESP = value
        RefreshESP()
    end
})

Esp:Toggle({
    Name = "Player Names",
    Desc = "Show player names",
    Default = false,
    Callback = function(value)
        State.Names = value
        RefreshESP()
    end
})

Esp:Toggle({
    Name = "Health Display",
    Desc = "Show player health",
    Default = false,
    Callback = function(value)
        State.Health = value
        RefreshESP()
    end
})

Esp:Toggle({
    Name = "Distance Display",
    Desc = "Show player distance",
    Default = false,
    Callback = function(value)
        State.Distance = value
        RefreshESP()
    end
})

Esp:Toggle({
    Name = "Tracers",
    Desc = "Draw lines to other players",
    Default = false,
    Callback = function(value)
        State.Tracers = value
        RefreshESP()
    end
})

Esp:Toggle({
    Name = "Team Check",
    Desc = "Ignore teammates",
    Default = true,
    Callback = function(value)
        State.TeamCheck = value
    end
})

Esp:Button({
    Name = "Refresh ESP",
    Desc = "Rebuild player visuals",
    Action = "Refresh",
    Callback = RefreshESP
})

Flings:Section("Character Movement")

Flings:Toggle({
    Name = "Spinbot",
    Desc = "Rotate your character quickly",
    Default = false,
    Callback = SetSpinbot
})

Flings:Toggle({
    Name = "SpinBot Person Nearby",
    Desc = "Follow the nearest player",
    Default = false,
    Callback = function(value)
        SetSpinBotPersonNearby(value)
    end
})

Flings:Toggle({
    Name = "Orbit Player",
    Desc = "Circle around the selected player",
    Default = false,
    Callback = SetOrbit
})

Flings:Slider({
    Name = "Orbit Speed",
    Desc = "Adjust orbit rotation speed",
    Min = 1,
    Max = 20,
    Default = 4,
    Callback = function(value)
        State.OrbitSpeed = value
    end
})

Flings:Toggle({
    Name = "Anti Fling",
    Desc = "Prevents other players from colliding with you",
    Default = false,
    Callback = function(value)
        SetAntiFling(value)
    end
})

Flings:Button({
    Name = "Stop Movement",
    Desc = "Stop character movement",
    Action = "Stop",
    Callback = function()
        local root = Root(LocalPlayer)

        if root then
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
        end
    end
})

Flings:Button({
    Name = "Stop Orbit",
    Desc = "Stop orbit and return to your position",
    Action = "Stop",
    Callback = function()
        SetOrbit(false)
    end
})

Misc:Section("Environment")

Misc:Toggle({
    Name = "Fullbright",
    Desc = "Improve environment visibility",
    Default = false,
    Callback = SetFullbright
})

Misc:Toggle({
    Name = "Anti AFK",
    Desc = "Prevent idle disconnection",
    Default = false,
    Callback = function(value)
        State.AntiAFK = value

        if Connections.AntiAFK then
            Connections.AntiAFK:Disconnect()
            Connections.AntiAFK = nil
        end

        if value then
            Connections.AntiAFK = LocalPlayer.Idled:Connect(function()
                local VirtualUser = game:GetService("VirtualUser")
                VirtualUser:CaptureController()
                VirtualUser:ClickButton2(Vector2.zero)
            end)
        end
    end
})

Misc:Button({
    Name = "Rejoin Server",
    Desc = "Reconnect to current server",
    Action = "Rejoin",
    Callback = function()
        TeleportService:TeleportToPlaceInstance(
            game.PlaceId,
            game.JobId,
            LocalPlayer
        )
    end
})

Misc:Button({
    Name = "Copy Game ID",
    Desc = "Copy current place ID",
    Action = "Copy",
    Callback = function()
        Library.Copy(tostring(game.PlaceId))
        Notify("Game ID copied")
    end
})

Misc:Button({
    Name = "Copy Server ID",
    Desc = "Copy current server ID",
    Action = "Copy",
    Callback = function()
        Library.Copy(game.JobId)
        Notify("Server ID copied")
    end
})

Misc:Button({
    Name = "Refresh Players",
    Desc = "Update player lists",
    Action = "Refresh",
    Callback = RefreshPlayerDropdown
})

Misc:Button({
    Name = "Unload RuzHub",
    Desc = "Disable features and close the interface",
    Action = "Unload",
    Callback = function()
        State.Aimbot = false
        State.ESP = false
        State.Names = false
        State.Health = false
        State.Distance = false
        State.Tracers = false

        SetFly(false)
        SetNoclip(false)
        SetSpinbot(false)
        SetOrbit(false)
        SetFullbright(false)

        MobileControls:Destroy()
        Overlay:Destroy()

        for player in pairs(ESPObjects) do
            ClearESP(player)
        end

        for _, connection in pairs(Connections) do
            if connection then
                connection:Disconnect()
            end
        end

        Window:Destroy()
    end
})

Connections.Render = RunService.RenderStepped:Connect(function()
    Camera = workspace.CurrentCamera

    FOVCircle.Position = UDim2.fromOffset(
        Camera.ViewportSize.X / 2,
        Camera.ViewportSize.Y / 2
    )

    FOVCircle.Visible = State.ShowFOV and State.Aimbot

    UpdateESP()

    if State.Aimbot then
        local target = GetClosestTarget()

        if target then
            local cameraPosition = Camera.CFrame.Position
            local targetVelocity = target.AssemblyLinearVelocity
            local predictedPosition = target.Position
                + targetVelocity * State.Prediction

            local targetCFrame = CFrame.lookAt(
                cameraPosition,
                predictedPosition
            )

            Camera.CFrame = Camera.CFrame:Lerp(
                targetCFrame,
                math.clamp(State.Smoothness / 100, 0.01, 1)
            )
        end
    end
end)

Connections.InfiniteJump = UIS.JumpRequest:Connect(function()
    if State.InfiniteJump then
        local humanoid = Humanoid(LocalPlayer)

        if humanoid then
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

Connections.PlayerAdded = Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function()
        task.wait(1)

        if State.ESP or State.Names or State.Health
            or State.Distance or State.Tracers then
            CreateESP(player)
        end

        RefreshPlayerDropdown()
    end)
end)

Connections.PlayerRemoving = Players.PlayerRemoving:Connect(function(player)
    ClearESP(player)
    RefreshPlayerDropdown()

    if SelectedPlayer == player.Name then
        SelectedPlayer = nil
        SetOrbit(false)
    end
end)

Connections.CharacterAdded = LocalPlayer.CharacterAdded:Connect(function(character)
    task.wait(0.5)

    local humanoid = character:WaitForChild("Humanoid", 5)

    if humanoid then
        humanoid.WalkSpeed = State.WalkSpeed
        humanoid.UseJumpPower = true
        humanoid.JumpPower = State.JumpPower
    end

    if State.Fly then
        SetFly(true)
    end

    if State.Noclip then
        SetNoclip(true)
    end

    if State.ESP or State.Names or State.Health
        or State.Distance or State.Tracers then
        RefreshESP()
    end
end)

RefreshPlayerDropdown()
FOVCircle.Visible = false

local Home = Window.Home

Home:Section("Dashboard")

Home:Status({
    Name = "RuzHub Status",
    Desc = "Successfully loaded"
})

Home:Section("Discord")

pcall(function()
    Home:Discord({
        Name = "RuzHub",
        Desc = "Support, updates and announcements",
        icon = CONFIG.Icon,
        Action = "Copy",

        Callback = function()
            setclipboard("https://discord.gg/XjnYXsxNuZ")
        end
    })
end)

Notify("RuzHub successfully loaded")
