vim.filetype.add({
  extension = { prisma = "prisma" },
})

require("nvim-treesitter").install({
  "typescript",
  "tsx",
  "go",
  "svelte",
  "lua",
  "python",
  "prisma",
  "racket",
  "scheme",
})
