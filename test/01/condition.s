bits 64

FD_OUT: equ 1
SYS_EXIT: equ 60
SYS_WRITE: equ 1

section .data
	n1: dq 5
	n2: dq 6
	msg_equ: db "n1 est egal a n2", 10
	msg_equ_len: equ $-msg_equ
	msg_nequ: db "n1 est different de n2", 10
	msg_nequ_len: equ $-msg_nequ

section .text
	global _start
	_start:

		mov rax, [n1]
		mov rbx, [n2]
		cmp rax, rbx ; compare les deux registres
		je equals ; le je et jne et pour gerer les deux cas de cmp si nous ne prenons en compte que un cas le programme s'executera normalement ligne par ligne
		jne n_equals ; 

	equals:
	mov rax, SYS_WRITE
	mov rdi, FD_OUT
	mov rsi, msg_equ
	mov rdx, msg_equ_len
	syscall
	jmp exit_prog

	n_equals:
	mov rax, SYS_WRITE
	mov rdi, FD_OUT
	mov rsi, msg_nequ
	mov rdx, msg_nequ_len
	syscall

	jmp exit_prog ; pas necessaire le programme va automatiquement continuer jusqu'q la prochaine ligne qui est le label exit_prog

	exit_prog:
		mov rax, SYS_EXIT
		mov rdi, 0
		syscall


