section	.data

section .note.GNU-stack noalloc noexec nowrite progbits

section	.text
	
	global	ft_list_size

ft_list_size:

	xor	r12, r12		;
	xor	rax, rax		;
		
	.lst_loop_start:

		test	rdi, rdi	; test if rdi == NULL 
		je	.lst_end_loop	; jump
		
		inc	r12		; increament
		mov	rdi, [rdi + 8]	; rdi = rdi->next
		jmp	.lst_loop_start	; jump

	.lst_end_loop:
	mov	rax, r12		;
	ret
