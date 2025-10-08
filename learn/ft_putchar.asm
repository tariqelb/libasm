section .data
charbuffer db 0					; char variable

section .text

	global	_ft_putchar
	extern	_ft_write
	extern	___error

_ft_putchar:
	
	mov	[rel charbuffer], dil		; store character
	mov	rax, 0x2000004			; syscall number for write on macOS
	mov	rdi, 1				; stdout
	lea	rsi, [rel charbuffer]		; buffer pointer
	mov	rdx, 1				; length
	
	call	_ft_write
	;syscall
	jc      .error				; CF = 1
	
	ret
	
	.error:
	mov	r8, rax				; save errno number
	call	___error			; call error to and get address of errno
	mov	[rax], r8			; set errno error nbr in address
	mov	rax, -1				; return write error number
	ret
