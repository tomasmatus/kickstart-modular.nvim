-- autoclose and rename html/tsx elements
-- https://github.com/windwp/nvim-ts-autotag

local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'windwp/nvim-ts-autotag', }

require('nvim-ts-autotag').setup {
  opts = {
    -- Auto close tags
    enable_close = true,

    -- Auto rename pairs of tags
    enable_rename = true,

    -- Auto close on trailing </
    enable_close_on_slash = false
  }
}
