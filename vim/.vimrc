" ============================================================
"  Minimal Vim IDE | AZERTY | Go / Python / Rust / DevOps
"  Theme: swaysoft (matches kitty palette)
"  Install: ~/.vim/vimrc  +  ~/.vim/colors/swaysoft.vim
" ============================================================
"
"  CHEAT SHEET (leader = ,)
"  ----------------------------------------------------------
"  Navigation      gd / gy / gi / gr   definition / type / impl / refs
"                  Ctrl-o  (or gb)     jump BACK   (after gd, search, G...)
"                  Ctrl-i  (Tab)       jump FORWARD
"                  K                   hover docs
"  Diagnostics     [d ]d  ,dn ,dp      prev / next   ,d list   ,a action
"  Refactor        ,rn rename          ,p format
"  Files           ,f files  ,g grep  ,b buffers  ,h history  ,e explorer
"  Buffers         ]b [b next/prev     ,k kill buffer (keeps the split)
"  Windows         Ctrl-h/j/k/l move   ,v vsplit  ,s split  ,o only
"  Tabs            ,n new  ,c close  ]t [t next/prev  ,& ,é ," ,' ,( -> tab 1-5
"  Terminal        ,tt toggle bottom   ,tv vertical   ,T in new tab
"                  Esc Esc  -> normal mode inside terminal
"                  Ctrl-q   -> hide terminal from inside it
"  Misc            ,<Space> clear search   ,w ,q ,x save/quit
" ============================================================

set nocompatible

" --- Leader first: every mapping below depends on it ---
let mapleader = ","
let maplocalleader = ","

" --- vim-plug (auto-installs on a fresh machine) ---
let s:plug = expand('~/.vim/autoload/plug.vim')
if empty(glob(s:plug))
  silent execute '!curl -fLo ' . s:plug . ' --create-dirs '
        \ . 'https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin('~/.vim/plugged')
Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
call plug#end()

" Language servers installed by coc on first start
let g:coc_global_extensions = [
      \ 'coc-go', 'coc-pyright', 'coc-rust-analyzer',
      \ 'coc-yaml', 'coc-json', 'coc-sh' ]

" --- Terminal / kitty integration ---
if &term =~# 'kitty\|xterm'
  let &t_8f = "\<Esc>[38;2;%lu;%lu;%lum"
  let &t_8b = "\<Esc>[48;2;%lu;%lu;%lum"
  let &t_ut = ''                 " kitty: correct background on scroll
  let &t_SI = "\<Esc>[6 q"       " insert  -> bar cursor
  let &t_SR = "\<Esc>[4 q"       " replace -> underline
  let &t_EI = "\<Esc>[2 q"       " normal  -> block
endif
set termguicolors
set background=dark
silent! colorscheme swaysoft

" --- General ---
set encoding=utf-8
set hidden
set mouse=a
set clipboard=unnamedplus
set updatetime=300
set timeoutlen=500
set ttimeoutlen=10             " instant Esc
set autoread
set noswapfile
set nobackup
set nowritebackup
set history=1000

" Persistent undo: undo survives closing the file
if !isdirectory(expand('~/.vim/undo'))
  call mkdir(expand('~/.vim/undo'), 'p')
endif
set undofile
set undodir=~/.vim/undo

