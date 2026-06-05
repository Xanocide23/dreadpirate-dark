local M = {}
function M.get(c, opts)
  local bg = opts.transparent and c.none or c.bgAlt
  return {
    TelescopeBorder         = { fg = c.border,        bg = bg },
    TelescopeNormal         = { fg = c.fg,            bg = bg },
    TelescopePromptBorder   = { fg = c.blue,          bg = bg },
    TelescopePromptNormal   = { fg = c.fg,            bg = bg },
    TelescopePromptPrefix   = { fg = c.lighterPurple },
    TelescopePromptCounter  = { fg = c.fgDisabled },
    TelescopeSelectionCaret = { fg = c.lighterPurple, bold = true },
    TelescopeSelection      = { bg = c.selection,     bold = true },
    TelescopeMatching       = { fg = c.yellow,        bold = true },
    TelescopeTitle          = { fg = c.lighterPurple, bg = bg, bold = true },
    TelescopeResultsBorder  = { fg = c.border,        bg = bg },
    TelescopePreviewBorder  = { fg = c.border,        bg = bg },
    TelescopeResultsNormal  = { bg = bg },
    TelescopePreviewNormal  = { bg = bg },
  }
end
return M
