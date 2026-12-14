.data

b dw 8

d dd 12

a dd 16

.data?

t dd ?

.code 

main proc

	mov eax, a

	imul dword ptr b

	mov ebx, d

	sar ebx, 1

	add eax, ebx

	mov t, eax



	mov eax, d

	shl eax, 2

	movsx ebx, b

	sub eax, ebx

	add eax, 1

	mov ebx, eax



	mov eax, t

	cdq

	idiv ebx



	ret

main endp

end