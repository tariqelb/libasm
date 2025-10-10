section	.data

section .note.GNU-stack noalloc noexec nowrite progbits

section	.text

	global	ft_strdup
	extern	malloc
	extern	ft_strlen
	extern	__errno_location

ft_strdup:
	
	xor	rcx, rcx				; initialize with zero
	xor	rax,rax					; initialize rax to zero
	xor	r12, r12				; set register to zero
	call	ft_strlen				; get s1 len

	push	rdi					; save rdi arg
	inc	rax					; add 1 for nil
	mov	rdi, rax				; push len as arg to malloc in rdi
	call	malloc	wrt ..plt				; return rax allocated
    	test	rax, rax				; Check if malloc failed
    	jz	.error
	
	pop	rdi					; restore argument
	mov     rsi, rax  	
	xor	rcx, rcx				; initialize with zero
	.strdup_loop_start:
	
		mov	r12b, byte [rdi + rcx]		; copy byte
		mov	[rsi + rcx], r12b		; past byte
		cmp	r12b, 0
		je	.strdup_loop_end		; jump to loop end

		
		inc	rcx				;
		jmp	.strdup_loop_start		; jump loop start
	.strdup_loop_end:
	
	mov	rax, rsi
	ret						; return rax
	
	.error:
	pop	rdi
	push	r12
	xor	r12, r12				; set register to zero
	mov	r12, rax				; save errno number
	call	__errno_location wrt ..plt		; call error to and get address of errno
	mov	[rax], r12				; set errno error nbr in address
	xor	rax, rax				; return null
	pop	r12
	ret
