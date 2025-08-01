extern __errno_location

section .text
	global ft_write
		ft_write:
			mov rax, 1
			syscall

			cmp rax, 0
			jl set_errno
			ret

			set_errno:
				mov rcx, rax
				neg rcx
				call __errno_location
				mov qword [rax], rcx
				mov rax, -1
				ret