" ==============================================================================
" Name:        Nocturne
" Description: A dark colorscheme with muted colors on black background
" Author:      Claude
" License:     MIT
" ==============================================================================

set background=dark
hi clear
if exists('syntax_on')
  syntax reset
endif
let g:colors_name = 'nocturne'

" ==============================================================================
" Color Palette (Black background with muted colors)
" ==============================================================================
" Base grayscale
let s:black       = '#000000'
let s:gray_dark   = '#0f0f0f'
let s:gray_darker = '#1a1a1a'
let s:gray_medium = '#262626'
let s:gray_mid    = '#333333'
let s:gray_light  = '#4a4a4a'
let s:gray_lighter = '#5a5a5a'
let s:gray_subtle = '#6a6a6a'
let s:gray_hint   = '#7a7a7a'
let s:gray_muted  = '#8a8a8a'
let s:gray_normal = '#9a9a9a'
let s:gray_bright = '#aaaaaa'
let s:gray_pale   = '#c0c0c0'
let s:gray_white  = '#d0d0d0'
let s:white       = '#e0e0e0'
let s:pure_white  = '#f0f0f0'

" Muted color accents
let s:red_muted      = '#8b5f5f'
let s:red_dim        = '#a06060'
let s:orange_muted   = '#8b7355'
let s:orange_dim     = '#a08060'
let s:yellow_muted   = '#8b8b5f'
let s:yellow_dim     = '#9a9a68'
let s:green_muted    = '#5f7a5f'
let s:green_dim      = '#6a8a6a'
let s:cyan_muted     = '#5f7a7a'
let s:cyan_dim       = '#6a8a8a'
let s:blue_muted     = '#5f6f8b'
let s:blue_dim       = '#6a7a9a'
let s:purple_muted   = '#7a5f7a'
let s:purple_dim     = '#8a6a8a'
let s:magenta_muted  = '#8b5f7a'
let s:magenta_dim    = '#9a6a8a'

" ==============================================================================
" Editor UI
" ==============================================================================
exe 'hi Normal        guifg=' . s:white       . ' guibg=' . s:black
exe 'hi NormalFloat   guifg=' . s:white       . ' guibg=' . s:gray_darker
exe 'hi NormalNC      guifg=' . s:gray_pale   . ' guibg=' . s:black
exe 'hi Cursor        guifg=' . s:black       . ' guibg=' . s:white
exe 'hi CursorLine    guibg=' . s:gray_dark   . ' gui=NONE'
exe 'hi CursorLineNr  guifg=' . s:cyan_dim    . ' guibg=' . s:gray_dark . ' gui=bold'
exe 'hi ColorColumn   guibg=' . s:gray_dark
exe 'hi Conceal       guifg=' . s:gray_muted  . ' guibg=' . s:gray_darker

" Line numbers
exe 'hi LineNr        guifg=' . s:gray_light  . ' guibg=' . s:black
exe 'hi LineNrAbove   guifg=' . s:gray_subtle . ' guibg=' . s:black
exe 'hi LineNrBelow   guifg=' . s:gray_subtle . ' guibg=' . s:black

" Folds
exe 'hi Folded        guifg=' . s:cyan_muted  . ' guibg=' . s:gray_darker
exe 'hi FoldColumn    guifg=' . s:gray_light  . ' guibg=' . s:black

" Sign column
exe 'hi SignColumn    guibg=' . s:black

" Window elements
exe 'hi VertSplit     guifg=' . s:gray_medium . ' guibg=' . s:black
exe 'hi WinSeparator  guifg=' . s:gray_medium . ' guibg=' . s:black
exe 'hi StatusLine    guifg=' . s:cyan_dim    . ' guibg=' . s:gray_medium . ' gui=NONE'
exe 'hi StatusLineNC  guifg=' . s:gray_normal . ' guibg=' . s:gray_darker
exe 'hi TabLine       guifg=' . s:gray_normal . ' guibg=' . s:gray_darker
exe 'hi TabLineFill   guifg=' . s:gray_normal . ' guibg=' . s:black
exe 'hi TabLineSel    guifg=' . s:cyan_dim    . ' guibg=' . s:gray_medium . ' gui=bold'

