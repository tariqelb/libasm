section .data
nbr db 97			; number to write ('a')
char db 0			; byte holder
string db "Write some", 0x0	; nul terminated string of characters
dest times 17 db 0		; nul string
src db "copy src in dest", 0x0	; nul terminated string
str_nbr times 32 db 0		; string of characters hold 32 char to represent number
temp_nbr times 32 db 0		; temp string
new_line db 0x0A, 0x00   	; newline + null terminator



section .text
    global _main
    extern _write
    extern _exit

_main:

 	lea	rsi, [rel string]		; point with lea to string address
	call	ft_putstr			; call ft_putstr

 	; ------------ new line
	lea	rsi, [rel new_line]		; point with lea to string address
	call	ft_putstr			; call ft_putstr
 	; ------------ 

 	lea	rsi, [rel string]		; point with lea to string address
	
	call	ft_strlen			; call ft_strlen
	
	call	ft_putnbr_char			; display len + a


 	; ------------ new line
	lea	rsi, [rel new_line]		; point with lea to string address
	call	ft_putstr			; call ft_putstr
 	; ------------ 

	call	ft_strcpy			; copy string src in dest
	lea	rsi, [rel dest]			; point rsi to dest
	call	ft_putstr			; print rsi
 
	; ------------ new line
	lea	rsi, [rel new_line]		; point with lea to string address
	call	ft_putstr			; call ft_putstr
 	; ------------ 
	
	mov	rsi, -1234
	call	ft_putnbr
	mov	rsi, rax
	call	ft_putstr

 	; ------------ new line
	lea	rsi, [rel new_line]		; point with lea to string address
	call	ft_putstr			; call ft_putstr
 	; ------------ 

	xor	rdi, rdi
	call	_exit

ft_putnbr:
	push	rbx

	mov	eax, esi
	mov	ebx, 10

	xor	r8, r8
	xor	r10, r10

	test	eax, eax
	jns	.nbr_convert
	neg	eax
	mov	r10, 1

	.nbr_convert:
		lea rdi, [rel temp_nbr]        ; rdi = pointer to buffer

	.nbr_loop:
		xor	edx, edx
		div	ebx
		add	dl, '0'
		mov	[rdi + r8], dl
		inc	r8
		test	eax, eax
		jnz	.nbr_loop

		cmp	r10, 0
		je	.nbr_build
		mov	byte [rdi + r8], '-'
		inc	r8

	.nbr_build:
	mov	byte [rdi + r8], 0

	xor 	r11, r11
	lea	rdx, [rel str_nbr]
	.flip_loop:
		
		mov	al, byte [rdi + r8 - 1]		;
		mov	byte [rdx + r11], al
		inc	r11
		dec	r8
		cmp 	r8, 0
		je	.end_flip_loop
		
		jmp	.flip_loop
	.end_flip_loop:

	lea	rax, [rel str_nbr]        ; return pointer
	pop	rbx
    	ret


ft_putnbr_char:
	
	add	al, 97				; add 97 to result
	mov	byte [rel char], al		; move result to char variable
	lea	rsi, [rel char]			; 
	
	call	ft_putchar			; display result
	
	ret

ft_putchar:
	mov	rdi, 1				; fd = 1 (stdout)
	mov	rdx, 1				; length = 1
	call	_write				; call sys write
	ret

ft_putstr:

	xor	r8, r8				; rcx : index = 0
	mov	r9, rsi				; set address of string to r9 = &string
	loop_start:
		mov	al, byte [r9 + r8] 	; get characher index n and store it at al register
		cmp	al, 0x0			; compare al and 0

		je	loop_end		; jump to loop end
		
		lea 	rsi, [r9 + r8]		; rsi = &string[r8]
		call	ft_putchar		; write value
		inc	r8			; increament len by one
	
		jmp	loop_start		; jump to loop start

	loop_end:
	
	ret

ft_strlen:
	xor	rax, rax	; initialize rax register with zero
	
	len_loop_start:
		mov	dl, byte [rsi + rax]		; get char from rsi register
		cmp	dl, 0x0				; comapre char with zero
	
		je	len_loop_end			; jump to loop end

		inc	rax				; increament r8
	
		jmp	len_loop_start			; jump to loop start

	len_loop_end:
	
	ret 


ft_strcpy:

	xor	rcx, rcx				; initialize index
	lea	rsi, [rel src]				; point rsi to string src
	lea     rdi, [rel dest]				; rdi point to dest

	cpy_start_loop:
	
	mov	al, byte [rsi + rcx]			; store byte on al register of rax
	cmp	al, 0x0					; compare  byte with 0

	je	cpy_end_loop				; jump to the end of loop
	
	mov	byte [rdi + rcx], al			; copy bite from register to register	
	
	inc	rcx					; increament rcx

	jmp	cpy_start_loop				; jump to the start of loop

	cpy_end_loop:
	
	mov	byte [rdi + rcx], 0x0			; set nul at the end of string	
	lea 	rax, [rel dest]   			; rax = &dest	
	ret						; return pointer to dest




