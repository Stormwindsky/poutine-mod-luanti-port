-- SPDX-License-Identifier: MIT-0 OR 0BSD
-- Poutine Mod for Luanti

local modname = "poutine_mod"

-- 1. Items Registration
minetest.register_craftitem(modname .. ":poutine_bowl", {
	description = "Poutine Bowl",
	inventory_image = "poutine_mod_poutine_bowl.png",
})

minetest.register_craftitem(modname .. ":french_fries", {
	description = "Raw French Fries",
	inventory_image = "poutine_mod_french_fries.png",
	on_use = minetest.item_eat(1),
})

minetest.register_craftitem(modname .. ":cooked_fries", {
	description = "Cooked French Fries",
	inventory_image = "poutine_mod_cooked_fries.png",
	on_use = minetest.item_eat(4),
})

minetest.register_craftitem(modname .. ":cheese_curds", {
	description = "Cheese Curds",
	inventory_image = "poutine_mod_cheese_curds.png",
	on_use = minetest.item_eat(3),
})

minetest.register_craftitem(modname .. ":brown_gravy_powder", {
	description = "Brown Gravy Powder",
	inventory_image = "poutine_mod_brown_gravy_powder.png",
})

minetest.register_craftitem(modname .. ":poutine", {
	description = "Poutine",
	inventory_image = "poutine_mod_poutine.png",
	-- Restores 10 HP (5 hearts) and returns the empty poutine bowl
	on_use = minetest.item_eat(10, modname .. ":poutine_bowl"),
})

-- 2. Cooking Recipe (Raw Fries -> Cooked Fries)
minetest.register_craft({
	type = "cooking",
	output = modname .. ":cooked_fries",
	recipe = modname .. ":french_fries",
	cooktime = 5,
})

-- 3. Main Poutine Crafting Recipe (Ported directly from Minecraft JSON)
minetest.register_craft({
	output = modname .. ":poutine",
	recipe = {
		{modname .. ":cooked_fries",       modname .. ":cheese_curds",  modname .. ":cooked_fries"},
		{"default:paper",                  modname .. ":cooked_fries",  "default:paper"},
		{modname .. ":brown_gravy_powder", modname .. ":poutine_bowl",  ""},
	}
})

-- 4. Ingredient Crafting Recipes (Fallback survival recipes for Luanti)
-- Poutine Bowl (crafted with paper/cardboard style)
minetest.register_craft({
	output = modname .. ":poutine_bowl 4",
	recipe = {
		{"default:paper", "",              "default:paper"},
		{"",              "default:paper", ""},
	}
})

-- Brown Gravy Powder (crafted with wheat/dirt-mushrooms or standard base items)
minetest.register_craft({
	type = "shapeless",
	output = modname .. ":brown_gravy_powder 2",
	recipe = {"flowers:mushroom_brown", "default:paper"},
})

-- Optional compatibility with farming (potatoes) and mobs_animal (milk/cheese)
if minetest.get_modpath("farming") then
	minetest.register_craft({
		type = "shapeless",
		output = modname .. ":french_fries 3",
		recipe = {"farming:potato"},
	})
else
	-- Fallback if farming mod is not installed (using apples/grass seeds)
	minetest.register_craft({
		type = "shapeless",
		output = modname .. ":french_fries 2",
		recipe = {"default:apple"},
	})
end

if minetest.get_modpath("mobs_animal") then
	minetest.register_craft({
		type = "shapeless",
		output = modname .. ":cheese_curds 4",
		recipe = {"mobs:cheese"},
	})
else
	-- Fallback if mobs_animal is not installed (using water bucket + snow/white dandelion)
	minetest.register_craft({
		type = "shapeless",
		output = modname .. ":cheese_curds 2",
		recipe = {"flowers:dandelion_white", "bucket:bucket_water"},
		replacements = {{"bucket:bucket_water", "bucket:bucket_empty"}},
	})
end