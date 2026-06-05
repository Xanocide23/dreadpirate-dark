-- dreadpirate-dark.nvim: theme.lua
-- Builds the master highlights table from the palette + config options.
-- All plugin-specific highlights live in lua/dreadpirate-dark/extensions/.

local M = {}

---@param c    dreadpirate_dark.Palette
---@param opts dreadpirate_dark.Config
---@return table<string, dreadpirate_dark.Highlight>
function M.get_highlights(c, opts)
  local none    = c.none
  local bg      = opts.transparent and none or c.bg
  local bg_alt  = opts.transparent and none or c.bgAlt
  local bg_dark = opts.transparent and none or c.bgDark
  local bg2     = opts.transparent and none or c.bg2

  local comment = opts.italic_comments
    and { fg = c.grey, italic = true }
    or  { fg = c.grey }

  -- ── Helper: make a fill transparent when hide_fillchars is set ────────────
  local eob_fg = opts.hide_fillchars and bg or c.fgDisabled

  return {

    -- ─── Editor chrome ────────────────────────────────────────────────────────
    Normal          = { fg = c.fg,            bg = bg },
    NormalNC        = { fg = c.fg,            bg = bg },
    NormalFloat     = { fg = c.fg,            bg = bg_alt },
    FloatBorder     = { fg = c.border,        bg = bg_alt },
    FloatTitle      = { fg = c.lighterPurple, bg = bg_alt,  bold = true },
    FloatFooter     = { fg = c.fgMuted,       bg = bg_alt },

    ColorColumn     = { bg = bg_alt },
    Conceal         = { fg = c.fgDisabled },
    CursorColumn    = { bg = c.cursorLine },
    CursorLine      = { bg = c.cursorLine },
    CursorLineNr    = { fg = c.fg,            bold = true },
    LineNr          = { fg = c.fgDisabled },
    LineNrAbove     = { fg = c.fgDisabled },
    LineNrBelow     = { fg = c.fgDisabled },

    SignColumn      = { fg = c.fgDisabled,    bg = bg },
    FoldColumn      = { fg = c.fgDisabled,    bg = bg },
    Folded          = { fg = c.fgMuted,       bg = bg_alt, italic = true },

    StatusLine      = { fg = c.fg,            bg = bg_dark },
    StatusLineNC    = { fg = c.fgMuted,       bg = bg_dark },
    WinBar          = { fg = c.fg,            bg = bg },
    WinBarNC        = { fg = c.fgMuted,       bg = bg },
    WinSeparator    = { fg = c.border },
    VertSplit       = { fg = c.border },

    TabLine         = { fg = c.fgMuted,       bg = bg },
    TabLineFill     = { bg = bg },
    TabLineSel      = { fg = c.fg,            bg = bg_alt,  bold = true },

    Pmenu           = { fg = c.fg,            bg = bg2 },
    PmenuSel        = { fg = c.fg,            bg = c.selection, bold = true },
    PmenuSbar       = { bg = bg2 },
    PmenuThumb      = { bg = c.borderBright },
    PmenuBorder     = { fg = c.border,        bg = bg2 },
    PmenuKind       = { fg = c.fgMuted,       bg = bg2 },
    PmenuKindSel    = { fg = c.lighterPurple, bg = c.selection },
    PmenuExtra      = { fg = c.fgDisabled,    bg = bg2,     italic = true },
    PmenuExtraSel   = { fg = c.fgMuted,       bg = c.selection, italic = true },

    NonText         = { fg = c.fgDisabled },
    EndOfBuffer     = { fg = eob_fg },
    Whitespace      = { fg = c.border },
    SpecialKey      = { fg = c.fgDisabled },
    Directory       = { fg = c.darkerBlue },
    Title           = { fg = c.lighterPurple, bold = true },

    -- ─── Cursor & visual ──────────────────────────────────────────────────────
    Cursor          = { fg = c.bg,       bg = c.fg },
    CursorIM        = { fg = c.bg,       bg = c.fg },
    TermCursor      = { fg = c.bg,       bg = c.fg },
    TermCursorNC    = { fg = c.fgDisabled },
    lCursor         = { fg = c.bg,       bg = c.fg },

    Visual          = { bg = c.selection },
    VisualNOS       = { bg = c.selection },
    MatchParen      = { fg = c.yellow,   bg = c.selectionAccent, bold = true },

    Search          = { fg = c.searchFg, bg = c.searchBg },
    IncSearch       = { fg = c.searchFg, bg = c.blue,    bold = true },
    CurSearch       = { fg = c.searchFg, bg = c.blue,    bold = true },
    Substitute      = { fg = c.searchFg, bg = c.red },

    -- ─── Messages & prompts ───────────────────────────────────────────────────
    ModeMsg         = { fg = c.green,  bold = true },
    MsgArea         = { fg = c.fg },
    MsgSeparator    = { fg = c.border },
    MoreMsg         = { fg = c.green,  bold = true },
    Question        = { fg = c.blue },
    ErrorMsg        = { fg = c.errorFg, bold = true },
    WarningMsg      = { fg = c.warnFg,  bold = true },
    WildMenu        = { fg = c.fg,      bg = c.selection },

    -- ─── Diffs ────────────────────────────────────────────────────────────────
    DiffAdd         = { fg = c.added,   bg = c.diffAddBg },
    DiffChange      = { fg = c.changed, bg = c.diffChangeBg },
    DiffDelete      = { fg = c.deleted, bg = c.diffDeleteBg },
    DiffText        = { fg = c.fg,      bg = c.diffTextBg, bold = true },
    Added           = { fg = c.added },
    Changed         = { fg = c.changed },
    Removed         = { fg = c.deleted },

    -- ─── Spell ────────────────────────────────────────────────────────────────
    SpellBad        = { undercurl = true, sp = c.red },
    SpellCap        = { undercurl = true, sp = c.yellow },
    SpellLocal      = { undercurl = true, sp = c.darkerBlue },
    SpellRare       = { undercurl = true, sp = c.pink },

    -- ─── Diagnostics ──────────────────────────────────────────────────────────
    DiagnosticError                = { fg = c.errorFg },
    DiagnosticWarn                 = { fg = c.warnFg },
    DiagnosticInfo                 = { fg = c.infoFg },
    DiagnosticHint                 = { fg = c.hintFg },
    DiagnosticOk                   = { fg = c.green },
    DiagnosticVirtualTextError     = { fg = c.errorFg, bg = c.errorBg, italic = true },
    DiagnosticVirtualTextWarn      = { fg = c.warnFg,  bg = c.warnBg,  italic = true },
    DiagnosticVirtualTextInfo      = { fg = c.infoFg,  bg = c.infoBg,  italic = true },
    DiagnosticVirtualTextHint      = { fg = c.hintFg,                  italic = true },
    DiagnosticUnderlineError       = { undercurl = true, sp = c.errorFg },
    DiagnosticUnderlineWarn        = { undercurl = true, sp = c.warnFg },
    DiagnosticUnderlineInfo        = { undercurl = true, sp = c.infoFg },
    DiagnosticUnderlineHint        = { undercurl = true, sp = c.hintFg },
    DiagnosticSignError            = { fg = c.errorFg, bg = bg },
    DiagnosticSignWarn             = { fg = c.warnFg,  bg = bg },
    DiagnosticSignInfo             = { fg = c.infoFg,  bg = bg },
    DiagnosticSignHint             = { fg = c.hintFg,  bg = bg },
    DiagnosticDeprecated           = { fg = c.maroon,  strikethrough = true },
    DiagnosticUnnecessary          = { fg = c.fgMuted, italic = true },

    -- ─── LSP ──────────────────────────────────────────────────────────────────
    LspReferenceText                = { bg = c.selectionDim },
    LspReferenceRead                = { bg = c.selectionDim },
    LspReferenceWrite               = { bg = c.selectionDim, bold = true },
    LspInlayHint                    = { fg = c.fgDisabled, italic = true },
    LspCodeLens                     = { fg = c.fgDisabled, italic = true },
    LspCodeLensSeparator            = { fg = c.border },
    LspSignatureActiveParameter     = { fg = c.yellow, bg = c.selectionDim, bold = true },

    -- ─── Standard syntax ──────────────────────────────────────────────────────
    Comment         = comment,
    Constant        = { fg = c.orange },
    String          = { fg = c.green },
    Character       = { fg = c.green },
    Number          = { fg = c.orange },
    Boolean         = { fg = c.orange, bold = true },
    Float           = { fg = c.orange },
    Identifier      = { fg = c.fg },
    Function        = { fg = c.purple },
    Statement       = { fg = c.lighterPurple },
    Conditional     = { fg = c.lighterPurple, bold = true },
    Repeat          = { fg = c.lighterPurple, bold = true },
    Label           = { fg = c.pink },
    Operator        = { fg = c.blue },
    Keyword         = { fg = c.lighterPurple, bold = true },
    Exception       = { fg = c.red,           bold = true },
    PreProc         = { fg = c.pink },
    Include         = { fg = c.darkerBlue },
    Define          = { fg = c.lighterPurple },
    Macro           = { fg = c.pink },
    PreCondit       = { fg = c.pink },
    Type            = { fg = c.blue },
    StorageClass    = { fg = c.lighterPurple, bold = true },
    Structure       = { fg = c.yellow },
    Typedef         = { fg = c.blue },
    Special         = { fg = c.pink },
    SpecialChar     = { fg = c.orange },
    Tag             = { fg = c.red },
    Delimiter       = { fg = c.fgMuted },
    SpecialComment  = { fg = c.grey,           italic = true },
    Debug           = { fg = c.red },
    Underlined      = { underline = true },
    Ignore          = { fg = c.fgDisabled },
    Error           = { fg = c.errorFg,        bg = c.errorBg },
    Todo            = { fg = c.yellow,         bold = true, italic = true },
    Bold            = { bold = true },
    Italic          = { italic = true },

    -- ─── Treesitter ───────────────────────────────────────────────────────────
    ["@comment"]                       = comment,
    ["@comment.documentation"]         = { fg = c.grey, italic = true },
    ["@comment.error"]                 = { fg = c.errorFg, bold = true },
    ["@comment.warning"]               = { fg = c.warnFg,  bold = true },
    ["@comment.note"]                  = { fg = c.infoFg,  bold = true },
    ["@comment.todo"]                  = { fg = c.yellow,  bold = true },

    ["@constant"]                      = { fg = c.orange },
    ["@constant.builtin"]              = { fg = c.orange, bold = true },
    ["@constant.macro"]                = { fg = c.pink },
    ["@string"]                        = { fg = c.green },
    ["@string.documentation"]          = { fg = c.green,      italic = true },
    ["@string.escape"]                 = { fg = c.yellow },
    ["@string.regexp"]                 = { fg = c.yellow },
    ["@string.special"]                = { fg = c.yellow },
    ["@string.special.url"]            = { fg = c.darkerBlue, underline = true },
    ["@string.special.symbol"]         = { fg = c.orange },
    ["@string.special.path"]           = { fg = c.darkerBlue },
    ["@character"]                     = { fg = c.green },
    ["@character.special"]             = { fg = c.yellow },
    ["@number"]                        = { fg = c.orange },
    ["@number.float"]                  = { fg = c.orange },
    ["@boolean"]                       = { fg = c.orange, bold = true },

    ["@type"]                          = { fg = c.blue },
    ["@type.builtin"]                  = { fg = c.blue,          bold = true },
    ["@type.definition"]               = { fg = c.blue },
    ["@type.qualifier"]                = { fg = c.lighterPurple },
    ["@attribute"]                     = { fg = c.yellow },
    ["@attribute.builtin"]             = { fg = c.yellow },

    ["@function"]                      = { fg = c.purple },
    ["@function.builtin"]              = { fg = c.purple, bold = true },
    ["@function.call"]                 = { fg = c.purple },
    ["@function.macro"]                = { fg = c.pink },
    ["@function.method"]               = { fg = c.purple },
    ["@function.method.call"]          = { fg = c.purple },
    ["@constructor"]                   = { fg = c.yellow },

    ["@keyword"]                       = { fg = c.lighterPurple, bold = true },
    ["@keyword.coroutine"]             = { fg = c.lighterPurple, bold = true },
    ["@keyword.debug"]                 = { fg = c.red },
    ["@keyword.directive"]             = { fg = c.pink },
    ["@keyword.exception"]             = { fg = c.red,           bold = true },
    ["@keyword.function"]              = { fg = c.lighterPurple, bold = true },
    ["@keyword.import"]                = { fg = c.darkerBlue },
    ["@keyword.modifier"]              = { fg = c.lighterPurple },
    ["@keyword.operator"]              = { fg = c.blue },
    ["@keyword.repeat"]                = { fg = c.lighterPurple, bold = true },
    ["@keyword.return"]                = { fg = c.red,           bold = true },
    ["@keyword.storage"]               = { fg = c.lighterPurple },
    ["@keyword.conditional"]           = { fg = c.lighterPurple, bold = true },
    ["@keyword.conditional.ternary"]   = { fg = c.blue },

    ["@variable"]                      = { fg = c.fg },
    ["@variable.builtin"]              = { fg = c.red,    italic = true },
    ["@variable.member"]               = { fg = c.yellow },
    ["@variable.parameter"]            = { fg = c.yellow, italic = true },
    ["@variable.parameter.builtin"]    = { fg = c.orange, italic = true },

    ["@label"]                         = { fg = c.pink },
    ["@module"]                        = { fg = c.darkerBlue },
    ["@module.builtin"]                = { fg = c.darkerBlue, bold = true },
    ["@namespace"]                     = { link = "@module" },

    ["@punctuation.bracket"]           = { fg = c.fgMuted },
    ["@punctuation.delimiter"]         = { fg = c.fgMuted },
    ["@punctuation.special"]           = { fg = c.blue },
    ["@operator"]                      = { fg = c.blue },

    -- Markup (Markdown, RST, Vimdoc…)
    ["@markup.heading"]                = { fg = c.lighterPurple, bold = true },
    ["@markup.heading.1"]              = { fg = c.red,           bold = true },
    ["@markup.heading.2"]              = { fg = c.orange,        bold = true },
    ["@markup.heading.3"]              = { fg = c.yellow,        bold = true },
    ["@markup.heading.4"]              = { fg = c.green,         bold = true },
    ["@markup.heading.5"]              = { fg = c.blue,          bold = true },
    ["@markup.heading.6"]              = { fg = c.lighterPurple, bold = true },
    ["@markup.italic"]                 = { italic = true },
    ["@markup.strong"]                 = { bold = true },
    ["@markup.strikethrough"]          = { strikethrough = true },
    ["@markup.underline"]              = { underline = true },
    ["@markup.quote"]                  = { fg = c.grey,          italic = true },
    ["@markup.link"]                   = { fg = c.darkerBlue,    underline = true },
    ["@markup.link.label"]             = { fg = c.blue },
    ["@markup.link.url"]               = { fg = c.darkerBlue,    underline = true },
    ["@markup.raw"]                    = { fg = c.green },
    ["@markup.raw.block"]              = { fg = c.green },
    ["@markup.list"]                   = { fg = c.pink },
    ["@markup.list.checked"]           = { fg = c.green },
    ["@markup.list.unchecked"]         = { fg = c.fgMuted },
    ["@markup.math"]                   = { fg = c.yellow },

    -- Tags (HTML, JSX, Svelte…)
    ["@tag"]                           = { fg = c.red },
    ["@tag.attribute"]                 = { fg = c.yellow },
    ["@tag.delimiter"]                 = { fg = c.fgMuted },
    ["@tag.builtin"]                   = { fg = c.red, bold = true },

    -- ─── LSP Semantic Tokens ──────────────────────────────────────────────────
    ["@lsp.type.boolean"]              = { link = "@boolean" },
    ["@lsp.type.builtinType"]          = { link = "@type.builtin" },
    ["@lsp.type.class"]                = { fg = c.yellow },
    ["@lsp.type.comment"]              = { link = "@comment" },
    ["@lsp.type.decorator"]            = { fg = c.pink },
    ["@lsp.type.enum"]                 = { fg = c.yellow },
    ["@lsp.type.enumMember"]           = { fg = c.orange },
    ["@lsp.type.event"]                = { fg = c.pink },
    ["@lsp.type.function"]             = { link = "@function" },
    ["@lsp.type.interface"]            = { fg = c.yellow, italic = true },
    ["@lsp.type.keyword"]              = { link = "@keyword" },
    ["@lsp.type.lifetime"]             = { fg = c.pink,   italic = true },
    ["@lsp.type.macro"]                = { link = "@function.macro" },
    ["@lsp.type.method"]               = { link = "@function.method" },
    ["@lsp.type.modifier"]             = { link = "@keyword.modifier" },
    ["@lsp.type.namespace"]            = { link = "@module" },
    ["@lsp.type.number"]               = { link = "@number" },
    ["@lsp.type.operator"]             = { link = "@operator" },
    ["@lsp.type.parameter"]            = { link = "@variable.parameter" },
    ["@lsp.type.property"]             = { fg = c.yellow },
    ["@lsp.type.regexp"]               = { link = "@string.regexp" },
    ["@lsp.type.selfKeyword"]          = { fg = c.red,    italic = true },
    ["@lsp.type.string"]               = { link = "@string" },
    ["@lsp.type.struct"]               = { fg = c.yellow },
    ["@lsp.type.type"]                 = { link = "@type" },
    ["@lsp.type.typeAlias"]            = { link = "@type.definition" },
    ["@lsp.type.typeParameter"]        = { fg = c.yellow, italic = true },
    ["@lsp.type.unresolvedReference"]  = { undercurl = true, sp = c.errorFg },
    ["@lsp.type.variable"]             = { link = "@variable" },
    ["@lsp.mod.deprecated"]            = { fg = c.maroon, strikethrough = true },
    ["@lsp.mod.readonly"]              = { bold = true },
    ["@lsp.mod.static"]                = { bold = true },
    ["@lsp.mod.async"]                 = { italic = true },
    ["@lsp.mod.defaultLibrary"]        = { bold = true },
    ["@lsp.mod.mutable"]               = { underline = true },
  }
end

return M
