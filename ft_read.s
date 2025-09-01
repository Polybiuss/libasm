extern __errno_location

section .text
	global ft_read
		ft_read:
			mov rax, 0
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