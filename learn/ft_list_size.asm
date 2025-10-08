section	.data

section	.text
	
	global	_ft_list_size

_ft_list_size:

	xor	rcx, rcx		;
	xor	rax, rax		;
		
	.lst_loop_start:

		test	rdi, rdi	; test if rdi == NULL 
		je	.lst_end_loop	; jump
		
		inc	rcx		; increament
		mov	rdi, [rdi + 8]	; rdi = rdi->next
		jmp	.lst_loop_start	; jump

	.lst_end_loop:
	mov	rax, rcx		;
	ret
