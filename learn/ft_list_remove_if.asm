section	.data
str1 db "check 1", 10, 0
str2 db "check 2", 10, 0
str3 db "head", 10, 0
str4 db "middle", 10, 0
char db 'a'


section	.text

	global	_ft_list_remove_if
	extern	_free
	extern	_ft_write

_ft_list_remove_if:
; function prototype
; void    ft_lst_remove_if(t_list **lst, int (*check)(void *), void (*del)(void *))
;struct s_list
;{
;	void		*data; byte 0
;	struct s_list	*next; byte 8
;}


	push	r12
	push	r13
	push	r14
	push	r15
	push	rbx

	test	rdi, rdi			; check empty list
	je	.done
	
	test	rsi, rsi			; check empty check fun
	je	.done

	test	rdx, rdx			; check del fun
	je	.done

	mov	r12, [rdi]			; r12 = *head
	mov	r13, rdi			; r13 = **list
	mov	r14, rsi			; r14 = check fun
	mov	r15, rdx			; r15 = del fun
	
	xor	rbx, rbx			; prev == NULL
	
	.start_loop:
		cmp	r12, 0x0		; check for null end of lst
		je	.done			; while (head)



		mov	rdi, [r12]       	; arg for check(void*)
		call	r14              	; call check
		cmp	rax, 1			; test if check return 1
		je	.remove_node		; jump
		call	_ft_write_check1	; write something for debug
		
		.move_next:
		mov	rbx, r12		; prev = head
		mov	r12, [r12 + 8]		; head = head->next
		jmp	.start_loop		; loop
	


		.remove_node:			; check is head or mid node 
		mov	r8, [r13]		; move *lst to r8
		cmp	r12, r8			; compare head == *lst
		je	.remove_head
		jne	.remove_mid
		
		.remove_head:
		mov	rbx, [r12 + 8]		; prev = head->next
		mov	rdi, [r12]		; move head->content to arg
		call	r15			; call del
		mov	rdi, r12 		; move head to arg
		call	_free			; call free
		mov	r12, rbx		; head = prev
		mov	[r13], r12		; *lst = head
		call	_ft_write_check3	; write something for debug
		jmp	.start_loop
		
		.remove_mid:
		mov	rax, [r12 + 8]		; rax = head->next 
		mov	[rbx + 8], rax 		; prev->next = head->next
		mov	rdi, [r12]		; move content to arg
		call	r15			; call	del
		mov	rdi, r12		; move head to arg
		call	_free			; call free
		mov	r12, [rbx + 8]		; head = prev_next;
		call	_ft_write_check4	; write something for debug
		jmp	.start_loop
		


	.done:
	pop	rbx
	pop	r15
	pop	r14
	pop	r13
	pop	r12
	ret		



_ft_write_check1:
	;----------------------
	push	rdi
	push	rsi
	push	rdx
	push	rax
	mov	rdi, 1
	mov	rdx, 8
	lea	rsi, [rel str1]
	call	_ft_write
	pop	rax
	pop	rdx
	pop	rsi
	pop	rdi
	;----------------------
	ret


_ft_write_check2:
	;----------------------
	push	rdi
	push	rsi
	push	rdx
	push	rax
	mov	rdi, 1
	mov	rdx, 8
	lea	rsi, [rel str2]
	call	_ft_write
	pop	rax
	pop	rdx
	pop	rsi
	pop	rdi
	;----------------------
	ret


_ft_write_check3:
	;----------------------
	push	rdi
	push	rsi
	push	rdx
	push	rax
	mov	rdi, 1
	mov	rdx, 5
	lea	rsi, [rel str3]
	call	_ft_write
	pop	rax
	pop	rdx
	pop	rsi
	pop	rdi
	;----------------------
	ret


_ft_write_check4:
	;----------------------
	push	rdi
	push	rsi
	push	rdx
	push	rax
	mov	rdi, 1
	mov	rdx, 7
	lea	rsi, [rel str4]
	call	_ft_write
	pop	rax
	pop	rdx
	pop	rsi
	pop	rdi
	;----------------------
	ret
