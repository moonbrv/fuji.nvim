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

---@alias Fuji.Variant "default"|"earth"|"moss"|"wisteria"

---Every variant keeps the lightness steps and the low saturation of the
---default palette and mostly shifts the hue, so they all stay equally calm.
---@type table<Fuji.Variant, Fuji.Palette>
colors.variants = {
  -- Mount Fuji at dusk over a still lake: cold slate shores and water,
  -- grey-blue mist, snow-capped peak and faint, muted town lights.
  default = {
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

  -- The volcanic slopes in late summer, once the snow is gone: brown soil,
  -- cedar bark, dry grass and pale ash.
  earth = {
    polar_night = {
      origin = "#28201B", -- damp volcanic soil
      bright = "#322923", -- trail in the shade
      brighter = "#3E332C", -- lava rock
      brightest = "#55483E", -- loose gravel
      light = "#847365", -- dust on the path
    },
    snow_storm = {
      origin = "#D7CEC1", -- pale ash
      brighter = "#E5DED5", -- hazy daylight
      brightest = "#F0ECE5", -- last patch of snow
    },
    frost = {
      polar_water = "#C0AFA5", -- cold ash
      ice = "#D3B697", -- dry grass
      artic_water = "#B9967E", -- cedar bark
      artic_ocean = "#99745F", -- wet clay
    },
    aurora = {
      red = "#BE7A75", -- red scoria
      orange = "#D79E78", -- autumn larch
      yellow = "#DACD9C", -- late sun
      green = "#A5B597", -- mountain sage
      purple = "#B3A0B3", -- thistle
    },
    none = "NONE",
  },

  -- The forest at the foot of the mountain: moss over old lava, pine needles
  -- and fog between the trees.
  moss = {
    polar_night = {
      origin = "#1E241F", -- forest floor
      bright = "#262D27", -- wet stones
      brighter = "#303831", -- fern shade
      brightest = "#434E44", -- tree trunks
      light = "#6C7A6D", -- lichen
    },
    snow_storm = {
      origin = "#CDD1C7", -- light through fog
      brighter = "#DDE0D8", -- thin canopy
      brightest = "#EBEDE7", -- open sky
    },
    frost = {
      polar_water = "#A2B8B5", -- fog between the trees
      ice = "#AAC4B4", -- morning dew
      artic_water = "#8DA795", -- pine needles
      artic_ocean = "#678671", -- deep woods
    },
    aurora = {
      red = "#BD7B73", -- maple leaf
      orange = "#CDA07A", -- mushroom cap
      yellow = "#DACAA0", -- filtered sun
      green = "#A5B88B", -- fresh moss
      purple = "#ABA3BA", -- bellflower
    },
    none = "NONE",
  },

  -- Wisteria, which is also called "fuji" in Japanese: violet dusk, pale
  -- blossoms and cool evening air.
  wisteria = {
    polar_night = {
      origin = "#23212A", -- garden at nightfall
      bright = "#2C2934", -- under the trellis
      brighter = "#373340", -- old vines
      brightest = "#4C4858", -- evening shadow
      light = "#787288", -- twilight haze
    },
    snow_storm = {
      origin = "#D0CED7", -- moonlit petals
      brighter = "#E0DEE5", -- thin clouds
      brightest = "#EDEBF0", -- moonlight
    },
    frost = {
      polar_water = "#A8B3C9", -- evening air
      ice = "#C0B5D6", -- pale blossom
      artic_water = "#A199BA", -- hanging clusters
      artic_ocean = "#7F789D", -- deep violet
    },
    aurora = {
      red = "#BD7A82", -- azalea
      orange = "#D09D84", -- paper lantern
      yellow = "#DAC7A2", -- candle light
      green = "#9EB7A5", -- young leaves
      purple = "#C1A0B4", -- fading petals
    },
    none = "NONE",
  },
}

---Active palette. This table is shared by every highlight module, so it is
---refilled in place on each load.
---@type Fuji.Palette
colors.palette = {}

---Fill `colors.palette` with the colors of a variant.
---@param name Fuji.Variant
function colors.use(name)
  local variant = colors.variants[name]
  if not variant then
    error(string.format("fuji.nvim: unknown variant '%s'", tostring(name)))
  end

  for key in pairs(colors.palette) do
    colors.palette[key] = nil
  end
  for key, value in pairs(vim.deepcopy(variant)) do
    colors.palette[key] = value
  end

  colors.variant = name
  colors.default_bg = variant.polar_night.origin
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

colors.use("default")

return colors
