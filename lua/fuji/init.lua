local config = require("fuji.config")
local utils = require("fuji.utils")

local fuji = {}

---Load the fuji colorscheme.
---@param opts? table options merged into the current config
---@param variant? Fuji.Variant palette to load, "default" when omitted
function fuji.load(opts, variant)
  if opts then
    require("fuji.config").extend(opts)
  end

  require("fuji.colors").use(variant or "default")

  vim.o.termguicolors = true

  if config.options.colorblind.enable then
    require("fuji.colors").daltonize(config.options.colorblind.severity)
  end

  require("fuji.config").options.on_colors(require("fuji.colors").palette)

  vim.cmd([[ highlight clear ]])

  if config.options.terminal_colors then
    require("fuji.terminal").apply()
  end

  utils.load(
    require("fuji.defaults").highlights(),
    require("fuji.lsp").highlights(),
    require("fuji.syntax").highlights(),
    require("fuji.terminal").highlights(),
    require("fuji.treesitter").highlights(),
    require("fuji.plugins.bufferline").highlights(),
    require("fuji.plugins.completion").highlights(),
    require("fuji.plugins.filetree").highlights(),
    require("fuji.plugins.git").highlights(),
    require("fuji.plugins.motion").highlights(),
    require("fuji.plugins.notify").highlights(),
    require("fuji.plugins.picker").highlights(),
    require("fuji.plugins.ui").highlights(),
    require("fuji.plugins.diffview").highlights(),
    require("fuji.plugins.neogit").highlights(),
    require("fuji.plugins.glance").highlights(),
    require("fuji.plugins.mini").highlights(),
    require("fuji.plugins.markview").highlights(),
    require("fuji.plugins.snacks").highlights(),
    require("fuji.plugins.dap").highlights(),
    require("fuji.plugins.vimwiki").highlights(),
    require("fuji.plugins.render-markdown").highlights()
  )

  vim.g.colors_name = variant and "fuji-" .. variant or "fuji"
end

fuji.setup = config.setup

return fuji
