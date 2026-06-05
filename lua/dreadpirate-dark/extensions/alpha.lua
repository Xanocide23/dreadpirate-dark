local M = {}
function M.get(c, opts)
  return {
    AlphaHeader   = { fg = c.lighterPurple },
    AlphaButtons  = { fg = c.blue },
    AlphaShortcut = { fg = c.yellow },
    AlphaFooter   = { fg = c.fgDisabled, italic = true },
  }
end
return M
