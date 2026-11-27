
local coal_bacteria = table.deepcopy(data.raw.item["iron-bacteria"])
coal_bacteria.name = "coal-bacteria"
coal_bacteria.localised_name = {"item-name.coal-bacteria"}
coal_bacteria.localised_description = {"item-description.coal-bacteria"}
coal_bacteria.spoil_result = "coal"
coal_bacteria.icons = {
  {icon = "__Gleba-more-bacteria__/graphics/icons/coal-bact-64.png", icon_size = 64},
}
coal_bacteria.pictures = {
  {size = 64, filename = "__Gleba-more-bacteria__/graphics/icons/coal-bact-64.png", scale = 0.5},
}
coal_bacteria.icon = nil
coal_bacteria.icon_size = nil

local wood_fungus = table.deepcopy(data.raw.item["iron-bacteria"])
wood_fungus.name = "wood-fungus"
wood_fungus.localised_name = {"item-name.wood-fungus"}
wood_fungus.localised_description = {"item-description.wood-fungus"}
wood_fungus.spoil_result = "spoilage"
wood_fungus.icons = {
  {icon = "__Gleba-more-bacteria__/graphics/icons/wood-fungus-64.png", icon_size = 64},
}
wood_fungus.pictures = {
  {size = 64, filename = "__Gleba-more-bacteria__/graphics/icons/wood-fungus-64.png", scale = 0.5},
}
wood_fungus.icon = nil
wood_fungus.icon_size = nil

local stone_bacteria = table.deepcopy(data.raw.item["iron-bacteria"])
stone_bacteria.name = "stone-bacteria"
stone_bacteria.localised_name = {"item-name.stone-bacteria"}
stone_bacteria.localised_description = {"item-description.stone-bacteria"}
stone_bacteria.spoil_result = "stone"
stone_bacteria.icons = {
  {icon = "__Gleba-more-bacteria__/graphics/icons/stone-bact-64.png", icon_size = 64},
}
stone_bacteria.pictures = {
  {size = 64, filename = "__Gleba-more-bacteria__/graphics/icons/stone-bact-64.png", scale = 0.5},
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
    {icon = "__Gleba-more-bacteria__/graphics/icons/coal-bact-64.png", icon_size = 64},
  },
  subgroup = "paulsmod-bacterial-cultures",
  categories = {"organic","crafting-with-fluid"},
  enabled = false,
  energy_required = 1,
  surface_conditions = {
    {property = "pressure", min = 2000, max = 2000},
  },
    ingredients = {
    {type = "item", name = "tungsten-ore", amount = 20},
    {type = "item", name = "jelly", amount = 6},
    {type = "fluid", name = "sulfuric-acid", amount = 1},
  },
  results = {
    {type = "item", name = "coal-bacteria", amount = 1, independent_probability = 0.1,reset_freshness_on_craft = true,},
    {type = "item", name = "spoilage", amount = 4},
  },
  order="aa",
  allow_productivity = true
}

local coal_bacteria_cultivation_recipe = {
  type = "recipe",
  name = "coal-bacteria-cultivation",
  localised_name = {"recipe-name.coal-bacteria-cultivation"},
  icons = {
    {icon = "__Gleba-more-bacteria__/graphics/icons/arrow64.png", icon_size = 64},
    {icon = "__Gleba-more-bacteria__/graphics/icons/coal-bact-64.png", icon_size = 64},
  },
  subgroup = "paulsmod-bacterial-cultures",
  categories = {"organic"},
  enabled = false,
  energy_required = 4,
  surface_conditions = {
    {property = "pressure", min = 4000, max = 4000},
  },
  ingredients = {
    {type = "item", name = "coal-bacteria", amount = 1},
    {type = "item", name = "bioflux", amount = 1},
    {type = "fluid", name = "sulfuric-acid", amount = 5},
  },
  results = {
    {type = "item", name = "coal-bacteria", amount = 4,reset_freshness_on_craft = true,},
  },
  order="bb",
  allow_productivity = true
}

