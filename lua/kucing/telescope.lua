local builtin = require('telescope.builtin')
local actions = require('telescope.actions')

vim.keymap.set('n', '<leader>e', builtin.diagnostics, {})
vim.keymap.set('n', '<leader>pf', function()
  require('telescope.builtin').find_files({
    no_ignore = true,
    hidden = true -- Show hidden files
  })
end, {})
vim.keymap.set('n', '<leader>pd', builtin.diagnostics, {})
vim.keymap.set('n', '<leader>pg', builtin.live_grep, {})
-- vim.keymap.set('n', '<leader>pb', builtin.buffers, {})
vim.keymap.set('n', '<C-b>', builtin.buffers, {})
vim.keymap.set('n', '<leader>ph', builtin.help_tags, {})
-- vim.keymap.set('n', '<C-g>', actions.close, {})
require'telescope'.load_extension('project')
vim.api.nvim_set_keymap(
        'n',
        '<leader>xd',
        ":lua require'telescope'.extensions.project.project{}<CR>",
        {noremap = true, silent = true}
)
