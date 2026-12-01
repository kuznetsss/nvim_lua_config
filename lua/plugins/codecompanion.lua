return {
  'olimorris/codecompanion.nvim',
  version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-treesitter/nvim-treesitter',
  },
  opts = {
    display = {
      action_palette = { provider = 'snacks' },
      chat = { show_reasoning = false },
      diff = { threshold_for_chat = 0 },
    },
    interactions = {
      cli = {
        agent = 'claude_code',
        agents = {
          claude_code = {
            cmd = 'claude',
            args = {},
            description = 'Claude Code CLI',
            provider = 'terminal',
          },
        },
      },
      chat = {
        adapter = 'claude_code',
        keymaps = {
          send = {
            modes = { n = '<CR>', i = '<C-CR>' },
          },
          clear = {
            modes = { n = '<C-l>', i = '<C-l>' },
          },
        },
      },
      inline = {
        adapter = 'claude_code',
      },
      cmd = {
        adapter = 'claude_code',
      },
    },
  },
  cmd = {
    'CodeCompanion',
    'CodeCompanionChat',
    'CodeCompanionCmd',
    'CodeCompanionCLI',
    'CodeCompanionActions',
  },
  keys = {
    {
      '<leader>cc',
      function()
        vim.cmd.CodeCompanionChat 'toggle'
      end,
      desc = 'Toggle CodeCompanion Chat',
    },
    {
      '<leader>cl',
      function()
        for _, buf in ipairs(vim.api.nvim_list_bufs()) do
          if vim.bo[buf].filetype == 'codecompanion_cli' then
            require('codecompanion').toggle()
            return
          end
        end
        vim.cmd.CodeCompanionCLI()
      end,
      desc = 'Toggle CodeCompanion CLI',
    },
    {
      '<leader>ca',
      function()
        vim.cmd.CodeCompanionActions()
      end,
      desc = 'Open CodeCompanion Actions',
    },
    {
      '<leader>cp',
      function()
        return require('codecompanion').cli { prompt = true }
      end,
      mode = { 'n', 'v' },
      desc = 'Prompt the CLI agent',
    },
  },
}
