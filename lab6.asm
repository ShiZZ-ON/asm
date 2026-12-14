.data
	a sdword -10, 21, 44, -35, 65, 96, 47, 78
	i dw 0
	c sdword 23
	d sdword 55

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
	jle inc_i

	cmp edx, c
	jl inc_i

	cmp edx, d
	jg inc_i

	inc eax

inc_i:
	inc i
	jmp for_start

for_end:
	ret
main endp
end
