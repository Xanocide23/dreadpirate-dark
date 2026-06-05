local M = {}
function M.get(c, opts)
  local bg = opts.transparent and c.none or c.bg
  return {
    NotifyERRORBorder = { fg = c.errorFg },
    NotifyWARNBorder  = { fg = c.warnFg },
    NotifyINFOBorder  = { fg = c.infoFg },
    NotifyDEBUGBorder = { fg = c.fgDisabled },
    NotifyTRACEBorder = { fg = c.purple },
    NotifyERRORIcon   = { fg = c.errorFg },
    NotifyWARNIcon    = { fg = c.warnFg },
    NotifyINFOIcon    = { fg = c.infoFg },
    NotifyDEBUGIcon   = { fg = c.fgDisabled },
    NotifyTRACEIcon   = { fg = c.purple },
    NotifyERRORTitle  = { fg = c.errorFg,    bold = true },
    NotifyWARNTitle   = { fg = c.warnFg,     bold = true },
    NotifyINFOTitle   = { fg = c.infoFg,     bold = true },
    NotifyDEBUGTitle  = { fg = c.fgDisabled },
    NotifyTRACETitle  = { fg = c.purple,     bold = true },
    NotifyERRORBody   = { fg = c.fg,         bg = bg },
    NotifyWARNBody    = { fg = c.fg,         bg = bg },
    NotifyINFOBody    = { fg = c.fg,         bg = bg },
    NotifyDEBUGBody   = { fg = c.fg,         bg = bg },
    NotifyTRACEBody   = { fg = c.fg,         bg = bg },
  }
end
return M
