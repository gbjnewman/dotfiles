" Resolve the real config file so this works through either GNU Stow or a
" Windows directory symlink.
let s:repository_root = fnamemodify(resolve(expand('<sfile>:p')), ':h:h:h:h:h')
let s:vim_dotfile_directory = s:repository_root . '/editors/vim/.vim'

" Reuse the Vim runtime files, plugins, colourschemes and shared vimrc.
let &runtimepath = s:vim_dotfile_directory
            \ . ',' . &runtimepath
            \ . ',' . s:vim_dotfile_directory . '/after'

let &packpath = &runtimepath

execute 'source ' . fnameescape(s:vim_dotfile_directory . '/vimrc')

unlet s:vim_dotfile_directory s:repository_root
