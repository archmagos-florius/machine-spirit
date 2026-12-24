" Retrobox ships with recent Vim releases. Desert supports older Macs.
if filereadable($VIMRUNTIME . '/colors/retrobox.vim')
  colorscheme retrobox
else
  colorscheme desert
endif
