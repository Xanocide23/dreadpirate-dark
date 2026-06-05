local M = {}
function M.get(c, opts)
  local bg = opts.transparent and c.none or c.bg
  return {
    NvimTreeNormal           = { fg = c.fg,           bg = bg },
    NvimTreeNormalNC         = { fg = c.fgMuted,      bg = bg },
    NvimTreeEndOfBuffer      = { fg = bg },
    NvimTreeFolderName       = { fg = c.blue },
    NvimTreeOpenedFolderName = { fg = c.blue,          bold = true },
    NvimTreeEmptyFolderName  = { fg = c.fgDisabled },
    NvimTreeRootFolder       = { fg = c.lighterPurple, bold = true },
    NvimTreeFolderIcon       = { fg = c.blue },
    NvimTreeFileIcon         = { fg = c.fg },
    NvimTreeGitDirty         = { fg = c.changed },
    NvimTreeGitStaged        = { fg = c.added },
    NvimTreeGitNew           = { fg = c.added },
    NvimTreeGitDeleted       = { fg = c.deleted },
    NvimTreeGitMerge         = { fg = c.warnFg },
    NvimTreeGitRenamed       = { fg = c.orange },
    NvimTreeGitUntracked     = { fg = c.fgDisabled },
    NvimTreeSpecialFile      = { fg = c.yellow,        underline = true },
    NvimTreeIndentMarker     = { fg = c.border },
    NvimTreeWindowPicker     = { fg = c.fg,            bg = c.selectionAccent, bold = true },
    NvimTreeCursorLine       = { bg = c.cursorLine },
    NvimTreeSymlink          = { fg = c.darkerBlue,    italic = true },
    NvimTreeImageFile        = { fg = c.pink },
    NvimTreeExecFile         = { fg = c.green },
  }
end
return M
