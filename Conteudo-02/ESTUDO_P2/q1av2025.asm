%define _exit 60
extern printf
extern scanf

section .data
    pfstr1 : db "Entrada: ", 0
    pfstr2 : db "%d %d", 0
    pfstr3 : db "Resultado: %d", 10, 0

section .bss
    num1 : resd 1
    num2 : resd 1
    resultado : resd 1

section .text
    global main

main:
    push rbp
    mov rbp, rsp
    
    xor eax, eax
    mov rdi, pfstr1
    call printf

    xor eax, eax    
    mov rdi, pfstr2
    mov rsi, num1
    mov rdx, num2
    call scanf

    mov eax, [num1]
    mov edi, eax
    mov eax, [num2]
    mov esi, eax

    call funcao
    mov [resultado], eax
    mov rdi, pfstr3
    mov eax, [resultado]
    mov esi, eax
    xor eax, eax
    call printf

fim:
    mov rax, _exit
    mov rdi, 0
    syscall

funcao:
    push rbp
    mov rbp, rsp

    mov eax, edi
    imul eax, esi
    mov r8d, eax

    mov eax, edi
    add eax, esi
    mov r9d, eax

    mov eax, edi
    sub eax, esi
    mov r10d, eax

    mov eax, r8d
    add eax, r9d
    sub eax, r10d

    pop rbp
    ret
