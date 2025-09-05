return {
  'williamboman/mason.nvim',
  dependencies = {
    'williamboman/mason-lspconfig.nvim',
    'neovim/nvim-lspconfig',
    -- 'hrsh7th/cmp-nvim-lsp', -- Optional, for autocompletion
  },
  config = function()
    local mason = require("mason")
    local mason_lspconfig = require("mason-lspconfig")
    local lspconfig = require("lspconfig")
    -- local capabilities = require("cmp_nvim_lsp").default_capabilities()

    mason.setup()
    mason_lspconfig.setup({
      ensure_installed = { "lua_ls" },
    })
    --
    -- mason_lspconfig.setup_handlers({
    --   function(server_name)
    --     local opts = { capabilities = capabilities }
    --
    --     if server_name == "lua_ls" then
    --       opts.settings = {
    --         Lua = {
    --           diagnostics = { globals = { "love" } },
    --           workspace = {
    --             library = vim.api.nvim_get_runtime_file("", true),
    --           },
    --           telemetry = { enable = false },
    --         }
    --       }
    --     end
    --
    --     lspconfig[server_name].setup(opts)
    --   end,
    -- })
  end
}
