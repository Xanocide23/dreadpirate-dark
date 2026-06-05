local M = {}
function M.get(c, opts)
  local bg = opts.transparent and c.none or c.bgAlt
  return {
    DapUIScope                   = { fg = c.blue,       bold = true },
    DapUIType                    = { fg = c.lighterPurple },
    DapUIValue                   = { fg = c.fg },
    DapUIModifiedValue           = { fg = c.warnFg,     bold = true },
    DapUIDecoration              = { fg = c.blue },
    DapUIThread                  = { fg = c.green,      bold = true },
    DapUIStoppedThread           = { fg = c.yellow,     bold = true },
    DapUISource                  = { fg = c.fgMuted },
    DapUILineNumber              = { fg = c.fgDisabled },
    DapUIFloatNormal             = { fg = c.fg,         bg = bg },
    DapUIFloatBorder             = { fg = c.border,     bg = bg },
    DapUIWatchesEmpty            = { fg = c.fgDisabled },
    DapUIWatchesValue            = { fg = c.green },
    DapUIWatchesError            = { fg = c.errorFg },
    DapUIBreakpointsPath         = { fg = c.blue },
    DapUIBreakpointsInfo         = { fg = c.infoFg },
    DapUIBreakpointsCurPC        = { fg = c.yellow,     bold = true },
    DapUIBreakpointsLine         = { fg = c.fgDisabled },
    DapUIBreakpointsDisabledLine = { fg = c.fgDisabled },
    DapUICurrentFrameName        = { fg = c.yellow,     bold = true },
    DapUIStepOver                = { fg = c.blue },
    DapUIStepInto                = { fg = c.green },
    DapUIStepBack                = { fg = c.orange },
    DapUIStepOut                 = { fg = c.red },
    DapUIStop                    = { fg = c.red },
    DapUIPlayPause               = { fg = c.green },
    DapUIRestart                 = { fg = c.green },
    DapUIUnavailable             = { fg = c.fgDisabled },
  }
end
return M
