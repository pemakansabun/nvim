local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)
require("lazy").setup({
  require("plugins.autoclose"),
  require("plugins.treesitter"),
  require("plugins.love2d"),
 -- require("plugins.project"),
  require("plugins.inlayhint"),
  require("plugins.indent"),
  require("plugins.minimap"),
  require("plugins.context"),
  require("plugins.bufferline"),
  require("plugins.snacks"),
  require("plugins.whichkey"),
  require("plugins.surround"),
  require("plugins.lsp_lens"),
  require("plugins.gitblamer"),
  require("plugins.csv"),
  require("plugins.catpuccin"),
  require("plugins.teleproject"),
  require("plugins.mason"),
  require("plugins.nvim-lspconfig"),
  require("plugins.cmp"),
  require("plugins.telescope"),
  require("plugins.undotree"),
  priority = 1000,
})
