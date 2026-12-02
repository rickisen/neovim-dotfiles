" Misq Functions and keybindings  ==================================================
" set leader key
let mapleader=","

" window management
map <C-j> <C-W>j
map <C-k> <C-W>k
map <C-h> <C-W>h
map <C-l> <C-W>l
map <C-UP> :res -5 <CR>
map <C-DOWN> :res +5 <CR>
map <C-LEFT> :vertical resize -5 <CR>
map <C-RIGHT> :vertical resize +5 <CR>
if has('nvim')
    " fix <c-h> in neovim
    nmap <BS> <C-W>h
    " nmap <S-BS> :vertical resize +5 <CR>
  endif

" terminal management
tnoremap <Esc> <C-\><C-n>

" icrementally increase a number inside ctrl v boxes
function! Incr()
  let a = line('.') - line("'<")
  let c = virtcol("'<")
  if a > 0
    execute 'normal! '.c.'|'.a."\<C-a>"
  endif
  normal `<
endfunction
vnoremap <C-a> :call Incr()<CR>

function! AutoWinSplit(target)
  if winwidth(0) * 8 > winheight(0) * 18
    if a:target == " "
      vsplit
    else
      execute ":vsplit " . a:target
    endif
  else
    if a:target == " "
      split
    else
      execute ":split " . a:target
    endif
  endif
endfunction
nnoremap <F9> :call AutoWinSplit(" ")<CR>

" close preview window if open
nnoremap <esc> :pc<CR>:noh<CR>:<c-c>

" insert ; at end of line
nmap <C-F> A;<ESC>j
" imap <C-F> <ESC>A;<CR>

" insert , at end of line
nmap <C-G> A,<ESC>j
imap <C-G> <ESC>A,<ESC><CR>,

" map :wa to keybinding
nmap <c-b> :wa<CR><c-c>
imap <c-b> <CR><ESC>:wa<CR>:<c-c>
nmap <c-c> :noa wa<CR>
imap <c-c> <CR><ESC>:noa wa<CR>

" reload vimrc
nnoremap <F5> :so $MYVIMRC<CR>

" execute current file
" autocmd FileType sh nnoremap <F8> :%w !bash<CR>
" autocmd FileType sh nnoremap <F8> :wv <CR> :terminal bash % <CR>
autocmd FileType sh nnoremap <F8> :call AutoWinSplit("term://bash %")<CR>
autocmd FileType javascript nnoremap <F8> :call AutoWinSplit("term://node --trace-uncaught %")<CR>
autocmd FileType typescript nnoremap <F8> :call AutoWinSplit("term://ts-node --trace-uncaught %")<CR>
autocmd FileType python nnoremap <F8> :call AutoWinSplit("term://python %")<CR>

" chatgpt about a file
nnoremap <F9> :call AutoWinSplit("term://catgpt % Please complete the tasks I have laid out for you in comments in the submitted file")<CR>
nnoremap <F10> :call AutoWinSplit("term://catgpt %")<CR>

" Jump to next non-whitespace char in the same column
nnoremap <silent> \j :<C-u>call search('\%' . virtcol('.') . 'v\S', 'W')<CR>
nnoremap <silent> \k :<C-u>call search('\%' . virtcol('.') . 'v\S', 'bW')<CR>

augroup markdownSpell
    autocmd!
    autocmd FileType markdown setlocal spell
    autocmd BufRead,BufNewFile *.md setlocal spell
augroup END

" visually select last insert
nmap <Leader><Leader> v`[<CR>

" search and replace accross all files that contains first arg
function! SAR(old, new, in)
  exe ':args ' . '`grep -Rl ' . a:old  . ' ' . a:in . '`'
  exe ':argdo %s/' . a:old . '/' . a:new . '/ge | update'
endfunction

" Add tack quotes
imap <C-Q> ``<ESC>i

" search text selected in visual mode
vnoremap // y/\V<C-R>=escape(@",'/\')<CR><CR>

function! AltTab()
  wincmd w
endfunction

nnoremap <leader>n :bnext<CR>
nnoremap <leader>p :bprev<CR>

nnoremap <leader>. :lne<CR>
nnoremap <leader>m :lpre<CR>

function! EditMessages()
    new
    put =execute('messages')
    0d_
endfunction

command! EditMessages call EditMessages()

function! CopyAbsolutePath()
  let l:current_path = expand('%:p') . ':' . line('.')
  let @+ = l:current_path
  echo "Copied absolute path with line number: " . l:current_path
endfunction

command! CopyAbsolutePath call CopyAbsolutePath()

" " failed attempt at improving catgpt
" function! s:JobHandler(job_id, data, event)
"     " if a:event == 'exit'
"         " Open the file after curl completes
"         execute 'edit ' . a:data[0]
"     " endif
" endfunction
"
" function! RunCurlAndOpenFile()
"     let cmd = ['sleepy.sh']
"     let job_id = termopen(cmd, {
"                 \ 'on_exit': function('s:JobHandler'),
"                 \ })
"     if job_id < 0
"         echo "Failed to start job"
"     endif
" endfunction
"
" command! RunCurlAndOpenFile call RunCurlAndOpenFile()

" nnoremap <F7> :call GenAndOpen()<CR>
"

" lists what binds in the given modes are available to remap without
" conflicts.
function! ListUnusedCtrlBinds(...) abort
if empty(a:000)
  echoerr 'Pass one or more modes, such as "i" or "i", "s".'
  return
endif

let unused = []

for n in range(char2nr('a'), char2nr('z'))
  let key = '<C-' . nr2char(n) . '>'
  let available_in_all_modes = 1

  for mode in a:000
    if !empty(maparg(key, mode, 0, 1))
      let available_in_all_modes = 0
      break
    endif
  endfor

  if available_in_all_modes
    call add(unused, key)
  endif
endfor

echo join(unused, "\n")
endfunction
command! -nargs=+ ListUnusedCtrlBinds call ListUnusedCtrlBinds(<f-args>)
