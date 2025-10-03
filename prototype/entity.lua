local hit_effects = require("__base__.prototypes.entity.hit-effects")
local sounds = require("__base__.prototypes.entity.sounds")
local graphics = require("prototype.entity.pictures")
local parsed_settings = require("settings_parser")

local shared = require("shared")

-- data:extend({qp_crafter_normal_entity})

local selection = parsed_settings.furnace_size / 2
local collision = selection - 0.3
local graphics_set = parsed_settings.graphics_set

local crafting_categories = parsed_settings.furnace_crafting_categories
if not shared.array_contains(crafting_categories, "smelting") then
	table.insert(crafting_categories, "smelting")
end
allowed_effects = {"consumption", "pollution"}
if parsed_settings.furnace_allow_speed then
	table.insert(allowed_effects, "speed")
end
if parsed_settings.furnace_allow_productivity then
	table.insert(allowed_effects, "productivity")
end
if parsed_settings.furnace_allow_quality then
	table.insert(allowed_effects, "quality")
end

data:extend({
	{
		type = "furnace",
		name = shared.arc_furnace_name,
		--subgroup = shared.mod_prefix.."normal",
		icon = graphics[graphics_set].get_icon_64(),
		flags = {"placeable-neutral", "placeable-player", "player-creation"},
		minable = {mining_time = 0.2, result = shared.arc_furnace_name},
		max_health = 500,
		corpse = "electric-furnace-remnants",
		dying_explosion = "electric-furnace-explosion",
		icon_draw_specification = {shift = {0, -0.3}},
		resistances =
		{
			{
				type = "fire",
				percent = 95
			}
		},
		collision_box = {{-collision, -collision}, {collision, collision}},
		selection_box = {{-selection, -selection}, {selection, selection}},
		damaged_trigger_effect = hit_effects.entity(),
		fast_replaceable_group = "furnace", --shared.arc_furnace_name,
		circuit_wire_max_distance = furnace_circuit_wire_max_distance,
		circuit_connector = circuit_connector_definitions["electric-furnace"],
		alert_icon_shift = util.by_pixel(0, -12),
		graphics_set = graphics[graphics_set].get_graphics_set(parsed_settings.furnace_size),
		crafting_categories = crafting_categories,
		crafting_speed = parsed_settings.furnace_crafting_speed,
		source_inventory_size = 1,
		result_inventory_size = 1,
		energy_source =
		{
			type = "electric",
			usage_priority = "secondary-input",
			emissions_per_minute = { pollution = parsed_settings.furnace_pollution }
		},
		energy_usage = parsed_settings.furnace_energy,
		open_sound = sounds.electric_large_open,
		close_sound = sounds.electric_large_close,
		effect_receiver = { base_effect = { productivity = parsed_settings.furnace_base_prod }, uses_beacon_effects = parsed.furnace_allow_beacon},
		allowed_effects = allowed_effects,
		module_slots = parsed_settings.furnace_module_slots,
		impact_category = "metal",
		working_sound =
		{
			sound =
			{
				filename = "__base__/sound/electric-furnace.ogg",
				volume = 0.85,
				modifiers = volume_multiplier("main-menu", 4.2),
				advanced_volume_control = {attenuation = "exponential"},
				audible_distance_modifier = 0.7,
			},
			max_sounds_per_prototype = 4,
			fade_in_ticks = 4,
			fade_out_ticks = 20
		},
	},
})