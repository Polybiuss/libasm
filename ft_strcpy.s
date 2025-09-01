section .text
	global ft_strcpy
		ft_strcpy:
			push rbp
			mov rbp, rsp
			xor rcx, rcx
		
		loop_cpy:
			cmp byte [rsi + rcx], 0
			je end_cpy
			mov al , byte [rsi + rcx]
			mov byte [rdi + rcx], al
			inc rcx
			jmp loop_cpy

		end_cpy:
			mov byte [rdi + rcx], 0
			mov rax, rdi
			pop rbp
			ret