# 🗻 fuji.nvim

A misty, grey-blue Neovim colorscheme inspired by Mount Fuji at dusk: cold slate
lake, grey-blue mist, a snow-capped peak and faint town lights. It also comes in
brown, green and violet [variants](#variants).

fuji.nvim is based on [gbprod/nord.nvim](https://github.com/gbprod/nord.nvim),
a Neovim theme using the [Nord palette](https://www.nordtheme.com/). It keeps all
of its highlight groups, options and plugin integrations, and replaces the Nord
palette with colors taken from a photo of Mount Fuji.

![fuji.nvim screenshot](assets/screenshot.png)

### Variants

| Colorscheme     | Description                                                                |
| --------------- | -------------------------------------------------------------------------- |
| `fuji`          | The default: cold slate lake, grey-blue mist and a snow-capped peak.       |
| `fuji-default`  | Same as `fuji`.                                                            |
| `fuji-earth`    | Brown: volcanic slopes in late summer, cedar bark, dry grass and pale ash. |
| `fuji-moss`     | Green: the forest at the foot of the mountain, pine needles, moss and fog. |
| `fuji-wisteria` | Violet: dusk among wisteria, a flower also called _fuji_ in Japanese.      |

![fuji.nvim variants](assets/variants.png)

All variants are dark. They keep the lightness and low saturation of the default
palette and mostly change its hues.

### Palette

Colors of the default variant. The other palettes are in
[`lua/fuji/colors.lua`](lua/fuji/colors.lua).

| Role                         | Colors                                            |
| ---------------------------- | ------------------------------------------------- |
| Background                   | `#1E2329` `#262C33` `#2F363E` `#424B55`           |
| Comments                     | `#6B7785`                                         |
| Foreground                   | `#C8D0D8` `#D9E0E6` `#E8EDF1`                     |
| Mist (cool accents)          | `#9FB6C3` `#A3C0D4` `#8AA2B6` `#67809A`           |
| Red, orange, yellow, green, purple | `#BE7A76` `#CF9F7A` `#DCC79E` `#A3B5A0` `#A9A3BC` |

## ✨ Features

- supports TreeSitter and LSP
- vim terminal colors
- **lualine** theme

### Plugin Support

- [TreeSitter](https://github.com/nvim-treesitter/nvim-treesitter)
- [LSP Diagnostics](https://neovim.io/doc/user/lsp.html)
- [LSP Trouble](https://github.com/folke/lsp-trouble.nvim)
- [Git Graph](https://github.com/isakbm/gitgraph.nvim)
- [Git Signs](https://github.com/lewis6991/gitsigns.nvim)
- [Git Gutter](https://github.com/airblade/vim-gitgutter)
- [Telescope](https://github.com/nvim-telescope/telescope.nvim)
- [NvimTree](https://github.com/kyazdani42/nvim-tree.lua)
- [NeoTree](https://github.com/nvim-neo-tree/neo-tree.nvim)
- [WhichKey](https://github.com/liuchengxu/vim-which-key)
- [Lualine](https://github.com/hoob3rt/lualine.nvim)
- [Leap](https://github.com/ggandor/leap.nvim)
- [Barbar](https://github.com/romgrk/barbar.nvim)
- [Bufferline](https://github.com/akinsho/bufferline.nvim)
- [Cmp](https://github.com/hrsh7th/nvim-cmp/)
- [Navic](https://github.com/SmiteshP/nvim-navic)
- [Aerial](https://github.com/stevearc/aerial.nvim)
- [Notify](https://github.com/rcarriga/nvim-notify)
- [RainbowDelimiter](https://github.com/HiPhish/rainbow-delimiters.nvim)
- [Neogit](https://github.com/NeogitOrg/neogit)
- [highlight-undo.nvim](https://github.com/tzachar/highlight-undo.nvim)
- [Illuminate](https://github.com/RRethy/vim-illuminate)
- [Codeium](https://github.com/Exafunction/codeium.vim)
- [Flash.nvim](https://github.com/folke/flash.nvim)
- [Glance](https://github.com/dnlhc/glance.nvim)
- [Markview](https://github.com/OXY2DEV/markview.nvim)
- [Toggleterm](https://github.com/akinsho/toggleterm.nvim)
- [Blink.cmp](https://github.com/saghen/blink.cmp)
- [fzf-lua](https://github.com/ibhagwan/fzf-lua)

Your preferred plugin is missing ? Open an issue or, even better, open a pull
request 😉.

## ⚡️ Requirements

- Neovim >= 0.8.0

## 📦 Installation

Install the theme with your preferred package manager:

[lazy](https://github.com/folke/lazy.nvim)

```lua
require("lazy").setup({
  {
    "moonbrv/fuji.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("fuji").setup({})
      vim.cmd.colorscheme("fuji")
    end,
  },
  install = {
    colorscheme = { "fuji" },
  },
});
```

## 🚀 Usage

Enable the colorscheme:

```vim
" Vim Script
colorscheme fuji
" or a variant: colorscheme fuji-earth
```

```lua
-- Lua
vim.cmd.colorscheme("fuji")
-- or a variant: vim.cmd.colorscheme("fuji-earth")
```

## ⚙️ Configuration

> ❗️ configuration needs to be set **BEFORE** loading the color scheme with
> `colorscheme fuji`

fuji.nvim will use the default options, unless you call `setup`. Options,
including `on_colors` and `on_highlights`, apply to every variant.

```lua
require("fuji").setup({
  -- your configuration comes here
  -- or leave it empty to use the default settings
  transparent = false, -- Enable this to disable setting the background color
  terminal_colors = true, -- Configure the colors used when opening a `:terminal` in Neovim
  diff = { mode = "bg" }, -- enables/disables colorful backgrounds when used in diff mode. values : [bg|fg]
  borders = true, -- Enable the border between verticaly split windows visible
  errors = { mode = "fg" }, -- Display mode for errors and diagnostics
                            -- values : [bg|fg|none]
  search = { theme = "vim" }, -- theme for highlighting search results
                              -- values : [vim|vscode]
  styles = {
    -- Style to be applied to different syntax groups
    -- Value is any valid attr-list value for `:help nvim_set_hl`
    comments = { italic = false },
    keywords = { italic = false, bold = false },
    functions = { italic = false, bold = false },
    variables = { italic = false, bold = false },

    -- To customize lualine/bufferline
    bufferline = {
      current = { italic = false, bold = false },
      modified = { italic = false },
    },

    lualine_bold = false, -- When `true`, section headers in the lualine theme will be bold
  },

  -- colorblind mode
  -- see https://github.com/EdenEast/nightfox.nvim#colorblind
  -- simulation mode has not been implemented yet.
  colorblind = {
    enable = false,
    preserve_background = false,
    severity = {
      protan = 0.0,
      deutan = 0.0,
      tritan = 0.0,
    },
  },

  -- Override the default colors
  ---@param colors Fuji.Palette
  on_colors = function(colors) end,

  --- You can override specific highlights to use other groups or a hex color
  --- function will be called with all highlights and the colorScheme table
  ---@param colors Fuji.Palette
  on_highlights = function(highlights, colors) end,
})
```

## 🤝 Integrations

<details>
<summary><b>nvim-lualine/lualine.nvim</b></summary>
To enable the `fuji` theme for `Lualine`, simply specify it in your
lualine settings:

```lua
require('lualine').setup {
  options = {
    -- ... your lualine config
    theme = 'fuji'
    -- ... your lualine config
  }
}
```

The `fuji` theme follows the active variant. To pin one, use its full name, for
example `fuji-earth`.

</details>

<details>
<summary><b>dnlhc/glance.nvim</b></summary>
fuji.nvim provides default options for `glance.nvim` to have a better integration:

```lua
require("lazy").setup({
    {
      "dnlhc/glance.nvim",
      opts = require("fuji.plugins.glance").make_opts({
        folds = {
          folded = false,
        },
      }),
    }
  }
)
```

</details>

<details>
<summary><b>akinsho/bufferline.nvim</b></summary>
To use this theme for `bufferline`, add this to your config:

```lua
require("bufferline").setup({
    options = {
        separator_style = "thin",
    },
    -- pass the function without calling it, so the colors follow the active variant
    highlights = require("fuji.plugins.bufferline").akinsho,
})
```

</details>

<details>
<summary>akinsho/toggleterm.nvim</summary>
fuji.nvim provides default options for `toggleterm.nvim` to have a better integration:

```lua
require("toggleterm").setup(
    require("fuji.plugins.toggleterm").make_opts({
      -- your custom options
    })
)
```

</details>

## 🎉 Credits

- [gbprod/nord.nvim](https://github.com/gbprod/nord.nvim): The original
  colorscheme this theme is based on. All highlight groups, options and plugin
  integrations come from it.
- [Photo by Clay Banks on Unsplash](https://unsplash.com/photos/u27Rrbs9Dwc):
  The Mount Fuji photo the palette was sampled from.

Credits from the original nord.nvim:

- [shaunsingh/nord.nvim](https://github.com/shaunsingh/nord.nvim): pretty good
  Nord theme for Neovim but too far from original and requires too much
  customisation for me.
- [arcticicestudio/nord-visual-studio-code](https://github.com/arcticicestudio/nord-visual-studio-code): For color picking
- [arcticicestudio/nord-vim](https://github.com/arcticicestudio/nord-vim): For
  his years of good and loyal service.
- [folke/tokyonight.nvim](https://github.com/folke/tokyonight.nvim): For a lot
  of code inspiration.
- [EdenEast/nightfox.nvim](https://github.com/EdenEast/nightfox.nvim#colorblind): For daltonization algorithm
