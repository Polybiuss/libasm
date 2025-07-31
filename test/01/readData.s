bits 64

STDOUT: equ 1
STDIN: equ 0

section .data
	message: db "Quel est ton nom ? "
	MESSAGE_LENGTH: equ $-message
	USERNAME_MAX_LENGTH: equ 02d

section .bss
	username: resb USERNAME_MAX_LENGTH

section .text
	global _start
	_start:
	; Demande de saisie
	mov rax, 1
	mov rdi, STDOUT
	mov rsi, message
	mov rdx, MESSAGE_LENGTH
	syscall

	;lecture clavier
	mov rax, 0
	mov rdi, STDIN
	mov rsi, username
	mov rdx, USERNAME_MAX_LENGTH
	syscall

	;Affichage de la saisie
	mov rax, 1
	mov rdi, STDOUT
	mov rsi, username
	mov rdx, USERNAME_MAX_LENGTH
	syscall

	;exit the proccess
	mov rax, 60
	mov rdi, 0
	syscall 