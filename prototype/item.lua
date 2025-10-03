local item_sounds = require("__base__.prototypes.item_sounds")
local shared = require("shared")
local graphics = require("prototype.entity.pictures")
local parsed_settings = require("settings_parser")



data:extend({
	{
		type = "item",
		name = shared.arc_furnace_name,
		icon = graphics[parsed_settings.graphics_set].get_icon_64(),
		subgroup = "smelting-machine",
		order = "d[arc-furnace]",
		inventory_move_sound = item_sounds.electric_large_inventory_move,
		pick_sound = item_sounds.electric_large_inventory_pickup,
		drop_sound = item_sounds.electric_large_inventory_move,
		place_result = shared.arc_furnace_name,
		stack_size = 50,
		weight = 40*kg
	},
})