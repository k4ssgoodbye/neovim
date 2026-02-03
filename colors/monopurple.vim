hi clear
if exists("syntax_on")
  syntax reset
endif

let g:colors_name = "monopurple"

" ==============================
" Base palette
" ==============================
let s:bg        = "#0c0b0f"
let s:fg        = "#c0c0dd"

let s:lavender = "#c0c0dd"  " primary ink
let s:teal     = "#849da2"  " data / strings
let s:blue     = "#8fa1b3"  " keywords / flow
let s:rose     = "#b38ba0"  " subtle emphasis
let s:amber    = "#bfa98a"  " constants
let s:green    = "#8faea0"  " success / diff add

let s:gray0    = "#0c0b0f"
let s:gray1    = "#16141a"
let s:gray2    = "#232028"
let s:gray3    = "#3a3640"
let s:gray4    = "#6b6775"

let s:none = "NONE"

" ==============================
" Helper
" ==============================
function! s:hi(group, fg, bg, gui)
  exe "hi " . a:group
        \ . " guifg=" . a:fg
        \ . " guibg=" . a:bg
        \ . " gui="   . a:gui
endfunction

" ==============================
" Editor
" ==============================
call s:hi("Normal",       s:fg,      s:bg,     s:none)
call s:hi("Cursor",       s:bg,      s:lavender, s:none)
call s:hi("CursorLine",   s:none,    s:gray1,  s:none)
call s:hi("CursorColumn", s:none,    s:gray1,  s:none)

call s:hi("LineNr",       s:gray4,   s:bg,     s:none)
call s:hi("CursorLineNr", s:lavender,s:bg,     s:none)

call s:hi("Visual",       s:none,    s:gray2,  s:none)
call s:hi("Search",       s:bg,      s:amber,  s:none)
call s:hi("IncSearch",    s:bg,      s:rose,   s:none)

call s:hi("VertSplit",    s:gray2,   s:bg,     s:none)
call s:hi("StatusLine",   s:fg,      s:gray1,  s:none)
call s:hi("StatusLineNC", s:gray4,   s:gray1,  s:none)

" ==============================
" Syntax
" ==============================
call s:hi("Comment",      s:gray4,   s:none,   "italic")

call s:hi("Identifier",  s:lavender,s:none,   s:none)
call s:hi("Function",    s:lavender,s:none,   "none")

call s:hi("Keyword",     s:blue,    s:none,   s:none)
call s:hi("Statement",   s:blue,    s:none,   s:none)
call s:hi("Conditional", s:blue,    s:none,   s:none)
call s:hi("Repeat",      s:blue,    s:none,   s:none)

call s:hi("Type",        s:lavender,s:none,   s:none)
call s:hi("StorageClass",s:lavender,s:none,   s:none)
call s:hi("Structure",   s:lavender,s:none,   s:none)

call s:hi("String",      s:teal,    s:none,   s:none)
call s:hi("Character",   s:teal,    s:none,   s:none)

call s:hi("Number",      s:amber,   s:none,   s:none)
call s:hi("Boolean",     s:amber,   s:none,   s:none)
call s:hi("Constant",    s:amber,   s:none,   s:none)

call s:hi("Operator",    s:fg,      s:none,   s:none)
call s:hi("Delimiter",   s:gray4,   s:none,   s:none)

call s:hi("PreProc",     s:rose,    s:none,   s:none)
call s:hi("Include",     s:rose,    s:none,   s:none)
call s:hi("Define",      s:rose,    s:none,   s:none)
call s:hi("Macro",       s:rose,    s:none,   s:none)

call s:hi("Special",     s:teal,    s:none,   s:none)
call s:hi("SpecialChar", s:teal,    s:none,   s:none)

" ==============================
" Diagnostics (LSP)
" ==============================
call s:hi("DiagnosticError", s:rose,  s:none, s:none)
call s:hi("DiagnosticWarn",  s:amber, s:none, s:none)
call s:hi("DiagnosticInfo",  s:blue,  s:none, s:none)
call s:hi("DiagnosticHint",  s:teal,  s:none, s:none)

call s:hi("DiagnosticUnderlineError", s:none, s:none, "undercurl")
call s:hi("DiagnosticUnderlineWarn",  s:none, s:none, "undercurl")

" ==============================
" Git / Diff
" ==============================
call s:hi("DiffAdd",     s:green,  s:none, s:none)
call s:hi("DiffChange",  s:blue,   s:none, s:none)
call s:hi("DiffDelete",  s:rose,   s:none, s:none)
call s:hi("DiffText",    s:amber,  s:none, "none")

" ==============================
" Popup / floating
" ==============================
call s:hi("Pmenu",       s:fg,    s:gray1, s:none)
call s:hi("PmenuSel",    s:bg,    s:lavender, s:none)
call s:hi("PmenuSbar",   s:none,  s:gray2, s:none)
call s:hi("PmenuThumb",  s:none,  s:gray4, s:none)

" ==============================
" Treesitter links
" ==============================
hi! link @variable          Identifier
hi! link @variable.member   Identifier
hi! link @function          Function
hi! link @keyword           Keyword
hi! link @type              Type
hi! link @string            String
hi! link @number            Number
hi! link @boolean           Boolean
hi! link @comment           Comment

