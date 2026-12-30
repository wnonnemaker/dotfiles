-- $VIMRUNTIME/indent/racket.vim puts cond in lispwords, which body-indents its
-- clauses; drop it so clauses align under the first one (DrRacket/SICP style).
vim.opt_local.lispwords:remove("cond")
