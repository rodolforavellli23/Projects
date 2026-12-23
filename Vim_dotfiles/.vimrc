" Enable number lines
set number 

" Follow indentation of the line above
set autoindent 

" Enable mouse support
set mouse=a

" Enable relative numbers
set relativenumber

" The color scheme I like
colorscheme retrobox

" Set status bar
set laststatus=2

" Encoding
set encoding=UTF-8

" Plugins
filetype plugin indent on
syntax on

" Custom TOML file configuration
autocmd BufNewFile,BufRead *.custom-ext setfiletype toml

" Call ~/.vim.plug file
if filereadable(expand("~/.vimrc.plug"))
	source ~/.vimrc.plug
endif

