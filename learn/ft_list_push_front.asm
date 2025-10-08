section	.data


section	.text

	global	_ft_list_push_front

_ft_list_push_front:

	test	rsi, rsi
	je	.list_is_null			; jump

	test	rdi, rdi
	je	.list_is_null			; jump
	
	mov	rax, [rdi]
	mov	[rsi + 8], rax			; point list to next of new

	mov	[rdi], rsi			; adjust head pointer

	.list_is_null:
	
	ret
