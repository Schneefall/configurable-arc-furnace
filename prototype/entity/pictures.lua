local shared = require("shared")

local graphics = {
	["arc-furnace"] = require("arc-furnace-pictures"),
}

local name_by_internal_name = {}
for internal_name, g in pairs(graphics) do
	name_by_internal_name[internal_name] = g.name
end
graphics.name_by_internal_name = name_by_internal_name

graphics.internal_name_by_name = {}
for internal_name, name in pairs(graphics.name_by_internal_name) do
	graphics.internal_name_by_name[name] = internal_name
end

return graphics