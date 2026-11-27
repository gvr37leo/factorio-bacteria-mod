
local coal_bacteria = table.deepcopy(data.raw.item["iron-bacteria"])
coal_bacteria.name = "coal-bacteria"
coal_bacteria.localised_name = {"item-name.coal-bacteria"}
coal_bacteria.localised_description = {"item-description.coal-bacteria"}
coal_bacteria.spoil_result = "coal"
coal_bacteria.icons = {
  {icon = "__paulsmod__/graphics/icons/coal-bacteria.png", icon_size = 64},
}
coal_bacteria.icon = nil
coal_bacteria.icon_size = nil

local wood_fungus = table.deepcopy(data.raw.item["iron-bacteria"])
wood_fungus.name = "wood-fungus"
wood_fungus.localised_name = {"item-name.wood-fungus"}
wood_fungus.localised_description = {"item-description.wood-fungus"}
wood_fungus.spoil_result = "spoilage"
wood_fungus.icons = {
  {icon = "__paulsmod__/graphics/icons/wood-fungus.png", icon_size = 64},
}
wood_fungus.icon = nil
wood_fungus.icon_size = nil

local stone_bacteria = table.deepcopy(data.raw.item["iron-bacteria"])
stone_bacteria.name = "stone-bacteria"
stone_bacteria.localised_name = {"item-name.stone-bacteria"}
stone_bacteria.localised_description = {"item-description.stone-bacteria"}
stone_bacteria.spoil_result = "stone"
stone_bacteria.icons = {
  {icon = "__paulsmod__/graphics/icons/stone-bacteria.png", icon_size = 64},
}
stone_bacteria.icon = nil
stone_bacteria.icon_size = nil

local bacteria_recipe_subgroup = {
  type = "item-subgroup",
  name = "paulsmod-bacterial-cultures",
  group = "intermediate-products",
  order = "zz",
}

local coal_bacteria_recipe = {
  type = "recipe",
  name = "coal-bacteria",
  localised_name = {"recipe-name.coal-bacteria"},
  icons = {
    {icon = "__paulsmod__/graphics/icons/coal-bacteria.png", icon_size = 64},
  },
  subgroup = "paulsmod-bacterial-cultures",
  categories = {"organic"},
  enabled = true,
  energy_required = 4,
  surface_conditions = {
    {property = "pressure", min = 4000, max = 4000},
  },
  ingredients = {
    {type = "item", name = "coal-bacteria", amount = 1},
    {type = "item", name = "bioflux", amount = 1},
  },
  results = {
    {type = "item", name = "coal-bacteria", amount = 4},
  },
  allow_productivity = true
}

local coal_bacteria_cultivation_recipe = {
  type = "recipe",
  name = "coal-bacteria-cultivation",
  localised_name = {"recipe-name.coal-bacteria-cultivation"},
  icons = {
    {icon = "__paulsmod__/graphics/icons/coal-bacteria.png", icon_size = 64},
  },
  subgroup = "paulsmod-bacterial-cultures",
  categories = {"organic"},
  enabled = true,
  energy_required = 1,
  surface_conditions = {
    {property = "pressure", min = 2000, max = 2000},
  },
  ingredients = {
    {type = "item", name = "tungsten-ore", amount = 20},
    {type = "item", name = "jelly", amount = 6},
  },
  results = {
    {type = "item", name = "coal-bacteria", amount = 1, independent_probability = 0.1},
    {type = "item", name = "spoilage", amount = 4},
  },
  allow_productivity = true
}

local wood_fungus_kickstart_recipe = {
  type = "recipe",
  name = "wood-fungus-kickstart",
  localised_name = {"recipe-name.wood-fungus-kickstart"},
  icons = {
    {icon = "__paulsmod__/graphics/icons/wood-fungus.png", icon_size = 64},
  },
  subgroup = "paulsmod-bacterial-cultures",
  categories = {"organic"},
  enabled = true,
  energy_required = 1,
  surface_conditions = {
    {property = "pressure", min = 2000, max = 2000},
  },
  ingredients = {
    {type = "item", name = "wood", amount = 1},
    {type = "item", name = "jelly", amount = 6},
  },
  results = {
    {type = "item", name = "wood-fungus", amount = 1, independent_probability = 0.1},
    {type = "item", name = "spoilage", amount = 4},
  },
  allow_productivity = true
}

