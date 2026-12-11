-- vim-keybindings.lua
-- vim specific keybindings

-- quit
vim.keymap.set('n', '<leader>q', '<cmd>q<CR>', { desc = '[q]uit' })

-- quit all
vim.keymap.set('n', '<leader>Q', '<cmd>qa<CR>', { desc = '[Q]uit All' })

-- update (write only when there are changes)
vim.keymap.set('n', '<leader>w', '<cmd>update<CR>', { desc = '[w]rite ' })

-- ZZ write and quit buffer

-- buffer delete :bd
vim.keymap.set('n', '<leader>bd', function()
  require('mini.bufremove').delete()
end, { desc = '[b]uffer [d]elete' })

-- set description names for lsp keymaps
vim.keymap.set('n', 'grn', vim.lsp.buf.rename, { desc = 'LSP: Rename symbol' })

-- Keybinds to make split navigation easier.
-- Ctrl+<hjkl> to switch between windows
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- Split buffer Horizontally and Vertically
vim.keymap.set('n', '<leader>ah', '<cmd>sb<CR>', { desc = '[H]orizontal Split' })
vim.keymap.set('n', '<leader>av', '<cmd>vert sb<CR>', { desc = '[V]ertical Split' })

-- Switch/Split alternate buffers
vim.keymap.set('n', '<leader>v', '<cmd>e #<CR>', { desc = 'Switch to Alternate Buffer' })
vim.keymap.set('n', '<leader>V', '<cmd>bot vert sf #<CR>', { desc = 'Split Alternate Buffer' })

-- Resize buffers
vim.keymap.set('n', '<M-]>', ':vertical resize +5<CR>', { desc = 'Increase window width' })
vim.keymap.set('n', '<M-[>', ':vertical resize -5<CR>', { desc = 'Decrease window width' })
vim.keymap.set('n', '<M-}>', ':resize +2<CR>', { desc = 'Increase window height' })
vim.keymap.set('n', '<M-{>', ':resize -2<CR>', { desc = 'Decrease window height' })

-- Toggle wrapping text
vim.keymap.set('n', '<leader>aw', '<cmd>set wrap!<CR>', { desc = '[W]rap Text Toggle' })

-- toggle lsp
vim.keymap.set('n', '<leader>al', function()
  local bufnr = vim.api.nvim_get_current_buf()
  local clients = vim.lsp.get_clients { bufnr = bufnr }
  if #clients > 0 then
    for _, client in ipairs(clients) do
      client:stop()
    end
  else
    vim.api.nvim_exec_autocmds('FileType', { buf = bufnr })
  end
end, { desc = '[L]SP Toggle' })

-- Clear highlights on search
vim.keymap.set('n', '<Esc>', '<cmd>noh<CR>')

-- Exit terminal mode
-- NOTE: might not work in all terminals/tmux
-- Use default keybind <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- tabs
vim.keymap.set('n', '<Tab>', '<cmd>tabnext<CR>', { desc = 'Next Tab' })
vim.keymap.set('n', '<S-Tab>', '<cmd>tabprevious<CR>', { desc = 'Previous Tab' })

-- jumplist
vim.keymap.set('n', '<C-o>', '<C-o>', { desc = 'Jumplist prev' })
vim.keymap.set('n', '<C-i>', '<C-i>', { desc = 'Jumplist next' })

-- multicursor
vim.keymap.set('n', 'gQ', function()
  local ns = vim.api.nvim_create_namespace 'nvim.multicursor'
  if #vim.api.nvim_buf_get_extmarks(0, ns, 0, -1, { limit = 1 }) > 0 then
    vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
  else
    vim.cmd 'normal! gQ'
  end
end, { desc = 'Multicursor: clear / restore' })
