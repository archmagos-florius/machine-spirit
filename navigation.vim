" Vim's native file search, buffer list and quickfix navigation.
set path+=**
set wildmenu
set wildignore+=*/.git/*,*/node_modules/*,*/.venv/*,*/build/*
set completeopt=menuone,noinsert,noselect
nnoremap <leader>ps :find<Space>
nnoremap <leader>bs :ls<CR>:buffer<Space>
function! s:Search() abort
  let term = input('Search files: ')
  if empty(term)
    return
  endif
  try
    execute 'vimgrep /\V' . escape(term, '/\') . '/gj **/*'
    copen
  catch /^Vim\%((\a\+)\)\=:E480/
    echo 'No matches'
  endtry
endfunction
nnoremap <silent> <leader>rs :call <SID>Search()<CR>
nnoremap <leader>e :copen<CR>
nnoremap <leader>gd gd
nnoremap <leader>f gg=G``
