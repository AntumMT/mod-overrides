
-- Functions for overriding craft recipes.

overrides.clear_craft_outputs = {}

--- Removes all craft recipes that output a specified item.
--
--  @param output
--    Item name.
overrides.removeCraftsByOutput = function(output)
	table.insert(overrides.clear_craft_outputs, output)
end


overrides.clear_craft_recipes = {}

--- Removes a single craft recipes by input.
--
--  @param recipe
--    Craft recipe table.
overrides.removeCraftByRecipe = function(recipe)
	table.insert(overrides.clear_craft_recipes, recipe)
end
