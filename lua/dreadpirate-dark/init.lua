-- dreadpirate-dark.nvim: init.lua
-- Public API: setup(), load(), get_colors()

local config  = require("dreadpirate-dark.config")
local palette = require("dreadpirate-dark.palette")
local theme   = require("dreadpirate-dark.theme")
local util    = require("dreadpirate-dark.util")

local M = {}

-- Guard: nvim_create_user_command errors if called twice with the same name.
-- Commands are registered once per session on first load().
local _commands_registered = false

--- Configure the colorscheme. Call before load(), or let lazy.nvim handle it.
---@param opts? dreadpirate_dark.Config
function M.setup(opts)
  config.setup(opts)
end

--- Apply the colorscheme (called automatically by :colorscheme dreadpirate-dark).
function M.load()
  local opts = vim.tbl_deep_extend("force", {}, config.options)
  local c    = palette.get()

  -- 1. Core highlights
  local highlights = theme.get_highlights(c, opts)

  -- 2. Extension highlights (merged in order)
  for ext_name, enabled in pairs(opts.extensions or {}) do
    if type(enabled) == "boolean" and enabled then
      local ok, ext = pcall(require, "dreadpirate-dark.extensions." .. ext_name)
      if ok and type(ext.get) == "function" then
        local ext_hl = ext.get(c, opts)
        if type(ext_hl) == "table" then
          highlights = vim.tbl_extend("force", highlights, ext_hl)
        end
      end
    end
  end

  -- 3. User highlight table overrides
  if type(opts.highlights) == "table" then
    highlights = vim.tbl_extend("force", highlights, opts.highlights)
  end

  -- 4. User override function (receives full palette)
  if type(opts.overrides) == "function" then
    local user_hl = opts.overrides(c)
    if type(user_hl) == "table" then
      highlights = vim.tbl_extend("force", highlights, user_hl)
    end
  end

  -- Apply everything
  util.load({ highlights = highlights })

  -- Terminal colors
  if opts.terminal_colors then
    vim.g.terminal_color_0  = c.bg
    vim.g.terminal_color_1  = c.red
    vim.g.terminal_color_2  = c.green
    vim.g.terminal_color_3  = c.yellow
    vim.g.terminal_color_4  = c.darkerBlue
    vim.g.terminal_color_5  = c.lighterPurple
    vim.g.terminal_color_6  = c.blue
    vim.g.terminal_color_7  = c.fg
    vim.g.terminal_color_8  = c.fgDisabled
    vim.g.terminal_color_9  = c.red
    vim.g.terminal_color_10 = c.green
    vim.g.terminal_color_11 = c.yellow
    vim.g.terminal_color_12 = c.blue
    vim.g.terminal_color_13 = c.purple
    vim.g.terminal_color_14 = c.darkerBlue
    vim.g.terminal_color_15 = c.white
  end

  -- Clean fillchars
  if opts.hide_fillchars then
    vim.opt.fillchars:append({
      horiz     = " ", horizup   = " ", horizdown = " ",
      vert      = " ", vertleft  = " ", vertright = " ",
      verthoriz = " ", eob       = " ",
    })
  end

  -- ── User commands ───────────────────────────────────────────────────────────
  if not _commands_registered then
    _commands_registered = true

  vim.api.nvim_create_user_command("DreadPirateDarkToggleTransparency", function()
    local cur = vim.g.dreadpirate_dark_opts or {}
    cur.transparent = not cur.transparent
    config.setup(cur)
    M.load()
    util.notify("Transparency " .. (cur.transparent and "on" or "off"))
  end, { desc = "Toggle dreadpirate-dark background transparency" })

  vim.api.nvim_create_user_command("DreadPirateDarkToggleItalics", function()
    local cur = vim.g.dreadpirate_dark_opts or {}
    cur.italic_comments = not cur.italic_comments
    config.setup(cur)
    M.load()
    util.notify("Italic comments " .. (cur.italic_comments and "on" or "off"))
  end, { desc = "Toggle dreadpirate-dark italic comments" })
  end -- _commands_registered
end

--- Return the current color palette (useful for lualine themes, statuslines, etc.).
---@return dreadpirate_dark.Palette
function M.get_colors()
  return palette.get()
end

return M
