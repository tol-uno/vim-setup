set nocompatible " use vim's behavior instead of vi compatibility

set ruler " show cursor position

set expandtab " use spaces as tabs
set tabstop=4
set shiftwidth=4

set scrolloff=5 " keep at lease 5 lines of buffer when scrolling w cursor

set number " shows line numbers
set cursorline " highlights line that cursor is on
set noerrorbells " disable error beep
set visualbell " add screen flash instead of error beep

set splitbelow splitright " open split screens below or to the right

set incsearch " update search matches as you type
set ignorecase " ignore letter case while searching
set smartcase " Make searches case-sensitive if pattern contains an uppercase letter
set showmatch " briefly highlight matching brackets

set showcmd " show the beginning of command in the command area
set wildmenu " show command-line completion in a menu

syntax on
colorscheme slate  

set linebreak " don't split words when wrapping a line

" Remapping
" press capital J twice to escape while in insert mode
imap JJ <ESC>

" Functions
let s:vimrc_dir = fnamemodify(resolve(expand('<sfile>:p')), ':h') " gets the directory of the original vimrc (non-symlinked version)

" use the resolved directory to open vim_cheat_sheet from the git repo folder
function! s:CheatSheet() " Open vim_cheat_sheet as split screen
  execute 'botright 76vsplit ' . fnameescape(s:vimrc_dir . '/vim_cheat_sheet.txt')
  wincmd p
endfunction

command! CheatSheet call s:CheatSheet()
