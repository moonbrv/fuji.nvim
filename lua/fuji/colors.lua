local colors = {}

---@class Fuji.Palette.PolarNight
---@field origin string
---@field bright string
---@field brighter string
---@field brightest string
---@field light string

---@class Fuji.Palette.SnowStorm
---@field origin string
---@field brighter string
---@field brightest string

---@class Fuji.Palette.Frost
---@field polar_water string
---@field ice string
---@field artic_water string
---@field artic_ocean string

---@class Fuji.Palette.Aurora
---@field red string
---@field orange string
---@field yellow string
---@field green string
---@field purple string

---@class Fuji.Palette
---@field polar_night Fuji.Palette.PolarNight
---@field snow_storm Fuji.Palette.SnowStorm
---@field frost Fuji.Palette.Frost
---@field aurora Fuji.Palette.Aurora
---@field none string

-- Mount Fuji at dusk over a still lake: cold slate shores and water,
-- grey-blue mist, snow-capped peak and faint, muted town lights.
---@type Fuji.Palette
local defaults = {
  polar_night = {
    origin = "#1E2329", -- dark lake water
    bright = "#262C33", -- mountain body
    brighter = "#2F363E", -- far ridge
    brightest = "#424B55", -- snow shadow
    light = "#6B7785", -- overcast sky
  },
  snow_storm = {
    origin = "#C8D0D8", -- mist at the horizon
    brighter = "#D9E0E6", -- lit clouds
    brightest = "#E8EDF1", -- snow peak
  },
  frost = {
    polar_water = "#9FB6C3", -- grey-blue mist
    ice = "#A3C0D4", -- cold snow light
    artic_water = "#8AA2B6", -- distant mountains
    artic_ocean = "#67809A", -- lake depth
  },
  aurora = {
    red = "#BE7A76", -- light reflection on water
    orange = "#CF9F7A", -- town lights
    yellow = "#DCC79E", -- pale horizon
    green = "#A3B5A0", -- misty forested hills
    purple = "#A9A3BC", -- dusk clouds
  },
  none = "NONE",
}

---Active palette. This table is shared by every highlight module, so it is
---refilled in place on each load.
---@type Fuji.Palette
colors.palette = {}
colors.default_bg = defaults.polar_night.origin

---Reset `colors.palette` to the default fuji colors.
function colors.reset()
  for key in pairs(colors.palette) do
    colors.palette[key] = nil
  end
  for key, value in pairs(vim.deepcopy(defaults)) do
    colors.palette[key] = value
  end
end

function colors.daltonize(severity)
  local daltonize = require("fuji.utils.colorblind").daltonize

  for _, color in pairs(colors.palette) do
    if type(color) == "table" then
      for sub_group, sub_color in pairs(color) do
        color[sub_group] = daltonize(sub_color, severity)
      end
    end
  end
end

colors.reset()

return colors
