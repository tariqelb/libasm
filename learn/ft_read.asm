section	.data

section	.text

	global	_ft_read
	extern	___error

_ft_read:

	mov	rax, 0x2000003			; read syscall number
	syscall

	jc	.error				; if CF=1 → error

	ret

	.error:
	mov	r8, rax				; save errno number
	call	___error			; call error to and get address of errno
	mov	[rax], r8			; set errno error nbr in address
	mov	rax, -1				; return write error number
	ret
