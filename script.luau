local Rayfield = loadstring(game:HttpGet("https://sirius.menu/gen2"))()
Players = game:GetService("Players")
LocalPlayer = Players.LocalPlayer
local Window = Rayfield:CreateWindow({
	name = "carlos-utils",
	subtitle = "By: @carlosbuenagent",
})

local Tab = Window:CreateTab({
	name = "Main"
})

local Misc = Window:CreateTab({
	name = "Misc"
})

Tab:CreateSlider({
	name = "Walkspeed",
	range = {16, 400},
	value = 16,
	callback = function(value)
		LocalPlayer.Character.Humanoid.WalkSpeed = value
	end,
	
})

Tab:CreateSlider({
	name = "JumpPower",
	range = {1, 500},
	value = 50,
	callback = function(value)
		LocalPlayer.Character.Humanoid.JumpPower = value
	end,
})

Misc:CreateButton({
	name = "Sit",
	callback = function()
		LocalPlayer.Character.Humanod.Sit = true
	end,
})

Tab:CreateSlider({
	name = "MaxHealth",
	range = {1, 1000},
	value = 100,
	callback = function(value)
		LocalPlayer.Character.Humanoid.MaxHealth = value
		LocalPlayer.Character.Humanoid.Health = value
		LocalPlayer.Character.Humanoid.HealthDisplay = value
	end,
})

Tab:CreateToggle({
	name = "AutoJump",
	description = "Jump objects, activated by default",
	callback = function()
		LocalPlayer.Character.Humanoid.AutoJumpEnabled = true
	end,
})