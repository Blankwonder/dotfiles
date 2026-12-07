" A ~/.vimrc stops Vim from loading defaults.vim; load it explicitly. vim-tiny
" (the default vi on Debian) has no +eval and skips this whole block.
if filereadable(expand("$VIMRUNTIME/defaults.vim"))
    unlet! skip_defaults_vim
    source $VIMRUNTIME/defaults.vim
endif
if has("syntax")
    syntax on
endif
set nu
filetype indent on
set hlsearch
set hidden
set ignorecase
set smartcase
set autoindent
set pastetoggle=<F11>

set laststatus=2
set statusline=%<%f\ %h%m%r%=%{\"[\".(&fenc==\"\"?&enc:&fenc).((exists(\"+bomb\")\ &&\ &bomb)?\",B\":\"\").\"]\ \"}%k\ %-14.(%l,%c%V%)\ %P

set shiftwidth=4
set softtabstop=4
set expandtab
