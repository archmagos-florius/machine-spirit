set nocompatible
set number
set relativenumber
set cursorline
" Terminal.app on macOS Sequoia uses the 256-color palette.
if has('termguicolors') && ($TERM_PROGRAM !=# 'Apple_Terminal' || $COLORTERM ==# 'truecolor')
  set termguicolors
endif
set background=dark
syntax on
filetype plugin indent on
