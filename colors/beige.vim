" ==============================================================================
" Name:        Monochrome Beige
" Description: A washed-out beige tinted colorscheme for Neovim
" Author:      Claude
" License:     MIT
" ==============================================================================

set background=dark
hi clear
if exists('syntax_on')
  syntax reset
endif
let g:colors_name = 'monochrome-beige'

" ==============================================================================
" Color Palette (Beige-tinted grayscale)
" ==============================================================================
" Warm beige-tinted blacks and grays
let s:full_black  = '#0a0908'
let s:black       = '#12100e'
let s:gray_dark   = '#1c1a18'
let s:gray_darker = '#26241f'
let s:gray_medium = '#302e28'
let s:gray_mid    = '#3d3a33'
let s:gray_light  = '#4a463e'
let s:gray_lighter = '#58534a'

" Mid-tones with subtle beige warmth
let s:gray_subtle = '#6b6559'
let s:gray_hint   = '#7e7769'
let s:gray_muted  = '#918a7a'

" Lighter beige-grays
let s:gray_normal = '#a39d8d'
let s:gray_bright = '#b5afa0'
let s:gray_brighter = '#c7c2b3'
let s:gray_pale   = '#d9d5c6'
let s:gray_white  = '#e8e4d8'

" Warm off-whites
let s:white       = '#f0ece0'
let s:pure_white  = '#f8f6ed'

" ==============================================================================
" Editor UI
" ==============================================================================
exe 'hi Normal        guifg=' . s:white       . ' guibg=' . s:full_black
exe 'hi NormalFloat   guifg=' . s:white       . ' guibg=' . s:gray_medium
exe 'hi NormalNC      guifg=' . s:gray_pale   . ' guibg=' . s:gray_dark
exe 'hi Cursor        guifg=' . s:black       . ' guibg=' . s:white
exe 'hi CursorLine    guibg=' . s:gray_medium . ' gui=NONE'
exe 'hi CursorLineNr  guifg=' . s:white       . ' guibg=' . s:gray_medium
exe 'hi ColorColumn   guibg=' . s:gray_medium
exe 'hi Conceal       guifg=' . s:gray_muted  . ' guibg=' . s:gray_medium

" Line numbers
exe 'hi LineNr        guifg=' . s:gray_light  . ' guibg=' . s:gray_dark
exe 'hi LineNrAbove   guifg=' . s:gray_subtle . ' guibg=' . s:gray_dark
exe 'hi LineNrBelow   guifg=' . s:gray_subtle . ' guibg=' . s:gray_dark

" Folds
exe 'hi Folded        guifg=' . s:gray_normal . ' guibg=' . s:gray_medium
exe 'hi FoldColumn    guifg=' . s:gray_light  . ' guibg=' . s:gray_dark

" Sign column
exe 'hi SignColumn    guibg=' . s:gray_dark

" Window elements
exe 'hi VertSplit     guifg=' . s:gray_light  . ' guibg=' . s:gray_dark
exe 'hi WinSeparator  guifg=' . s:gray_light  . ' guibg=' . s:gray_dark
exe 'hi StatusLine    guifg=' . s:white       . ' guibg=' . s:gray_light
exe 'hi StatusLineNC  guifg=' . s:gray_normal . ' guibg=' . s:gray_medium
exe 'hi TabLine       guifg=' . s:gray_normal . ' guibg=' . s:gray_medium
exe 'hi TabLineFill   guifg=' . s:gray_normal . ' guibg=' . s:gray_dark
exe 'hi TabLineSel    guifg=' . s:white       . ' guibg=' . s:gray_light

" Visual selection
exe 'hi Visual        guibg=' . s:gray_light
exe 'hi VisualNOS     guibg=' . s:gray_mid

" Search
exe 'hi Search        guifg=' . s:black       . ' guibg=' . s:gray_normal . ' gui=NONE'
exe 'hi IncSearch     guifg=' . s:black       . ' guibg=' . s:white       . ' gui=NONE'
exe 'hi CurSearch     guifg=' . s:black       . ' guibg=' . s:white       . ' gui=NONE'
exe 'hi Substitute    guifg=' . s:black       . ' guibg=' . s:gray_bright . ' gui=NONE'

" Popup menu
exe 'hi Pmenu         guifg=' . s:white       . ' guibg=' . s:gray_medium
exe 'hi PmenuSel      guifg=' . s:black       . ' guibg=' . s:gray_bright . ' gui=bold'
exe 'hi PmenuSbar     guibg=' . s:gray_mid
exe 'hi PmenuThumb    guibg=' . s:gray_light

