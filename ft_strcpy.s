section .data

section .note.GNU-stack noalloc noexec nowrite progbits

section .text

	global	ft_strcpy

ft_strcpy:					; function name

	xor	rcx, rcx			; initialize rcx with zero

	.strcpy_start_loop:
		
		mov	dl, byte [rsi + rcx]	; move char in al
		mov	byte [rdi + rcx], dl	; copy dl on rdi (dest)
		test	dl, dl			; & compare if zero jump

		jz	.strcpy_end_loop
		inc	rcx			; increament rcx

		jmp	.strcpy_start_loop	; jump to loop start

	.strcpy_end_loop:

	mov	rax, rdi			; move address of dest to rax for return
	ret
