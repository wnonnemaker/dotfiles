vim.treesitter.start()

vim.bo.tabstop = 2
vim.bo.shiftwidth = 2
vim.bo.expandtab = true

-- Re-indent the whole buffer with the built-in lisp indenter (lisp + lispwords
-- from $VIMRUNTIME/indent/racket.vim), keeping the cursor and scroll position.
local function reindent()
  local view = vim.fn.winsaveview()
  vim.cmd("keepjumps keepmarks silent normal! gg=G")
  vim.fn.winrestview(view)
end

vim.api.nvim_create_autocmd("BufWritePre", {
  buffer = 0,
  callback = reindent,
})

vim.keymap.set("n", "<localleader>=", reindent, { buffer = true, desc = "Re-indent buffer" })