" Floating windows
exe 'hi FloatBorder   guifg=' . s:gray_light  . ' guibg=' . s:gray_medium
exe 'hi FloatTitle    guifg=' . s:white       . ' guibg=' . s:gray_medium . ' gui=bold'

" Messages
exe 'hi MsgArea       guifg=' . s:white       . ' guibg=' . s:gray_darker
exe 'hi ErrorMsg      guifg=' . s:pure_white  . ' guibg=' . s:gray_light  . ' gui=bold'
exe 'hi WarningMsg    guifg=' . s:white       . ' guibg=' . s:gray_mid    . ' gui=bold'
exe 'hi Question      guifg=' . s:gray_bright . ' gui=bold'
exe 'hi MoreMsg       guifg=' . s:gray_bright . ' gui=bold'
exe 'hi Title         guifg=' . s:white       . ' gui=bold'

" Diff
exe 'hi DiffAdd       guifg=' . s:white       . ' guibg=' . s:gray_medium . ' gui=NONE'
exe 'hi DiffChange    guifg=' . s:white       . ' guibg=' . s:gray_mid    . ' gui=NONE'
exe 'hi DiffDelete    guifg=' . s:gray_muted  . ' guibg=' . s:gray_dark   . ' gui=NONE'
exe 'hi DiffText      guifg=' . s:pure_white  . ' guibg=' . s:gray_light  . ' gui=bold'

" Spell checking
exe 'hi SpellBad      guifg=' . s:white       . ' gui=undercurl'
exe 'hi SpellCap      guifg=' . s:gray_bright . ' gui=undercurl'
exe 'hi SpellLocal    guifg=' . s:gray_normal . ' gui=undercurl'
exe 'hi SpellRare     guifg=' . s:gray_pale   . ' gui=undercurl'

" Misc
exe 'hi NonText       guifg=' . s:gray_mid
exe 'hi SpecialKey    guifg=' . s:gray_light
exe 'hi Whitespace    guifg=' . s:gray_mid
exe 'hi Directory     guifg=' . s:gray_bright
exe 'hi MatchParen    guifg=' . s:pure_white  . ' guibg=' . s:gray_light  . ' gui=bold'
exe 'hi QuickFixLine  guibg=' . s:gray_medium

" ==============================================================================
" Syntax Groups (Base)
" ==============================================================================
exe 'hi Comment       guifg=' . s:gray_subtle . ' gui=italic'
exe 'hi Constant      guifg=' . s:gray_brighter
exe 'hi String        guifg=' . s:gray_pale
exe 'hi Character     guifg=' . s:gray_pale
exe 'hi Number        guifg=' . s:gray_bright
exe 'hi Boolean       guifg=' . s:gray_bright
exe 'hi Float         guifg=' . s:gray_bright

exe 'hi Identifier    guifg=' . s:white
exe 'hi Function      guifg=' . s:gray_white   . ' gui=NONE'

exe 'hi Statement     guifg=' . s:white        . ' gui=bold'
exe 'hi Conditional   guifg=' . s:white        . ' gui=bold'
exe 'hi Repeat        guifg=' . s:white        . ' gui=bold'
exe 'hi Label         guifg=' . s:gray_bright  . ' gui=bold'
exe 'hi Operator      guifg=' . s:gray_brighter
exe 'hi Keyword       guifg=' . s:white        . ' gui=bold'
exe 'hi Exception     guifg=' . s:white        . ' gui=bold'

exe 'hi PreProc       guifg=' . s:gray_bright
exe 'hi Include       guifg=' . s:gray_bright
exe 'hi Define        guifg=' . s:gray_bright
exe 'hi Macro         guifg=' . s:gray_bright
exe 'hi PreCondit     guifg=' . s:gray_bright

exe 'hi Type          guifg=' . s:gray_white   . ' gui=NONE'
exe 'hi StorageClass  guifg=' . s:white        . ' gui=bold'
exe 'hi Structure     guifg=' . s:gray_white
exe 'hi Typedef       guifg=' . s:gray_white

exe 'hi Special       guifg=' . s:gray_brighter
exe 'hi SpecialChar   guifg=' . s:gray_brighter
exe 'hi Tag           guifg=' . s:gray_bright
exe 'hi Delimiter     guifg=' . s:gray_normal
exe 'hi SpecialComment guifg=' . s:gray_muted  . ' gui=bold'
exe 'hi Debug         guifg=' . s:gray_hint

