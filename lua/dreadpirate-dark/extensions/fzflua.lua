local M = {}
function M.get(c, opts)
  local bg = opts.transparent and c.none or c.bgAlt
  return {
    FzfLuaNormal     = { fg = c.fg,            bg = bg },
    FzfLuaBorder     = { fg = c.border,        bg = bg },
    FzfLuaTitle      = { fg = c.lighterPurple, bg = bg, bold = true },
    FzfLuaHelpNormal = { fg = c.fgMuted,       bg = bg },
    FzfLuaCursorLine = { bg = c.selection },
    FzfLuaSearch     = { fg = c.yellow,        bold = true },
    FzfLuaHeaderBind = { fg = c.blue },
    FzfLuaHeaderText = { fg = c.lighterPurple },
    FzfLuaPathColNr  = { fg = c.fgDisabled },
    FzfLuaPathLineNr = { fg = c.fgDisabled },
    FzfLuaBufFlagCur = { fg = c.yellow,        bold = true },
    FzfLuaBufFlagAlt = { fg = c.blue },
    FzfLuaTabTitle   = { fg = c.green,         bold = true },
    FzfLuaTabMarker  = { fg = c.yellow,        bold = true },
  }
end
return M
