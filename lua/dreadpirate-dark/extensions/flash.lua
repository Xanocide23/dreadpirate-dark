local M = {}
function M.get(c, opts)
  return {
    FlashLabel    = { fg = c.searchFg, bg = c.red,     bold = true },
    FlashMatch    = { fg = c.searchFg, bg = c.searchBg },
    FlashCursor   = { fg = c.searchFg, bg = c.blue,    bold = true },
    FlashBackdrop = { fg = c.fgDisabled },
  }
end
return M