exe 'hi Underlined    guifg=' . s:white        . ' gui=underline'
exe 'hi Ignore        guifg=' . s:gray_mid
exe 'hi Error         guifg=' . s:pure_white   . ' guibg=' . s:gray_light  . ' gui=bold'
exe 'hi Todo          guifg=' . s:black        . ' guibg=' . s:gray_bright . ' gui=bold'

" ==============================================================================
" TreeSitter Highlights
" ==============================================================================

" Variables
exe 'hi @variable              guifg=' . s:white
exe 'hi @variable.builtin      guifg=' . s:gray_bright . ' gui=italic'
exe 'hi @variable.parameter    guifg=' . s:gray_pale
exe 'hi @variable.parameter.builtin guifg=' . s:gray_bright . ' gui=italic'
exe 'hi @variable.member       guifg=' . s:gray_white

" Constants
exe 'hi @constant              guifg=' . s:gray_brighter
exe 'hi @constant.builtin      guifg=' . s:gray_bright . ' gui=italic'
exe 'hi @constant.macro        guifg=' . s:gray_bright

" Modules and namespaces
exe 'hi @module                guifg=' . s:gray_white
exe 'hi @module.builtin        guifg=' . s:gray_bright . ' gui=italic'
exe 'hi @label                 guifg=' . s:gray_bright . ' gui=bold'

" Strings
exe 'hi @string                guifg=' . s:gray_pale
exe 'hi @string.documentation  guifg=' . s:gray_normal . ' gui=italic'
exe 'hi @string.regexp         guifg=' . s:gray_bright
exe 'hi @string.escape         guifg=' . s:gray_brighter
exe 'hi @string.special        guifg=' . s:gray_brighter
exe 'hi @string.special.symbol guifg=' . s:gray_brighter
exe 'hi @string.special.path   guifg=' . s:gray_pale . ' gui=underline'
exe 'hi @string.special.url    guifg=' . s:gray_pale . ' gui=underline'

" Characters
exe 'hi @character             guifg=' . s:gray_pale
exe 'hi @character.special     guifg=' . s:gray_brighter

" Booleans and numbers
exe 'hi @boolean               guifg=' . s:gray_bright
exe 'hi @number                guifg=' . s:gray_bright
exe 'hi @number.float          guifg=' . s:gray_bright

" Types
exe 'hi @type                  guifg=' . s:gray_white
exe 'hi @type.builtin          guifg=' . s:gray_bright . ' gui=italic'
exe 'hi @type.definition       guifg=' . s:gray_white

" Attributes
exe 'hi @attribute             guifg=' . s:gray_bright
exe 'hi @attribute.builtin     guifg=' . s:gray_bright . ' gui=italic'
exe 'hi @property              guifg=' . s:gray_white

" Functions
exe 'hi @function              guifg=' . s:gray_white
exe 'hi @function.builtin      guifg=' . s:gray_bright . ' gui=italic'
exe 'hi @function.call         guifg=' . s:gray_white
exe 'hi @function.macro        guifg=' . s:gray_bright

exe 'hi @function.method       guifg=' . s:gray_white
exe 'hi @function.method.call  guifg=' . s:gray_white

exe 'hi @constructor           guifg=' . s:gray_white . ' gui=bold'
exe 'hi @operator              guifg=' . s:gray_brighter

" Keywords
exe 'hi @keyword               guifg=' . s:white . ' gui=bold'
exe 'hi @keyword.coroutine     guifg=' . s:white . ' gui=bold'
exe 'hi @keyword.function      guifg=' . s:white . ' gui=bold'
exe 'hi @keyword.operator      guifg=' . s:gray_brighter . ' gui=bold'
exe 'hi @keyword.import        guifg=' . s:gray_bright . ' gui=bold'
exe 'hi @keyword.type          guifg=' . s:white . ' gui=bold'
exe 'hi @keyword.modifier      guifg=' . s:white . ' gui=bold'
exe 'hi @keyword.repeat        guifg=' . s:white . ' gui=bold'
exe 'hi @keyword.return        guifg=' . s:white . ' gui=bold'
exe 'hi @keyword.debug         guifg=' . s:gray_bright . ' gui=bold'
exe 'hi @keyword.exception     guifg=' . s:white . ' gui=bold'

exe 'hi @keyword.conditional   guifg=' . s:white . ' gui=bold'
exe 'hi @keyword.conditional.ternary guifg=' . s:gray_brighter

