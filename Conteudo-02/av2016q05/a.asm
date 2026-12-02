; Aula 11 - Ponto-Flutuante
; a.asm
; Função absf(float)
; nasm -f elf64 a.asm ; gcc -m64 -no-pie a.o -o a.x && ./a.x

%define _exit 60
extern printf

section .data
    n : dd 3
    print : db "Número de multiplicações = %d", 10, 0

section .bss
    resultado : resd 1

section .text
    global main

main:
    ; stack-frame
    push rbp
    mov rbp, rsp

    mov edi, 4
    mov esi, 4
    call isMulPossible
    xor r8, r8
    mov r8d, eax
    
    xor eax, eax
    lea rdi, [print]
    mov rsi, r8
    call printf 

    jmp fim

; mov edi, [n]
; call powerOf3
powerOf3:
    mov eax, edi
    imul eax, edi
    imul eax, edi
    ret

; edi = c1, esi = l2
isMulPossible:
    xor eax, eax
    cmp edi, esi
    jne volta
        ; valor de c1 ja ta em edi
        call powerOf3
    volta:
    ret

fim:
    ; "destack-frame!"
    mov rsp, rbp
    pop rbp

    mov rax, _exit
    mov rdi, 0
    syscall
