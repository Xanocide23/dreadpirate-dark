local M = {}
function M.get(c, opts)
  local bg = opts.transparent and c.none or c.bgAlt
  return {
    TreesitterContext           = { bg = bg },
    TreesitterContextLineNumber = { fg = c.fgDisabled, bg = bg },
    TreesitterContextSeparator  = { fg = c.border },
    TreesitterContextBottom     = { underline = true, sp = c.borderBright },
  }
end
return M
