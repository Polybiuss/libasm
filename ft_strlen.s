section .text
	global ft_strlen
	ft_strlen:
		
	push rbp
	mov rbp, rsp
	xor rax, rax
	
		loop_str:
			cmp byte [rdi + rax], 0
			je end_loop
			inc rax
			jmp loop_str

		end_loop:
			pop rbp
			ret