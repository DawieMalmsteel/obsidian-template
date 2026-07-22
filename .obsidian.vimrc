" Have j and k navigate visual lines rather than logical ones
nmap j gj
nmap k gk
vmap j gj
vmap k gk
"nmap kj <Esc>
" I like using H and L for beginning/end of line
"nmap H ^
"nmap L $

" Quickly remove search highlights
nmap <F9> :nohl<CR>
nmap <Esc> :nohl<CR>

" Map Ctrl-j to Enter (insert + command-line)
inoremap <C-j> <CR>

" Command-line
nnoremap ; :

nnoremap c "_c
nnoremap x "_x
nnoremap X "_dd

" Yank to system clipboard
"set clipboard=unnamed

" Go back and forward with Ctrl+O and Ctrl+I
" (make sure to remove default Obsidian shortcuts for these to work)
"exmap back obcommand app:go-back
"nmap <C-o> :back<CR>
"exmap forward obcommand app:go-forward
"nmap <C-i> :forward<CR>

" Also works
nmap <C-w>h :obcommand<space>workspace:split-horizontal<CR>
