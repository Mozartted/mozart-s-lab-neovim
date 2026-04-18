local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end

vim.opt.rtp:prepend(lazypath)
--  VIM title bar
vim.opt.title = true
vim.opt.titlestring = "%t (%{expand('%:p:h:t')}) - nvim"

require("lazy").setup({
  spec = {
    -- add LazyVim and import its plugins
    { "LazyVim/LazyVim", import = "lazyvim.plugins" },

    -- Setting extras according to workflows I would be working on
    -- { import = "lazyvim.plugins.extras.editor.telescope" },
    { import = "lazyvim.plugins.extras.linting.eslint" },
    { import = "lazyvim.plugins.extras.formatting.prettier" },
    { import = "lazyvim.plugins.extras.lang.typescript" },
    { import = "lazyvim.plugins.extras.lang.rust" },
    { import = "lazyvim.plugins.extras.lang.json" },
    { import = "lazyvim.plugins.extras.ui.indent-blankline" },
    { import = "lazyvim.plugins.extras.lang.prisma" },
    -- { import = "lazyvim.plugins.extras.coding.nvim-cmp" },
    { import = "lazyvim.plugins.extras.lang.tailwind" },
    -- { import = "lazyvim.plugins.extras.coding.copilot" },
    { import = "lazyvim.plugins.extras.util.mini-hipatterns" },
    { import = "lazyvim.plugins.extras.lang.python" },
    -- import/override with your plugins
    { import = "plugins" },
  },
  defaults = {
    -- By default, only LazyVim plugins will be lazy-loaded. Your custom plugins will load during startup.
    -- If you know what you're doing, you can set this to `true` to have all your custom plugins lazy-loaded by default.
    lazy = false,
    -- It's recommended to leave version=false for now, since a lot the plugin that support versioning,
    -- have outdated releases, which may break your Neovim install.
    version = false, -- always use the latest git commit
    -- version = "*", -- try installing the latest stable version for plugins that support semver
  },
  -- install = { colorscheme = { "tokyonight", "habamax" } },
  checker = {
    enabled = true, -- check for plugin updates periodically
    notify = false, -- notify on update
  }, -- automatically check for plugin updates
  performance = {
    rtp = {
      -- disable some rtp plugins
      disabled_plugins = {
        "gzip",
        -- "matchit",
        -- "matchparen",
        -- "netrwPlugin",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})

require("fzf-lua").setup({
  lsp_handlers = {
    ["textDocument/documentSymbol"] = function(results)
      local filtered_results = {}
      for _, item in ipairs(results) do
        if vim.tbl_contains({ "Method", "Class", "Function" }, item.kind) then
          table.insert(filtered_results, item)
        end
      end
      return filtered_results
    end,
  },
})

-- require("gruvbox").setup({
--   overrides = {
--     WinSeparator = { fg = "#504945", bg = "NONE" }, -- Darker border color
--     Normal = { bg = "#202020" },
--     -- Normal = { bg = "#1d2021" },
--     LineNr = { bg = "#1d2021" },
--   },
-- })
--
-- -- C++ specific configurations
require("tokyonight").setup({
  transparent = true,
})

--
require("onedarkpro").setup({
  options = {
    transparency = true,
  },
})

-- vim.opt.number = false

vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldmethod = "expr"
-- light or dark mode
-- vim.opt.background = "dark"
-- vim.opt.background = "light"
-- vim.g.gruvbox_material_background = "medium"
-- vim.g.gruvbox_material_background = "soft"
-- vim.g.gruvbox_material_background = "hard"
-- vim.g.gruvbox_material_foreground = "material"
-- vim.g.gruvbox_material_transparent_background = 1
-- vim.g.material_style = "deep ocean"
vim.cmd.colorscheme("solarized-osaka")
-- vim.cmd.colorscheme("gruvbox-material")
-- vim.cmd.colorscheme("gruvbox")
-- vim.cmd.colorscheme("palette")
-- vim.cmd.colorscheme("nordic")
-- vim.cmd.colorscheme("onedark")
-- vim.cmd.colorscheme("onedark")
-- vim.cmd.colorscheme("oxocarbon")
-- vim.cmd.colorscheme("solarized")
-- vim.cmd.colorscheme("material")
-- vim.cmd.colorscheme("tokyodark")
-- vim.cmd.colorscheme("tokyonight")
-- vim.cmd.colorscheme("tokyonight-storm")
-- vim.cmd.colorscheme("lucario")
-- vim.cmd.colorscheme("everforest")
-- vim.cmd.colorscheme("catppuccin")
-- vim.cmd.colorscheme("catppuccin-latte")

-- Initialize LSP configs after plugins are loaded
vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  callback = function()
    -- Import Vue/TypeScript LSP configs
    local vue_config = require("plugins.lsp.vue")
    -- vim.lsp.config("vtsls", vue_config.vtsls_config)
    vim.lsp.config("vue_ls", vue_config.vue_ls_config)
    vim.lsp.enable({ "vtsls", "vue_ls" })
  end,
})
