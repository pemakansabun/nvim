local mason = require("mason")
local mason_lspconfig = require("mason-lspconfig")
local lspconfig = require("lspconfig")

-- Mason setup
mason.setup()

-- Ensure lua_ls is installed
mason_lspconfig.setup({
  ensure_installed = { "lua_ls" },
})

-- Handle LSP server setup
mason_lspconfig.setup_handlers({
  function(server_name)
    if server_name == "lua_ls" then
      lspconfig.lua_ls.setup({
        settings = {
          Lua = {
            diagnostics = {
              globals = { "love" }, -- Allow Love globals
            },
            workspace = {
              library = vim.api.nvim_get_runtime_file("", true), -- Ensure runtime paths are loaded
            },
            telemetry = {
              enable = false,
            },
          },
        },
      })
    else
      lspconfig[server_name].setup({})
    end
  end,
})