" Visual selection
exe 'hi Visual        guibg=' . s:gray_medium
exe 'hi VisualNOS     guibg=' . s:gray_mid

" Search
exe 'hi Search        guifg=' . s:black       . ' guibg=' . s:yellow_dim  . ' gui=NONE'
exe 'hi IncSearch     guifg=' . s:black       . ' guibg=' . s:orange_dim  . ' gui=NONE'
exe 'hi CurSearch     guifg=' . s:black       . ' guibg=' . s:orange_dim  . ' gui=NONE'
exe 'hi Substitute    guifg=' . s:black       . ' guibg=' . s:green_dim   . ' gui=NONE'

" Popup menu
exe 'hi Pmenu         guifg=' . s:white       . ' guibg=' . s:gray_darker
exe 'hi PmenuSel      guifg=' . s:black       . ' guibg=' . s:cyan_muted  . ' gui=bold'
exe 'hi PmenuSbar     guibg=' . s:gray_medium
exe 'hi PmenuThumb    guibg=' . s:gray_light

" Floating windows
exe 'hi FloatBorder   guifg=' . s:gray_light  . ' guibg=' . s:gray_darker
exe 'hi FloatTitle    guifg=' . s:cyan_dim    . ' guibg=' . s:gray_darker . ' gui=bold'

" Messages
exe 'hi MsgArea       guifg=' . s:white       . ' guibg=' . s:black
exe 'hi ErrorMsg      guifg=' . s:red_dim     . ' guibg=' . s:black       . ' gui=bold'
exe 'hi WarningMsg    guifg=' . s:yellow_dim  . ' guibg=' . s:black       . ' gui=bold'
exe 'hi Question      guifg=' . s:green_dim   . ' gui=bold'
exe 'hi MoreMsg       guifg=' . s:cyan_dim    . ' gui=bold'
exe 'hi Title         guifg=' . s:cyan_dim    . ' gui=bold'

" Diff
exe 'hi DiffAdd       guifg=' . s:green_dim   . ' guibg=' . s:gray_dark   . ' gui=NONE'
exe 'hi DiffChange    guifg=' . s:yellow_dim  . ' guibg=' . s:gray_dark   . ' gui=NONE'
exe 'hi DiffDelete    guifg=' . s:red_muted   . ' guibg=' . s:gray_dark   . ' gui=NONE'
exe 'hi DiffText      guifg=' . s:orange_dim  . ' guibg=' . s:gray_medium . ' gui=bold'

" Spell checking
exe 'hi SpellBad      guifg=' . s:red_dim     . ' gui=undercurl'
exe 'hi SpellCap      guifg=' . s:yellow_dim  . ' gui=undercurl'
exe 'hi SpellLocal    guifg=' . s:cyan_dim    . ' gui=undercurl'
exe 'hi SpellRare     guifg=' . s:magenta_dim . ' gui=undercurl'

" Misc
exe 'hi NonText       guifg=' . s:gray_medium
exe 'hi SpecialKey    guifg=' . s:gray_light
exe 'hi Whitespace    guifg=' . s:gray_medium
exe 'hi Directory     guifg=' . s:blue_dim
exe 'hi MatchParen    guifg=' . s:orange_dim  . ' guibg=' . s:gray_medium . ' gui=bold'
exe 'hi QuickFixLine  guibg=' . s:gray_darker

" ==============================================================================
" Syntax Groups (Base)
" ==============================================================================
exe 'hi Comment       guifg=' . s:gray_subtle . ' gui=italic'
exe 'hi Constant      guifg=' . s:orange_muted
exe 'hi String        guifg=' . s:green_muted
exe 'hi Character     guifg=' . s:green_dim
exe 'hi Number        guifg=' . s:orange_dim
exe 'hi Boolean       guifg=' . s:orange_dim
exe 'hi Float         guifg=' . s:orange_dim

