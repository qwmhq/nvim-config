return {
  'folke/tokyonight.nvim',
  lazy = false,
  priority = 1000, -- Make sure to load this before all the other start plugins.
  opts = {
    transparent = true,
    styles = {
      sidebars = 'transparent',
      floats = 'dark',
    },
    on_highlights = function(hl, c)
      -- Unused vars/functions: lighter colour instead of the default dark gray
      hl.DiagnosticUnnecessary = { fg = c.fg_dark, italic = true }

      -- Ensure neo-tree sidebar matches the transparent window background
      hl.NeoTreeNormal = { fg = c.fg_sidebar, bg = 'NONE' }
      hl.NeoTreeNormalNC = { fg = c.fg_sidebar, bg = 'NONE' }
      hl.NeoTreeEndOfBuffer = { fg = c.fg_gutter, bg = 'NONE' }

      -- =========================================================================
      -- Floating Window Colors (Hover doc, Diagnostics float, Signature Help)
      -- =========================================================================
      -- You can use TokyoNight palette variables:
      --   c.bg_dark, c.bg_float, c.blue, c.blue1, c.cyan, c.teal, c.magenta, c.purple, c.comment
      -- or any custom hex code (e.g. '#1a1b26', '#82aaff', '#bb9af7'):
      local float_bg = c.bg_dark                  -- Background for the popup
      local float_border_fg = c.blue1 or c.blue   -- Border line color
      local float_title_fg = c.cyan               -- Float title color

      hl.NormalFloat = { bg = float_bg, fg = c.fg }
      hl.FloatBorder = { fg = float_border_fg, bg = float_bg }
      hl.FloatTitle = { fg = float_title_fg, bg = float_bg, bold = true }

      -- =========================================================================
      -- Window Split Separators (Horizontal & Vertical Split Boundaries)
      -- =========================================================================
      -- Choose a clear contrasting color so splits stand out distinctly:
      --   c.border_highlight (#589ed7 - crisp ice blue)
      --   c.blue (#82aaff)
      --   c.dark5 (#737aa2 - medium slate)
      --   '#3b4261' (subtle slate)
      local split_border_fg = c.border_highlight or '#589ed7'

      hl.WinSeparator = { fg = split_border_fg, bold = true }
      hl.VertSplit = { fg = split_border_fg, bold = true }
      hl.StatusLineNC = { fg = split_border_fg, bg = c.bg_dark }
    end,
  },
  init = function()
    -- Load the colorscheme here
    vim.cmd.colorscheme 'tokyonight-moon'

    -- Configure highlights
    vim.cmd.hi 'Comment gui=none'
  end,
}
