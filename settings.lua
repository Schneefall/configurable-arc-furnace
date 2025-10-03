local shared = require("shared")

local available_science
if shared.space_age_avaiable then
	available_science = {
		"Chemical science",
		"Production science",
		"Space science",
		"Metallurgic science",
		"Cryogenic science",
		"Promethium science",
	}
else
	available_science = {
		"Chemical science",
		"Production science",
		"Space science",
	}
end

available_sizes = {}
for i=2,8 do
	table.insert(available_sizes, i.."x"..i)
end

data:extend({
	{
		type = "string-setting",
		name = shared.mod_prefix .. "unlock-science",
		order = "a",
		setting_type = "startup",
		default_value = "Space science",
		allowed_values = available_science,
	},
	{
		type = "string-setting",
		name = shared.mod_prefix .. "furnace-size",
		order = "b",
		setting_type = "startup",
		default_value = "4x4",
		allowed_values = available_sizes,
	},
	{
		type = "int-setting",
		name = shared.mod_prefix .. "furnace-prod-percent",
		order = "c",
		setting_type = "startup",
		default_value = 50,
		minimum_value = 0,
		maximum_value = 300,
	},
	{
		type = "double-setting",
		name = shared.mod_prefix .. "furnace-crafting-speed",
		order = "d",
		setting_type = "startup",
		default_value = 4,
		minimum_value = 0.5,
		maximum_value = 10,
	},
	{
		type = "double-setting",
		name = shared.mod_prefix .. "furnace-pollution",
		order = "e",
		setting_type = "startup",
		default_value = 2,
		minimum_value = 0,
		maximum_value = 100,
	},
	{
		type = "int-setting",
		name = shared.mod_prefix .. "furnace-module-slots",
		order = "f",
		setting_type = "startup",
		default_value = 4,
		minimum_value = 0,
		maximum_value = 8,
	},
	{
		type = "bool-setting",
		name = shared.mod_prefix .. "furnace-allow-speed",
		order = "fa",
		setting_type = "startup",
		default_value = true,
	},
	{
		type = "bool-setting",
		name = shared.mod_prefix .. "furnace-allow-productivity",
		order = "fb",
		setting_type = "startup",
		default_value = true,
	},
	{
		type = "bool-setting",
		name = shared.mod_prefix .. "furnace-allow-efficiency",
		order = "fc",
		setting_type = "startup",
		default_value = true,
		hidden = true,
	},
	{
		type = "bool-setting",
		name = shared.mod_prefix .. "furnace-allow-quality",
		order = "fd",
		setting_type = "startup",
		default_value = true,
	},
	{
		type = "bool-setting",
		name = shared.mod_prefix .. "furnace-allow-beacon",
		order = "fe",
		setting_type = "startup",
		default_value = true,
	},
	{
		type = "int-setting",
		name = shared.mod_prefix .. "furnace-energy-kw",
		order = "g",
		setting_type = "startup",
		default_value = 320,
		minimum_value = 0,
	},
	{
		type = "string-setting",
		name = shared.mod_prefix .. "craftig-categories",
		order = "h",
		setting_type = "startup",
		default_value = "",
		allow_blank = true,
	},
})