local wood_fungus_cultivation_recipe = {
  type = "recipe",
  name = "wood-fungus-cultivation",
  localised_name = {"recipe-name.wood-fungus"},
  icons = {
    {icon = "__paulsmod__/graphics/icons/wood-fungus.png", icon_size = 64},
  },
  subgroup = "paulsmod-bacterial-cultures",
  categories = {"organic"},
  enabled = true,
  energy_required = 4,
  surface_conditions = {
    {property = "pressure", min = 1000, max = 2000},
  },
  ingredients = {
    {type = "item", name = "wood-fungus", amount = 1},
    {type = "item", name = "wood", amount = 4},
  },
  results = {
    {type = "item", name = "wood-fungus", amount = 4},
  },
  allow_productivity = true
}

local stone_bacteria_kickstart_recipe = {
  type = "recipe",
  name = "stone-bacteria-kickstart",
  localised_name = {"recipe-name.stone-bacteria-kickstart"},
  icons = {
    {icon = "__paulsmod__/graphics/icons/stone-bacteria.png", icon_size = 64},
  },
  subgroup = "paulsmod-bacterial-cultures",
  categories = {"organic"},
  enabled = true,
  energy_required = 1,
  surface_conditions = {
    {property = "pressure", min = 2000, max = 2000},
  },
  ingredients = {
    {type = "item", name = "holmium-ore", amount = 20},
    {type = "item", name = "yumako-mash", amount = 6},
  },
  results = {
    {type = "item", name = "stone-bacteria", amount = 1, independent_probability = 0.1},
    {type = "item", name = "spoilage", amount = 2},
  },
  allow_productivity = true
}

local stone_bacteria_cultivation_recipe = {
  type = "recipe",
  name = "stone-bacteria",
  localised_name = {"recipe-name.stone-bacteria"},
  icons = {
    {icon = "__paulsmod__/graphics/icons/stone-bacteria.png", icon_size = 64},
  },
  categories = {"electromagnetics"},
  enabled = true,
  energy_required = 4,
  ingredients = {
    {type = "item", name = "stone-bacteria", amount = 1},
    {type = "fluid", name = "holmium-solution", amount = 1},
  },
  results = {
    {type = "item", name = "stone-bacteria", amount = 4},
  },
  allow_productivity = true
}

local iron_bacteria_aquilo_cultivation_recipe = {
  type = "recipe",
  name = "iron-bacteria-cultivation-aquilo",
  localised_name = {"recipe-name.iron-bacteria-cultivation-aquilo"},
  icons = {
    {icon = "__space-age__/graphics/icons/iron-bacteria-cultivation.png", icon_size = 64},
  },
  subgroup = "paulsmod-bacterial-cultures",
  categories = {"organic"},
  enabled = true,
  energy_required = 4,
  surface_conditions = {
    {property = "pressure", min = 300, max = 300},
  },
  ingredients = {
    {type = "item", name = "iron-bacteria", amount = 1},
    {type = "fluid", name = "lithium-brine", amount = 1},
  },
  results = {
    {type = "item", name = "iron-bacteria", amount = 4},
  },
  allow_productivity = true
}

data:extend({
  bacteria_recipe_subgroup,
  coal_bacteria,
  wood_fungus,
  stone_bacteria,
  coal_bacteria_recipe,
  coal_bacteria_cultivation_recipe,
  wood_fungus_kickstart_recipe,
  wood_fungus_cultivation_recipe,
  stone_bacteria_kickstart_recipe,
  stone_bacteria_cultivation_recipe,
  iron_bacteria_aquilo_cultivation_recipe,
})