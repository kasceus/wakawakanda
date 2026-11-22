local mod_root = "__wakawakanda__"
local machine_name = "wakawakanda-assembling-machine-4"
local corpse_name = "assembling-machine-4-remnants"
local shift_tint = { r = 172, g = 26, b = 202, a = 255 }

local base_assembler_3 = data.raw["assembling-machine"] and data.raw["assembling-machine"]["assembling-machine-3"]
local base_remnant_3 = data.raw["corpse"] and data.raw["corpse"]["assembling-machine-3-remnants"]

local function deep_copy(orig)
  if type(orig) ~= "table" then
    return orig
  end
  local copy = {}
  for k, v in pairs(orig) do
    copy[k] = deep_copy(v)
  end
  return copy
end

-- Recursively scale sprite scale and shift and apply RGB tint to non-shadow layers
local function apply_tint_and_scale(node, tint, scale_factor)
  if type(node) ~= "table" then
    return
  end

  if node.filename then
    if scale_factor and scale_factor ~= 1 then
      if node.scale then
        node.scale = node.scale * scale_factor
      else
        node.scale = scale_factor
      end
      if node.shift then
        node.shift = {
          (node.shift[1] or node.shift.x or 0) * scale_factor,
          (node.shift[2] or node.shift.y or 0) * scale_factor,
        }
      end
    end

    if tint and not node.draw_as_shadow then
      node.tint = deep_copy(tint)
    end
  end

  for _, v in pairs(node) do
    if type(v) == "table" then
      apply_tint_and_scale(v, tint, scale_factor)
    end
  end
end

local function get_base_pipe_picture(box_index)
  if base_assembler_3 and base_assembler_3.fluid_boxes then
    local source_box = base_assembler_3.fluid_boxes[box_index] or base_assembler_3.fluid_boxes[1]
    if source_box and source_box.pipe_picture then
      local pipe_pic = deep_copy(source_box.pipe_picture)
      apply_tint_and_scale(pipe_pic, shift_tint, 2)
      return pipe_pic
    end
  end
  return nil
end

local function build_tinted_assembler_graphics()
  if base_assembler_3 and base_assembler_3.graphics_set then
    local gfx = deep_copy(base_assembler_3.graphics_set)
    apply_tint_and_scale(gfx, shift_tint, 2)
    return gfx
  end

  -- Fallback if assembling-machine-3 isn't present yet
  return {
    animation = {
      layers = {
        {
          filename = "__base__/graphics/entity/assembling-machine-3/assembling-machine-3.png",
          priority = "high",
          width = 214,
          height = 237,
          frame_count = 32,
          line_length = 8,
          shift = { 0, -0.046875 },
          scale = 1,
          tint = deep_copy(shift_tint),
        },
        {
          filename = "__base__/graphics/entity/assembling-machine-3/assembling-machine-3-shadow.png",
          priority = "high",
          width = 260,
          height = 162,
          frame_count = 32,
          line_length = 8,
          shift = { 1.75, 0.25 },
          scale = 1,
          draw_as_shadow = true,
        },
      },
    },
  }
end

local function build_tinted_remnant_animation()
  if base_remnant_3 and base_remnant_3.animation then
    local anim = deep_copy(base_remnant_3.animation)
    apply_tint_and_scale(anim, shift_tint, 2)
    return anim
  end

  return {
    filename = "__base__/graphics/entity/assembling-machine-3/remnants/assembling-machine-3-remnants.png",
    line_length = 1,
    width = 322,
    height = 286,
    frame_count = 1,
    direction_count = 1,
    shift = { 0, 0 },
    scale = 1,
    tint = deep_copy(shift_tint),
  }
end

local assembling_corpse = {
  type = "corpse",
  name = corpse_name,
  icon = "__base__/graphics/icons/assembling-machine-3.png",
  icon_size = 64,
  flags = { "placeable-neutral", "not-on-map" },
  hidden_in_factoriopedia = true,
  subgroup = "remnants",
  order = "a[remnants]-b[assembling-machine-4]",
  selection_box = { { -3.0, -3.0 }, { 3.0, 3.0 } },
  auto_setup_collision_box = true,
  tile_width = 6,
  tile_height = 6,
  selectable_in_game = false,
  time_before_removed = 60 * 60 * 15,
  time_before_shading_off = 60 * 60 * 14,
  remove_on_tile_placement = false,
  final_render_layer = "remnants",
  animation = build_tinted_remnant_animation(),
}