exe 'hi @keyword.directive     guifg=' . s:gray_bright
exe 'hi @keyword.directive.define guifg=' . s:gray_bright

" Punctuation
exe 'hi @punctuation.delimiter guifg=' . s:gray_normal
exe 'hi @punctuation.bracket   guifg=' . s:gray_normal
exe 'hi @punctuation.special   guifg=' . s:gray_brighter

" Comments
exe 'hi @comment               guifg=' . s:gray_subtle . ' gui=italic'
exe 'hi @comment.documentation guifg=' . s:gray_normal . ' gui=italic'

exe 'hi @comment.error         guifg=' . s:pure_white . ' guibg=' . s:gray_light . ' gui=bold'
exe 'hi @comment.warning       guifg=' . s:white . ' guibg=' . s:gray_mid . ' gui=bold'
exe 'hi @comment.todo          guifg=' . s:black . ' guibg=' . s:gray_bright . ' gui=bold'
exe 'hi @comment.note          guifg=' . s:white . ' guibg=' . s:gray_medium . ' gui=bold'

" Markup (for Markdown, etc.)
exe 'hi @markup.strong         gui=bold'
exe 'hi @markup.italic         gui=italic'
exe 'hi @markup.strikethrough  gui=strikethrough'
exe 'hi @markup.underline      gui=underline'

exe 'hi @markup.heading        guifg=' . s:white . ' gui=bold'
exe 'hi @markup.heading.1      guifg=' . s:pure_white . ' gui=bold'
exe 'hi @markup.heading.2      guifg=' . s:white . ' gui=bold'
exe 'hi @markup.heading.3      guifg=' . s:gray_white . ' gui=bold'
exe 'hi @markup.heading.4      guifg=' . s:gray_pale . ' gui=bold'
exe 'hi @markup.heading.5      guifg=' . s:gray_bright . ' gui=bold'
exe 'hi @markup.heading.6      guifg=' . s:gray_normal . ' gui=bold'

exe 'hi @markup.quote          guifg=' . s:gray_normal . ' gui=italic'
exe 'hi @markup.math           guifg=' . s:gray_brighter

exe 'hi @markup.link           guifg=' . s:gray_bright . ' gui=underline'
exe 'hi @markup.link.label     guifg=' . s:gray_pale
exe 'hi @markup.link.url       guifg=' . s:gray_bright . ' gui=underline'

exe 'hi @markup.raw            guifg=' . s:gray_pale . ' guibg=' . s:gray_medium
exe 'hi @markup.raw.block      guifg=' . s:gray_pale . ' guibg=' . s:gray_medium

exe 'hi @markup.list           guifg=' . s:gray_brighter
exe 'hi @markup.list.checked   guifg=' . s:gray_bright
exe 'hi @markup.list.unchecked guifg=' . s:gray_normal

" Diff
exe 'hi @diff.plus             guifg=' . s:white . ' guibg=' . s:gray_medium
exe 'hi @diff.minus            guifg=' . s:gray_muted . ' guibg=' . s:gray_dark
exe 'hi @diff.delta            guifg=' . s:white . ' guibg=' . s:gray_mid

" Tags (XML/HTML)
exe 'hi @tag                   guifg=' . s:gray_bright
exe 'hi @tag.builtin           guifg=' . s:gray_bright . ' gui=italic'
exe 'hi @tag.attribute         guifg=' . s:gray_white
exe 'hi @tag.delimiter         guifg=' . s:gray_normal

" ==============================================================================
" LSP Semantic Tokens
" ==============================================================================

" Semantic token types
exe 'hi @lsp.type.class            guifg=' . s:gray_white
exe 'hi @lsp.type.decorator        guifg=' . s:gray_bright
exe 'hi @lsp.type.enum             guifg=' . s:gray_white
exe 'hi @lsp.type.enumMember       guifg=' . s:gray_brighter
exe 'hi @lsp.type.function         guifg=' . s:gray_white
exe 'hi @lsp.type.interface        guifg=' . s:gray_white
exe 'hi @lsp.type.macro            guifg=' . s:gray_bright
exe 'hi @lsp.type.method           guifg=' . s:gray_white
exe 'hi @lsp.type.namespace        guifg=' . s:gray_white
exe 'hi @lsp.type.parameter        guifg=' . s:gray_pale
exe 'hi @lsp.type.property         guifg=' . s:gray_white
exe 'hi @lsp.type.struct           guifg=' . s:gray_white
exe 'hi @lsp.type.type             guifg=' . s:gray_white
exe 'hi @lsp.type.typeParameter    guifg=' . s:gray_white
exe 'hi @lsp.type.variable         guifg=' . s:white

