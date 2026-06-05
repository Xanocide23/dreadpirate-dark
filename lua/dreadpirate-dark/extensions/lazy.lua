local M = {}
function M.get(c, opts)
  local bg = opts.transparent and c.none or c.bgAlt
  return {
    LazyNormal        = { fg = c.fg,            bg = bg },
    LazyBorder        = { fg = c.border,        bg = bg },
    LazyButton        = { fg = c.fg,            bg = opts.transparent and c.none or c.surface },
    LazyButtonActive  = { fg = c.bg,            bg = c.lighterPurple, bold = true },
    LazyH1            = { fg = c.lighterPurple, bold = true },
    LazyH2            = { fg = c.blue,          bold = true },
    LazyValue         = { fg = c.green },
    LazyReasonPlugin  = { fg = c.blue },
    LazyReasonStart   = { fg = c.green },
    LazyReasonEvent   = { fg = c.yellow },
    LazyReasonFt      = { fg = c.pink },
    LazyReasonKeys    = { fg = c.orange },
    LazyReasonSource  = { fg = c.lighterPurple },
    LazyReasonRuntime = { fg = c.darkerBlue },
    LazyCommit        = { fg = c.green },
    LazyCommitType    = { fg = c.lighterPurple },
    LazyCommitIssue   = { fg = c.orange },
    LazyProgressDone  = { fg = c.green,         bold = true },
    LazyProgressTodo  = { fg = c.fgMuted },
    LazySpecial       = { fg = c.yellow },
    LazyLocal         = { fg = c.orange },
    LazyUrl           = { fg = c.darkerBlue,    underline = true },
    LazyDimmed        = { fg = c.fgDisabled },
  }
end
return M
