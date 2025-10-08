section	.data

section .note.GNU-stack noalloc noexec nowrite progbits

section	.text

	global	ft_write
	extern	__errno_location

ft_write:

	; By default args fill the needed register for write
	; i just call write by adding its number in rax register
	; by default return of write call save in rax 
	; also return of errno call found in rax
	; check the carry flag in case of error

	mov	rax, 1				; write syscall number on linux
	syscall					
	
	test	rax, rax
	js     .done				; check for error
	
	; ---- error handling ----
	.error:
	neg	rax				; rax = -errno
	mov	r12, rax			; save errno value
	call	__errno_location wrt ..plt	; returns pointer to errno in rax
	mov	[rax], r12			; *errno = saved value
	mov	rax, -1				; use rax to return write return value = -1
	
	.done:
	ret
