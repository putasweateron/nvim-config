-- =======================
-- Neovim Minimal Config
-- Everything explained
-- =======================

-- 1. Set leader key
vim.g.mapleader = " "

-- 2. Basic settings
vim.opt.number = true        -- show line numbers
vim.opt.relativenumber = true -- relative numbers (faster navigation)
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true      -- spaces instead of tabs
vim.opt.termguicolors = true  -- enable colors
vim.opt.mouse = "a"           -- allow mouse if needed

-- 3. Bootstrap plugin manager (lazy.nvim)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git", "clone", "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

-- 4. Load plugins from a separate file (cleaner layout)
require("plugins")
require("config") 
