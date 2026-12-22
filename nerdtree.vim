" Toggle NERDTree open/closed with Ctrl+n
nnoremap <silent> <C-\> :NERDTreeToggle<CR>

" Reveal the currently active file in the sidebar tree with Ctrl+f
nnoremap <C-f> :NERDTreeFind<CR>

" Exit Vim if NERDTree is the only window left open
autocmd BufEnter * if tabpagenr('$') == 1 && winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() | quit | endif


" --- NERDTree Visual Selection ---
"
" Open and queue files without asking, but keep safety prompts for delete/move/copy
let g:nerdtree_vis_confirm_open = 0
let g:nerdtree_vis_confirm_delete = 1
let g:nerdtree_vis_confirm_move = 1
let g:nerdtree_vis_confirm_copy = 1
let g:nerdtree_vis_confirm_append_arglist = 0
let g:nerdtree_vis_confirm_set_arglist = 0

" --- General NERDTree Quality-of-Life ---
let NERDTreeShowHidden = 1          " Show dotfiles (like .env, .gitignore)
let NERDTreeMinimalUI = 1           " Hide the 'Press ? for help' banner
let NERDTreeQuitOnOpen = 0          " Keep NERDTree open when opening files
