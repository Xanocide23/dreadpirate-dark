local M = {}
function M.get(c, opts)
  return {
    LeapMatch          = { fg = c.yellow,   bold = true,  nocombine = true },
    LeapLabel          = { fg = c.searchFg, bg = c.searchBg, bold = true, nocombine = true },
    LeapLabelPrimary   = { fg = c.searchFg, bg = c.searchBg, bold = true },
    LeapLabelSecondary = { fg = c.searchFg, bg = c.selectionAccent, bold = true },
    LeapBackdrop       = { fg = c.fgDisabled },
  }
end
return M
