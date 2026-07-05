-- lualinelualine
-- https://github.com/nvim-lualine/lualine.nvim

local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  gh 'nvim-lualine/lualine.nvim',
  gh 'nvim-tree/nvim-web-devicons',
  gh 'SmiteshP/nvim-navic',
}

-- navic
-- https://github.com/SmiteshP/nvim-navic
-- Additional dependency
-- A simple statusline component that uses LSP to show your current code context.
require('nvim-navic').setup {
  lsp = {
    auto_attach = true,
  },
  highlight = false,
}

require('lualine').setup {
  options = {
    icons_enabled = true,
    theme = 'auto',
    component_separators = { left = '', right = '' },
    section_separators = { left = '', right = '' },
    disabled_filetypes = {
      statusline = {},
      winbar = {},
    },
    ignore_focus = {},
    always_divide_middle = true,
    always_show_tabline = true,
    globalstatus = true,
    refresh = {
      statusline = 100,
      tabline = 100,
      winbar = 100,
    },
  },
  sections = {
    lualine_a = { 'mode' },
    lualine_b = { 'branch', 'diff', 'diagnostics' },
    lualine_c = {},
    lualine_x = { 'encoding', 'fileformat', 'filetype' },
    lualine_y = { 'progress' },
    lualine_z = { 'location' },
  },
  inactive_sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_c = { 'filename' },
    lualine_x = { 'location' },
    lualine_y = {},
    lualine_z = {},
  },
  tabline = {},
  winbar = {
    lualine_b = {
      {
        'filename',
        color = 'background',
      },
    },
    lualine_c = {
      {
        'navic',
        color = 'background',
        color_correction = nil,
        navic_opts = nil,
      },
    },
  },
  inactive_winbar = {},
  extensions = {},
}
