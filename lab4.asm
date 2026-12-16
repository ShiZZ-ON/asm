.data
    a dd 10
    b dd 4
    c dd 6
.data?
    t dd ?
.code
main proc

    mov eax, b
    imul a
    mov t, eax

    mov eax, c
    mov ebx, 2
    cdq
    idiv ebx

    add eax, t
    mov t, eax

    mov eax, 4
    imul c
    sub eax, b
    add eax, 1
    mov ebx, eax

    mov eax, t
    cdq
    idiv ebx

    ret
main endp
end
