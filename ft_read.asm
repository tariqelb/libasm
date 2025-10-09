section	.data

section .note.GNU-stack noalloc noexec nowrite progbits

section	.text

	global	ft_read
	extern	__errno_location

ft_read:

	mov	rax, 0					; read syscall number in linux
	syscall

	test	rax, rax
	js	.error					; error case < 0

	ret

	.error:
	push	r12
	neg	rax
	mov	r12, rax				; save errno number
	call	__errno_location wrt ..plt		; call error to and get address of errno
	mov	[rax], r12				; set errno error nbr in address
	mov	rax, -1					; return read error number
	pop	r12
	ret
