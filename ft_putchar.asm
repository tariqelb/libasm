section .data
charbuffer db 0					; char variable

section .note.GNU-stack noalloc noexec nowrite progbits

section .text

	global	ft_putchar
	extern	__errno_location
	extern	ft_write

ft_putchar:
	
	mov	[rel charbuffer], dil		; store character
	mov	rax, 1				; syscall number for write on linux
	mov	rdi, 1				; stdout
	lea	rsi, [rel charbuffer]		; buffer pointer
	mov	rdx, 1				; length
	
	syscall
	test	rax, rax
	js      .error				; handle error if rax less than 0
	
	ret
	
	.error:
	push	r12
	neg	rax				; error nbr stored as negative value in rax
	mov	r12, rax			; save errno number
	call	__errno_location wrt ..plt	; call error to and get address of errno
	mov	[rax], r12			; set errno error nbr in address
	mov	rax, -1				; return write error number
	pop	r12
	ret