" Semantic token modifiers
exe 'hi @lsp.mod.abstract          gui=italic'
exe 'hi @lsp.mod.async             gui=italic'
exe 'hi @lsp.mod.declaration       gui=bold'
exe 'hi @lsp.mod.defaultLibrary    gui=italic'
exe 'hi @lsp.mod.definition        gui=bold'
exe 'hi @lsp.mod.deprecated        gui=strikethrough'
exe 'hi @lsp.mod.documentation     gui=italic'
exe 'hi @lsp.mod.modification      gui=underline'
exe 'hi @lsp.mod.readonly          gui=italic'
exe 'hi @lsp.mod.static            gui=bold'

" Type modifiers
exe 'hi @lsp.typemod.class.defaultLibrary     guifg=' . s:gray_bright . ' gui=italic'
exe 'hi @lsp.typemod.function.defaultLibrary  guifg=' . s:gray_bright . ' gui=italic'
exe 'hi @lsp.typemod.method.defaultLibrary    guifg=' . s:gray_bright . ' gui=italic'
exe 'hi @lsp.typemod.variable.defaultLibrary  guifg=' . s:gray_bright . ' gui=italic'
exe 'hi @lsp.typemod.variable.readonly        guifg=' . s:gray_brighter . ' gui=italic'

" ==============================================================================
" Diagnostics
" ==============================================================================
exe 'hi DiagnosticError           guifg=' . s:white
exe 'hi DiagnosticWarn            guifg=' . s:gray_bright
exe 'hi DiagnosticInfo            guifg=' . s:gray_normal
exe 'hi DiagnosticHint            guifg=' . s:gray_muted

exe 'hi DiagnosticVirtualTextError guifg=' . s:gray_light . ' gui=italic'
exe 'hi DiagnosticVirtualTextWarn  guifg=' . s:gray_normal . ' gui=italic'
exe 'hi DiagnosticVirtualTextInfo  guifg=' . s:gray_subtle . ' gui=italic'
exe 'hi DiagnosticVirtualTextHint  guifg=' . s:gray_subtle . ' gui=italic'

exe 'hi DiagnosticUnderlineError  gui=undercurl'
exe 'hi DiagnosticUnderlineWarn   gui=undercurl'
exe 'hi DiagnosticUnderlineInfo   gui=undercurl'
exe 'hi DiagnosticUnderlineHint   gui=undercurl'

exe 'hi DiagnosticSignError       guifg=' . s:white       . ' guibg=' . s:gray_dark
exe 'hi DiagnosticSignWarn        guifg=' . s:gray_bright . ' guibg=' . s:gray_dark
exe 'hi DiagnosticSignInfo        guifg=' . s:gray_normal . ' guibg=' . s:gray_dark
exe 'hi DiagnosticSignHint        guifg=' . s:gray_muted  . ' guibg=' . s:gray_dark

" ==============================================================================
" Git Signs (gitsigns.nvim)
" ==============================================================================
exe 'hi GitSignsAdd               guifg=' . s:gray_bright . ' guibg=' . s:gray_dark
exe 'hi GitSignsChange            guifg=' . s:gray_normal . ' guibg=' . s:gray_dark
exe 'hi GitSignsDelete            guifg=' . s:gray_muted  . ' guibg=' . s:gray_dark

exe 'hi GitSignsAddInline         guifg=' . s:white . ' guibg=' . s:gray_medium
exe 'hi GitSignsChangeInline      guifg=' . s:white . ' guibg=' . s:gray_mid
exe 'hi GitSignsDeleteInline      guifg=' . s:gray_muted . ' guibg=' . s:gray_dark

" ==============================================================================
" Telescope (telescope.nvim)
" ==============================================================================
exe 'hi TelescopeBorder           guifg=' . s:gray_light . ' guibg=' . s:gray_medium
exe 'hi TelescopeNormal           guifg=' . s:white . ' guibg=' . s:gray_medium
exe 'hi TelescopePromptPrefix     guifg=' . s:gray_brighter
exe 'hi TelescopeSelection        guifg=' . s:white . ' guibg=' . s:gray_light . ' gui=bold'
exe 'hi TelescopeMatching         guifg=' . s:pure_white . ' gui=bold'

