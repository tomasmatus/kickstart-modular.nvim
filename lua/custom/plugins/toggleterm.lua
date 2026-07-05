-- toggleterm
-- https://github.com/akinsho/toggleterm.nvim

local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'akinsho/toggleterm.nvim', }

require("toggleterm").setup {
  shade_terminals = false,
  winbar = {
    enabled = false,
  },
}
