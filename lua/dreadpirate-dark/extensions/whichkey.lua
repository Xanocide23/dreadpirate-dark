local M = {}
function M.get(c, opts)
  local bg = opts.transparent and c.none or c.bgAlt
  return {
    WhichKey          = { fg = c.lighterPurple, bold = true },
    WhichKeyGroup     = { fg = c.blue },
    WhichKeyDesc      = { fg = c.fg },
    WhichKeySeparator = { fg = c.border },
    WhichKeyBorder    = { fg = c.border,        bg = bg },
    WhichKeyFloat     = { bg = bg },
    WhichKeyValue     = { fg = c.fgMuted },
    WhichKeyTitle     = { fg = c.lighterPurple, bg = bg, bold = true },
  }
end
return M
