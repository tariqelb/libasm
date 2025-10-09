section .data
tmp_nbr times 12 db 0			; nbr string temp buffer
nbr times 12 db 0			; nbr string temp buffer

section .note.GNU-stack noalloc noexec nowrite progbits

section .text

	global	ft_putnbr

ft_putnbr:

	push	rbx
	push	rcx
	push	r10
	push	r11
	push	r12
	push	r13
	push	r14
	xor	r14, r14				; index
	xor	r12, r12
	xor	r10, r10				; hold sign 0 unsiged 1 signed nbr
	mov	ebx, 0xA				; hold divisor
	lea	r11, [rel tmp_nbr]			; point r11 to tmp_nbr
	

	mov	eax, edi
	cmp	eax, 0x0				; compare with zero 
	jge	.nbr_loop_start				; jump and handle negative
	cmp	eax, -2147483648
	je	.handle_min_int
	neg	eax
	mov	r10, 1
	jmp	.nbr_loop_start 	

	.handle_min_int:
	; Special case: -2147483648
	mov	r10, 1
 	; Build the string manually or use alternative approach
	; For simplicity, let's handle it specially:
	lea	rsi, [rel nbr]
	;mov	dword [rsi], "-2147483648"
	mov	dword [rsi], "-214"
	mov	dword [rsi+4], "7483"
	mov	dword [rsi+8], "648"
	mov	byte [rsi+11], 0  
	mov	rax, rsi
	jmp	.return	

	.nbr_loop_start:
		cdq
		div	ebx				; divide by 10
		add	dl, '0'				; convert number to ascii char
		mov	[r11 + r14], byte dl		; move reminder to rsi
		inc	r14				;
		cmp	eax, 0x0			; compare eax and 0
		je	.nbr_loop_end			; jump to nbr_end_loop
		
		jmp	.nbr_loop_start			; jump to nbr_loop_start
		
	.nbr_loop_end:
	lea	rsi , [rel nbr]
	cmp	r10, 1					; compare if signed
	jne	.nbr_flip_loop_start			; jump and add sign		
	mov	[r11 + r14], byte '-'			; add sign symbol
	inc	r14
	
	;flip string
	.nbr_flip_loop_start:
		cmp	r14, 0
		je	.nbr_flip_loop_end		; jump to end loop

		mov	r13b, byte [r11 + r14 - 1]	; copy byte
		mov	[rsi + r12], byte r13b		; past byte 
		inc	r12
		dec	r14

		jmp	.nbr_flip_loop_start		; jump to nbr filp loop

	.nbr_flip_loop_end:
	mov	[rsi + r12] , byte 0			; add nil 
	mov	rax, rsi				; point rax to nbr

	.return:
	pop	r14
	pop	r13
	pop	r12
	pop	r10
	pop	r11
	pop	rcx
	pop	rbx
	ret						; return rax 

