section .text
	global ft_strdup
	extern malloc
	extern ft_strlen
	extern ft_strcpy
	extern __errno_location

	ft_strdup:
		push rbp; a comprendre
		mov rbp, rsp; a comprendre
		;mov r12, rdi; pointeur chaine de caractere a mettre dans registre non-volatile pour ne pas perdre sa valeur apres un call
		push rdi; push *char to store it and reuse it later
		call ft_strlen
		mov rdi, rax ; mov size_t ft_strlen on rdi first arg
		inc rdi
		call malloc
		cmp rax, 0; cmp return of malloc if malloc fail
		je set_errno
		mov rdi, rax
		pop rsi; pop the last of pile give me the *char
		call ft_strcpy
		jmp end_process

		set_errno:
		pop rdi
		call __errno_location
		mov qword [rax], 12
		mov rax, 0

		end_process:
		pop rbp
		ret