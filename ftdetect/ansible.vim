augroup AnsibileFtDetect
  autocmd!
  autocmd BufRead,BufNewFile *.yml call s:DetectAnsible()
augroup END

function! s:DetectAnsible() abort
  if filereadable('ansible.cfg')
    set filetype=yaml.ansible
  endif
endfunction
