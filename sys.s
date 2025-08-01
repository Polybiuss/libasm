section .text
	global ret_err
		ret_err:
			mov rax, 1
			syscall

			ret
