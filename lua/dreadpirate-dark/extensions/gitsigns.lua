local M = {}
function M.get(c, opts)
  local bg = opts.transparent and c.none or c.bg
  return {
    GitSignsAdd              = { fg = c.added,      bg = bg },
    GitSignsChange           = { fg = c.changed,    bg = bg },
    GitSignsDelete           = { fg = c.deleted,    bg = bg },
    GitSignsTopDelete        = { fg = c.deleted,    bg = bg },
    GitSignsChangeDelete     = { fg = c.red,        bg = bg },
    GitSignsUntracked        = { fg = c.fgDisabled, bg = bg },
    GitSignsAddLn            = { bg = c.diffAddBg },
    GitSignsChangeLn         = { bg = c.diffChangeBg },
    GitSignsDeleteLn         = { bg = c.diffDeleteBg },
    GitSignsCurrentLineBlame = { fg = c.fgDisabled, italic = true },
    GitSignsAddInline        = { bg = "#2a4233" },
    GitSignsDeleteInline     = { bg = "#4a2528" },
    GitSignsChangeInline     = { bg = "#3a3520" },
  }
end
return M
