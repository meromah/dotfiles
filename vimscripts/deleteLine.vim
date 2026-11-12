function! DeleteEmptyLine()

    " =~# is case-sensitive
    " =~? is case-insensitive
    " !~ does not match

    if getline(".") =~# "^$"
        delete
    endif
endfunction
