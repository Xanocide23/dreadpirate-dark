-- nvim-treesitter playground / capture highlight groups
local M = {}
function M.get(c, opts)
  return {
    TSNodeKey       = { fg = c.searchFg, bg = c.searchBg, bold = true },
    TSNodeUnmatched = { fg = c.fgDisabled },
  }
end
return M
