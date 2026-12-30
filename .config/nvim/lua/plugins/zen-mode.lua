require("zen-mode").setup({
  window = {
    backdrop = .9,
    width = .6,
    height = .9,
    options = {
      signcolumn = "no",
      cursorline = false,
      cursorcolumn = false,
      foldcolumn = "0",
      list = false,
    },
  },
  plugins = {
    options = {
      enabled = true,
      ruler = false,
      showcmd = false,
      laststatus = 0,
    },
    twilight = { enabled = true },
    gitsigns = { enabled = false },
    alacritty = {
      enabled = false,
      font = "14",
    },
  },
})
