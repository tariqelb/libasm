section	.data

section .note.GNU-stack noalloc noexec nowrite progbits

section	.text

	global	ft_list_remove_if
	extern	free
	extern	ft_write

ft_list_remove_if:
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
		call	free wrt ..plt		; call free
		mov	r12, rbx		; head = prev
		mov	[r13], r12		; *lst = head
		jmp	.start_loop
		
		.remove_mid:
		mov	rax, [r12 + 8]		; rax = head->next 
		mov	[rbx + 8], rax 		; prev->next = head->next
		mov	rdi, [r12]		; move content to arg
		call	r15			; call	del
		mov	rdi, r12		; move head to arg
		call	free wrt ..plt		; call free
		mov	r12, [rbx + 8]		; head = prev_next;
		jmp	.start_loop

	.done:
	pop	rbx
	pop	r15
	pop	r14
	pop	r13
	pop	r12
	ret		
