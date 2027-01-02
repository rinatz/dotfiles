" No backup, swap or undo files
set nobackup
set noswapfile
set noundofile

" Detect encodings and line endings
set encoding=utf-8
set fileencodings=ucs-bom,utf-8,cp932
set fileformats=unix,dos

" Use 4 spaces, except in files that need tabs
set expandtab
set shiftwidth=4
set tabstop=4
autocmd FileType make,gitconfig setlocal noexpandtab

" Display
syntax on
set number
set laststatus=2
set statusline=%F%m%r%=%{&fenc!=''?&fenc:&enc}\ %{&ff}\ %l:%c

" Let Backspace delete indents, line breaks and existing text
set backspace=indent,eol,start
