vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  -- Telescope
  { "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" } },
  { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },

  -- Treesitter
  { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },
  { "leafOfTree/vim-svelte-plugin" },

  -- Editing helpers
  { "windwp/nvim-autopairs" },
  { "HiPhish/rainbow-delimiters.nvim" },

  -- Colorschemes
  { "rose-pine/neovim", name = "rose-pine" },
  { "folke/tokyonight.nvim" },
  { "catppuccin/nvim", name = "catppuccin" },
  { "ellisonleao/gruvbox.nvim" },
  { "rebelot/kanagawa.nvim" },
  { "nordtheme/vim", name = "nord" },
  { "navarasu/onedark.nvim" },

  -- Zen mode
  { "folke/zen-mode.nvim" },
})

require("config/options")
require("config/scripts")
require("config/keymaps")
require("plugins/telescope")
require("plugins/treesitter")
require("plugins/autopairs")
require("plugins/zen-mode")
