-- dreadpirate-dark.nvim: config.lua
local M = {}

---@class dreadpirate_dark.Highlight
---@field fg?            string
---@field bg?            string
---@field sp?            string
---@field bold?          boolean
---@field italic?        boolean
---@field underline?     boolean
---@field undercurl?     boolean
---@field strikethrough? boolean
---@field nocombine?     boolean
---@field link?          string

---@alias dreadpirate_dark.OverrideFn fun(palette: dreadpirate_dark.Palette): table<string, dreadpirate_dark.Highlight>

---@class dreadpirate_dark.Extensions
---@field default?           boolean  Set all extensions at once (useful for selective opt-in)
---@field alpha?             boolean
---@field blinkcmp?          boolean
---@field cmp?               boolean
---@field dapui?             boolean
---@field dashboard?         boolean
---@field flash?             boolean
---@field fzflua?            boolean
---@field gitsigns?          boolean
---@field indentblankline?   boolean
---@field lazy?              boolean
---@field leap?              boolean
---@field mini?              boolean
---@field noice?             boolean
---@field notify?            boolean
---@field nvimtree?          boolean
---@field snacks?            boolean
---@field telescope?         boolean
---@field treesitter?        boolean
---@field treesittercontext? boolean
---@field trouble?           boolean
---@field whichkey?          boolean

---@class dreadpirate_dark.Config
---@field transparent?     boolean   Remove all backgrounds for true transparency
---@field italic_comments? boolean   Italicise comment text (default: true)
---@field hide_fillchars?  boolean   Replace all fillchars with spaces for a clean look
---@field terminal_colors? boolean   Set terminal palette (default: true)
---@field highlights?      table<string, dreadpirate_dark.Highlight>  Direct highlight overrides
---@field overrides?       dreadpirate_dark.OverrideFn                Function-based overrides with palette access
---@field extensions?      dreadpirate_dark.Extensions

---@type dreadpirate_dark.Config
local defaults = {
  transparent     = false,
  italic_comments = true,
  hide_fillchars  = false,
  terminal_colors = true,
  highlights      = {},
  overrides       = nil,
  extensions = {
    alpha            = true,
    blinkcmp         = true,
    cmp              = true,
    dapui            = true,
    dashboard        = true,
    flash            = true,
    fzflua           = true,
    gitsigns         = true,
    indentblankline  = true,
    lazy             = true,
    leap             = true,
    mini             = true,
    noice            = true,
    notify           = true,
    nvimtree         = true,
    snacks           = true,
    telescope        = true,
    treesitter       = true,
    treesittercontext = true,
    trouble          = true,
    whichkey         = true,
  },
}

---@type dreadpirate_dark.Config
M.options = {}

---@param opts? dreadpirate_dark.Config
function M.setup(opts)
  opts = opts or {}

  -- Handle bulk enable/disable via extensions.default
  if opts.extensions and opts.extensions.default ~= nil then
    local def      = opts.extensions.default
    local user_ext = vim.deepcopy(opts.extensions)
    user_ext.default = nil
    local ext = {}
    for k in pairs(defaults.extensions) do
      ext[k] = def
    end
    for k, v in pairs(user_ext) do
      ext[k] = v
    end
    opts.extensions = ext
  end

  M.options = vim.tbl_deep_extend("force", {}, defaults, opts)
  vim.g.dreadpirate_dark_opts = M.options
end

M.setup()

return M
