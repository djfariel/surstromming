local FUEL_CATEGORY = "surstromming"

local ACCEPTED_BASE_CATEGORIES = {
	nutrients = true,
	food = true,
}

local function get_burner(proto)
	local energy_source = proto.energy_source
	if energy_source and energy_source.type == "burner" then
		return energy_source
	end

	local burner = proto.burner
	if burner and burner.type == "burner" then
		return burner
	end
end

local function has_fuel_category(burner, category)
	if burner.fuel_category == category then
		return true
	end

	if burner.fuel_categories then
		for _, existing in pairs(burner.fuel_categories) do
			if existing == category then
				return true
			end
		end
	end

	return false
end

local function accepts_base_category(burner)
	for category in pairs(ACCEPTED_BASE_CATEGORIES) do
		if has_fuel_category(burner, category) then
			return true
		end
	end
	return false
end

local function add_fuel_category(burner, category)
	if has_fuel_category(burner, category) then
		return
	end

	if burner.fuel_category then
		burner.fuel_categories = { burner.fuel_category, category }
		burner.fuel_category = nil
	elseif burner.fuel_categories then
		table.insert(burner.fuel_categories, category)
	end
end

local fermented_fish = data.raw.item["fermented-fish"]
if fermented_fish then
	fermented_fish.fuel_category = FUEL_CATEGORY
	fermented_fish.fuel_value = "10MJ"
end

for _, prototype_group in pairs(data.raw) do
	for _, proto in pairs(prototype_group) do
		local burner = get_burner(proto)
		if burner and accepts_base_category(burner) then
			add_fuel_category(burner, FUEL_CATEGORY)
		end
	end
end
