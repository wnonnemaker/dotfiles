local npairs = require("nvim-autopairs")
local cond = require("nvim-autopairs.conds")

npairs.setup({
  -- Re-added below for everything except racket
  enable_check_bracket_line = false,
})

-- Outside racket, don't add a pair when the line already has an unmatched
-- closing bracket (the default behavior). In racket, always insert the pair.
local function unless_racket(check)
  return function(opts)
    if vim.bo.filetype ~= "racket" then
      return check(opts)
    end
  end
end

for _, bracket in ipairs({ "(", "[", "{" }) do
  for _, rule in ipairs(npairs.get_rules(bracket)) do
    rule:with_pair(unless_racket(cond.is_bracket_line()))
        :with_move(unless_racket(cond.is_bracket_line_move()))
  end
end