local wood_fungus_kickstart_recipe = {
  type = "recipe",
  name = "wood-fungus-kickstart",
  localised_name = {"recipe-name.wood-fungus-kickstart"},
  icons = {
    {icon = "__Gleba-more-bacteria__/graphics/icons/wood-fungus-64.png", icon_size = 64},
  },
  subgroup = "paulsmod-bacterial-cultures",
  categories = {"organic","crafting"},
  enabled = false,
  energy_required = 1,
  surface_conditions = {
    {property = "pressure", min = 2000, max = 2000},
  },
  ingredients = {
    {type = "item", name = "wood", amount = 1},
    {type = "item", name = "jelly", amount = 6},
  },
  results = {
    {type = "item", name = "wood-fungus", amount = 1, independent_probability = 0.1,reset_freshness_on_craft = true,},
    {type = "item", name = "spoilage", amount = 4},
  },
  order="cc",
  allow_productivity = true
}

local wood_fungus_cultivation_recipe = {
  type = "recipe",
  name = "wood-fungus-cultivation",
  localised_name = {"recipe-name.wood-fungus"},
  icons = {
    {icon = "__Gleba-more-bacteria__/graphics/icons/arrow64.png", icon_size = 64},
    {icon = "__Gleba-more-bacteria__/graphics/icons/wood-fungus-64.png", icon_size = 64,scale = 0.45, shift = {0, 0},},
  },
  subgroup = "paulsmod-bacterial-cultures",
  categories = {"organic"},
  enabled = false,
  energy_required = 4,
  surface_conditions = {
    {property = "pressure", min = 1000, max = 2000},
  },
  ingredients = {
    {type = "item", name = "wood-fungus", amount = 1},
    {type = "item", name = "wood", amount = 4},
  },
  results = {
    {type = "item", name = "wood-fungus", amount = 4,reset_freshness_on_craft = true,},
  },
  order="dd",
  allow_productivity = true
}

local stone_bacteria_kickstart_recipe = {
  type = "recipe",
  name = "stone-bacteria-kickstart",
  localised_name = {"recipe-name.stone-bacteria-kickstart"},
  icons = {
    {icon = "__Gleba-more-bacteria__/graphics/icons/stone-bact-64.png", icon_size = 64},
  },
  subgroup = "paulsmod-bacterial-cultures",
  categories = {"organic","crafting"},
  enabled = false,
  energy_required = 1,
  surface_conditions = {
    {property = "pressure", min = 2000, max = 2000},
  },
  ingredients = {
    {type = "item", name = "holmium-ore", amount = 20},
    {type = "item", name = "yumako-mash", amount = 6},
  },
  results = {
    {type = "item", name = "stone-bacteria", amount = 1, independent_probability = 0.1,reset_freshness_on_craft = true,},
    {type = "item", name = "spoilage", amount = 2},
  },
  order="ee",
  allow_productivity = true
}

local stone_bacteria_cultivation_recipe = {
  type = "recipe",
  name = "stone-bacteria",
  localised_name = {"recipe-name.stone-bacteria"},
  icons = {
    {icon = "__Gleba-more-bacteria__/graphics/icons/arrow64.png", icon_size = 64},
    {icon = "__Gleba-more-bacteria__/graphics/icons/stone-bact-64.png", icon_size = 64},
  },
  categories = {"electromagnetics"},
  enabled = false,
  energy_required = 4,
  ingredients = {
    {type = "item", name = "stone-bacteria", amount = 1},
    {type = "fluid", name = "holmium-solution", amount = 1},
  },
  results = {
    {type = "item", name = "stone-bacteria", amount = 4,reset_freshness_on_craft = true,},
  },
  allow_productivity = true,
  order="ff"

}