exe 'hi Identifier    guifg=' . s:white
exe 'hi Function      guifg=' . s:blue_dim     . ' gui=NONE'

exe 'hi Statement     guifg=' . s:purple_muted . ' gui=bold'
exe 'hi Conditional   guifg=' . s:purple_muted . ' gui=bold'
exe 'hi Repeat        guifg=' . s:purple_muted . ' gui=bold'
exe 'hi Label         guifg=' . s:purple_dim   . ' gui=bold'
exe 'hi Operator      guifg=' . s:cyan_muted
exe 'hi Keyword       guifg=' . s:purple_muted . ' gui=bold'
exe 'hi Exception     guifg=' . s:red_muted    . ' gui=bold'

exe 'hi PreProc       guifg=' . s:magenta_muted
exe 'hi Include       guifg=' . s:magenta_muted
exe 'hi Define        guifg=' . s:magenta_muted
exe 'hi Macro         guifg=' . s:magenta_dim
exe 'hi PreCondit     guifg=' . s:magenta_muted

exe 'hi Type          guifg=' . s:yellow_muted . ' gui=NONE'
exe 'hi StorageClass  guifg=' . s:purple_muted . ' gui=bold'
exe 'hi Structure     guifg=' . s:yellow_dim
exe 'hi Typedef       guifg=' . s:yellow_muted

exe 'hi Special       guifg=' . s:cyan_muted
exe 'hi SpecialChar   guifg=' . s:cyan_dim
exe 'hi Tag           guifg=' . s:cyan_muted
exe 'hi Delimiter     guifg=' . s:gray_normal
exe 'hi SpecialComment guifg=' . s:gray_hint   . ' gui=bold'
exe 'hi Debug         guifg=' . s:red_muted

exe 'hi Underlined    guifg=' . s:blue_dim     . ' gui=underline'
exe 'hi Ignore        guifg=' . s:gray_medium
exe 'hi Error         guifg=' . s:red_dim      . ' guibg=' . s:gray_dark   . ' gui=bold'
exe 'hi Todo          guifg=' . s:black        . ' guibg=' . s:yellow_dim  . ' gui=bold'

" ==============================================================================
" TreeSitter Highlights
" ==============================================================================

" Variables
exe 'hi @variable              guifg=' . s:white
exe 'hi @variable.builtin      guifg=' . s:red_muted . ' gui=italic'
exe 'hi @variable.parameter    guifg=' . s:orange_muted
exe 'hi @variable.parameter.builtin guifg=' . s:red_muted . ' gui=italic'
exe 'hi @variable.member       guifg=' . s:white

" Constants
exe 'hi @constant              guifg=' . s:orange_muted
exe 'hi @constant.builtin      guifg=' . s:red_muted . ' gui=italic'
exe 'hi @constant.macro        guifg=' . s:magenta_muted

" Modules and namespaces
exe 'hi @module                guifg=' . s:cyan_muted
exe 'hi @module.builtin        guifg=' . s:cyan_dim . ' gui=italic'
exe 'hi @label                 guifg=' . s:purple_dim . ' gui=bold'

" Strings
exe 'hi @string                guifg=' . s:green_muted
exe 'hi @string.documentation  guifg=' . s:gray_hint . ' gui=italic'
exe 'hi @string.regexp         guifg=' . s:green_dim
exe 'hi @string.escape         guifg=' . s:cyan_dim
exe 'hi @string.special        guifg=' . s:cyan_muted
exe 'hi @string.special.symbol guifg=' . s:cyan_dim
exe 'hi @string.special.path   guifg=' . s:green_dim . ' gui=underline'
exe 'hi @string.special.url    guifg=' . s:blue_dim . ' gui=underline'

