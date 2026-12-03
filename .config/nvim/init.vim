set runtimepath^=~/.vim runtimepath+=~/.vim/after
let &packpath = &runtimepath
source ~/.vimrc

highlight InsertCursor guibg=#1e90ff
set guicursor+=i-ci-ve:ver25-InsertCursor
