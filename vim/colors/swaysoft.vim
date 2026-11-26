" ============================================================
"  swaysoft — softened swayfx palette, matched to kitty.conf
"  Save as ~/.vim/colors/swaysoft.vim   (needs termguicolors)
" ============================================================

hi clear
if exists('syntax_on') | syntax reset | endif
set background=dark
let g:colors_name = 'swaysoft'

let s:p = {
      \ 'bg':     '#182231', 'bg1':  '#1e2a3b', 'bg2':    '#263347',
      \ 'sel':    '#2b394d', 'line': '#3a485b', 'gutter': '#4f5e74',
      \ 'fg':     '#cdd7e4', 'fg2':  '#aeb9ca', 'dim':    '#7c8ba2',
      \ 'red':    '#d78383', 'green':'#8fbe98', 'yellow': '#d8a773',
      \ 'blue':   '#6f9fdc', 'magenta':'#ad9ccb', 'cyan': '#83bfd9',
      \ 'sky':    '#8fb5df', 'cursor':'#8fb8ed', 'border':'#6f96c2',
      \ 'bred':   '#df9999', 'bgreen':'#9dcea7', 'byellow':'#e0b989',
      \ 'bblue':  '#96b9e5', 'bmagenta':'#bcaedf', 'bcyan':'#9bcfe2',
      \ 'white':  '#e5eaf1' }