" Characters
exe 'hi @character             guifg=' . s:green_dim
exe 'hi @character.special     guifg=' . s:cyan_dim

" Booleans and numbers
exe 'hi @boolean               guifg=' . s:orange_dim
exe 'hi @number                guifg=' . s:orange_dim
exe 'hi @number.float          guifg=' . s:orange_dim

" Types
exe 'hi @type                  guifg=' . s:yellow_muted
exe 'hi @type.builtin          guifg=' . s:yellow_dim . ' gui=italic'
exe 'hi @type.definition       guifg=' . s:yellow_dim

" Attributes
exe 'hi @attribute             guifg=' . s:magenta_muted
exe 'hi @attribute.builtin     guifg=' . s:magenta_dim . ' gui=italic'
exe 'hi @property              guifg=' . s:white

" Functions
exe 'hi @function              guifg=' . s:blue_dim
exe 'hi @function.builtin      guifg=' . s:blue_muted . ' gui=italic'
exe 'hi @function.call         guifg=' . s:blue_dim
exe 'hi @function.macro        guifg=' . s:magenta_dim

exe 'hi @function.method       guifg=' . s:blue_dim
exe 'hi @function.method.call  guifg=' . s:blue_dim

exe 'hi @constructor           guifg=' . s:yellow_dim . ' gui=bold'
exe 'hi @operator              guifg=' . s:cyan_muted

" Keywords
exe 'hi @keyword               guifg=' . s:purple_muted . ' gui=bold'
exe 'hi @keyword.coroutine     guifg=' . s:purple_dim . ' gui=bold'
exe 'hi @keyword.function      guifg=' . s:purple_muted . ' gui=bold'
exe 'hi @keyword.operator      guifg=' . s:cyan_muted . ' gui=bold'
exe 'hi @keyword.import        guifg=' . s:magenta_muted . ' gui=bold'
exe 'hi @keyword.type          guifg=' . s:purple_muted . ' gui=bold'
exe 'hi @keyword.modifier      guifg=' . s:purple_muted . ' gui=bold'
exe 'hi @keyword.repeat        guifg=' . s:purple_muted . ' gui=bold'
exe 'hi @keyword.return        guifg=' . s:purple_muted . ' gui=bold'
exe 'hi @keyword.debug         guifg=' . s:red_muted . ' gui=bold'
exe 'hi @keyword.exception     guifg=' . s:red_muted . ' gui=bold'

exe 'hi @keyword.conditional   guifg=' . s:purple_muted . ' gui=bold'
exe 'hi @keyword.conditional.ternary guifg=' . s:purple_dim

exe 'hi @keyword.directive     guifg=' . s:magenta_muted
exe 'hi @keyword.directive.define guifg=' . s:magenta_muted

" Punctuation
exe 'hi @punctuation.delimiter guifg=' . s:gray_normal
exe 'hi @punctuation.bracket   guifg=' . s:gray_bright
exe 'hi @punctuation.special   guifg=' . s:cyan_muted

" Comments
exe 'hi @comment               guifg=' . s:gray_subtle . ' gui=italic'
exe 'hi @comment.documentation guifg=' . s:gray_hint . ' gui=italic'

exe 'hi @comment.error         guifg=' . s:red_dim . ' guibg=' . s:gray_dark . ' gui=bold'
exe 'hi @comment.warning       guifg=' . s:yellow_dim . ' guibg=' . s:gray_dark . ' gui=bold'
exe 'hi @comment.todo          guifg=' . s:black . ' guibg=' . s:yellow_dim . ' gui=bold'
exe 'hi @comment.note          guifg=' . s:cyan_dim . ' guibg=' . s:gray_dark . ' gui=bold'

" Markup (for Markdown, etc.)
exe 'hi @markup.strong         guifg=' . s:white . ' gui=bold'
exe 'hi @markup.italic         guifg=' . s:white . ' gui=italic'
exe 'hi @markup.strikethrough  guifg=' . s:gray_muted . ' gui=strikethrough'
exe 'hi @markup.underline      gui=underline'

