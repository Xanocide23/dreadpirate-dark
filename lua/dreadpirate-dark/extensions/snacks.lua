local M = {}
function M.get(c, opts)
  local bg  = opts.transparent and c.none or c.bgAlt
  local bg2 = opts.transparent and c.none or c.bg2
  return {
    SnacksNormal           = { fg = c.fg,            bg = bg },
    SnacksBorder           = { fg = c.border,        bg = bg },
    SnacksTitle            = { fg = c.lighterPurple, bold = true },
    SnacksBackdrop         = { bg = c.selectionDim },
    SnacksInputNormal      = { fg = c.fg,            bg = bg2 },
    SnacksInputBorder      = { fg = c.blue },
    SnacksInputTitle       = { fg = c.lighterPurple, bold = true },
    SnacksDashboardHeader  = { fg = c.lighterPurple },
    SnacksDashboardFooter  = { fg = c.fgDisabled,    italic = true },
    SnacksDashboardIcon    = { fg = c.blue },
    SnacksDashboardDesc    = { fg = c.fg },
    SnacksDashboardKey     = { fg = c.yellow },
    SnacksDashboardAction  = { fg = c.blue },
    SnacksDashboardSpecial = { fg = c.lighterPurple },
    SnacksPickerBorder     = { fg = c.border,        bg = bg },
    SnacksPickerNormal     = { fg = c.fg,            bg = bg },
    SnacksPickerTitle      = { fg = c.lighterPurple, bg = bg, bold = true },
    SnacksPickerInput      = { fg = c.fg,            bg = bg2 },
    SnacksPickerInputBorder = { fg = c.blue },
    SnacksPickerCursorLine = { bg = c.selection },
    SnacksPickerMatch      = { fg = c.yellow,        bold = true },
    SnacksPickerDir        = { fg = c.fgDisabled },
    SnacksPickerLine       = { fg = c.fg },
  }
end
return M
