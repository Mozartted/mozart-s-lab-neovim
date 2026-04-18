return {
  {
    "craftzdog/solarized-osaka.nvim",
    branch = "osaka",
    -- lazy = true,
    priority = 1000,
    -- opts = function (opts)

    -- end,
    config = function()
      require("solarized-osaka").setup({
        -- your configuration comes here
        -- or leave it empty to use the default settings
        -- transparent = false, -- Enable this to disable setting the background color
        terminal_colors = true, -- Configure the colors used when opening a `:terminal` in [Neovim](https://github.com/neovim/neovim)
        styles = {
          -- Style to be applied to different syntax groups
          -- Value is any valid attr-list value for `:help nvim_set_hl`
          comments = { italic = true },
          keywords = { italic = true },
          functions = {},
          variables = {},
          -- Background styles. Can be "dark", "transparent" or "normal"
          -- sidebars = "dark", -- style for sidebars, see below
          sidebars = "terminal", -- style for sidebars, see below
          floats = "normal", -- style for floating windows
        },
        sidebars = { "qf", "help" }, -- Set a darker background on sidebar-like windows. For example: `["qf", "vista_kind", "terminal", "packer"]`
        day_brightness = 0.3, -- Adjusts the brightness of the colors of the **Day** style. Number between 0 and 1, from dull to vibrant colors
        hide_inactive_statusline = false, -- Enabling this option, will hide inactive statuslines and replace them with a thin border instead. Should work with the standard **StatusLine** and **LuaLine**.
        dim_inactive = false, -- dims inactive windows
        lualine_bold = false, -- When `true`, section headers in the lualine theme will be bold

        --- You can override specific color groups to use other groups or a hex color
        --- function will be called with a ColorScheme table
        ---@param colors ColorScheme
        on_colors = function(colors) end,

        --- You can override specific highlights to use other groups or a hex color
        --- function will be called with a Highlights and ColorScheme table
        ---@param highlights Highlights
        ---@param colors ColorScheme
        on_highlights = function(highlights, colors) end,
      })
    end,
  },
  {
    "shaunsingh/solarized.nvim",
    name = "solarized",
    priority = 1000,
  },
  { "catppuccin/nvim", name = "catppuccin", priority = 1000 },
  { "rebelot/kanagawa.nvim", name = "kanagawa", priority = 1000 },
  { "ellisonleao/gruvbox.nvim", name = "gruvbox", priority = 1000 },
  { "sainnhe/everforest", name = "everforest", priority = 1000 },
  { "raphamorim/lucario", name = "lucario", priority = 1000 },
  { "marko-cerovac/material.nvim", name = "material", priority = 1000 },
  { "nyoom-engineering/oxocarbon.nvim", name = "oxcarbon", priority = 1000 },
  {
    "sainnhe/gruvbox-material",
    lazy = false,
    priority = 1000,
    name = "gruvbox-material",
    config = function()
      -- Optionally configure and load the colorscheme
      -- directly inside the plugin declaration.
      vim.g.gruvbox_material_enable_italic = true
      vim.g.gruvbox_material_background = "dark"
      -- vim.cmd.colorscheme('gruvbox-material')
    end,
  },
  {
    "AlexvZyl/nordic.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("nordic").load()
    end,
  },
  {
    "roobert/palette.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("palette").setup({
        palettes = {
          main = "dust_dusk",
          accent = "custom_accent_palette",
          state = "custom_state_palette",
        },

        transparent_background = true,

        custom_palettes = {
          main = {
            dust_dusk = {
              color0 = "#121527",
              color1 = "#1A1E39",
              color2 = "#232A4D",
              color3 = "#3E4D89",
              color4 = "#687BBA",
              color5 = "#A4B1D6",
              color6 = "#bdbfc9",
              color7 = "#DFE5F1",
              color8 = "#e9e9ed",
            },
            green_night = {
              color0 = "#121417",
              color1 = "#1A1E39",
              color2 = "#9F5662",
              color3 = "#548687", -- Keywords and Lines
              -- color3 = "#D9AE7E", -- Keywords and Lines
              color4 = "#7b7f94",
              color5 = "#aea4bf", -- Objects keys  and items
              color6 = "#bdbfc9", -- Symbols and Operators
              color7 = "#FF8D85", -- Functions
              color8 = "#73A580", -- Variables
              -- color9 = "#fa824c", -- Variables
            },
            -- custom_main_palette = {
            --    color0 = "#191d33",
            --    color1 = "#1A1E39",
            --    color2 = "#383f5e",
            --    color3 = "#4e5470",
            --    color4 = "#7b7f94",
            --    color5 = "#a7a9b7",
            --    color6 = "#bdbfc9",
            --    color7 = "#d3d4db",
            --    color8 = "#e9e9ed",
            --  },
            --
          },
          accent = {
            custom_accent_palette = {
              accent0 = "#D97C8F",
              accent1 = "#D9AE7E",
              accent2 = "#D9D87E",
              accent3 = "#A5D9A7",
              accent4 = "#8BB9C8",
              accent5 = "#C9A1D3",
              accent6 = "#B8A1D9",
            },
          },
          state = {
            custom_state_palette = {
              error = "#D97C8F",
              warning = "#D9AE7E",
              hint = "#D9D87E",
              ok = "#A5D9A7",
              info = "#8BB9C8",
            },
          },
        },
      })

      -- vim.cmd([[colorscheme palette]])
    end,
  },
  {
    "olimorris/onedarkpro.nvim",
    priority = 1000, -- Ensure it loads first
  },
  {
    "tiagovla/tokyodark.nvim",
    priority = 1000,
  },
}
