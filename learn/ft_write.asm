section	.data

section	.text

	global	_ft_write
	extern	___error

_ft_write:

	; i think by default args fill the needed register for write
	; i just call write by adding its number in rax register
	; by default return of write call save in rax 
	; also return of errno call found in rax
	; check the carry flag in case of error

	mov	rax, 0X2000004			; write syscall number on mac os
	syscall					
	
	jc      .error				; CF = 1
	
	ret
	
	.error:
	mov	r8, rax				; save errno number
	call	___error			; call error to and get address of errno
	mov	[rax], r8			; set errno error nbr in address
	mov	rax, -1				; return write error number
	ret