local iron_bacteria_aquilo_cultivation_recipe = {
  type = "recipe",
  name = "iron-bacteria-cultivation-aquilo",
  localised_name = {"recipe-name.iron-bacteria-cultivation-aquilo"},
  icons = {
    {icon = "__space-age__/graphics/icons/aquilo.png", icon_size = 64,},
    {icon = "__space-age__/graphics/icons/iron-bacteria-cultivation.png", icon_size = 64,
        scale = 0.45, shift = {0, 0},
    },
  },
  subgroup = "paulsmod-bacterial-cultures",
  categories = {"organic"},
  enabled = false,
  energy_required = 4,
  surface_conditions = {
    {property = "pressure", min = 300, max = 300},
  },
  ingredients = {
    {type = "item", name = "iron-bacteria", amount = 1},
    {type = "fluid", name = "lithium-brine", amount = 10},
  },
  results = {
    {type = "item", name = "iron-bacteria", amount = 4,reset_freshness_on_craft = true,},
  },
  allow_productivity = true,
  order="gg",
}

local extremophiles_technology = {
  type = "technology",
  name = "paulsmod-extremophiles",
  icon = "__space-age__/graphics/technology/bacteria-cultivation.png",
  icon_size = 256,
  effects = {
    {type = "unlock-recipe", recipe = "iron-bacteria-cultivation-aquilo"},
  },
  prerequisites = {"cryogenic-science-pack"},
  unit = {
    count = 3000,
    ingredients = {
      {"automation-science-pack", 1},
      {"logistic-science-pack", 1},
      {"chemical-science-pack", 1},
      {"production-science-pack", 1},
      {"utility-science-pack", 1},
      {"space-science-pack", 1},
      {"agricultural-science-pack", 1},
      {"cryogenic-science-pack", 1},
    },
    time = 60,
  },
}

local wood_fungus_cultivation_technology = {
  type = "technology",
  name = "paulsmod-wood-fungus-cultivation",
  icon = "__Gleba-more-bacteria__/graphics/icons/Fungus.png",
  icon_size = 512,
  effects = {
    {type = "unlock-recipe", recipe = "wood-fungus-kickstart"},
    {type = "unlock-recipe", recipe = "wood-fungus-cultivation"},
  },
  prerequisites = {"tree-seeding"},
  unit = {
    count = 2000,
    ingredients = {
      {"automation-science-pack", 1},
      {"logistic-science-pack", 1},
      {"chemical-science-pack", 1},
      {"space-science-pack", 1},
      {"agricultural-science-pack", 1},
    },
    time = 60,
  },
}

local coal_bacteria_cultivation_technology = {
  type = "technology",
  name = "paulsmod-coal-bacteria-cultivation",
  icon = "__Gleba-more-bacteria__/graphics/icons/coal-bact2.png",
  icon_size = 506,
  effects = {
    {type = "unlock-recipe", recipe = "coal-bacteria"},
    {type = "unlock-recipe", recipe = "coal-bacteria-cultivation"},
  },
  prerequisites = {"agricultural-science-pack", "metallurgic-science-pack"},
  unit = {
    count = 2000,
    ingredients = {
      {"automation-science-pack", 1},
      {"logistic-science-pack", 1},
      {"chemical-science-pack", 1},
      {"space-science-pack", 1},
      {"agricultural-science-pack", 1},
      {"metallurgic-science-pack", 1},
    },
    time = 60,
  },
}

local stone_bacteria_cultivation_technology = {
  type = "technology",
  name = "paulsmod-stone-bacteria-cultivation",
  icon = "__Gleba-more-bacteria__/graphics/icons/stone-bact2.png",
  icon_size = 506,
  effects = {
    {type = "unlock-recipe", recipe = "stone-bacteria-kickstart"},
    {type = "unlock-recipe", recipe = "stone-bacteria"},
  },
  prerequisites = {"agricultural-science-pack", "electromagnetic-science-pack"},
  unit = {
    count = 2000,
    ingredients = {
      {"automation-science-pack", 1},
      {"logistic-science-pack", 1},
      {"chemical-science-pack", 1},
      {"space-science-pack", 1},
      {"agricultural-science-pack", 1},
      {"electromagnetic-science-pack", 1},
    },
    time = 60,
  },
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
  extremophiles_technology,
  wood_fungus_cultivation_technology,
  coal_bacteria_cultivation_technology,
  stone_bacteria_cultivation_technology,
})