" ==============================================================================
" Neo-tree (neo-tree.nvim)
" ==============================================================================
exe 'hi NeoTreeNormal             guifg=' . s:white . ' guibg=' . s:gray_dark
exe 'hi NeoTreeNormalNC           guifg=' . s:gray_normal . ' guibg=' . s:gray_dark
exe 'hi NeoTreeDirectoryIcon      guifg=' . s:gray_bright
exe 'hi NeoTreeDirectoryName      guifg=' . s:gray_bright
exe 'hi NeoTreeFileName           guifg=' . s:white
exe 'hi NeoTreeFileIcon           guifg=' . s:gray_normal
exe 'hi NeoTreeGitModified        guifg=' . s:gray_normal
exe 'hi NeoTreeGitAdded           guifg=' . s:gray_bright
exe 'hi NeoTreeGitDeleted         guifg=' . s:gray_muted

" ==============================================================================
" Which-key (which-key.nvim)
" ==============================================================================
exe 'hi WhichKey                  guifg=' . s:white
exe 'hi WhichKeyGroup             guifg=' . s:gray_bright
exe 'hi WhichKeyDesc              guifg=' . s:gray_normal
exe 'hi WhichKeySeparator         guifg=' . s:gray_muted
exe 'hi WhichKeyFloat             guibg=' . s:gray_medium
exe 'hi WhichKeyBorder            guifg=' . s:gray_light . ' guibg=' . s:gray_medium

" ==============================================================================
" CMP (nvim-cmp)
" ==============================================================================
exe 'hi CmpItemAbbr               guifg=' . s:white
exe 'hi CmpItemAbbrDeprecated     guifg=' . s:gray_muted . ' gui=strikethrough'
exe 'hi CmpItemAbbrMatch          guifg=' . s:pure_white . ' gui=bold'
exe 'hi CmpItemAbbrMatchFuzzy     guifg=' . s:white . ' gui=bold'
exe 'hi CmpItemKind               guifg=' . s:gray_bright
exe 'hi CmpItemMenu               guifg=' . s:gray_normal

" ==============================================================================
" Indent Blankline (indent-blankline.nvim)
" ==============================================================================
exe 'hi IblIndent                 guifg=' . s:gray_mid . ' gui=nocombine'
exe 'hi IblScope                  guifg=' . s:gray_light . ' gui=nocombine'
exe 'hi IblWhitespace             guifg=' . s:gray_mid . ' gui=nocombine'

" ==============================================================================
" Notify (nvim-notify)
" ==============================================================================
exe 'hi NotifyERRORBorder         guifg=' . s:gray_light
exe 'hi NotifyWARNBorder          guifg=' . s:gray_normal
exe 'hi NotifyINFOBorder          guifg=' . s:gray_muted
exe 'hi NotifyDEBUGBorder         guifg=' . s:gray_subtle
exe 'hi NotifyTRACEBorder         guifg=' . s:gray_mid
exe 'hi NotifyERRORIcon           guifg=' . s:white
exe 'hi NotifyWARNIcon            guifg=' . s:gray_bright
exe 'hi NotifyINFOIcon            guifg=' . s:gray_normal
exe 'hi NotifyDEBUGIcon           guifg=' . s:gray_muted
exe 'hi NotifyTRACEIcon           guifg=' . s:gray_subtle
exe 'hi NotifyERRORTitle          guifg=' . s:white . ' gui=bold'
exe 'hi NotifyWARNTitle           guifg=' . s:gray_bright . ' gui=bold'
exe 'hi NotifyINFOTitle           guifg=' . s:gray_normal . ' gui=bold'
exe 'hi NotifyDEBUGTitle          guifg=' . s:gray_muted . ' gui=bold'
exe 'hi NotifyTRACETitle          guifg=' . s:gray_subtle . ' gui=bold'

" ==============================================================================
" Terminal
" ==============================================================================
let g:terminal_color_0  = s:gray_dark
let g:terminal_color_1  = s:gray_muted
let g:terminal_color_2  = s:gray_normal
let g:terminal_color_3  = s:gray_bright
let g:terminal_color_4  = s:gray_pale
let g:terminal_color_5  = s:gray_white
let g:terminal_color_6  = s:white
let g:terminal_color_7  = s:pure_white
let g:terminal_color_8  = s:gray_mid
let g:terminal_color_9  = s:gray_subtle
let g:terminal_color_10 = s:gray_hint
let g:terminal_color_11 = s:gray_muted
let g:terminal_color_12 = s:gray_normal
let g:terminal_color_13 = s:gray_bright
let g:terminal_color_14 = s:gray_pale
let g:terminal_color_15 = s:white
