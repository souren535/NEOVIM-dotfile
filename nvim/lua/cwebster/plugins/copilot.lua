return {
  -- GitHub Copilot
  {
    "github/copilot.vim",
    lazy = false,
    config = function()
      vim.g.copilot_no_tab_map = true
      vim.g.copilot_assume_mapped = true
      vim.g.copilot_tab_fallback = ""
      vim.g.copilot_filetypes = { ["*"] = true }
      vim.keymap.set("i", "<Tab>", function()
        if vim.fn["copilot#GetDisplayedSuggestion"]().text ~= "" then
          return vim.fn["copilot#Accept"]("")
        else
          return "<Tab>"
        end
      end, { expr = true, silent = true, replace_keycodes = false })
      vim.keymap.set("i", "<C-]>", "<Plug>(copilot-next)", { silent = true })
      vim.keymap.set("i", "<C-[>", "<Plug>(copilot-prev)", { silent = true })
      vim.keymap.set("i", "<C-\\>", "<Plug>(copilot-dismiss)", { silent = true })
    end,
  },

  -- Copilot Chat
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    dependencies = { "github/copilot.vim", "nvim-lua/plenary.nvim" },
    build = "make tiktoken",
    opts = {
      debug = false,
      show_help = true,
      model = "gpt-4o",
      window = { layout = "vertical", width = 0.35, border = "rounded" },
    },
    keys = {
      { "<leader>cc", "<cmd>CopilotChatToggle<CR>", desc = "Copilot Chat" },
      { "<leader>ce", "<cmd>CopilotChatExplain<CR>", mode = "v", desc = "Explain" },
      { "<leader>cf", "<cmd>CopilotChatFix<CR>", mode = "v", desc = "Fix" },
      { "<leader>ct", "<cmd>CopilotChatTests<CR>", mode = "v", desc = "Tests" },
    },
  },
}
