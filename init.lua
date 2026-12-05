-- Leader key (must be set before mappings)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Core editor options
vim.opt.number = true           -- Show line numbers
vim.opt.relativenumber = true   -- Relative line numbers for motions
vim.opt.expandtab = true        -- Convert tabs to spaces
vim.opt.shiftwidth = 4          -- Indentation width
vim.opt.tabstop = 4             -- Number of spaces a tab counts for
vim.opt.smartindent = true      -- Auto-indent new lines
vim.opt.ignorecase = true       -- Case-insensitive search...
vim.opt.smartcase = true        -- ...unless uppercase is used
vim.opt.hlsearch = false        -- Don't keep search matches highlighted
vim.opt.incsearch = true        -- Show matches while typing
vim.opt.termguicolors = true    -- Enable 24-bit RGB colors
vim.opt.signcolumn = "yes"      -- Always show sign column to avoid layout shifts
vim.opt.scrolloff = 8           -- Keep lines above/below cursor when scrolling
vim.opt.updatetime = 250        -- Faster swap/cursor hold events
vim.opt.clipboard = "unnamedplus" -- Use system clipboard when available

-- rose-pine
vim.pack.add({
	{
		src = "https://github.com/rose-pine/neovim",
		name = "rose-pine",
	},
})
require("rose-pine").setup()
vim.cmd("colorscheme rose-pine")

-- Clear search highlight with Esc
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })

-- Quick save and quit
vim.keymap.set("n", "<leader>w", "<cmd>w<CR>", { desc = "Save file" })
vim.keymap.set("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit window" })
vim.keymap.set("n", "<C-t>", "<cmd>tabe<CR>", { desc = "New tab" })
vim.keymap.set("n", "<C-n>", "<cmd>tabn<CR>", { desc = "Next tab" })
vim.keymap.set("n", "<C-w>", "<cmd>tabc<CR>", { desc = "Close tab" })
