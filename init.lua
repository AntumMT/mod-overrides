
overrides = {
	modname = "overrides",
	log = function(lvl, msg) end,
	warn = function(msg) end,
	error = function(msg) end,
	debug = function(msg) end
}
overrides.modpath = core.get_modpath(overrides.modname)

if core.global_exists("register_mod_logger") then
	register_mod_logger(overrides)
end

overrides.log("loading ...")


local load_script = function(script_name)
	dofile(overrides.modpath.."/"..script_name..".lua")
end


-- craft recipes overrides
load_script("craft")


core.register_on_mods_loaded(function()
	if overrides.clear_craft_output ~= nil then
		for _, o in pairs(overrides.clear_craft_outputs) do
			core.clear_craft({output=o})
		end
		overrides.clear_craft_output = nil
	end

	if overrides.clear_craft_recipes ~= nil then
		for _, r in pairs(overrides.clear_craft_recipes) do
			core.clear_craft({recipe=r})
		end
		overrides.clear_craft_recipes = nil
	end
end)
