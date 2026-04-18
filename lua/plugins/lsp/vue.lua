-- lsp/vue.lua or inline in your lspconfig setup

-- Resolve vue-language-server path via Mason
-- Mason v1:
local mason_registry_ok, mason_registry = pcall(require, "mason-registry")
local vue_ls_path
if mason_registry_ok and mason_registry.is_installed("vue-language-server") then
  vue_ls_path = mason_registry.get_package("vue-language-server"):get_install_path()
    .. "/node_modules/@vue/language-server"
else
  -- Fallback path if Mason isn't available yet
  vue_ls_path = vim.fn.stdpath("data") .. "/mason/packages/vue-language-server/node_modules/@vue/language-server"
end

-- Mason v2 alternative:
-- local vue_ls_path = vim.fn.expand('$MASON/packages')
--   .. '/vue-language-server/node_modules/@vue/language-server'

local vue_plugin = {
  name = "@vue/typescript-plugin",
  location = vue_ls_path,
  languages = { "vue" },
  configNamespace = "typescript",
  enableForWorkspaceTypeScriptVersions = true,
}

local ts_filetypes = {
  "typescript",
  "javascript",
  "javascriptreact",
  "typescriptreact",
  "vue",
}

-- vtsls config (TypeScript server with Vue plugin)
-- local vtsls_config = {
--   filetypes = ts_filetypes,
--   settings = {
--     vtsls = {
--       autoUseWorkspaceTsdk = true, -- use project's own TypeScript
--       tsserver = {
--         globalPlugins = { vue_plugin },
--       },
--       experimental = {
--         completion = {
--           enableServerSideFuzzyMatch = true,
--         },
--       },
--     },
--     typescript = {
--       inlayHints = {
--         parameterNames = { enabled = "all" },
--         parameterTypes = { enabled = true },
--         variableTypes = { enabled = true },
--         propertyDeclarationTypes = { enabled = true },
--         functionLikeReturnTypes = { enabled = true },
--         enumMemberValues = { enabled = true },
--       },
--     },
--     javascript = {
--       inlayHints = {
--         parameterNames = { enabled = "literals" },
--         variableTypes = { enabled = true },
--         functionLikeReturnTypes = { enabled = true },
--       },
--     },
--   },
-- }

-- vue_ls config (handles template, CSS/HTML in .vue files)
local vue_ls_config = {
  on_new_config = function(new_config, new_root_dir)
    -- Automatically find the project's TypeScript lib
    local lib_path = vim.fs.find("node_modules/typescript/lib", {
      path = new_root_dir,
      upward = true,
    })[1]

    if lib_path then
      new_config.init_options = new_config.init_options or {}
      new_config.init_options.typescript = { tsdk = lib_path }
    end
  end,

  -- Bridge vue_ls <-> vtsls communication (required for Volar v3)
  handlers = {
    ["vue/tsserver/request"] = function(err, result, ctx)
      if err then
        return
      end
      local id, params = result[1], result[2]
      local client = vim.lsp.get_client_by_id(ctx.client_id)
      local ts_client = vim.lsp.get_clients({ name = "vtsls" })[1]

      if not ts_client then
        return
      end

      ts_client:request(params.method, params.params, function(ts_err, ts_result)
        if ts_err then
          return
        end
        local response_data = { { id, ts_result } }
        ---@diagnostic disable-next-line: param-type-mismatch
        client:notify("tsserver/response", response_data)
      end)
    end,
  },
}

return {
  -- vtsls_config = vtsls_config,
  vue_ls_config = vue_ls_config,
}
