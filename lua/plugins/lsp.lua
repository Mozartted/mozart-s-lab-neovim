-- LSP Configurations
-- vim.lsp.set_log_level("debug")
--
-- local util = require("lspconfig/util")
local join_path = vim.fs.joinpath

return {
  -- tools
  -- {
  --   "williamboman/mason.nvim",
  --   opts = function(_, opts)
  --     vim.list_extend(opts.ensure_installed, {
  --       "stylua",
  --       "selene",
  --       "luacheck",
  --       "shellcheck",
  --       "shfmt",
  --       "tailwindcss-language-server",
  --       "css-lsp",
  --     })
  --   end,
  -- },
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        "clangd",
        "vue-language-server",
        "vtsls",
      },
    },
  },
  {
    "p00f/clangd_extensions.nvim",
    lazy = true,
    config = function() end,
    opts = {
      inlay_hints = {
        inline = false,
      },
      ast = {
        --These require codicons (https://github.com/microsoft/vscode-codicons)
        role_icons = {
          type = "",
          declaration = "",
          expression = "",
          specifier = "",
          statement = "",
          ["template argument"] = "",
        },
        kind_icons = {
          Compound = "",
          Recovery = "",
          TranslationUnit = "",
          PackExpansion = "",
          TemplateTypeParm = "",
          TemplateTemplateParm = "",
          TemplateParamObject = "",
        },
      },
    },
  },
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "mfussenegger/nvim-dap-python",
      -- stylua: ignore
      keys = {
        { "<leader>dPt", function() require('dap-python').test_method() end, desc = "Debug Method" },
        { "<leader>dPc", function() require('dap-python').test_class() end,  desc = "Debug Class" },
      },
      config = function()
        local path = require("mason-registry").get_package("debugpy"):get_install_path()
        require("dap-python").setup(path .. "/venv/bin/python")
      end,
    },
  },
  {
    "linux-cultist/venv-selector.nvim",
    branch = "regexp",
    dependencies = {
      "mfussenegger/nvim-dap-python",
    },
    cmd = "VenvSelect",
    opts = {
      dap_enabled = true,
    },
    keys = { { "<leader>cv", "<cmd>:VenvSelect<cr>", desc = "Select VirtualEnv" } },
  },

  -- {
  --   "mrcjkb/rustaceanvim",
  --   version = vim.fn.has("nvim-0.10.0") == 0 and "^4" or false,
  --   ft = { "rust" },
  --   opts = {
  --     server = {
  --       on_attach = function(_, bufnr)
  --         vim.keymap.set("n", "<leader>cR", function()
  --           vim.cmd.RustLsp("codeAction")
  --         end, { desc = "Code Action", buffer = bufnr })
  --         vim.keymap.set("n", "<leader>dr", function()
  --           vim.cmd.RustLsp("debuggables")
  --         end, { desc = "Rust Debuggables", buffer = bufnr })
  --       end,
  --       default_settings = {
  --         -- rust-analyzer language server configuration
  --         ["rust-analyzer"] = {
  --           cargo = {
  --             allFeatures = true,
  --             loadOutDirsFromCheck = true,
  --             buildScripts = {
  --               enable = true,
  --             },
  --           },
  --           -- Add clippy lints for Rust if using rust-analyzer
  --           checkOnSave = diagnostics == "rust-analyzer",
  --           -- Enable diagnostics if using rust-analyzer
  --           diagnostics = {
  --             enable = diagnostics == "rust-analyzer",
  --           },
  --           procMacro = {
  --             enable = true,
  --             ignored = {
  --               -- ["async-trait"] = { "async_trait" },
  --               -- ["napi-derive"] = { "napi" },
  --               -- ["async-recursion"] = { "async_recursion" },
  --             },
  --           },
  --           files = {
  --             excludeDirs = {
  --               ".direnv",
  --               ".git",
  --               ".github",
  --               ".gitlab",
  --               "bin",
  --               "node_modules",
  --               "target",
  --               "venv",
  --               ".venv",
  --             },
  --           },
  --         },
  --       },
  --     },
  --   },
  --   config = function(_, opts)
  --     if LazyVim.has("mason.nvim") then
  --       local package_path = require("mason-registry").get_package("codelldb"):get_install_path()
  --       local codelldb = package_path .. "/extension/adapter/codelldb"
  --       local library_path = package_path .. "/extension/lldb/lib/liblldb.dylib"
  --       local uname = io.popen("uname"):read("*l")
  --       if uname == "Linux" then
  --         library_path = package_path .. "/extension/lldb/lib/liblldb.so"
  --       end
  --       opts.dap = {
  --         adapter = require("rustaceanvim.config").get_codelldb_adapter(codelldb, library_path),
  --       }
  --     end
  --     vim.g.rustaceanvim = vim.tbl_deep_extend("keep", vim.g.rustaceanvim or {}, opts or {})
  --     if vim.fn.executable("rust-analyzer") == 0 then
  --       LazyVim.error(
  --         "**rust-analyzer** not found in PATH, please install it.\nhttps://rust-analyzer.github.io/",
  --         { title = "rustaceanvim" }
  --       )
  --     end
  --   end,
  -- },

  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = { enabled = false },
      setup = {
        -- pyright = function(_, config)
        --   local default_venv_path = join_path("/opt/anaconda3/", "envs", "algotrading-env", "bin", "python")
        --   config.settings.python.pythoPath = default_venv_path
        -- end,
        -- eslint = function()
        --   require("lazyvim.util").lsp.on_attach(function(client)
        --     if client.name == "eslint" then
        --       client.server_capabilities.documentFormattingProvider = true
        --     elseif client.name == "tsserver" then
        --       client.server_capabilities.documentFormattingProvider = false
        --     end
        --   end)
        -- end,
        tailwindcss = function(_, opts)
          local tw = LazyVim.lsp.get_raw_config("tailwindcss")
          opts.filetypes = opts.filetypes or {}

          -- Add default filetypes
          vim.list_extend(opts.filetypes, tw.default_config.filetypes)

          -- Remove excluded filetypes
          --- @param ft string
          opts.filetypes = vim.tbl_filter(function(ft)
            return not vim.tbl_contains(opts.filetypes_exclude or {}, ft)
          end, opts.filetypes)

          -- Additional settings for Phoenix projects
          opts.settings = {
            tailwindCSS = {
              includeLanguages = {
                elixir = "html-eex",
                eelixir = "html-eex",
                heex = "html-eex",
              },
            },
          }

          -- Add additional filetypes
          vim.list_extend(opts.filetypes, opts.filetypes_include or {})
        end,
        clangd = function(_, opts)
          local clangd_ext_opts = LazyVim.opts("clangd_extensions.nvim")
          require("clangd_extensions").setup(vim.tbl_deep_extend("force", clangd_ext_opts or {}, { server = opts }))
          opts.filetypes = vim.tbl_filter(function(ft)
            return ft ~= "proto"
          end, opts.filetypes or { "c", "cpp", "cc", "h", "m", "objc", "objcpp" })
          return false
        end,
        -- vtsls = function(_, opts)
        --   local vue_config = require("plugins.lsp.vue")
        --   vim.tbl_deep_extend("force", opts, vue_config.vtsls_config or {})
        --   return true
        -- end,
        volar = function(_, opts)
          local vue_config = require("plugins.lsp.vue")
          vim.tbl_deep_extend("force", opts, vue_config.vue_ls_config or {})
          return true
        end,
      },
      servers = {
        pyright = {
          settings = {
            python = {
              pythonPath = vim.fs.joinpath("/Users/mozartted/miniforge3", "bin", "python"),
              -- pythonPath = vim.fs.joinpath("/opt/anaconda3", "envs", "algotrading-env", "bin", "python"),
            },
          },
        },
        tailwindcss = {
          -- exclude a filetype from the default_config
          filetypes_exclude = { "markdown" },
          -- add additional filetypes to the default_config
          filetypes_include = {},
          -- to fully override the default_config, change the below
          -- filetypes = {}
        },
        solidity_ls_nomicfoundation = {
          default_config = {
            cmd = { vim.fn.stdpath("data") .. "/mason/bin/nomicfoundation-solidity-language-server", "--studio" },
            filetypes = { "solidity" },
            -- capabilities = require("blink.cmp").get_lsp_capabilities(),
            -- root_dir = require("lspconfig").util.find_git_ancestor,
          },
        },
        clangd = {
          keys = {
            { "<leader>ch", "<cmd>ClangdSwitchSourceHeader<cr>", desc = "Switch Source/Header (C/C++)" },
          },
          root_dir = function(fname)
            return require("lspconfig.util").root_pattern(
              "Makefile",
              "configure.ac",
              "configure.in",
              "config.h.in",
              "meson.build",
              "meson_options.txt",
              "build.ninja"
            )(fname) or require("lspconfig.util").root_pattern("compile_commands.json", "compile_flags.txt")(
              fname
            ) or require("lspconfig.util").find_git_ancestor(fname)
          end,
          capabilities = {
            offsetEncoding = { "utf-16" },
          },
          cmd = {
            "clangd",
            "--background-index",
            "--clang-tidy",
            "--header-insertion=iwyu",
            "--completion-style=detailed",
            "--function-arg-placeholders",
            "--fallback-style=llvm",
          },
          init_options = {
            usePlaceholders = true,
            completeUnimported = true,
            clangdFileStatus = true,
          },
        },
        vtsls = {
          keys = {
            {
              "<leader>co",
              "<cmd>VtsExec organize_imports<cr>",
              desc = "Organize Imports",
              ft = { "typescript", "javascript", "vue" },
            },
            {
              "<leader>cR",
              "<cmd>VtsExec rename_file<cr>",
              desc = "Rename File",
              ft = { "typescript", "javascript", "vue" },
            },
          },
        },
        volar = {},
      },
    },
  },
}
