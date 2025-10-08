section .data

section .note.GNU-stack noalloc noexec nowrite progbits

section .text

	global	ft_strcmp

ft_strcmp:					; function name

	xor	rcx, rcx			; initialize rcx
	xor	rax, rax			; set rax to zero

	.strcmp_loop_start:			; start loop
		xor	rax, rax
		xor	rdx, rdx
		mov	al, [rdi + rcx]		; store byte i on al s1[i]
		mov	dl, [rsi + rcx]		; store byte i on dl s2[i]
		
		cmp	al, dl			; compare al and dl if not equal jump
		jne	.strcmp_loop_end	; jump to loop end
		
		test	al,al			; check if al == 0
		jz	.strcmp_loop_end	; jump to end loop
		
		inc	rcx			; increament rcx
		jmp	.strcmp_loop_start	; jump to loop start

	.strcmp_loop_end:
			
	xor	rax, rax
	xor	rdx, rdx
	movzx	eax, al				; move al byte to eax 4 byte
	movzx	edx, dl				; move dl byte to edx 4 byte
	sub	eax, edx			; sub for comapre and return on rax
	;read value as signed to fix bug
	ret
