local lualine = {}

---Build the lualine theme of a variant.
---The active variant uses the live palette, so user overrides are applied.
---@param variant? Fuji.Variant follows the active variant when omitted
function lualine.theme(variant)
  local colors = require("fuji.colors")
  local active = variant == nil or variant == colors.variant
  local c = active and colors.palette or colors.variants[variant]
  local inactive_bg = active and require("fuji.utils").make_global_bg() or c.polar_night.origin
  local config = require("fuji.config").options.styles

  local theme = {}

  theme.normal = {
    a = { fg = c.polar_night.bright, bg = c.frost.ice },
    b = { fg = c.snow_storm.brighter, bg = c.polar_night.bright },
    c = { fg = c.snow_storm.brighter, bg = c.polar_night.brighter },
  }

  theme.insert = {
    a = { fg = c.polar_night.bright, bg = c.snow_storm.origin },
  }

  theme.visual = {
    a = { fg = c.polar_night.bright, bg = c.frost.polar_water },
  }

  theme.replace = {
    a = { fg = c.polar_night.bright, bg = c.aurora.yellow },
  }

  theme.command = {
    a = { fg = c.polar_night.bright, bg = c.aurora.purple },
  }

  theme.inactive = {
    a = { fg = c.snow_storm.origin, bg = inactive_bg },
    b = { fg = c.snow_storm.origin, bg = inactive_bg },
    c = { fg = c.snow_storm.origin, bg = c.polar_night.bright },
  }

  if config.lualine_bold then
    for _, mode in pairs(theme) do
      mode.a.gui = "bold"
    end
  end

  return theme
end

return lualine
