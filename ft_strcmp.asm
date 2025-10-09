section .data

section .note.GNU-stack noalloc noexec nowrite progbits

section .text

	global	ft_strcmp

ft_strcmp:					; function name

	push	r12				; save r12
	push	r13				; save r13
	push	r14				; save r14
	xor	r14, r14			; set rax to zero
	xor	r13, r13			; set rax to zero
	xor	r12, r12			; initialize r12

	.strcmp_loop_start:			; start loop
		xor	r13, r13
		xor	r14, r14
		mov	r13b, byte [rdi + r12]	; store byte i on al s1[i]
		mov	r14b, byte [rsi + r12]	; store byte i on dl s2[i]
		
		cmp	r13b, r14b		; compare al and dl if not equal jump
		jne	.strcmp_loop_end	; jump to loop end
		
		test	r13b, r13b		; check if al == 0
		jz	.strcmp_loop_end	; jump to end loop
		
		inc	r12			; increament r12
		jmp	.strcmp_loop_start	; jump to loop start

	.strcmp_loop_end:
			
	xor	rax, rax
	xor	rdx, rdx
	cmp	r13b, r14b 
	je	.equal
	jg	.greater
	jl	.less
	
	.equal:
		mov	rax, 0
		jmp	.done

	.greater:
		mov	rax, 1
		jmp	.done
	
	.less:
		mov	rax, -1
		jmp	.done
	
	.done:
	pop	r14				; set rax to zero
	pop	r13				; set rax to zero
	pop	r12				; set rax to zero
	ret
