section	.data

section	.text

	global	_ft_strdup
	extern	_malloc
	extern	_ft_strlen
	extern	___error

_ft_strdup:
	
	xor	rcx, rcx				; initialize with zero
	xor	rax,rax					; initialize rax to zero
	call	_ft_strlen				; get s1 len

	push	rdi					; save rdi arg
	inc	rax					; add 1 for nil
	mov	rdi, rax				; push len as arg to malloc in rdi
	call	_malloc					; return rax allocated
    	test	rax, rax				; Check if malloc failed
    	jz	.error
	
	pop	rdi					; restore argument
	mov     rsi, rax  	
	xor	rcx, rcx				; initialize with zero
	.strdup_loop_start:
	
		mov	r8b, byte [rdi + rcx]		; copy byte
		mov	[rsi + rcx], r8b		; past byte
		cmp	r8b, 0
		je	.strdup_loop_end		; jump to loop end

		
		inc	rcx				;
		jmp	.strdup_loop_start		; jump loop start
	.strdup_loop_end:
	
	mov	rax, rsi
	ret						; return rax
	
	.error:
	pop	rdi
	mov	r8, rax					; save errno number
	call	___error				; call error to and get address of errno
	mov	[rax], r8				; set errno error nbr in address
	xor	rax, rax				; return null
	ret
