-- dreadpirate-dark.nvim: palette.lua
-- Color palette sourced from natebytes/Copilot-Dark-Theme-IntelliJ
-- (CopilotTheme.theme.json + Copilot_Dark_Theme.xml)

local M = {}

---@class dreadpirate_dark.Palette
---@field yellow        string  parameters, fields, string interpolations
---@field purple        string  functions, methods
---@field green         string  strings
---@field red           string  errors, exceptions, return/throw keywords
---@field blue          string  types, operators, special keywords
---@field orange        string  numbers, constants, builtins
---@field grey          string  comments
---@field pink          string  decorators, macros, annotations, labels
---@field maroon        string  deprecated symbols
---@field darkerBlue    string  namespaces, modules, imports
---@field lighterPurple string  keywords (var/fn/class/if/for/while...)
---@field white         string
---@field bg            string  main editor background
---@field bgAlt         string  float windows, sidebars
---@field bgDark        string  statusline, darker chrome
---@field bg2           string  input fields, deeper popups
---@field surface       string  button backgrounds
---@field overlay       string  button hover
---@field border        string
---@field borderBright  string
---@field fg            string  primary text
---@field fgMuted       string  secondary / inactive text
---@field fgDisabled    string  disabled elements, line numbers
---@field selection     string  visual selection background
---@field selectionDim  string  inactive selection / reference highlight
---@field selectionAccent string deep-purple accent (match paren, focus)
---@field cursorLine    string
---@field searchBg      string
---@field searchFg      string
---@field errorFg       string
---@field errorBg       string
---@field warnFg        string
---@field warnBg        string
---@field infoFg        string
---@field infoBg        string
---@field hintFg        string
---@field diffAddBg     string
---@field diffChangeBg  string
---@field diffDeleteBg  string
---@field diffTextBg    string
---@field added         string
---@field changed       string
---@field deleted       string
---@field none          string  transparent sentinel

---@return dreadpirate_dark.Palette
function M.get()
  return {
    -- Brand / syntax colors
    yellow        = "#ffea6b",
    purple        = "#ba8ef7",
    green         = "#5bec95",
    red           = "#ff6a80",
    blue          = "#89ddff",
    orange        = "#ffa763",
    grey          = "#939da5",
    pink          = "#ff8ad1",
    maroon        = "#b15e7c",
    darkerBlue    = "#56adb7",
    lighterPurple = "#C792EA",
    white         = "#ffffff",

    -- Backgrounds
    bg            = "#1e1e1f",
    bgAlt         = "#232328",
    bgDark        = "#161617",
    bg2           = "#2a2a2a",
    surface       = "#454547",
    overlay       = "#3e3e40",

    -- Borders
    border        = "#2d2d2e",
    borderBright  = "#414142",

    -- Foregrounds
    fg            = "#dedee3",
    fgMuted       = "#b0b0b8",
    fgDisabled    = "#6d6d70",

    -- Selection & cursor
    selection       = "#444446",
    selectionDim    = "#2d2d2e",
    selectionAccent = "#5c16c5",
    cursorLine      = "#2a2a2d",

    -- Search
    searchBg = "#C792EA",
    searchFg = "#1e1e1f",

    -- Diagnostics
    errorFg = "#FF9794",
    errorBg = "#592624",
    warnFg  = "#EDBA68",
    warnBg  = "#523911",
    infoFg  = "#61EDED",
    infoBg  = "#0c5d5d",
    hintFg  = "#5bec95",

    -- Diff / git
    diffAddBg    = "#1b2518",
    diffChangeBg = "#242519",
    diffDeleteBg = "#251b1c",
    diffTextBg   = "#3a2919",
    added        = "#5bec95",
    changed      = "#ffea6b",
    deleted      = "#ff6a80",

    none = "NONE",
  }
end

return M
