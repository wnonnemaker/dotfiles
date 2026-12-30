vim.treesitter.start()

-- Keep the built-in Python indent (e.g. auto-indent after `:`), but stop
-- auto-wrapping long lines while typing. `t` = wrap text, `c` = wrap comments.
vim.opt_local.formatoptions:remove({ "t", "c" })

vim.bo.tabstop = 4
vim.bo.shiftwidth = 4
vim.bo.expandtab = true
