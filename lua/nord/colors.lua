local colors = {}

---@class Nord.Palette.PolarNight
---@field origin string nord 0
---@field bright string nord 1
---@field brighter string nord 2
---@field brightest string  nord 3
---@field light string out of palette

---@class Nord.Palette.SnowStorm
---@field origin string  nord 4
---@field brighter string nord 5
---@field brightest string  nord 6

---@class Nord.Palette.Frost
---@field polar_water string nord 7
---@field ice string nord 8
---@field artic_water string nord 9
---@field artic_ocean string nord 10

---@class Nord.Palette.Aurora
---@field red string nord 11
---@field orange string nord 12
---@field yellow string nord 13
---@field green string nord 14
---@field purple string nord 15

---@class Nord.Palette
---@field polar_night Nord.Palette.PolarNight
---@field snow_storm Nord.Palette.SnowStorm
---@field frost Nord.Palette.Frost
---@field aurora Nord.Palette.Aurora
---@field none string

---@type table<string, Nord.Palette>
colors.themes = {
  nord = {
    polar_night = {
      origin = "#2E3440", -- nord0
      bright = "#3B4252", -- nord1
      brighter = "#434C5E", -- nord2
      brightest = "#4C566A", -- nord3
      light = "#616E88", -- out of palette
    },
    snow_storm = {
      origin = "#D8DEE9", -- nord4
      brighter = "#E5E9F0", -- nord5
      brightest = "#ECEFF4", -- nord6
    },
    frost = {
      polar_water = "#8FBCBB", -- nord7
      ice = "#88C0D0", -- nord8
      artic_water = "#81A1C1", -- nord9
      artic_ocean = "#5E81AC", -- nord10
    },
    aurora = {
      red = "#BF616A", -- nord11
      orange = "#D08770", -- nord12
      yellow = "#EBCB8B", -- nord13
      green = "#A3BE8C", -- nord14
      purple = "#B48EAD", -- nord15
    },
    none = "NONE",
  },

  -- Mount Fuji at dusk over a still lake: cold slate shores and water,
  -- grey-blue mist, snow-capped peak and faint, muted town lights.
  fuji = {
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
  },
}

---Active palette. This table is shared by every highlight module, so it is
---updated in place when a theme is selected.
---@type Nord.Palette
colors.palette = {}

---Select the theme used to fill `colors.palette`.
---@param name string theme name, a key of `colors.themes`
function colors.use(name)
  local theme = colors.themes[name]
  if not theme then
    error(string.format("nord.nvim: unknown theme '%s'", tostring(name)))
  end

  for key in pairs(colors.palette) do
    colors.palette[key] = nil
  end
  for key, value in pairs(vim.deepcopy(theme)) do
    colors.palette[key] = value
  end

  colors.theme = name
  colors.default_bg = theme.polar_night.origin
end

function colors.daltonize(severity)
  local daltonize = require("nord.utils.colorblind").daltonize

  for _, color in pairs(colors.palette) do
    if type(color) == "table" then
      for sub_group, sub_color in pairs(color) do
        color[sub_group] = daltonize(sub_color, severity)
      end
    end
  end
end

colors.use("nord")

return colors
