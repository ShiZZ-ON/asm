.data
    a dword -10, 5, 21, 44, -3, 35, 65, 12
    i dw 0
    c dword 10
    d dword 50
.code
main proc
    lea rbx, a
    mov i, 0
    mov eax, 0

for_start:
    cmp i, 8
    jnl for_end

    movzx rsi, i
    mov edx, [rbx+rsi*4]

    cmp edx, 0
    jg if_1
    jmp inc_i

if_1:
    cmp edx, c
    jge if_2
    jmp inc_i

if_2:
    cmp edx, d
    jle count
    jmp inc_i

count:
    inc eax

inc_i:
    inc i
    jmp for_start

for_end:
    ret
main endp
end

