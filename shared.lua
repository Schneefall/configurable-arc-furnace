local shared = {}

shared.mod_name = "configurable-arc-furnace"
shared.mod_prefix = shared.mod_name .. "--"
shared.mod_suffix_short = "-caf-"
shared.mod_directory = "__" .. shared.mod_name .. "__"


shared.debug = false

shared.space_age_avaiable = mods["space-age"] ~= nil

shared.arc_furnace_name = shared.mod_prefix .. "arc-furnace"


function shared.array_contains(arr, s)
	for _,a in ipairs(arr) do
		if a == s then
			return true
		end
	end
	return false
end

-- from on https://github.com/Quezler/glutenfree/blob/main/mods_2.0/050_quality-condenser/data-final-fixes.lua
function shared.string_split(s, delimiter)
	if s == "" then return {} end
	local result = {}
	for match in (s .. delimiter):gmatch("(.-)" .. delimiter) do
		table.insert(result, match)
	end
	return result
end

function shared.parse_table_string(s, value_as_number)
	local t = {}
	for _, part in ipairs(shared.string_split(s, ",")) do
		local name, value = table.unpack(shared.string_split(part, "="))
		if value_as_number then
			value = tonumber(value)
		end
		t[name] = value
	end
	return t
end

function shared.parse_array_string(s)
	return shared.string_split(s, ",")
end

return shared