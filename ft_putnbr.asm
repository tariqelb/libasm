section .data
tmp_nbr times 11 db 0			; nbr string temp buffer
nbr times 11 db 0			; nbr string temp buffer

section .note.GNU-stack noalloc noexec nowrite progbits

section .text

	global	ft_putnbr

ft_putnbr:

	xor	rcx, rcx				; index
	xor	r12, r12
	xor	r10, r10				; hold sign 0 unsiged 1 signed nbr
	mov	ebx, 0xA				; hold divisor
	lea	r11, [rel tmp_nbr]			; point r11 to tmp_nbr
	

	mov	eax, edi
	cmp	eax, 0x0				; compare with zero 
	jge	.nbr_loop_start				; jump and handle negative
	neg	eax
	mov	r10, 1
	
	.nbr_loop_start:
		cdq
		div	ebx				; divide by 10
		add	dl, '0'				; convert number to ascii char
		mov	[r11 + rcx], byte dl		; move reminder to rsi
		inc	rcx				;
		cmp	eax, 0x0			; compare eax and 0
		je	.nbr_loop_end			; jump to nbr_end_loop
		
		jmp	.nbr_loop_start			; jump to nbr_loop_start
		
	.nbr_loop_end:
	cmp	r10, 1					; compare if signed
	jne	.nbr_flip_loop_start			; jump and add sign		
	mov	[r11 + rcx], byte '-'			; add sign symbol
	inc	rcx
	
	;flip string
	lea	rsi , [rel nbr]
	.nbr_flip_loop_start:
		cmp	rcx, 0
		je	.nbr_flip_loop_end		; jump to end loop

		mov	al, byte [r11 + rcx - 1]	; copy byte
		mov	[rsi + r12], byte al		; past byte 
		inc	r12
		dec	rcx

		jmp	.nbr_flip_loop_start		; jump to nbr filp loop

	.nbr_flip_loop_end:
	mov	[rsi + r12 + 1] , byte 0		; add nil 

	mov	rax, rsi				; point rax to nbr
	ret						; return rax 
