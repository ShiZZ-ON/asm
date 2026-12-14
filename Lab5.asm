.data
    a dd 25
    b dd 25

.code
main proc
begin_if:
    mov eax, a
    cmp eax, b
    je  do_if_equal
    jg  do_if_greater

    mov eax, b
    sub eax, 9
    cdq
    idiv a
    jmp end_prog

do_if_equal:
    mov eax, 8
    jmp end_prog

do_if_greater:
    mov eax, a
    cdq
    idiv b
    add eax, 2

end_prog:
    ret
main endp
end main
