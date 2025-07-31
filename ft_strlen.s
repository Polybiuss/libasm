section .text
	global ft_strlen
	ft_strlen:
		
	xor rax, rax
	cmp rdi, 0
	je end_loop
	
		loop_str:
			cmp byte [rdi + rax], 0
			je end_loop
			inc rax
			jmp loop_str


		end_loop:
			ret