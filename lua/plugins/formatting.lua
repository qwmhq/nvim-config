return {
  -- Autoformat
  'stevearc/conform.nvim',
  event = { 'BufWritePre' },
  cmd = { 'ConformInfo' },
  keys = {
    {
      '<leader>f',
      function()
        require('conform').format { async = true, lsp_format = 'fallback' }
      end,
      mode = '',
      desc = '[F]ormat buffer',
    },
    {
      '<leader>tf',
      function()
        vim.g.autoformat = not vim.g.autoformat
        local state = vim.g.autoformat and 'enabled' or 'disabled'
        vim.notify('Autoformat on save: ' .. state, vim.log.levels.INFO)
      end,
      desc = '[T]oggle auto[F]ormat on save',
    },
  },
  opts = {
    notify_on_error = false,
    format_on_save = function(bufnr)
      if not vim.g.autoformat then
        return
      end
      return {
        timeout_ms = 500,
        lsp_format = 'fallback',
      }
    end,
    formatters_by_ft = {
      lua = { 'stylua' },
      javascript = { 'prettier' },
      javascriptreact = { 'prettier' },
      typescript = { 'prettier' },
      typescriptreact = { 'prettier' },
      vue = { 'prettier' },
      html = { 'prettier' },
      css = { 'prettier' },
      json = { 'jq' },
      solidity = { 'nomicfoundation-solidity-language-server' },
      yaml = { 'yamlfmt' },
      cs = { 'csharpier' },
      python = { 'ruff_fix', 'ruff_format', 'ruff_organize_imports' },
      http = { 'kulala-fmt' },
    },
  },
}
