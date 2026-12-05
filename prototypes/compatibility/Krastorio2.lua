local oc_helper = require("__OCs_base_assets__.prototypes.utils.helper")
local oc_tech = require("__OCs_base_assets__.prototypes.utils.oc_tech")
local oc_recipe = require("__OCs_base_assets__.prototypes.utils.oc_recipe")
local generator_api = require("__OCs_base_assets__.prototypes.utils.api")

-- changing crafting category (making thins able in foundry and EM plant)
local mapping = {
  -- intermediates
  ["kr-automation-core"] = "metallurgy", -- instead of electronics
  -- ["kr-lithium-plate"]  = "metallurgy-or-smelting",
  ["kr-matter-stabilizer"] = "electromagnetics",
  -- logistics
  ["kr-superior-inserter"] = "electromagnetics",
  ["kr-superior-long-inserter"] = "electromagnetics",
  -- buildings
  ["kr-advanced-assembling-machine"] = "electromagnetics",
  -- equipment
  ["kr-energy-shield-mk3-equipment"] = "electromagnetics",
  ["kr-energy-shield-mk4-equipment"] = "electromagnetics",
  ["kr-advanced-exoskeleton-equipment"] = "electromagnetics",
  ["kr-superior-exoskeleton-equipment"] = "electromagnetics",
  ["kr-superior-nightvision-equipment"] = "electromagnetics",
  ["kr-personal-laser-defence-mk2-equipment"] = "electromagnetics",
  ["kr-personal-laser-defence-mk3-equipment"] = "electromagnetics",
  ["kr-personal-laser-defence-mk4-equipment"] = "electromagnetics",
  ["kr-fusion-reactor-equipment"] = "electromagnetics",
  ["kr-antimatter-reactor-equipment"] = "electromagnetics",
}
oc_recipe.add_crafting_categories(mapping)

-- change my lithium recipe
oc_recipe.replace_ingredient("forging-lithium-plate", "item", "lithium", "item", "kr-lithium")
if mods["metall-and-stars"] then
  -- hotfix metal and stars lithium output
  -- replace_result("mirandite-processing","item","lithium","item","kr-lithium")
  -- just in case this didn't work
  -- add_result("mirandite-processing","item","kr-lithium",1)
  -- or we create a recipe to switch one to the other
  data:extend({
    { -- lithium conversion
      type = "recipe",
      name = "lithium-conversion",
      localised_name = { "recipe-name.forging-lithium-plate" },
      energy_required = 1,
      categories = "metallurgy",
      icons = {
        {
          icon = "__space-age__/graphics/icons/lithium.png",
          icon_size = 64,
          icon_mipmaps = 4,
        },
        {
          icon = "__space-age__/graphics/icons/foundry.png",
          icon_size = 64,
          icon_mipmaps = 4,
          scale = 0.25,
          shift = { -8, 8 },
        },
      },
      ingredients = {
        { type = "item", name = "lithium", amount = 10 },
      },
      results = {
        { type = "item", name = "kr-lithium", amount = 10 }
      },
      enabled = true, -- for dirty quick hack
      allow_decomposition = false,
      allow_productivity = false,
      auto_recycle = false,
    }
  })
end

-- generate new recipes
local casting_dict = {
  -- intermetiates
  -- ["kr-iron-gear"] = "metallurgy",
  ["kr-blank-tech-card"] = "electromagnetics", -- category: electronics
  ["kr-automation-core"] = "metallurgy",       -- category: electronics (see change above)
  ["kr-inserter-parts"] = "metallurgy",
  -- imersium intermetiates (already have a cannon recipe)
  -- ["kr-imersium-plate"] = "metallurgy",
  -- ["kr-imersium-beam"] = "metallurgy",
  -- ["kr-imersium-gear-wheel"] = "metallurgy",
  -- kr-logistic-5 (purple belts)
  -- ["kr-superior-transport-belt"] = "metallurgy",
  -- ["kr-superior-underground-belt"] = "metallurgy",
  -- ["kr-superior-splitter"] = "metallurgy",
  --  high-tech
  ["kr-advanced-assembling-machine"] = "electromagnetics",
  ["kr-empty-dt-fuel-cell"] = "electromagnetics",
  ["kr-matter-stabilizer"] = "electromagnetics",
  ["kr-teleportation-gps-module"] = "electromagnetics",
}
generator_api.batch_generator(casting_dict)


-- Add Recipes to Techs
local recipe_tech_mapping = {
  ["electromagnetic-plant"] = "oc-pulse-kr-blank-tech-card", -- or "automation-science-pack" or free
  ["foundry"] = { "oc-casting-kr-automation-core", "oc-casting-kr-inserter-parts" },
  -- imersium intermediates
  ["kr-advanced-furnace"] = { -- "kr-imersium-processing" the new one
    "oc-casting-kr-imersium-plate",
    "oc-casting-kr-imersium-beam",
    "oc-casting-kr-imersium-gear-wheel",
  },
  -- kr-logistic-5 (purple belts)
  ["kr-logistic-5"] = {
    "oc-casting-kr-superior-transport-belt",
    "oc-casting-kr-superior-underground-belt",
    "oc-casting-kr-superior-splitter",
  },
  -- high-tech
  ["kr-automation"] = "oc-pulse-kr-advanced-assembling-machine",
  ["kr-fusion-energy"] = "oc-pulse-kr-empty-dt-fuel-cell",
  ["kr-matter-processing"] = "kr-matter-stabilizer",
  ["kr-planetary-teleporter"] = "kr-teleportation-gps-module",
}
oc_tech.add_tech_unlocks(recipe_tech_mapping)

local subgroup_mapping = {
  ["oc-casting-kr-imersium-plate"] = "vulcanus-processes",
  ["oc-casting-kr-imersium-beam"] = "vulcanus-processes",
  ["oc-casting-kr-imersium-gear-wheel"] = "vulcanus-processes",
}
oc_recipe.change_recipes_subgroup(subgroup_mapping)
