" vim plug
call plug#begin()

" List your plugins here
Plug 'sirver/ultisnips'
let g:UltiSnipsExpandTrigger = '<tab>'
let g:UltiSnipsJumpForwardTrigger = '<tab>'
let g:UltiSnipsJumpBackwardTrigger = '<s-tab>'

call plug#end()

" configs
set number
set cin
set cindent 
set autoindent 
set smartindent 
set expandtab 
set smarttab
set tabstop=2 
set shiftwidth=2
set history=1000
set noswapfile
set pastetoggle=

filetype on
filetype plugin on
autocmd FileType cpp setlocal makeprg=g\+\+\ %\ \-g\ \-std\=c\+\+17\ \-Wall
syntax on

" keybinds 
" inoremap { {<CR>}<Esc>ko
let mapleader = "\<Space>"
noremap <F1> <ESC>:tabprev <CR>
noremap <F2> <ESC>:tabnext <CR>
noremap <F3> <ESC>:w<CR>:!g++ -std=gnu++17 -fsanitize=address -Wall -Wextra -Wshadow -Wconversion -Wfloat-equal -Wduplicated-cond -Wlogical-op -ggdb -DONPC % -o %<.out && ./%<.out <CR>
inoremap <F3> <ESC>:w<CR>:!g++ -std=gnu++17 -fsanitize=address -Wall -Wextra -Wshadow -Wconversion -Wfloat-equal -Wduplicated-cond -Wlogical-op -ggdb -DONPC % -o %<.out && ./%<.out <CR>
noremap <F4> <ESC>:w<CR>:!g++ -std=gnu++17 -fsanitize=address -Wall -Wextra -Wshadow -Wconversion -Wfloat-equal -Wduplicated-cond -Wlogical-op -ggdb -DONPC % -o %<.out && cat in && ./%<.out < in<CR>
inoremap <F4> <ESC>:w<CR>:!g++ -std=gnu++17 -fsanitize=address -Wall -Wextra -Wshadow -Wconversion -Wfloat-equal -Wduplicated-cond -Wlogical-op -ggdb -DONPC % -o %<.out && cat in && ./%<.out < in<CR>
noremap <C-Q> :wq!<CR>
noremap <C-I> <ESC>:tabnew in <CR>
noremap <Leader>a ggVG
noremap <Leader>/ ^i//<ESC>

" ex command for toggling hex mode - define mapping if desired
command -bar Hexmode call ToggleHex()

" helper function to toggle hex mode
function ToggleHex()
  " hex mode should be considered a read-only operation
  " save values for modified and read-only for restoration later,
  " and clear the read-only flag for now
  let l:modified=&mod
  let l:oldreadonly=&readonly
  let &readonly=0
  let l:oldmodifiable=&modifiable
  let &modifiable=1
  if !exists("b:editHex") || !b:editHex
    " save old options
    let b:oldft=&ft
    let b:oldbin=&bin
    " set new options
    setlocal binary " make sure it overrides any textwidth, etc.
    silent :e " this will reload the file without trickeries 
              "(DOS line endings will be shown entirely )
    let &ft="xxd"
    " set status
    let b:editHex=1
    " switch to hex editor
    %!xxd
  else
    " restore old options
    let &ft=b:oldft
    if !b:oldbin
      setlocal nobinary
    endif
    " set status
    let b:editHex=0
    " return to normal editing
    %!xxd -r
  endif
  " restore values for modified and read only state
  let &mod=l:modified
  let &readonly=l:oldreadonly
  let &modifiable=l:oldmodifiable
endfunction

nnoremap <C-H> :Hexmode<CR>
inoremap <C-H> <Esc>:Hexmode<CR>
vnoremap <C-H> :<C-U>Hexmode<CR>