" --- Interface ---
set number
set relativenumber
set cursorline
set signcolumn=yes
set scrolloff=5
set sidescrolloff=5
set showcmd
set noshowmode                 " mode is in the statusline
set wildmenu
set wildmode=longest:full,full
set wildignore+=*.pyc,*/__pycache__/*,*/.git/*,*/node_modules/*,*/target/*,*/.venv/*
set laststatus=2
set showtabline=1
set nowrap
set colorcolumn=100
set splitbelow
set splitright
set shortmess+=c
set list
set listchars=tab:»\ ,trail:·,nbsp:␣,extends:›,precedes:‹
set fillchars=vert:│,eob:\ 

" --- Search ---
set ignorecase
set smartcase
set incsearch
set hlsearch
if executable('rg')
  set grepprg=rg\ --vimgrep\ --smart-case
  set grepformat=%f:%l:%c:%m
endif

" --- Indentation ---
set expandtab
set tabstop=4
set softtabstop=4
set shiftwidth=4
set smartindent
set shiftround

" --- Editing ---
set backspace=indent,eol,start
set completeopt=menuone,noselect
set nojoinspaces
set formatoptions-=o
set formatoptions-=r

" --- Statusline (no plugin) ---
function! StatusMode() abort
  if get(g:, 'statusline_winid', win_getid()) != win_getid() | return '' | endif
  let l:m = {'n': 'NORMAL', 'i': 'INSERT', 'v': 'VISUAL', 'V': 'V-LINE',
        \ "\<C-v>": 'V-BLOCK', 'R': 'REPLACE', 'c': 'COMMAND', 't': 'TERMINAL'}
  return ' ' . get(l:m, mode()[0], mode()) . ' '
endfunction

function! StatusCoc() abort
  return exists('*coc#status') ? coc#status() : ''
endfunction

set statusline=
set statusline+=%1*%{StatusMode()}%*
set statusline+=\ %f\ %m%r%h%w
set statusline+=%=
set statusline+=%{StatusCoc()}\ 
set statusline+=%2*\ %{&filetype!=''?&filetype:'text'}\ %*
set statusline+=%3*\ %l:%c\ %P\ %*

" ============================================================
"  Mappings
" ============================================================

" Save / quit
nnoremap <leader>w :write<CR>
nnoremap <leader>q :quit<CR>
nnoremap <leader>x :xit<CR>

" Clear search highlight (mapping <Esc> in terminal Vim breaks arrow keys)
nnoremap <silent> <leader><Space> :nohlsearch<CR>

" Jump back / forward — gb is an easy alias for Ctrl-o
nnoremap gb <C-o>

" Keep cursor centered when searching and paging
nnoremap n nzzzv
nnoremap N Nzzzv
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz

" Keep selection when indenting, move selected lines
vnoremap < <gv
vnoremap > >gv
xnoremap J :move '>+1<CR>gv=gv
xnoremap K :move '<-2<CR>gv=gv

" Y behaves like D and C
nnoremap Y y$

" --- Windows ---
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l
nnoremap <leader>v :vsplit<CR>
nnoremap <leader>s :split<CR>
nnoremap <leader>o :only<CR>
nnoremap <leader>+ :resize +3<CR>
nnoremap <leader>- :resize -3<CR>
nnoremap <leader>> :vertical resize +5<CR>
nnoremap <leader>< :vertical resize -5<CR>
nnoremap <leader>= <C-w>=

" --- Buffers ---
nnoremap <silent> ]b :bnext<CR>
nnoremap <silent> [b :bprevious<CR>
nnoremap <silent> <leader>k :bprevious <Bar> bdelete #<CR>

" --- Tabs (AZERTY number row: no Shift needed) ---
nnoremap <silent> <leader>n :tabnew<CR>
nnoremap <silent> <leader>c :tabclose<CR>
nnoremap <silent> ]t :tabnext<CR>
nnoremap <silent> [t :tabprevious<CR>
nnoremap <leader>& 1gt
nnoremap <leader>é 2gt
nnoremap <leader>" 3gt
nnoremap <leader>' 4gt
nnoremap <leader>( 5gt

" --- Quickfix (results of :grep, coc lists...) ---
nnoremap <silent> ]q :cnext<CR>zz
nnoremap <silent> [q :cprevious<CR>zz

" --- File search (FZF) ---
nnoremap <leader>f :Files<CR>
nnoremap <leader>b :Buffers<CR>
nnoremap <leader>g :Rg<CR>
nnoremap <leader>h :History<CR>
let g:fzf_layout = { 'down': '40%' }

" --- File explorer (netrw, built in) ---
let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_winsize = 25
let g:netrw_browse_split = 4
let g:netrw_altv = 1
nnoremap <silent> <leader>e :Lexplore<CR>

" ============================================================
"  Terminal: one persistent shell you toggle at the bottom
" ============================================================
let s:term_buf = -1

function! ToggleTerminal() abort
  let l:win = bufwinnr(s:term_buf)
  if l:win > 0
    execute l:win . 'hide'
    return
  endif
  if bufexists(s:term_buf)
    execute 'botright sbuffer ' . s:term_buf
    resize 12
  else
    botright terminal ++rows=12 ++kill=term
    let s:term_buf = bufnr('%')
    setlocal nobuflisted
  endif
  if term_getstatus(s:term_buf) =~# 'normal'
    call feedkeys('i', 'n')
  endif
endfunction

nnoremap <silent> <leader>tt :call ToggleTerminal()<CR>
nnoremap <silent> <leader>tv :vertical botright terminal ++kill=term<CR>
nnoremap <silent> <leader>T  :tab terminal ++kill=term<CR>
tnoremap <Esc><Esc> <C-\><C-n>
tnoremap <silent> <C-q> <C-\><C-n>:call ToggleTerminal()<CR>

augroup TerminalSettings
  autocmd!
  autocmd TerminalOpen * setlocal nonumber norelativenumber signcolumn=no nolist colorcolumn=
augroup END

" ============================================================
"  Coc (LSP)
" ============================================================
inoremap <silent><expr> <TAB>
      \ coc#pum#visible() ? coc#pum#next(1) :
      \ CheckBackspace() ? "\<Tab>" :
      \ coc#refresh()
inoremap <expr><S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"
inoremap <silent><expr> <CR>
      \ coc#pum#visible() ? coc#pum#confirm() : "\<CR>"

function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1] =~# '\s'
endfunction

" <Plug> mappings MUST use nmap, never nnoremap
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)

nmap <silent> [d <Plug>(coc-diagnostic-prev)
nmap <silent> ]d <Plug>(coc-diagnostic-next)
nmap <silent> <leader>dp <Plug>(coc-diagnostic-prev)
nmap <silent> <leader>dn <Plug>(coc-diagnostic-next)
nmap <leader>rn <Plug>(coc-rename)
nmap <leader>a  <Plug>(coc-codeaction-cursor)
xmap <leader>a  <Plug>(coc-codeaction-selected)

nnoremap <silent> K :call CocActionAsync('doHover')<CR>
nnoremap <silent> <leader>p :call CocActionAsync('format')<CR>
nnoremap <silent> <leader>d :CocDiagnostics<CR>

augroup CocExtras
  autocmd!
  autocmd CursorHold * silent call CocActionAsync('highlight')
  autocmd User CocStatusChange redrawstatus
augroup END

" ============================================================
"  Autocommands
" ============================================================
function! s:TrimWhitespace() abort
  if &filetype =~# 'markdown\|diff' | return | endif
  let l:view = winsaveview()
  keeppatterns %s/\s\+$//e
  call winrestview(l:view)
endfunction

augroup Defaults
  autocmd!
  " Reopen files at the last cursor position
  autocmd BufReadPost *
        \ if line("'\"") > 1 && line("'\"") <= line('$') && &ft !~# 'commit'
        \ | execute 'normal! g`"' | endif
  autocmd BufWritePre * call <SID>TrimWhitespace()
  " Reload files changed outside Vim (git checkout, formatters...)
  autocmd FocusGained,BufEnter * silent! checktime
  " Equalize splits when the kitty window is resized
  autocmd VimResized * wincmd =
augroup END

augroup LanguageIndentation
  autocmd!
  autocmd FileType go       setlocal noexpandtab tabstop=4 shiftwidth=4 listchars=tab:\ \ ,trail:·
  autocmd FileType make     setlocal noexpandtab tabstop=4 shiftwidth=4
  autocmd FileType python   setlocal expandtab tabstop=4 shiftwidth=4
  autocmd FileType rust     setlocal expandtab tabstop=4 shiftwidth=4
  autocmd FileType yaml,json,terraform,hcl,sh,dockerfile,lua
        \ setlocal expandtab tabstop=2 softtabstop=2 shiftwidth=2
augroup END
