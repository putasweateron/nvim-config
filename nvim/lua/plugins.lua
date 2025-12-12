-- =======================
-- Plugins.lua
-- Minimal but powerful
-- =======================

return {

    -- Colorscheme (nice but subtle)
    { "catppuccin/nvim", name = "catppuccin" },

    -- Treesitter = advanced syntax highlighting
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
    },

    -- File Explorer
    "nvim-tree/nvim-tree.lua",

    -- Git signs in the gutter
    "lewis6991/gitsigns.nvim",

    -- Lualine status bar
    "nvim-lualine/lualine.nvim",

    -- LSP (language server protocol)
    "neovim/nvim-lspconfig",

    -- Autocomplete engine
    "hrsh7th/nvim-cmp",
        -- Completion sources
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",

    -- Snippet engine (needed for autocomplete)
    "L3MON4D3/LuaSnip",
}
