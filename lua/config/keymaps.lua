-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Fast escape from insert mode
vim.keymap.set('i', 'jj', '<Esc>', { silent = true })

-- Delete word backward with Ctrl+Backspace in insert and command-line modes
vim.keymap.set({ 'i', 'c' }, '<C-BS>', '<C-w>', { desc = 'Delete word backward' })
vim.keymap.set({ 'i', 'c' }, '<C-BackSpace>', '<C-w>', { desc = 'Delete word backward' })

-- Delete word forward with Ctrl+Delete in insert and command-line modes
local function delete_word_forward()
  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  local line = vim.api.nvim_get_current_line()
  if col >= #line then
    local line_count = vim.api.nvim_buf_line_count(0)
    if row < line_count then
      local next_line = vim.api.nvim_buf_get_lines(0, row, row + 1, false)[1]
      local ws = next_line:match('^%s+')
      local remainder = ws and next_line:sub(#ws + 1) or next_line
      vim.api.nvim_set_current_line(line .. (remainder ~= '' and (' ' .. remainder) or ''))
      vim.api.nvim_buf_set_lines(0, row, row + 1, false, {})
    end
    return
  end
  local after = line:sub(col + 1)
  local ws = after:match('^%s+')
  local count
  if ws then
    count = #ws
  else
    local word = after:match('^[%w_]+')
    if word then
      count = #word
    else
      local punct = after:match('^[^%w%s_]+')
      count = punct and #punct or 1
    end
  end
  local new_line = line:sub(1, col) .. after:sub(count + 1)
  vim.api.nvim_set_current_line(new_line)
end

local function cmd_delete_word_forward()
  local line = vim.fn.getcmdline()
  local pos = vim.fn.getcmdpos()
  if pos > #line then
    return
  end
  local after = line:sub(pos)
  local ws = after:match('^%s+')
  local count
  if ws then
    count = #ws
  else
    local word = after:match('^[%w_]+')
    if word then
      count = #word
    else
      local punct = after:match('^[^%w%s_]+')
      count = punct and #punct or 1
    end
  end
  local new_line = line:sub(1, pos - 1) .. after:sub(count + 1)
  vim.fn.setcmdline(new_line, pos)
end

vim.keymap.set('i', '<C-Del>', delete_word_forward, { desc = 'Delete word forward' })
vim.keymap.set('i', '<C-Delete>', delete_word_forward, { desc = 'Delete word forward' })
vim.keymap.set('c', '<C-Del>', cmd_delete_word_forward, { desc = 'Delete word forward' })
vim.keymap.set('c', '<C-Delete>', cmd_delete_word_forward, { desc = 'Delete word forward' })

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- System clipboard keymaps (leaves default y/d/x isolated to Neovim registers)
vim.keymap.set({ 'n', 'v' }, '<leader>y', '"+y', { desc = '[Y]ank to system clipboard' })
vim.keymap.set('n', '<leader>Y', '"+Y', { desc = '[Y]ank line to system clipboard' })
vim.keymap.set({ 'n', 'v' }, '<leader>p', '"+p', { desc = '[P]aste from system clipboard' })
vim.keymap.set({ 'n', 'v' }, '<leader>P', '"+P', { desc = '[P]aste before from system clipboard' })

-- Diagnostic keymaps
vim.keymap.set('n', '<leader>d', function()
  vim.diagnostic.open_float { scope = 'line' }
end, { desc = 'Line [D]iagnostics' })
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })
vim.keymap.set('n', '[d', vim.diagnostic.goto_prev, { desc = 'Previous [D]iagnostic' })
vim.keymap.set('n', ']d', vim.diagnostic.goto_next, { desc = 'Next [D]iagnostic' })

vim.keymap.set('n', '<leader>td', function()
  local current = vim.diagnostic.config().virtual_text
  vim.diagnostic.config { virtual_text = not current }
  local state = not current and 'enabled' or 'disabled'
  vim.notify('Diagnostic virtual text: ' .. state, vim.log.levels.INFO)
end, { desc = '[T]oggle line [D]iagnostics virtual text' })

vim.keymap.set('n', '<leader>tm', function()
  if vim.o.mouse == '' then
    vim.o.mouse = 'a'
    vim.notify('Mouse enabled', vim.log.levels.INFO)
  else
    vim.o.mouse = ''
    vim.notify('Mouse disabled', vim.log.levels.INFO)
  end
end, { desc = '[T]oggle [M]ouse' })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })
