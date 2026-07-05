-- ts-comments
-- Overrides commentstring based on the current language

local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add { gh 'JoosepAlviste/nvim-ts-context-commentstring', }
