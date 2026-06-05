local M = {}
function M.get(c, opts)
  local bg = opts.transparent and c.none or c.bg
  return {
    TroubleNormal          = { bg = bg },
    TroubleCount           = { fg = c.purple,  bg = opts.transparent and c.none or c.bgAlt },
    TroubleError           = { fg = c.errorFg },
    TroubleWarning         = { fg = c.warnFg },
    TroubleHint            = { fg = c.hintFg },
    TroubleInformation     = { fg = c.infoFg },
    TroubleSignError       = { fg = c.errorFg },
    TroubleSignWarning     = { fg = c.warnFg },
    TroubleSignHint        = { fg = c.hintFg },
    TroubleSignInformation = { fg = c.infoFg },
    TroubleFoldIcon        = { fg = c.fgMuted },
    TroubleIndent          = { fg = c.border },
    TroubleLocation        = { fg = c.fgDisabled },
    TroubleCode            = { fg = c.fgDisabled },
    TroubleText            = { fg = c.fg },
    TroubleTextError       = { fg = c.errorFg },
    TroubleTextWarning     = { fg = c.warnFg },
    TroubleTextHint        = { fg = c.hintFg },
    TroubleTextInformation = { fg = c.infoFg },
  }
end
return M
