local Rayfield = loadstring(game:HttpGet("https://sirius.menu/gen2"))()
Players = game:GetService("Players")
LocalPlayer = Players.LocalPlayer
local Window = Rayfield:CreateWindow({
	name = "carlos-utils",
	subtitle = "By: @carlosbuenagent",
	LoadingTitle = "Carlos-Utils",
	LoadingSubtitle = "By: @carlosbuenagent",
	ToggleUIKeybind = "K",
	ScriptID = "sid_auk63ft8rdt7",
})

--Tab de cosas principas
local Tab = Window:CreateTab({
	name = "Main"
})
--Tab de cosas miscelaneas (medio meh, no se que onda)
local Misc = Window:CreateTab({
	name = "Misc"
})

--Tab para buscar otros scripts
local Scripts = Window:CreateTab({
	name = "Other Scripts"
})
--Scripts
Scripts:CreateButton({
	name = "Infinite Yield",
	description = "Activates infinite yield script",
	callback = function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"))()
	end,
})

Scripts:CreateButton({
	name = "Axon Hub",
	description = "A universal hub for some games",
	callback = function()
		loadstring(game:HttpGet("https://api.luarmor.net/files/v4/loaders/97c3f6db55a2cf72141537a85458e5a7.lua"))()
	end,
})

Scripts:CreateButton({
	name = "Nameless Admin",
	description = "Good admin script that i love",
	callback = function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/ltseverydayyou/Nameless-Admin/main/Source.lua"))()
	end,
})

Scripts:CreateButton({
	name = "DeX",
	description = "Explorador para ver scripts locales, modules, etc",
	callback = function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/luau/Dex/master/out.lua"))()
	end,
})

Scripts:CreateButton({
	name = "SimpleSpy",
	description = "Mira eventos remotos",
	callback = function()
		loadstring(game:HttpGetAsync("https://raw.githubusercontent.com/78n/SimpleSpy/main/SimpleSpyBeta.lua"))()
	end,
})

Scripts:CreateButton({
	name = "UnnamedEsp",
	description = "Mira jugadores desde lejos",
	callback = function()
		loadstring(game:HttpGet("https://raw.githubusercontent.com/ic3w0lf22/Unnamed-ESP/master/UnnamedESP.lua"))()
	end,
})

--Features principales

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
		LocalPlayer.Character.Humanoid.Sit = true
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

Misc:CreateToggle({
	name = "AutoJump",
	description = "Jump objects, activated by default",
	callback = function()
		LocalPlayer.Character.Humanoid.AutoJumpEnabled = true
	end,
})





local TabSettings = Window:CreateTab({ name = "Settings" })

TabSettings:CreateSection({ name = "Estilo" })

TabSettings:CreateDropdown({
	name = "Tema",
	options = {"default", "cobalt", "ember", "amethyst", "frost", "rose"},
	value = "default",
	callback = function(Selected)
		-- En Gen2 a veces viene como tabla; por si acaso:
		local theme = typeof(Selected) == "table" and Selected[1] or Selected
		Window:ChangeTheme(theme)

		Window:Notify({
			title = "Estilo",
			content = "Tema cambiado a " .. tostring(theme),
			duration = 3,
		})
	end,
})

Window:Notify({
	title = "Carlos-Utils",
	content = "Bienvenido a Carlos-Utils, este script es indie, y fue hecho por amor :)",
	Image = "heart",
	duration = 3,
})