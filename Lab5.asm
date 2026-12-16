.data
    a dd 10
    b dd 5
.data?
    X dd ?
.code
main proc
begin_if:
    mov eax, a
    cmp eax, b
    je do_if
    jg end_if

    mov eax, b
    sub eax, 9
    mov ebx, a
    cdq
    idiv ebx
    mov X, eax
    ret

do_if:
    mov eax, 8
    mov X, eax
    ret

end_if:
    mov eax, a
    mov ebx, b
    cdq
    idiv ebx
    add eax, 2
    mov X, eax
    ret
main endp
end
