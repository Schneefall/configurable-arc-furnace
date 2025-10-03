local shared = require("shared")
local graphics = require("prototype.entity.pictures")
local parsed_settings = require("settings_parser")

local quality_icon_scale = 0.4
local expected_icon_size = 256
local quality_icon_shift = (1 - quality_icon_scale) * 0.25 * expected_icon_size
local quality_icon_scale = (0.5 * expected_icon_size / 64) * quality_icon_scale

local prerequisites
local unit
if parsed_settings.unlock_science == "Chemical science" then
	prerequisites = { "advanced-material-processing-2", }
	unit = {
		count = 250,
		time = 30,
		ingredients = {
				{"automation-science-pack", 1},
				{"logistic-science-pack", 1},
				{"chemical-science-pack", 1},
		}
	}
elseif parsed_settings.unlock_science == "Production science" then
	prerequisites = { "production-science-pack", }
	unit = {
		count = 250,
		time = 30,
		ingredients = {
				{"automation-science-pack", 1},
				{"logistic-science-pack", 1},
				{"chemical-science-pack", 1},
				{"production-science-pack", 1},
		}
	}
elseif parsed_settings.unlock_science == "Space science" then
	prerequisites = { "space-science-pack", }
	unit = {
		count = 500,
		time = 30,
		ingredients = {
				{"automation-science-pack", 1},
				{"logistic-science-pack", 1},
				{"chemical-science-pack", 1},
				{"production-science-pack", 1},
				{"space-science-pack", 1},
		}
	}
elseif parsed_settings.unlock_science == "Metallurgic science" then
	prerequisites = { "metallurgic-science-pack", }
	unit = {
		count = 500,
		time = 60,
		ingredients = {
				{"automation-science-pack", 1},
				{"logistic-science-pack", 1},
				{"chemical-science-pack", 1},
				{"production-science-pack", 1},
				{"space-science-pack", 1},
				{"metallurgic-science-pack", 1},
		}
	}
elseif parsed_settings.unlock_science == "Cryogenic science" then
	prerequisites = { "cryogenic-science-pack", }
	unit = {
		count = 750,
		time = 60,
		ingredients = {
				{"automation-science-pack", 1},
				{"logistic-science-pack", 1},
				{"chemical-science-pack", 1},
				{"production-science-pack", 1},
				{"space-science-pack", 1},
				{"metallurgic-science-pack", 1},
				{"cryogenic-science-pack", 1},
		}
	}
elseif parsed_settings.unlock_science == "Promethium science" then
	prerequisites = { "promethium-science-pack", }
	unit = {
		count = 1000,
		time = 60,
		ingredients = {
				{"automation-science-pack", 1},
				{"logistic-science-pack", 1},
				{"chemical-science-pack", 1},
				{"production-science-pack", 1},
				{"space-science-pack", 1},
				{"metallurgic-science-pack", 1},
				{"cryogenic-science-pack", 1},
				{"promethium-science-pack", 1},
		}
	}
end

data:extend({
	{
		type = "technology",
		name = shared.arc_furnace_name,
		icon = graphics[parsed_settings.graphics_set].get_icon_256(),
		icon_size = 256,
		effects = {
			{
				type = "unlock-recipe",
				recipe = shared.arc_furnace_name,
			},
		},
		prerequisites = prerequisites,
		unit = unit,
	},
	
})