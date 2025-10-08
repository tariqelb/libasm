section .data

section .note.GNU-stack noalloc noexec nowrite progbits

section .text
	global	ft_putstr
	extern	ft_putchar

ft_putstr:					; function name

	push	rbx				; save rbx
	mov	rbx, rdi			; store the string pointer in rbx
						; first arg is pointed by rdi

	.putstr_loop_start:			; strat of loop
	
		mov	dl, byte[rbx]		; load the curr rdx
		cmp	dl, 0x0			; compare dl and 0
		je	.putstr_loop_end	; jump to the end of loop

		mov	dil, dl			; store dl byte as arg for putchar in rdi (dil)
		push	rdi
		push	rsi
		push	rdx
		push	rax
		call	ft_putchar		; sys call to _ft_putchar
		pop	rax
		pop	rdx
		pop	rsi
		pop	rdi
		
		inc	rbx			; increament rbx

		jmp	.putstr_loop_start	; jump to loop start

	.putstr_loop_end:
	pop	rbx
	ret
