-- Leader
vim.g.mapleader = " "

-- Apariencia tipo Vim clasico
vim.opt.termguicolors = false

vim.cmd("colorscheme vim")

-- Opcional: fondo transparente
vim.cmd("hi Normal ctermbg=none")
vim.cmd("hi NonText ctermbg=none")

-- Numeros
vim.opt.number = true
vim.opt.relativenumber = false

-- Tabs
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- Lazy bootstrap
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "https://github.com/folke/lazy.nvim",
        lazypath
    })
end

vim.opt.rtp:prepend(lazypath)

require("plugins")
