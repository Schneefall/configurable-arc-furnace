local shared = require("shared")


data:extend({
	{
		type = "recipe",
		name = shared.arc_furnace_name,
		energy_required = 10,
		enabled = false,
		ingredients = {
			{type = "item", name = "processing-unit", amount = 4},
			{type = "item", name = "steel-plate", amount = 40},
			{type = "item", name = "copper-cable", amount = 20},
			{type = "item", name = "refined-concrete", amount = 20}
		},
		results = {
			{type = "item", name = shared.arc_furnace_name, amount = 1}
		},
	},
})


