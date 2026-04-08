return {
  {
    "akinsho/nvim-toggleterm.lua",
    opts = {
      open_mapping = [[<c-Q>]],
      hide_numbers = true,
      shade_filetypes = {},
      highlights = {
        Normal = {
          guibg = "NONE",
          bg = "NONE",
        },
        NormalFloat = {
          link = "NONE",
          bg = "NONE",
        },
        ExtraWhiteSpace = {
          guibg = "NONE",
          guifg = "NONE",
        },
        FloatBorder = {
          guibg = "NONE",
          guifg = "grey",
          bg = "NONE",
        },
      },
      shade_terminals = false,
      shading_factor = "0",
      start_in_insert = true,
      insert_mappings = true,
      persist_size = true,
      direction = "float",
      close_on_exit = true,
      shell = vim.env.SHELL,
      float_opts = {
        border = "curved",
        winblend = 20,
      },
      winbar = {
        enabled = false,
      },
    },
  },
}
