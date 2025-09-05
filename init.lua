require("kucing")
require("kucing.lazy")
--require("kucing.comp")
--require("kucing.masonconfig")
require("kucing.telescope")

-- vim.cmd('colorscheme catppuccin-mocha')
vim.cmd('hi Normal guibg=NONE ctermfg=NONE ctermbg=NONE')
-- vim.cmd('hi EndOfBuffer guibg=NONE ctermbg=NONE')
vim.cmd('hi LineNr term=BOLD guibg=none guifg=yellow ctermbg=NONE')

vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "nvim_treesitter#foldexpr()"
vim.opt.termguicolors = true

-- Default folding settings
vim.opt.confirm = true
vim.opt.foldenable = true
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldnestmax = 3
-- vim.opt.foldcolumn = "0"
vim.opt.foldtext = ""

vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"

-- -- Indent-based folding for Python and Nim
-- vim.api.nvim_create_autocmd("FileType", {
--   pattern = { "python", "nim" },
--   callback = function()
--     vim.opt_local.foldmethod = "indent"
--   end,
-- })
--
vim.cmd('COQnow -s')
if vim.g.neovide then
  vim.o.guifont = "Source Code Pro:h8" -- text below applies for VimScript
  -- vim.g.neovide_transparency = 0.8
  -- vim.g.transparency = 0.8
end

