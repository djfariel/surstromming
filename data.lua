data:extend({
	{
		type = "fuel-category",
		name = "surstromming",
	},
	{
		type = "burner-usage",
		name = "surstromming",
		empty_slot_sprite = {
			filename = "__core__/graphics/icons/mip/empty-food-slot.png",
			priority = "extra-high-no-scale",
			size = 64,
			mipmap_count = 2,
			flags = { "gui-icon" },
		},
		empty_slot_caption = { "gui.surstromming" },
		empty_slot_description = { "gui.surstromming-description" },
		icon = {
			filename = "__pelagos__/graphics/fermented-fish.png",
			priority = "extra-high-no-scale",
			width = 64,
			height = 64,
			flags = { "icon" },
		},
		no_fuel_status = { "entity-status.no-surstromming" },
		accepted_fuel_key = "description.accepted-surstromming",
		burned_in_key = "digested-by",
	},
})
