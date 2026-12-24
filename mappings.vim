" Leader key (Space)
let mapleader = " "
let maplocalleader = " "

" Resize splits
nnoremap <leader><Left>  :vertical resize -5<CR>
nnoremap <leader><Right> :vertical resize +5<CR>
nnoremap <leader><Up>    :resize +2<CR>
nnoremap <leader><Down>  :resize -2<CR>

" Clear search highlight
nnoremap <leader><space> :nohlsearch<CR>

autocmd BufWritePre * %s/\s\+$//e

