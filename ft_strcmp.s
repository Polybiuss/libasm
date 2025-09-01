section .text
	global ft_strcmp
		ft_strcmp:

			xor rcx , rcx

			loop_strcmp:
				mov al , byte [rdi + rcx]
				cmp al , byte [rsi + rcx]
				jg end_greater
				jl end_lower

			cmp_equal:
				cmp byte [rdi + rcx], 0
				je end_equal
				inc rcx
				jmp loop_strcmp

			end_greater:
				mov eax, 1
				ret

			end_lower:
				mov eax, -1
				ret

			end_equal:
				mov eax, 0
				ret