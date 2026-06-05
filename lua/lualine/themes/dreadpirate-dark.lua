-- lualine theme for dreadpirate-dark.nvim
-- Usage: options = { theme = "dreadpirate-dark" }
local c = require("dreadpirate-dark.palette").get()

return {
  normal = {
    a = { fg = c.bg, bg = c.lighterPurple, gui = "bold" },
    b = { fg = c.fg, bg = c.bgAlt },
    c = { fg = c.fgMuted, bg = c.bgDark },
  },
  insert = {
    a = { fg = c.bg, bg = c.green,  gui = "bold" },
    b = { fg = c.fg, bg = c.bgAlt },
    c = { fg = c.fgMuted, bg = c.bgDark },
  },
  visual = {
    a = { fg = c.bg, bg = c.purple, gui = "bold" },
    b = { fg = c.fg, bg = c.bgAlt },
    c = { fg = c.fgMuted, bg = c.bgDark },
  },
  replace = {
    a = { fg = c.bg, bg = c.red,    gui = "bold" },
    b = { fg = c.fg, bg = c.bgAlt },
    c = { fg = c.fgMuted, bg = c.bgDark },
  },
  command = {
    a = { fg = c.bg, bg = c.yellow, gui = "bold" },
    b = { fg = c.fg, bg = c.bgAlt },
    c = { fg = c.fgMuted, bg = c.bgDark },
  },
  terminal = {
    a = { fg = c.bg, bg = c.darkerBlue, gui = "bold" },
    b = { fg = c.fg, bg = c.bgAlt },
    c = { fg = c.fgMuted, bg = c.bgDark },
  },
  inactive = {
    a = { fg = c.fgDisabled, bg = c.bgDark },
    b = { fg = c.fgDisabled, bg = c.bgDark },
    c = { fg = c.fgDisabled, bg = c.bgDark },
  },
}
