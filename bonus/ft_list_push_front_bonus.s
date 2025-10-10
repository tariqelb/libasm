section	.data

section .note.GNU-stack noalloc noexec nowrite progbits

section	.text

	global	ft_list_push_front

ft_list_push_front:

	test	rsi, rsi
	je	.list_is_null			; jump

	test	rdi, rdi
	je	.list_is_null			; jump
	
	mov	rax, [rdi]
	mov	[rsi + 8], rax			; point list to next of new

	mov	[rdi], rsi			; adjust head pointer

	.list_is_null:
	
	ret
