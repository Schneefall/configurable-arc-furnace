local shared = require("shared")

parsed = {}

parsed.unlock_science = settings.startup[shared.mod_prefix .. "unlock-science"].value
parsed.furnace_size = tonumber(settings.startup[shared.mod_prefix .. "furnace-size"].value:sub(1,1))
parsed.furnace_crafting_speed = settings.startup[shared.mod_prefix .. "furnace-crafting-speed"].value
parsed.furnace_pollution = settings.startup[shared.mod_prefix .. "furnace-pollution"].value
parsed.furnace_base_prod = settings.startup[shared.mod_prefix .. "furnace-prod-percent"].value / 100
parsed.furnace_module_slots = settings.startup[shared.mod_prefix .. "furnace-module-slots"].value
parsed.furnace_allow_speed = settings.startup[shared.mod_prefix .. "furnace-allow-speed"].value
parsed.furnace_allow_productivity = settings.startup[shared.mod_prefix .. "furnace-allow-productivity"].value
parsed.furnace_allow_efficiency = settings.startup[shared.mod_prefix .. "furnace-allow-efficiency"].value
parsed.furnace_allow_quality = settings.startup[shared.mod_prefix .. "furnace-allow-quality"].value
parsed.furnace_allow_beacon = settings.startup[shared.mod_prefix .. "furnace-allow-beacon"].value
parsed.furnace_energy = settings.startup[shared.mod_prefix .. "furnace-energy-kw"].value .. "kW"
parsed.furnace_crafting_categories = shared.parse_array_string(settings.startup[shared.mod_prefix .. "craftig-categories"].value)
parsed.graphics_set = "arc-furnace"


return parsed