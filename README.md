# dreadpirate-dark.nvim

A Neovim colorscheme based on the [Copilot Dark Theme for IntelliJ](https://github.com/natebytes/Copilot-Dark-Theme-IntelliJ) by Nate Brown.

Near-black `#1e1e1f` background with a vibrant green/blue/purple syntax palette. Full treesitter, LSP semantic token, and diagnostic coverage built in.

---

## Requirements

Neovim 0.8+ with `termguicolors` (set automatically on load).

---

## Installation

**lazy.nvim**
```lua
{
  "your-username/dreadpirate-dark.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("dreadpirate-dark").setup({})
    vim.cmd("colorscheme dreadpirate-dark")
  end,
}
```

Calling `setup()` is optional if you're happy with the defaults. `:colorscheme dreadpirate-dark` will load it either way.

---

## Configuration

All optional. Defaults shown:

```lua
require("dreadpirate-dark").setup({
  -- Remove editor backgrounds. Requires a transparent terminal to look right.
  transparent = false,

  -- Italic comment text.
  italic_comments = true,

  -- Replace all fillchars (vert, horiz, eob, etc.) with spaces.
  hide_fillchars = false,

  -- Populate vim.g.terminal_color_0 through terminal_color_15.
  terminal_colors = true,

  -- Direct highlight group overrides.
  highlights = {
    -- Comment = { fg = "#aaaaaa", italic = false },
  },

  -- Override function — receives the full palette table.
  -- Takes precedence over the highlights table above.
  overrides = function(c)
    return {
      -- Normal = { fg = c.fg, bg = c.bgDark },
    }
  end,

  -- Disable all extensions then selectively re-enable:
  -- extensions = { default = false, telescope = true, gitsigns = true }
})
```

---

## Lualine

The theme is auto-discovered from the runtimepath. No extension toggle needed.

```lua
require("lualine").setup({
  options = { theme = "dreadpirate-dark" },
})
```

---

## Plugin extensions

Treesitter `@`-groups and LSP semantic tokens are part of the base theme — they work without any plugin installed. The extensions below cover UI-specific highlight groups for each plugin.

| Plugin | Highlight prefix |
|---|---|
| telescope.nvim | `Telescope*` |
| gitsigns.nvim | `GitSigns*` |
| nvim-cmp | `CmpItem*` |
| blink.cmp | `BlinkCmp*` |
| which-key.nvim | `WhichKey*` |
| noice.nvim | `Noice*` |
| nvim-notify | `Notify*` |
| trouble.nvim | `Trouble*` |
| nvim-tree.lua | `NvimTree*` |
| indent-blankline.nvim | `Ibl*` |
| mini.nvim | `Mini*` |
| leap.nvim | `Leap*` |
| flash.nvim | `Flash*` |
| fzf-lua | `FzfLua*` |
| dashboard-nvim | `Dashboard*` |
| alpha-nvim | `Alpha*` |
| lazy.nvim | `Lazy*` |
| nvim-treesitter-context | `TreesitterContext*` |
| nvim-dap-ui | `DapUI*` |
| snacks.nvim | `Snacks*` |

---

## Commands

| Command | Effect |
|---|---|
| `:DreadPirateDarkToggleTransparency` | Toggle background transparency and reload |
| `:DreadPirateDarkToggleItalics` | Toggle italic comments and reload |

---

## Palette

| Name | Hex | Role |
|---|---|---|
| `lighterPurple` | `#C792EA` | Keywords — `if`, `fn`, `class`, `for`… |
| `purple` | `#ba8ef7` | Functions, methods |
| `green` | `#5bec95` | Strings |
| `blue` | `#89ddff` | Types, operators |
| `yellow` | `#ffea6b` | Parameters, struct fields |
| `orange` | `#ffa763` | Numbers, constants, builtins |
| `red` | `#ff6a80` | Errors, exceptions, `return`/`throw` |
| `pink` | `#ff8ad1` | Decorators, macros, labels |
| `darkerBlue` | `#56adb7` | Namespaces, imports |
| `grey` | `#939da5` | Comments |
| `bg` | `#1e1e1f` | Editor background |
| `fg` | `#dedee3` | Primary text |

The full palette is accessible at runtime for use in your own statusline or integrations:

```lua
local c = require("dreadpirate-dark").get_colors()
```

---

## Credits

- [natebytes/Copilot-Dark-Theme-IntelliJ](https://github.com/natebytes/Copilot-Dark-Theme-IntelliJ) — original palette source (MIT)

MIT License