exe 'hi @markup.heading        guifg=' . s:cyan_dim . ' gui=bold'
exe 'hi @markup.heading.1      guifg=' . s:cyan_dim . ' gui=bold'
exe 'hi @markup.heading.2      guifg=' . s:blue_dim . ' gui=bold'
exe 'hi @markup.heading.3      guifg=' . s:purple_dim . ' gui=bold'
exe 'hi @markup.heading.4      guifg=' . s:magenta_dim . ' gui=bold'
exe 'hi @markup.heading.5      guifg=' . s:yellow_dim . ' gui=bold'
exe 'hi @markup.heading.6      guifg=' . s:orange_dim . ' gui=bold'

exe 'hi @markup.quote          guifg=' . s:gray_hint . ' gui=italic'
exe 'hi @markup.math           guifg=' . s:yellow_muted

exe 'hi @markup.link           guifg=' . s:blue_dim . ' gui=underline'
exe 'hi @markup.link.label     guifg=' . s:cyan_dim
exe 'hi @markup.link.url       guifg=' . s:blue_muted . ' gui=underline'

exe 'hi @markup.raw            guifg=' . s:green_muted . ' guibg=' . s:gray_dark
exe 'hi @markup.raw.block      guifg=' . s:green_muted . ' guibg=' . s:gray_dark

exe 'hi @markup.list           guifg=' . s:cyan_muted
exe 'hi @markup.list.checked   guifg=' . s:green_dim
exe 'hi @markup.list.unchecked guifg=' . s:gray_normal

" Diff
exe 'hi @diff.plus             guifg=' . s:green_dim . ' guibg=' . s:gray_dark
exe 'hi @diff.minus            guifg=' . s:red_muted . ' guibg=' . s:gray_dark
exe 'hi @diff.delta            guifg=' . s:yellow_dim . ' guibg=' . s:gray_dark

" Tags (XML/HTML)
exe 'hi @tag                   guifg=' . s:cyan_muted
exe 'hi @tag.builtin           guifg=' . s:cyan_dim . ' gui=italic'
exe 'hi @tag.attribute         guifg=' . s:yellow_muted
exe 'hi @tag.delimiter         guifg=' . s:gray_normal

" ==============================================================================
" LSP Semantic Tokens
" ==============================================================================

" Semantic token types
exe 'hi @lsp.type.class            guifg=' . s:yellow_muted
exe 'hi @lsp.type.decorator        guifg=' . s:magenta_muted
exe 'hi @lsp.type.enum             guifg=' . s:yellow_dim
exe 'hi @lsp.type.enumMember       guifg=' . s:orange_muted
exe 'hi @lsp.type.function         guifg=' . s:blue_dim
exe 'hi @lsp.type.interface        guifg=' . s:yellow_muted
exe 'hi @lsp.type.macro            guifg=' . s:magenta_dim
exe 'hi @lsp.type.method           guifg=' . s:blue_dim
exe 'hi @lsp.type.namespace        guifg=' . s:cyan_muted
exe 'hi @lsp.type.parameter        guifg=' . s:orange_muted
exe 'hi @lsp.type.property         guifg=' . s:white
exe 'hi @lsp.type.struct           guifg=' . s:yellow_muted
exe 'hi @lsp.type.type             guifg=' . s:yellow_muted
exe 'hi @lsp.type.typeParameter    guifg=' . s:yellow_dim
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
exe 'hi @lsp.typemod.class.defaultLibrary     guifg=' . s:yellow_dim . ' gui=italic'
exe 'hi @lsp.typemod.function.defaultLibrary  guifg=' . s:blue_muted . ' gui=italic'
exe 'hi @lsp.typemod.method.defaultLibrary    guifg=' . s:blue_muted . ' gui=italic'
exe 'hi @lsp.typemod.variable.defaultLibrary  guifg=' . s:red_muted . ' gui=italic'
exe 'hi @lsp.typemod.variable.readonly        guifg=' . s:orange_muted . ' gui=italic'

