local M = {}
function M.get(c, opts)
  return {
    DashboardHeader   = { fg = c.lighterPurple },
    DashboardCenter   = { fg = c.blue },
    DashboardShortcut = { fg = c.yellow },
    DashboardFooter   = { fg = c.fgDisabled, italic = true },
    DashboardDesc     = { fg = c.fgMuted },
    DashboardKey      = { fg = c.lighterPurple },
    DashboardIcon     = { fg = c.blue },
  }
end
return M
