; Trabalho Avaliativo 02 - João Pedro Rojas & Vinícius Almeida Hermes
; Calcula as distâncias entre 3 pontos (x, y, z) de entrada e escreve em arquivos
; distancias.asm
; nasm -f elf64 distancias.asm ; gcc -m64 -no-pie distancias.o -o distancias.x && ./distancias.x
; double distancias(double *p1[], double *p2[])

%define _exit   60
extern printf
extern scanf
extern fopen
extern fprintf
extern fclose

section .data
    printEntrada : db "Entre com P%d (ex: x y z): ", 0
    scanPontos : db "%lf %lf %lf", 0
    printSaida : db "Distancia P%d -> P%d: %lf",10,0
    arquivoSaida: db "Saidas.txt", 0
    modoArquivo: db "w+", 0

section .bss
    guardaP1 : resq 3 ; x1, y1, z1
    guardaP2 : resq 3 ; x2, y2, z2
    guardaP3 : resq 3 ; x3, y3, z3
    fileHandle : resq 1

    ; distancias
    d1 : resq 1 ; p1 p2
    d2 : resq 1 ; p1 p3
    d3 : resq 1 ; p2 p3
    
section .text
    global main

main:
    ; stack-frame
    push rbp
    mov rbp, rsp

    ; print entrada p1
    xor rax, rax
    mov rdi, printEntrada
    mov esi, 1
    call printf

    ; eax = scanf("%lf %lf %lf", &(scfP1), &(scfP1+4), &(scfP1+8))
    xor rax, rax
    mov rdi, scanPontos
    lea rsi, [guardaP1]
    lea rdx, [guardaP1+8]
    lea rcx, [guardaP1+16]
    call scanf

    ; print entrada p2
    xor rax, rax
    mov rdi, printEntrada
    mov esi, 2
    call printf

    xor rax, rax
    mov rdi, scanPontos
    lea rsi, [guardaP2]
    lea rdx, [guardaP2+8]
    lea rcx, [guardaP2+16]
    call scanf

    ; print entrada p3
    xor rax, rax
    mov rdi, printEntrada
    mov esi, 3
    call printf

    xor rax, rax
    mov rdi, scanPontos
    lea rsi, [guardaP3]
    lea rdx, [guardaP3+8]
    lea rcx, [guardaP3+16]
    call scanf
    
    lea rdi, [guardaP1]
    lea rsi, [guardaP2]
    call distancia2p
    movsd [d1], xmm0 ; p1 -> p2

    lea rdi, [guardaP1]
    lea rsi, [guardaP3]
    call distancia2p
    movsd [d2], xmm0 ; p1 -> p3

    lea rdi, [guardaP2]
    lea rsi, [guardaP3]
    call distancia2p
    movsd [d3], xmm0 ; p2 -> p3

    ; abre o arquivo no modo w+
    lea rdi, arquivoSaida
    lea rsi, modoArquivo
    call fopen

    mov [fileHandle], rax ; salva o endereço do arquivo em fileHandle

    ; fprint P1 - P2
    mov eax, 1; 1 argumento double em xmm0
    mov rdi, [fileHandle]
    lea rsi, printSaida
    mov rdx, 1
    mov rcx, 2
    movsd xmm0, [d1]
    call fprintf

    ; fprint P1 - P3
    mov eax, 1; 1 argumento double em xmm0
    mov rdi, [fileHandle]
    lea rsi, printSaida
    mov rdx, 1
    mov rcx, 3
    movsd xmm0, [d2]
    call fprintf

    ; fprint P2 - P3
    mov eax, 1; 1 argumento double em xmm0
    mov rdi, [fileHandle]
    lea rsi, printSaida
    mov rdx, 2
    mov rcx, 3
    movsd xmm0, [d3]
    call fprintf

    ; fclose
    xor rax, rax
    mov rdi, [fileHandle]
    call fclose

fim:
    ; "destack-frame!"
    mov rsp, rbp
    pop rbp

    mov rax, _exit
    mov rdi, 0
    syscall

distancia2p:
    push rbp
    mov rbp, rsp

    ; movsd porque o scanf guardou em double já
    ; xmm0-2 -> x1, y1, z1
    ; xmm3-5 -> x2, y2, z2
    movsd xmm0, qword [rdi]    ; x1
    movsd xmm1, qword [rdi+8]  ; y1
    movsd xmm2, qword [rdi+16]  ; z1
    movsd xmm3, qword [rsi]    ; x2
    movsd xmm4, qword [rsi+8]  ; y2
    movsd xmm5, qword [rsi+16]  ; z2

    ; xmm0 = (x1 - x2)^2  
    subsd xmm0, xmm3    ; (x1 - x2)
    mulsd xmm0, xmm0    ; ^2

    ; xmm1 = (y1 - y2)^2  
    subsd xmm1, xmm4    ; (y1 - y2)
    mulsd xmm1, xmm1    ; ^2
    
    ; xmm2 = (z1 - z2)^2  
    subsd xmm2, xmm5    ; (z1 - z2)
    mulsd xmm2, xmm2    ; ^2

    ; adição das 3 diferenças ao quadrado
    addsd xmm0, xmm1    
    addsd xmm0, xmm2

    ; raiz quadrada em xmm0
    sqrtsd xmm0, xmm0

    mov rsp, rbp
    pop rbp
    ret