" ==============================================================================
" Diagnostics
" ==============================================================================
exe 'hi DiagnosticError           guifg=' . s:red_dim
exe 'hi DiagnosticWarn            guifg=' . s:yellow_dim
exe 'hi DiagnosticInfo            guifg=' . s:cyan_dim
exe 'hi DiagnosticHint            guifg=' . s:gray_hint

exe 'hi DiagnosticVirtualTextError guifg=' . s:red_muted . ' gui=italic'
exe 'hi DiagnosticVirtualTextWarn  guifg=' . s:yellow_muted . ' gui=italic'
exe 'hi DiagnosticVirtualTextInfo  guifg=' . s:cyan_muted . ' gui=italic'
exe 'hi DiagnosticVirtualTextHint  guifg=' . s:gray_subtle . ' gui=italic'

exe 'hi DiagnosticUnderlineError  gui=undercurl'
exe 'hi DiagnosticUnderlineWarn   gui=undercurl'
exe 'hi DiagnosticUnderlineInfo   gui=undercurl'
exe 'hi DiagnosticUnderlineHint   gui=undercurl'

exe 'hi DiagnosticSignError       guifg=' . s:red_dim      . ' guibg=' . s:black
exe 'hi DiagnosticSignWarn        guifg=' . s:yellow_dim   . ' guibg=' . s:black
exe 'hi DiagnosticSignInfo        guifg=' . s:cyan_dim     . ' guibg=' . s:black
exe 'hi DiagnosticSignHint        guifg=' . s:gray_hint    . ' guibg=' . s:black

" ==============================================================================
" Git Signs (gitsigns.nvim)
" ==============================================================================
exe 'hi GitSignsAdd               guifg=' . s:green_dim . ' guibg=' . s:black
exe 'hi GitSignsChange            guifg=' . s:yellow_dim . ' guibg=' . s:black
exe 'hi GitSignsDelete            guifg=' . s:red_dim . ' guibg=' . s:black

exe 'hi GitSignsAddInline         guifg=' . s:green_dim . ' guibg=' . s:gray_dark
exe 'hi GitSignsChangeInline      guifg=' . s:yellow_dim . ' guibg=' . s:gray_dark
exe 'hi GitSignsDeleteInline      guifg=' . s:red_dim . ' guibg=' . s:gray_dark

" ==============================================================================
" Telescope (telescope.nvim)
" ==============================================================================
exe 'hi TelescopeBorder           guifg=' . s:gray_light . ' guibg=' . s:gray_darker
exe 'hi TelescopeNormal           guifg=' . s:white . ' guibg=' . s:gray_darker
exe 'hi TelescopePromptPrefix     guifg=' . s:cyan_dim
exe 'hi TelescopeSelection        guifg=' . s:cyan_dim . ' guibg=' . s:gray_medium . ' gui=bold'
exe 'hi TelescopeMatching         guifg=' . s:orange_dim . ' gui=bold'

" ==============================================================================
" Neo-tree (neo-tree.nvim)
" ==============================================================================
exe 'hi NeoTreeNormal             guifg=' . s:white . ' guibg=' . s:black
exe 'hi NeoTreeNormalNC           guifg=' . s:gray_normal . ' guibg=' . s:black
exe 'hi NeoTreeDirectoryIcon      guifg=' . s:blue_dim
exe 'hi NeoTreeDirectoryName      guifg=' . s:blue_dim
exe 'hi NeoTreeFileName           guifg=' . s:white
exe 'hi NeoTreeFileIcon           guifg=' . s:gray_normal
exe 'hi NeoTreeGitModified        guifg=' . s:yellow_dim
exe 'hi NeoTreeGitAdded           guifg=' . s:green_dim
exe 'hi NeoTreeGitDeleted         guifg=' . s:red_dim

