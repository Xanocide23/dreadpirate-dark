-- dreadpirate-dark.nvim: util.lua
local M = {}

---@alias RGB {[1]: number, [2]: number, [3]: number}

--- Apply a table of highlight group definitions.
---@param syntax table<string, dreadpirate_dark.Highlight>
function M.syntax(syntax)
  for group, colors in pairs(syntax) do
    if colors.link then
      vim.api.nvim_set_hl(0, group, { link = colors.link })
    else
      vim.api.nvim_set_hl(0, group, colors)
    end
  end
end

--- Convert a hex color string to an RGB table.
---@param hex string  "#rrggbb"
---@return RGB
function M.hex_to_rgb(hex)
  return {
    tonumber(hex:sub(2, 3), 16),
    tonumber(hex:sub(4, 5), 16),
    tonumber(hex:sub(6, 7), 16),
  }
end

--- Convert an RGB table to a hex color string.
---@param rgb RGB
---@return string
function M.rgb_to_hex(rgb)
  return string.format("#%02x%02x%02x",
    math.min(255, math.max(0, math.floor(rgb[1]))),
    math.min(255, math.max(0, math.floor(rgb[2]))),
    math.min(255, math.max(0, math.floor(rgb[3])))
  )
end

--- Blend two hex colors together.
---@param c1     string  hex color (dominant)
---@param c2     string  hex color (recessive)
---@param weight number  0.0–1.0; higher = more c1
---@return string
function M.blend(c1, c2, weight)
  weight    = weight or 0.5
  local r1  = M.hex_to_rgb(c1)
  local r2  = M.hex_to_rgb(c2)
  return string.format("#%02x%02x%02x",
    math.floor(r1[1] * weight + r2[1] * (1 - weight)),
    math.floor(r1[2] * weight + r2[2] * (1 - weight)),
    math.floor(r1[3] * weight + r2[3] * (1 - weight))
  )
end

--- Darken a hex color.
---@param hex    string
---@param amount number  0.0–1.0 (how much darker)
---@return string
function M.darken(hex, amount)
  return M.blend(hex, "#000000", 1 - amount)
end

--- Lighten a hex color.
---@param hex    string
---@param amount number  0.0–1.0 (how much lighter)
---@return string
function M.lighten(hex, amount)
  return M.blend(hex, "#ffffff", 1 - amount)
end

--- Clear existing highlights and apply a compiled theme.
---@param theme { highlights: table<string, dreadpirate_dark.Highlight> }
function M.load(theme)
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end
  vim.o.termguicolors = true
  vim.o.background    = "dark"
  vim.g.colors_name   = "dreadpirate-dark"
  M.syntax(theme.highlights)
end

--- Emit a notification under the plugin title.
---@param msg   string
---@param level? "info"|"warn"|"error"
function M.notify(msg, level)
  level = level or "info"
  local lvl = ({ info = 2, warn = 3, error = 4 })[level] or 2
  vim.notify(msg, lvl, { title = "dreadpirate-dark.nvim" })
end

return M
