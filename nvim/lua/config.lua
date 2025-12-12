-- ======================
-- Simple Plugin Configs
-- ======================

-- Colorscheme
vim.cmd("colorscheme catppuccin")

-- Treesitter
require("nvim-treesitter.configs").setup({
    highlight = { enable = true },
    indent = { enable = true },
})

-- NvimTree
require("nvim-tree").setup()

-- Gitsigns
require("gitsigns").setup()

-- Lualine
require("lualine").setup()

-- LSP basic setup
local lspconfig = require("lspconfig")
lspconfig.lua_ls.setup({})
lspconfig.pyright.setup({})
lspconfig.ts_ls.setup({}) -- typescript/js

-- Autocomplete
local cmp = require("cmp")
cmp.setup({
    snippet = {
        expand = function(args)
            require("luasnip").lsp_expand(args.body)
        end,
    },
    mapping = cmp.mapping.preset.insert({
        ["<CR>"] = cmp.mapping.confirm({ select = true }),
    }),
    sources = {
        { name = "nvim_lsp" },
        { name = "buffer" },
        { name = "path" },
    },
})