" ==============================================================================
" Which-key (which-key.nvim)
" ==============================================================================
exe 'hi WhichKey                  guifg=' . s:cyan_dim
exe 'hi WhichKeyGroup             guifg=' . s:purple_dim
exe 'hi WhichKeyDesc              guifg=' . s:white
exe 'hi WhichKeySeparator         guifg=' . s:gray_muted
exe 'hi WhichKeyFloat             guibg=' . s:gray_darker
exe 'hi WhichKeyBorder            guifg=' . s:gray_light . ' guibg=' . s:gray_darker

" ==============================================================================
" CMP (nvim-cmp)
" ==============================================================================
exe 'hi CmpItemAbbr               guifg=' . s:white
exe 'hi CmpItemAbbrDeprecated     guifg=' . s:gray_muted . ' gui=strikethrough'
exe 'hi CmpItemAbbrMatch          guifg=' . s:cyan_dim . ' gui=bold'
exe 'hi CmpItemAbbrMatchFuzzy     guifg=' . s:cyan_muted . ' gui=bold'
exe 'hi CmpItemKind               guifg=' . s:purple_dim
exe 'hi CmpItemMenu               guifg=' . s:gray_hint

" ==============================================================================
" Indent Blankline (indent-blankline.nvim)
" ==============================================================================
exe 'hi IblIndent                 guifg=' . s:gray_medium . ' gui=nocombine'
exe 'hi IblScope                  guifg=' . s:gray_light . ' gui=nocombine'
exe 'hi IblWhitespace             guifg=' . s:gray_medium . ' gui=nocombine'

" ==============================================================================
" Notify (nvim-notify)
" ==============================================================================
exe 'hi NotifyERRORBorder         guifg=' . s:red_dim
exe 'hi NotifyWARNBorder          guifg=' . s:yellow_dim
exe 'hi NotifyINFOBorder          guifg=' . s:cyan_dim
exe 'hi NotifyDEBUGBorder         guifg=' . s:gray_hint
exe 'hi NotifyTRACEBorder         guifg=' . s:gray_subtle
exe 'hi NotifyERRORIcon           guifg=' . s:red_dim
exe 'hi NotifyWARNIcon            guifg=' . s:yellow_dim
exe 'hi NotifyINFOIcon            guifg=' . s:cyan_dim
exe 'hi NotifyDEBUGIcon           guifg=' . s:gray_hint
exe 'hi NotifyTRACEIcon           guifg=' . s:gray_subtle
exe 'hi NotifyERRORTitle          guifg=' . s:red_dim . ' gui=bold'
exe 'hi NotifyWARNTitle           guifg=' . s:yellow_dim . ' gui=bold'
exe 'hi NotifyINFOTitle           guifg=' . s:cyan_dim . ' gui=bold'
exe 'hi NotifyDEBUGTitle          guifg=' . s:gray_hint . ' gui=bold'
exe 'hi NotifyTRACETitle          guifg=' . s:gray_subtle . ' gui=bold'

" ==============================================================================
" Terminal
" ==============================================================================
let g:terminal_color_0  = s:black
let g:terminal_color_1  = s:red_muted
let g:terminal_color_2  = s:green_muted
let g:terminal_color_3  = s:yellow_muted
let g:terminal_color_4  = s:blue_muted
let g:terminal_color_5  = s:purple_muted
let g:terminal_color_6  = s:cyan_muted
let g:terminal_color_7  = s:gray_normal
let g:terminal_color_8  = s:gray_light
let g:terminal_color_9  = s:red_dim
let g:terminal_color_10 = s:green_dim
let g:terminal_color_11 = s:yellow_dim
let g:terminal_color_12 = s:blue_dim
let g:terminal_color_13 = s:purple_dim
let g:terminal_color_14 = s:cyan_dim
let g:terminal_color_15 = s:white
