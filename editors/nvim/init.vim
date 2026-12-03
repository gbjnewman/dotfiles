" Resolve the real config file so this works through either GNU Stow or a
" Windows directory symlink.
let s:repository_root = fnamemodify(resolve(expand('<sfile>:p')), ':h:h:h')
let s:vim_runtime = s:repository_root . '/editors/vim'

" Reuse the Vim runtime files, plugins, colourschemes and shared vimrc.
let &runtimepath = s:vim_runtime
            \ . ',' . &runtimepath
            \ . ',' . s:vim_runtime . '/after'

let &packpath = &runtimepath

execute 'source ' . fnameescape(s:vim_runtime . '/vimrc')

unlet s:vim_runtime s:repository_root
