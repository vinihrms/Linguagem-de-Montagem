section .data
	num1: dq 11.4
	num2: dq 30.0
section .bss
	resp: resq 1

section .text
	global _start

_start:
	movsd xmm0, [num1]
	movsd xmm1, [num2]

	divsd xmm0, xmm1
	movsd qword [resp], xmm0
fim:
	mov rax, 60
	mov rdi, 0
	syscall
