bits 64

SYS_WRITE equ 1
SYS_EXIT equ 60
FD_OUT equ 1


section .data
	msg: db "Bonjour, sur GNU/LINUX", 10
	msg_len: equ $-msg

section .text
	global _start
	_start:
	
		mov rbx, 5

		loop_msg:
			mov rax, SYS_WRITE
			mov rdi, FD_OUT
			mov rsi, msg
			mov rdx, msg_len
			syscall

			dec rbx
			jnz loop_msg

		exit_prog:
		mov rax, SYS_EXIT
		xor rdi, rdi
		syscall