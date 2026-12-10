
-- RuzHub Hub | Pass Or Die
-- Clean Edition
-- By Zoombie

-- Services
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Dependencies
local WindUI = loadstring(game:HttpGet(
    "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"
))()

-- Remotes
local Remotes = ReplicatedStorage
    :WaitForChild("Gameplay")
    :WaitForChild("Core")
    :WaitForChild("Default")
    :WaitForChild("Remotes")

local PassRemote = Remotes:WaitForChild("Pass")

local SpinRemote = ReplicatedStorage
    :WaitForChild("Rewards")
    :WaitForChild("SpinWheel")
    :WaitForChild("Default")
    :WaitForChild("Remotes")
    :WaitForChild("Spin")

-- Configuration
local Config = {
    AutoPass = false,
    RandomPass = false,
    AutoSpin = false,

    PassDirection = "Forward",
    SpinInterval = 20,
    PassInterval = 0.35
}

local Directions = {
    "Forward",
    "Right",
    "Left"
}

-- Window
local Window = WindUI:CreateWindow({
    Title = "RuzHub Hub | Pass Or Die",
    Icon = "star",
    Author = "by Zoombie",
    Folder = "RuzHubHub",
    Size = UDim2.fromOffset(400, 350),

    Theme = "Dark",
    NewElements = true,
    HideSearchBar = false,

    OpenButton = {
        Title = "RuzHub Hub",
        Enabled = true,
        Draggable = true,
        OnlyMobile = false
    },

    Background = "rbxassetid://87711339734959"
})

-- Tabs
local MainTab = Window:Tab({
    Title = "Main",
    Icon = "home"
})

local SettingsTab = Window:Tab({
    Title = "Settings",
    Icon = "settings"
})

-- Safe remote execution
local function InvokeRemote(Remote, ...)
    local Success, Result = pcall(function(...)
        return Remote:InvokeServer(...)
    end, ...)

    return Success, Result
end

-- Main controls
MainTab:Toggle({
    Title = "Auto Pass Bomb",
    Default = false,

    Callback = function(Value)
        Config.AutoPass = Value

        if Value then
            Config.RandomPass = false
        end
    end
})

MainTab:Toggle({
    Title = "Auto Pass Random",
    Default = false,

    Callback = function(Value)
        Config.RandomPass = Value

        if Value then
            Config.AutoPass = false
        end
    end
})

MainTab:Button({
		Title = "Active Time + Auto Pass",
		Default = false,
		Callback = function()
			loadstring(game:HttpGet("https://api.rubis.app/v2/scrap/nE67EcIBvN1dymGp/raw"))()
		end
	})

MainTab:Dropdown({
    Title = "Pass Direction",
    Values = Directions,
    Default = "Forward",

    Callback = function(Value)
        Config.PassDirection = Value
    end
})

MainTab:Toggle({
    Title = "Auto Spin (20s)",
    Default = false,

    Callback = function(Value)
        Config.AutoSpin = Value
    end
})

-- Settings
SettingsTab:Slider({
    Title = "Pass Interval",
    Value = {
        Min = 0.35,
        Max = 2,
        Default = 0.35
    },

    Callback = function(Value)
        Config.PassInterval = Value
    end
})

-- Auto Pass Loop
task.spawn(function()
    while task.wait(Config.PassInterval) do
        if Config.AutoPass then
            InvokeRemote(
                PassRemote,
                Config.PassDirection
            )

        elseif Config.RandomPass then
            local Direction = Directions[
                math.random(1, #Directions)
            ]

            InvokeRemote(
                PassRemote,
                Direction
            )
        end
    end
end)

-- Auto Spin Loop
task.spawn(function()
    while task.wait(1) do
        if Config.AutoSpin then
            local LastSpin = os.clock()

            while Config.AutoSpin
                and os.clock() - LastSpin < Config.SpinInterval do
                task.wait(0.25)
            end

            if Config.AutoSpin then
                InvokeRemote(SpinRemote)
            end
        end
    end
end)

print("[RuzHub Hub] Successfully loaded!")
