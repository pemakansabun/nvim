return
{
  "nvim-treesitter/nvim-treesitter-context",
  config = function()
    require("treesitter-context").setup({
      enable = true, -- Enable this plugin
      max_lines = 3, -- Max number of lines for the context
    })
  end,
}
