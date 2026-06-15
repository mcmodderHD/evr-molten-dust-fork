local dust_ammount = 50
local molten_ammount = 500

local use_calcite = settings.startup["evr-dust-smelting-calcite"].value

local function make_ingredients(dust_name)
    local ingredients = {
        { type = "item", name = dust_name, amount = dust_ammount }
    }

    if use_calcite then
        table.insert(ingredients, { type = "item", name = "calcite", amount = 1 })
    end

    return ingredients
end

local function make_icons(dust_icon, molten_icon)
    local icons = {
        {icon = dust_icon, scale = 0.4, shift = {-6, -8}},
        {icon = molten_icon, scale = 0.6, shift = {0, 6}},
    }

    if use_calcite then
        table.insert(icons, 2, {
            icon = "__space-age__/graphics/icons/calcite.png",
            scale = 0.4,
            shift = {12, -8}
        })
    end

    return icons
end

data:extend({
{
	type = "recipe",
	name = "iron-dust-melting",
	icons = make_icons(
    "__ev-assets__/graphics/icons/iron-dust.png",
    "__space-age__/graphics/icons/fluid/molten-iron.png"
	),
	icon_size = 64,
	category = "metallurgy",
	subgroup = "vulcanus-processes",
	order = "a[molten]-g[molten-iron]",
	allow_productivity = true,
	enabled = false,
	energy_required = 24,
	ingredients = make_ingredients("iron-dust"),
	results = {
		{ type = "fluid", name = "molten-iron", amount = molten_ammount},
	}
},
{
	type = "recipe",
	name = "copper-dust-melting",
	icons = make_icons(
    "__ev-assets__/graphics/icons/copper-dust.png",
    "__space-age__/graphics/icons/fluid/molten-copper.png"
	),
	icon_size = 64,
	category = "metallurgy",
	subgroup = "vulcanus-processes",
	order = "a[molten]-h[molten-copper]",
	allow_productivity = true,
	enabled = false,
	energy_required = 24,
	ingredients = make_ingredients("copper-dust"),
	results = {
		{ type = "fluid", name = "molten-copper", amount = molten_ammount},
	}
},
})



local tech = data.raw.technology["advanced-ore-processing"].effects
table.insert(tech, {type = "unlock-recipe", recipe ="iron-dust-melting"})
table.insert(tech, {type = "unlock-recipe", recipe ="copper-dust-melting"})

if mods["Krastorio2-spaced-out"] then
	data:extend({
{
	type = "recipe",
	name = "rare-metals-dust-melting",
	icons = make_icons(
    "__ev-assets__/graphics/icons/rare-metals-dust.png",
    "__k2so-assets__/icons/fluids/molten-rare-metals.png"
	),
	icon_size = 64,
	category = "metallurgy",
	subgroup = "vulcanus-processes",
	order = "a[molten]-i[molten-rare-metals]",
	allow_productivity = true,
	enabled = false,
	energy_required = 24,
	ingredients = make_ingredients("rare-metals-dust"),
	results = {
		{ type = "fluid", name = "kr-molten-rare-metals", amount = molten_ammount},
	}
}
})
table.insert(tech, {type = "unlock-recipe", recipe ="rare-metals-dust-melting"})
end

--[[
for _, effect in ipairs(tech) do
	if effect.recipe == "iron-ore-alternative-enriching" or effect.recipe == "copper-ore-alternative-enriching" then
		effect = nil
	end 
end
--]]