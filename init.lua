-- Vim Plug
local data_dir = vim.fn.stdpath('data')
if vim.fn.empty(vim.fn.glob(data_dir .. '/site/autoload/plug.vim')) == 1 then
	vim.cmd('silent !curl -fLo ' .. data_dir .. '/site/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim')
	vim.o.runtimepath = vim.o.runtimepath
	vim.cmd('autocmd VimEnter * PlugInstall -- sync | source $MYVIMRC')
end

local vim = vim
local Plug = vim.fn['plug#']

vim.g.start_time = vim.fn.reltime()
vim.loader.enable()

-- Plugins
vim.call('plug#begin')

Plug('nvim-lualine/lualine.nvim') -- statusline
Plug('romgrk/barbar.nvim') -- bufferline
Plug('nvim-treesitter/nvim-treesitter') -- improved syntax
Plug('nvim-treesitter/nvim-treesitter-context') -- sticky context
Plug('mfussenegger/nvim-lint') -- async linter
Plug('nvim-tree/nvim-tree.lua') -- file explorer
Plug('windwp/nvim-autopairs') -- autopairs
Plug('numToStr/Comment.nvim') -- easier comments
Plug('ibhagwan/fzf-lua') -- fuzzy finder and grep
Plug('numToStr/FTerm.nvim') -- floating terminal
-- Plug('MeanderingProgrammer/render-markdown.nvim') -- render md inline
-- Plug('emmanueltouzery/decisive.nvim') -- view csv files
Plug('folke/twilight.nvim') -- surrounding dim
Plug('lukas-reineke/indent-blankline.nvim') -- indent depth line
Plug('sainnhe/gruvbox-material') -- colorscheme
Plug('hrsh7th/nvim-cmp') -- autocomplete
Plug('hrsh7th/cmp-nvim-lsp') -- lsp autocomplete
Plug('hrsh7th/cmp-buffer') -- buffer autocomplete
Plug('hrsh7th/cmp-path') -- path autocomplete
Plug('hrsh7th/cmp-cmdline') -- cmdline autocomplete
Plug('saadparwaiz1/cmp_luasnip') -- snippet autocomplete
Plug('jake-stewart/multicursor.nvim') -- multicursor
Plug('L3MON4D3/LuaSnip') -- snippets

vim.call('plug#end')


require("config.map")
require("config.set")
require("config.ft")
require("config.cmd")
require("config.colors")

require("plugins.tree")
require("plugins.autopairs")
require("plugins.lint")
require("plugins.lualine")
require("plugins.blankline")
require("plugins.cmp")
require("plugins.barbar")
require("plugins.multicursor")
require("plugins.luasnip")

require("lang.cxx")
-- require("lang.python")
