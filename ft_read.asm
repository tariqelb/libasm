section	.data

section	.text

	global	ft_read
	extern	__error_location

ft_read:

	mov	rax, 0					; read syscall number in linux
	syscall

	test	rax, rax
	js	.error					; error case < 0

	ret

	.error:
	mov	r12, rax				; save errno number
	call	__error_location wrt ..plt		; call error to and get address of errno
	mov	[rax], r12				; set errno error nbr in address
	mov	rax, -1					; return read error number
	ret
