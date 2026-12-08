return {
  -- Modern QoL collection: replaces floaterm, indent-blankline, and provides smooth notifications
  'folke/snacks.nvim',
  priority = 1000,
  lazy = false,
  opts = {
    bigfile = { enabled = true },
    indent = { enabled = true },
    input = { enabled = true },
    notifier = {
      enabled = true,
      timeout = 3000,
      top_down = false,
    },
    quickfile = { enabled = true },
    words = { enabled = true },
    terminal = {
      win = {
        position = 'float',
        border = 'rounded',
      },
    },
  },
  init = function()
    -- Create user commands to hide all open terminals at once
    local function hide_all_terminals()
      local count = 0
      for _, term in ipairs(Snacks.terminal.list()) do
        if term:valid() then
          term:hide()
          count = count + 1
        end
      end
      return count
    end

    vim.api.nvim_create_user_command('TermHideAll', function()
      local count = hide_all_terminals()
      if count > 0 then
        vim.notify('Closed ' .. count .. ' open terminal' .. (count > 1 and 's' or ''), vim.log.levels.INFO)
      else
        vim.notify('No open terminals to hide', vim.log.levels.INFO)
      end
    end, { desc = 'Hide all open terminal windows' })

    vim.api.nvim_create_user_command('TerminalHideAll', function()
      vim.cmd 'TermHideAll'
    end, { desc = 'Hide all open terminal windows' })
  end,
  keys = {
    -- Terminal toggle (centered floating window; hides any open terminal if visible)
    {
      '<leader>tt',
      function()
        -- If count was specified (e.g. 2<leader>tt), toggle that specific terminal
        if vim.v.count > 0 then
          Snacks.terminal.toggle(nil, {
            count = vim.v.count,
            win = {
              position = 'float',
              border = 'rounded',
            },
          })
          return
        end

        -- If any terminal is currently open and visible, hide all open terminals
        local any_visible = false
        for _, term in ipairs(Snacks.terminal.list()) do
          if term:valid() then
            term:hide()
            any_visible = true
          end
        end

        -- If none were visible, toggle the default terminal
        if not any_visible then
          Snacks.terminal.toggle(nil, {
            win = {
              position = 'float',
              border = 'rounded',
            },
          })
        end
      end,
      desc = '[T]oggle Floating [T]erminal',
    },
    -- Hide all open terminals
    {
      '<leader>th',
      '<cmd>TermHideAll<cr>',
      desc = '[T]erminals [H]ide all',
    },
    -- Notification management
    {
      '<leader>un',
      function()
        Snacks.notifier.hide()
      end,
      desc = 'Dismiss [N]otifications',
    },
    {
      '<leader>uN',
      function()
        Snacks.notifier.show_history()
      end,
      desc = 'Show [N]otification History',
    },
    -- Git extras (under <leader>g)
    {
      '<leader>gg',
      function()
        Snacks.lazygit()
      end,
      desc = 'Toggle Lazy[G]it',
    },
    {
      '<leader>gB',
      function()
        Snacks.gitbrowse()
      end,
      desc = 'Open in Git [B]rowser',
    },
  },
}
