local M = {}
function M.get(c, opts)
  return {
    IblIndent                   = { fg = c.border },
    IblScope                    = { fg = c.borderBright },
    IblWhitespace               = { fg = c.border },
    IndentBlanklineChar         = { fg = c.border },
    IndentBlanklineContextChar  = { fg = c.borderBright },
    IndentBlanklineContextStart = { underline = true, sp = c.borderBright },
  }
end
return M
