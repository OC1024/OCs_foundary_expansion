local generator_api = require("__OCs_base_assets__.prototypes.utils.api")
local oc_recipe = require("__OCs_base_assets__.prototypes.utils.oc_recipe")

-- custom base recipes
data:extend({
  { -- forging-lithium-plate
    type = "recipe",
    name = "forging-lithium-plate",
    icons = {
      {
        icon = "__space-age__/graphics/icons/lithium-plate.png",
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
    categories = { "metallurgy" },
    enabled = false,
    hide_from_player_crafting = true,
    energy_required = 6.4,
    ingredients = {
      { type = "item", name = "lithium", amount = 1 },
    },
    results = {
      { type = "item", name = "lithium-plate", amount = 1 }
    },
    allow_productivity = true,
  },
  { -- freezing-water to ice
    type = "recipe",
    name = "freezing-water",
    icons = {
      {
        icon = "__space-age__/graphics/icons/ice.png",
        icon_size = 64,
        icon_mipmaps = 4,
      },
      {
        icon = "__space-age__/graphics/icons/cryogenic-plant.png",
        icon_size = 64,
        icon_mipmaps = 4,
        scale = 0.25,
        shift = { -8, 8 },
      }
    },
    categories = { "cryogenics" },
    subgroup = "fluid-recipes",
    order = "d[other-chemistry]-d[water-freezing]",
    enabled = false, -- either free or with "cryogenic-plant"
    hide_from_player_crafting = true,
    energy_required = 1,
    ingredients = {
      { type = "fluid", name = "water", amount = 20 },
      -- { tpye = "fluid", name = "fluoroketone-cold", amount = 10},
    },
    results = {
      { type = "item", name = "ice", amount = 1 },
      -- { tpye = "fluid", name = "fluoroketone-hot", amount = 10, ignored_by_stats = 10 },
    },
    allow_productivity = false,
    allow_decomposition = false,
    auto_recycle = false,
  },
  --[[
  { -- LDS space platform
    type = "recipe",
    name = "lds-space-platform-foundation",
    categories = { "metallurgy", "crafting-with-fluid" },
    subgroup = "space-related",
    order = "a[space-platform-foundation]-b[lds]",
    icons = {
      {
        icon = "__space-age__/graphics/icons/space-platform-foundation.png",
        icon_size = 64,
        icon_mipmaps = 4,
      },
      {
        icon = "__base__/graphics/icons/low-density-structure.png",
        icon_size = 64,
        icon_mipmaps = 4,
        scale = 0.25,
        shift = { 8, 8 },
      }
    },
    enabled = false,
    energy_required = 20,
    ingredients = {
      { type = "item", name = "low-density-structure", amount = 1 }, -- 1lds = 2steel-plate + 5plastic-bar + 20copper-plate
      { type = "item", name = "steel-plate",           amount = 20 },
    },
    results = {
      { type = "item", name = "space-platform-foundation", amount = 2 } -- 1spf = 20copper-cable + 20steel-plate
    },
    allow_productivity = false,
    allow_decomposition = false,
    auto_recycle = false,
  },
  --]]
  { -- LDS+tungsten space platform foundation
    type = "recipe",
    name = "tungsten-space-platform-foundation",
    categories = { "crafting-with-fluid", "metallurgy" },
    subgroup = "space-platform",
    order = "a[space-platform-foundation]-c[tungsten]",
    icons = {
      {
        icon = "__space-age__/graphics/icons/space-platform-foundation.png",
        icon_size = 64,
        icon_mipmaps = 4,
      },
      {
        icon = "__OCs_base_assets__/graphics/icons/overlayer-recipe-tungsten-plate-shifted.png",
        icon_size = 64,
        icon_mipmaps = 4,
      }
    },
    enabled = false,
    energy_required = 20,
    ingredients = {
      { type = "item", name = "low-density-structure", amount = 1 },
      { type = "item", name = "tungsten-plate",        amount = 10 },
    },
    results = {
      { type = "item", name = "space-platform-foundation", amount = 2 }
    },
    allow_productivity = false,
    allow_decomposition = false,
    auto_recycle = false,
    -- show_amount_in_title = false,
  },
  --[[--automatically generated: normal SPF
  { -- casting normal space platform foundation
    type = "recipe",
    name = "oc-casting-space-platform-foundation",
    categories = { "metallurgy" },
    -- subgroup = "space-related",
    -- order = "a[space-platform-foundation]-c[tungsten]",
    icons = {
      {
        icon = "__space-age__/graphics/icons/space-platform-foundation.png",
        icon_size = 64,
        icon_mipmaps = 4,
      },
      {
        icon = "__OCs_base_assets__/graphics/icons/overlayer-recipe-molten-copper-shifted.png",
        icon_size = 64,
        icon_mipmaps = 4,
      },
      {
        icon = "__OCs_base_assets__/graphics/icons/overlayer-recipe-molten-iron.png",
        icon_size = 64,
        icon_mipmaps = 4,
      }
    },
    enabled = false,
    energy_required = 20,
    ingredients = {
      { type = "fluid", name = "molten-iron",   amount = 600 },
      { type = "fluid", name = "molten-copper", amount = 100 },
    },
    results = {
      { type = "item", name = "space-platform-foundation", amount = 1 }
    },
    allow_decomposition = false,
    allow_productivity = false,
    auto_recycle = false,
  },
  -- ]]
})

-- buildings
data:extend({
  { -- advanced-foundry"
    type = "recipe",
    name = "advanced-foundry",
    categories = { "metallurgy" },
    group = "production",
    subgroup = "smelting-machine",
    order = "d[foundry]-a",
    -- order = "z-c",
    icon = "__OCs_foundary_expansion__/graphics/icons/advanced-foundry-icon.png",
    icon_size = 64, -- icon_mipmaps = 4
    enabled = false,
    energy_required = 30,
    surface_conditions = { -- Vulcanus only
      {
        property = "pressure",
        min = 4000,
        max = 4000
      }
    },
    ingredients = {
      { type = "fluid", name = "molten-iron",      amount = 300 },
      { type = "item",  name = "refined-concrete", amount = 20 },
      { type = "item",  name = "advanced-circuit", amount = 40 },
      { type = "item",  name = "tungsten-plate",   amount = 25 },
      { type = "item",  name = "foundry",          amount = 1 },
    },
    results = {
      { type = "item", name = "advanced-foundry", amount = 1 }
    },
    allow_productivity = false,
    allow_decomposition = true,
  },
})

-- add crafting categories to allow foundry, EM-plant or whatever
local category_mapping = {
  -- energy and fluid handling
  ["pump"] = { "metallurgy" },
  ["offshore-pump"] = { "metallurgy" },
  ["storage-tank"] = { "metallurgy" },
  ["steam-engine"] = { "metallurgy" },
  ["steam-turbine"] = { "metallurgy" },
  ["heat-pipe"] = { "metallurgy" },
  ["heat-exchanger"] = { "metallurgy" },
  -- mining
  ["burner-mining-drill"] = { "metallurgy" },
  ["electric-mining-drill"] = { "metallurgy" }, -- or {"electromagnetics"}
  ["recycler"] = { "electromagnetics" },
  -- production buildings
  ["assembling-machine-1"] = { "electromagnetics" },
  ["assembling-machine-2"] = { "electromagnetics" },
  ["assembling-machine-3"] = { "electromagnetics" },

  -- intermediates
  ["engine-unit"] = { "metallurgy" },                -- non-electric engine. no handcrafting
  ["electric-engine-unit"] = { "electromagnetics" }, -- electric engine
  ["lithium-plate"] = { "metallurgy", "smelting" },
  ["battery"] = { "electromagnetics" },              -- cheesy such that accumulators can be directly crafted in EMplant, too
  ["holmium-solution"] = { "organic" },              -- buffs Fulgora bottleneck with Gleba tech
  ["lubricant"] = { "organic" },
  -- logistics - robots
  ["roboport"] = { "electromagnetics" },
  ["flying-robot-frame"] = { "electromagnetics" },
  ["logistic-robot"] = { "electromagnetics" },
  ["construction-robot"] = { "electromagnetics" },
  -- logistics - chests
  ["iron-chest"] = { "metallurgy" },
  ["steel-chest"] = { "metallurgy" },
  ["requester-chest"] = { "electromagnetics" },
  ["active-provider-chest"] = { "electromagnetics" },
  ["passive-provider-chest"] = { "electromagnetics" },
  ["storage-chest"] = { "electromagnetics" },
  ["buffer-chest"] = { "electromagnetics" },
  -- logistics - inserters
  ["burner-inserter"] = { "electromagnetics" },
  ["inserter"] = { "electromagnetics" },
  ["long-handed-inserter"] = { "electromagnetics" },
  ["fast-inserter"] = { "electromagnetics" },
  ["bulk-inserter"] = { "electromagnetics" },
  ["stack-inserter"] = { "electromagnetics" },
  -- logistics - combinators
  ["small-lamp"] = { "electromagnetics" },
  ["arithmetic-combinator"] = { "electromagnetics" },
  ["decider-combinator"] = { "electromagnetics" },
  ["selector-combinator"] = { "electromagnetics" },
  ["constant-combinator"] = { "electromagnetics" },
  ["power-switch"] = { "electromagnetics" },
  ["programmable-speaker"] = { "electromagnetics" },
  ["display-panel"] = { "electromagnetics" },
  -- switchbutton mod
  ["switchbutton"] = { "electromagnetics" },
  ["switchbutton2"] = { "electromagnetics" },
  -- logistics others
  -- ["foundation"] = {"metallurgy"}, -- to cheaty? I rather want them to use my other recipe

  -- Space
  -- ["space-platform-foundation"] = { "metallurgy" }, -- just use the casting recipe
  -- ["tungsten-space-platform"] = { "metallurgy"}, -- just use the casting recipe
  ["space-platform-hub"] = { "electromagnetics" },
  ["cargo-bay"] = { "electromagnetics" },
  ["landing-pad-unloading-bay"] = { "electromagnetics" },
  ["asteroid-collector"] = { "electromagnetics" },
  ["crusher"] = { "electromagnetics" },
  ["thruster"] = { "electromagnetics" },
}
if mods["OCs_stone_casting"] then
  category_mapping["electric-furnace"] = { "metallurgy" } -- since the other furnaces are also metallurgy, introduced by [OCs lava casting]
end
oc_recipe.add_crafting_categories(category_mapping)

-- create new recipes for foundry, EMplant, etc.
local new_recipes_dict = {
  ["lab"] = "electromagnetics",
  -- production
  ["pumpjack"] = "metallurgy",
  ["assembling-machine-1"] = "electromagnetics",
  ["assembling-machine-2"] = "electromagnetics",
  ["assembling-machine-3"] = "electromagnetics",
  -- basic transporotation
  ["transport-belt"] = "metallurgy",
  ["underground-belt"] = "metallurgy",
  ["splitter"] = "metallurgy",
  ["fast-transport-belt"] = "metallurgy",
  ["fast-underground-belt"] = "metallurgy",
  ["fast-splitter"] = "metallurgy",
  ["express-transport-belt"] = "metallurgy",
  ["express-splitter"] = "metallurgy",
  ["express-underground-belt"] = "metallurgy",
  ["turbo-transport-belt"] = "metallurgy",
  ["turbo-splitter"] = "metallurgy",
  ["turbo-underground-belt"] = "metallurgy",
  -- fluid handling
  ["offshore-pump"] = "metallurgy",
  ["pump"] = "metallurgy",
  ["storage-tank"] = "metallurgy",
  ["barrel"] = "metallurgy",
  ["pipe-to-ground"] = "metallurgy",
  -- heating and power
  ["heating-tower"] = "metallurgy",
  ["steam-engine"] = "metallurgy",
  ["heat-exchanger"] = "metallurgy",
  ["heat-pipe"] = "metallurgy",
  ["steam-turbine"] = "metallurgy",
  ["boiler"] = "metallurgy",
  -- energy distribution
  ["small-electric-pole"] = "electromagnetics",
  ["medium-electric-pole"] = "electromagnetics",
  ["big-electric-pole"] = "electromagnetics",
  ["substation"] = "electromagnetics",
  ["solar-panel"] = "electromagnetics",
  ["accumulator"] = "electromagnetics",
  -- logistics - combinators
  ["small-lamp"] = "electromagnetics",
  ["arithmetic-combinator"] = "electromagnetics",
  ["decider-combinator"] = "electromagnetics",
  ["selector-combinator"] = "electromagnetics",
  ["constant-combinator"] = "electromagnetics",
  ["power-switch"] = "electromagnetics",
  ["programmable-speaker"] = "electromagnetics",
  ["display-panel"] = "electromagnetics",
  -- item storage
  ["iron-chest"] = "metallurgy",
  ["steel-chest"] = "metallurgy",

  -- intermediates
  ["engine-unit"] = "metallurgy",
  ["electric-engine-unit"] = "electromagnetics",
  -- space related
  ["space-platform-foundation"] = "metallurgy",
  -- ["lds-space-platform-foundation"] = "metallurgy", -- less useful than I thought
  ["tungsten-space-platform-foundation"] = "metallurgy",

  -- vehicles
  ["locomotive"] = "metallurgy",
  ["cargo-wagon"] = "metallurgy",
  ["fluid-wagon"] = "metallurgy",

  -- Space -- less useful than I thought
  -- ["space-platform-hub"] = "metallurgy",
  -- ["cargo-bay"] = "electromagnetics",
  -- ["asteroid-collector"] = "electromagnetics",
}
if mods["OCs_stone_casting"] then
  new_recipes_dict["burner-mining-drill"] = "metallurgy"
  new_recipes_dict["electric-mining-drill"] = "metallurgy"
  new_recipes_dict["electric-furnace"] = "metallurgy"
end
generator_api.batch_generator(new_recipes_dict)
