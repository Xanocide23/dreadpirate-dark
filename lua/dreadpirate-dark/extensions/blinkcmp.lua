local M = {}
function M.get(c, opts)
  local bg = opts.transparent and c.none or c.bg2
  return {
    BlinkCmpMenu              = { fg = c.fg,            bg = bg },
    BlinkCmpMenuBorder        = { fg = c.border,        bg = bg },
    BlinkCmpMenuSelection     = { fg = c.fg,            bg = c.selection, bold = true },
    BlinkCmpLabel             = { fg = c.fgMuted },
    BlinkCmpLabelDeprecated   = { fg = c.maroon,        strikethrough = true },
    BlinkCmpLabelMatch        = { fg = c.yellow,        bold = true },
    BlinkCmpDocBorder         = { fg = c.border,        bg = bg },
    BlinkCmpDoc               = { fg = c.fg,            bg = bg },
    BlinkCmpSignatureHelpBorder = { fg = c.border,      bg = bg },
    BlinkCmpSignatureHelp     = { fg = c.fg,            bg = bg },
    BlinkCmpKindText          = { fg = c.fg },
    BlinkCmpKindMethod        = { fg = c.purple },
    BlinkCmpKindFunction      = { fg = c.purple },
    BlinkCmpKindConstructor   = { fg = c.yellow },
    BlinkCmpKindField         = { fg = c.yellow },
    BlinkCmpKindVariable      = { fg = c.fg },
    BlinkCmpKindClass         = { fg = c.yellow },
    BlinkCmpKindInterface     = { fg = c.yellow,        italic = true },
    BlinkCmpKindModule        = { fg = c.darkerBlue },
    BlinkCmpKindProperty      = { fg = c.yellow },
    BlinkCmpKindUnit          = { fg = c.orange },
    BlinkCmpKindKeyword       = { fg = c.lighterPurple },
    BlinkCmpKindSnippet       = { fg = c.green },
    BlinkCmpKindEnumMember    = { fg = c.orange },
    BlinkCmpKindConstant      = { fg = c.orange },
    BlinkCmpKindStruct        = { fg = c.yellow },
    BlinkCmpKindTypeParameter = { fg = c.yellow,        italic = true },
  }
end
return M
