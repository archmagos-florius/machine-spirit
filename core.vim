let s:cfgdir = fnameescape(expand('<sfile>:p:h'))

execute 'source ' . s:cfgdir . '/settings.vim'
execute 'source ' . s:cfgdir . '/mappings.vim'
execute 'source ' . s:cfgdir . '/navigation.vim'
execute 'source ' . s:cfgdir . '/theme.vim'
