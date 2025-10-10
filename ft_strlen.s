section .data

section .note.GNU-stack noalloc noexec nowrite progbits

section .text

	global	ft_strlen

ft_strlen:				; function name
	xor	rax,rax			; initialize rax to zero

	.strlen_loop_start:		; start of the loop

		mov	dl, byte [rdi + rax]	; load byte in rdi (arg) plus indes rax
		cmp	dl, 0x0			; compare dl with 0
	
		je	.strlen_loop_end	; jump to loop end if dl == 0

		inc	rax			; increament rax

		jmp	.strlen_loop_start	; jump to loop start

	.strlen_loop_end:

						; return value on rax by default
	ret					; which is length of the string
