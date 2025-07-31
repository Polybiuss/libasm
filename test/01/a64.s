; System v amd64
bits 64 ; specifier le programme pour architecture 64

%define HELLO 'Hello World !' ; definition dune macro

section .data
	message db HELLO, 10 ;const determiner le donnees a utiliser
	message_length equ $-message ; const qui est egal a la taille de la const message 

section .text
	global _start
	_start:
		; rdi, rsi, rdx, rcx, r8, r9 pile (droite -> gauche) argument
		; retour dans rax (64bits) ou rax + rdx (128bits)
		mov rax, 1 ; utilisation de la fonction 1 (write) du syscall
		mov rdi, 1 ; premier arguments de write int fd
		mov	rsi, message ; deuxieme arg char * chiane a lire
		mov rdx, message_length ; troisieme arguments int length combien on doit ecrire
		syscall ; execution de la fonction syscall

		mov rax, 60 ; utilisation de la fonction 60 (exit) du syscall
		mov rdi, 0 ; first arguments int exit_code
		syscall ; execution de la fonction syscall