local assembling_entity = {
  type = "assembling-machine",
  name = machine_name,
  icon = "__base__/graphics/icons/assembling-machine-3.png",
  icon_size = 64,
  icons = {
    {
      icon = "__base__/graphics/icons/assembling-machine-3.png",
      icon_size = 64,
      tint = deep_copy(shift_tint),
    },
  },
  icon_draw_specification = {
    shift = { 0, -0.3 },
  },
  alert_icon_shift = { 0, -0.375 },
  flags = { "placeable-neutral", "placeable-player", "player-creation" },
  minable = {
    mining_time = 0.2,
    result = machine_name,
  },
  max_health = 800,
  corpse = corpse_name,
  dying_explosion = "assembling-machine-3-explosion",
  impact_category = "metal",
  resistances = {
    {
      percent = 70,
      type = "fire",
    },
  },
  damaged_trigger_effect = {
    damage_type_filters = "fire",
    entity_name = "spark-explosion",
    offset_deviation = {
      { -0.5, -0.5 },
      { 0.5, 0.5 },
    },
    offsets = {
      { 0, 1 },
    },
    type = "create-entity",
  },
  drawing_box_vertical_extension = 0.2,

  -- 6x6 footprint (-3.0 to 3.0 on both axes)
  collision_box = { { -2.7, -2.7 }, { 2.7, 2.7 } },
  selection_box = { { -3.0, -3.0 }, { 3.0, 3.0 } },

  -- Safe base categories in data.lua; expanded to all categories in data-final-fixes.lua
  crafting_categories = { "crafting", "advanced-crafting" },
  crafting_speed = 2.25,
  module_slots = 6,
  allowed_effects = { "consumption", "speed", "productivity", "pollution", "quality" },

  energy_source = {
    type = "electric",
    usage_priority = "secondary-input",
    emissions_per_minute = { pollution = 4 },
  },
  energy_usage = "500kW",
  heating_energy = "100kW",
  fast_replaceable_group = "assembling-machine",

  circuit_wire_max_distance = 9,
  circuit_connector = circuit_connector_definitions.create_vector(
    universal_connector_template,
    {
      { variation = 18, main_offset = { 2.25, 2.25 }, shadow_offset = { 2.35, 2.35 }, show_shadow = true },
      { variation = 18, main_offset = { 2.25, 2.25 }, shadow_offset = { 2.35, 2.35 }, show_shadow = true },
      { variation = 18, main_offset = { 2.25, 2.25 }, shadow_offset = { 2.35, 2.35 }, show_shadow = true },
      { variation = 18, main_offset = { 2.25, 2.25 }, shadow_offset = { 2.35, 2.35 }, show_shadow = true },
    }
  ),

  fluid_boxes_off_when_no_fluid_recipe = true,
  fluid_boxes = {
    {
      production_type = "input",
      volume = 1000,
      secondary_draw_orders = { north = -1 },
      pipe_connections = {
        { flow_direction = "input", direction = defines.direction.north, position = { -0.5, -2.5 } },
      },
      pipe_covers = pipecoverspictures(),
      pipe_picture = get_base_pipe_picture(1),
    },
    {
      production_type = "output",
      volume = 1000,
      secondary_draw_orders = { north = -1 },
      pipe_connections = {
        { flow_direction = "output", direction = defines.direction.south, position = { 0.5, 2.5 } },
      },
      pipe_covers = pipecoverspictures(),
      pipe_picture = get_base_pipe_picture(2),
    },
  },

  graphics_set = build_tinted_assembler_graphics(),

  open_sound = { filename = "__base__/sound/machine-open.ogg", volume = 0.7 },
  close_sound = { filename = "__base__/sound/machine-close.ogg", volume = 0.7 },
  working_sound = {
    fade_in_ticks = 4,
    fade_out_ticks = 20,
    sound = {
      audible_distance_modifier = 0.5,
      filename = "__base__/sound/assembling-machine-t3-1.ogg",
      volume = 0.45,
    },
  },
}

local assembling_item = {
  type = "item",
  name = machine_name,
  icon = "__base__/graphics/icons/assembling-machine-3.png",
  icon_size = 64,
  icons = {
    {
      icon = "__base__/graphics/icons/assembling-machine-3.png",
      icon_size = 64,
      tint = deep_copy(shift_tint),
    },
  },
  subgroup = "production-machine",
  order = "c[assembling-machine-4]",
  place_result = machine_name,
  stack_size = 25,
  weight = 100 * kg,
}

local assembling_recipe = {
  type = "recipe",
  name = machine_name,
  enabled = true,
  energy_required = 10,
  ingredients = {
    { type = "item", name = "assembling-machine-3", amount = 2 },
    { type = "item", name = "speed-module-2", amount = 4 },
    { type = "item", name = "processing-unit", amount = 20 },
  },
  results = {
    { type = "item", name = machine_name, amount = 1 },
  },
}

data:extend({ assembling_corpse, assembling_entity, assembling_item, assembling_recipe })