" s:hi(group, fg, bg [, attr [, sp]])   '' means NONE
function! s:hi(group, fg, bg, ...) abort
  let l:attr = a:0 >= 1 && a:1 !=# '' ? a:1 : 'NONE'
  let l:sp   = a:0 >= 2 ? ' guisp=' . s:p[a:2] : ''
  execute printf('hi %s guifg=%s guibg=%s gui=%s cterm=%s%s', a:group,
        \ a:fg ==# '' ? 'NONE' : s:p[a:fg],
        \ a:bg ==# '' ? 'NONE' : s:p[a:bg], l:attr, l:attr, l:sp)
endfunction

" --- Editor UI ---
call s:hi('Normal',       'fg',     'bg')
call s:hi('NormalNC',     'fg',     'bg')
call s:hi('Cursor',       'bg',     'cursor')
call s:hi('CursorLine',   '',       'bg1')
call s:hi('CursorColumn', '',       'bg1')
call s:hi('ColorColumn',  '',       'bg1')
call s:hi('CursorLineNr', 'sky',    'bg1', 'bold')
call s:hi('LineNr',       'gutter', '')
call s:hi('SignColumn',   '',       'bg')
call s:hi('VertSplit',    'line',   'bg')
call s:hi('WinSeparator', 'line',   'bg')
call s:hi('EndOfBuffer',  'bg',     '')
call s:hi('NonText',      'line',   '')
call s:hi('SpecialKey',   'line',   '')
call s:hi('Whitespace',   'line',   '')
call s:hi('Visual',       '',       'sel')
call s:hi('VisualNOS',    '',       'sel')
call s:hi('Search',       'bg',     'yellow')
call s:hi('IncSearch',    'bg',     'sky', 'bold')
call s:hi('CurSearch',    'bg',     'sky', 'bold')
call s:hi('MatchParen',   'byellow','sel', 'bold')
call s:hi('Folded',       'dim',    'bg1')
call s:hi('FoldColumn',   'dim',    'bg')
call s:hi('Directory',    'blue',   '')
call s:hi('Title',        'sky',    '', 'bold')
call s:hi('Conceal',      'dim',    '')
call s:hi('QuickFixLine', '',       'sel')

" Statusline & tabs — same look as the kitty tab bar
call s:hi('StatusLine',     'fg2',  'bg2')
call s:hi('StatusLineNC',   'dim',  'bg1')
call s:hi('StatusLineTerm', 'fg2',  'bg2')
call s:hi('StatusLineTermNC','dim', 'bg1')
call s:hi('User1',          'bg',   'sky',  'bold')   " mode
call s:hi('User2',          'fg2',  'sel')            " filetype
call s:hi('User3',          'bg',   'border')         " position
call s:hi('TabLine',        'fg2',  'bg2')
call s:hi('TabLineSel',     'bg',   'sky',  'bold')
call s:hi('TabLineFill',    '',     'bg')
call s:hi('WildMenu',       'bg',   'sky',  'bold')

" Popup menu
call s:hi('Pmenu',       'fg',  'bg2')
call s:hi('PmenuSel',    'bg',  'sky', 'bold')
call s:hi('PmenuSbar',   '',    'bg2')
call s:hi('PmenuThumb',  '',    'line')

" Messages
call s:hi('ErrorMsg',    'red',    '', 'bold')
call s:hi('WarningMsg',  'yellow', '')
call s:hi('MoreMsg',     'green',  '')
call s:hi('ModeMsg',     'sky',    '', 'bold')
call s:hi('Question',    'green',  '')

" Diff
call s:hi('DiffAdd',     'green',  'bg1')
call s:hi('DiffChange',  'yellow', 'bg1')
call s:hi('DiffDelete',  'red',    'bg1')
call s:hi('DiffText',    'bg',     'yellow')
call s:hi('diffAdded',   'green',  '')
call s:hi('diffRemoved', 'red',    '')

" Spelling
call s:hi('SpellBad',    '', '', 'undercurl', 'red')
call s:hi('SpellCap',    '', '', 'undercurl', 'yellow')
call s:hi('SpellRare',   '', '', 'undercurl', 'magenta')
call s:hi('SpellLocal',  '', '', 'undercurl', 'cyan')

" --- Syntax ---
call s:hi('Comment',     'dim',     '', 'italic')
call s:hi('Constant',    'yellow',  '')
call s:hi('String',      'green',   '')
call s:hi('Character',   'green',   '')
call s:hi('Number',      'byellow', '')
call s:hi('Boolean',     'byellow', '')
call s:hi('Float',       'byellow', '')
call s:hi('Identifier',  'fg',      '')
call s:hi('Function',    'blue',    '')
call s:hi('Statement',   'magenta', '')
call s:hi('Conditional', 'magenta', '')
call s:hi('Repeat',      'magenta', '')
call s:hi('Label',       'magenta', '')
call s:hi('Operator',    'cyan',    '')
call s:hi('Keyword',     'magenta', '')
call s:hi('Exception',   'red',     '')
call s:hi('PreProc',     'cyan',    '')
call s:hi('Include',     'cyan',    '')
call s:hi('Define',      'cyan',    '')
call s:hi('Macro',       'cyan',    '')
call s:hi('PreCondit',   'cyan',    '')
call s:hi('Type',        'sky',     '')
call s:hi('StorageClass','sky',     '')
call s:hi('Structure',   'sky',     '')
call s:hi('Typedef',     'sky',     '')
call s:hi('Special',     'bcyan',   '')
call s:hi('SpecialChar', 'bcyan',   '')
call s:hi('Delimiter',   'fg2',     '')
call s:hi('Tag',         'blue',    '')
call s:hi('Underlined',  'blue',    '', 'underline')
call s:hi('Error',       'red',     '', 'bold')
call s:hi('Todo',        'bg',      'yellow', 'bold')

" --- Coc ---
call s:hi('CocErrorSign',       'red',    '')
call s:hi('CocWarningSign',     'yellow', '')
call s:hi('CocInfoSign',        'cyan',   '')
call s:hi('CocHintSign',        'dim',    '')
call s:hi('CocErrorHighlight',  '', '', 'undercurl', 'red')
call s:hi('CocWarningHighlight','', '', 'undercurl', 'yellow')
call s:hi('CocInfoHighlight',   '', '', 'undercurl', 'cyan')
call s:hi('CocHintHighlight',   '', '', 'undercurl', 'dim')
call s:hi('CocErrorVirtualText','red',    '', 'italic')
call s:hi('CocWarningVirtualText','yellow','', 'italic')
call s:hi('CocFloating',        'fg',     'bg2')
call s:hi('CocMenuSel',         'bg',     'sky', 'bold')
call s:hi('CocHighlightText',   '',       'sel')
call s:hi('CocInlayHint',       'gutter', '', 'italic')

" --- :terminal uses kitty's exact 16 colors ---
let g:terminal_ansi_colors = [
      \ '#2b394d', '#d78383', '#8fbe98', '#d8a773',
      \ '#6f9fdc', '#ad9ccb', '#83bfd9', '#cdd7e4',
      \ '#7c8ba2', '#df9999', '#9dcea7', '#e0b989',
      \ '#96b9e5', '#bcaedf', '#9bcfe2', '#e5eaf1' ]
call s:hi('Terminal', 'fg', 'bg')
