local M = {}
function M.get(c, opts)
  local bg = opts.transparent and c.none or c.bg2
  return {
    NoiceCmdline            = { fg = c.fg,            bg = bg },
    NoiceCmdlineIcon        = { fg = c.lighterPurple },
    NoiceCmdlineIconSearch  = { fg = c.yellow },
    NoiceCmdlineBorder      = { fg = c.border,        bg = bg },
    NoiceCmdlinePopup       = { bg = bg },
    NoiceCmdlinePopupBorder = { fg = c.border,        bg = bg },
    NoiceCmdlinePopupTitle  = { fg = c.lighterPurple, bg = bg },
    NoiceFormatEvent        = { fg = c.fgDisabled },
    NoiceFormatKind         = { fg = c.blue },
    NoiceFormatDate         = { fg = c.fgDisabled },
    NoiceFormatLevelError   = { fg = c.errorFg },
    NoiceFormatLevelWarn    = { fg = c.warnFg },
    NoiceFormatLevelInfo    = { fg = c.infoFg },
    NoiceFormatLevelTrace   = { fg = c.purple },
    NoiceFormatTitle        = { fg = c.lighterPurple },
    NoiceLspProgressSpinner = { fg = c.lighterPurple },
    NoiceLspProgressTitle   = { fg = c.fgMuted },
    NoiceLspProgressClient  = { fg = c.blue },
    NoiceScrollbar          = { bg = bg },
    NoiceScrollbarThumb     = { bg = c.borderBright },
    NoiceVirtualText        = { fg = c.fgDisabled,    italic = true },
    NoicePopupBorder        = { fg = c.border },
    NoiceConfirmBorder      = { fg = c.blue },
  }
end
return M
