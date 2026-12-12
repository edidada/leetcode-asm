; LeetCode 3302. Find the Lexicographically Smallest Valid Sequence
; int* validSequence(char* word1, char* word2, int* returnSize)
;
default rel

section .bss
align 4
g2:     resd 300005
h2:     resd 300005
sq2:    resd 300005

section .text
global validSequence
validSequence:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 64
    mov     [rsp], rdi
    mov     [rsp+8], rsi
    mov     [rsp+16], rdx
    xor     eax, eax
.s1:
    cmp     byte [rdi + rax], 0
    je      .s1d
    inc     rax
    jmp     .s1
.s1d:
    mov     [rsp+24], rax
    xor     eax, eax
    mov     rsi, [rsp+8]
.s2:
    cmp     byte [rsi + rax], 0
    je      .s2d
    inc     rax
    jmp     .s2
.s2d:
    mov     [rsp+32], rax
    lea     rbx, [rel g2]
    lea     rbp, [rel h2]
    mov     r12, [rsp+24]
    mov     r13, [rsp+32]
    mov     rdi, [rsp]
    mov     rsi, [rsp+8]
    mov     dword [rbx + r13*4], 0
    mov     r8, r13
    mov     r9, r12
.g1:
    test    r9, r9
    jle     .g1d
    dec     r9
    test    r8, r8
    jle     .g1s
    mov     al, [rdi + r9]
    mov     r10, r8
    dec     r10
    cmp     al, [rsi + r10]
    jne     .g1s
    dec     r8
.g1s:
    mov     rax, r13
    sub     rax, r8
    mov     [rbx + r9*4], eax
    jmp     .g1
.g1d:
    mov     dword [rbp + r12*4], 0
    mov     r9, r12
.h1:
    test    r9, r9
    jle     .h1d
    dec     r9
    lea     rax, [r9 + 1]
    mov     eax, [rbx + rax*4]
    inc     eax
    lea     r10, [r9 + 1]
    mov     edx, [rbp + r10*4]
    cmp     eax, edx
    jle     .h1k
    mov     edx, eax
.h1k:
    mov     [rbp + r9*4], edx
    jmp     .h1
.h1d:
    lea     r15, [rel sq2]
    xor     r8d, r8d
    xor     r9d, r9d
    xor     r14d, r14d
.gl:
    cmp     r8, r13
    jge     .gd
    mov     r10, r13
    sub     r10, r8
    dec     r10
    mov     r11, r9
    mov     dword [rsp+40], -1
.f2:
    cmp     r11, r12
    jge     .f2d
    mov     rdi, [rsp]
    mov     rdx, [rsp+8]
    test    r14d, r14d
    jnz     .used
    mov     al, [rdi + r11]
    cmp     al, [rdx + r8]
    jne     .w1
    lea     rax, [r11 + 1]
    cmp     dword [rbp + rax*4], r10d
    jl      .w1
    mov     [rsp+40], r11d
    jmp     .f2d
.w1:
    lea     rax, [r11 + 1]
    cmp     dword [rbx + rax*4], r10d
    jl      .w2
    mov     [rsp+40], r11d
    mov     r14d, 1
    jmp     .f2d
.used:
    mov     al, [rdi + r11]
    cmp     al, [rdx + r8]
    jne     .w2
    lea     rax, [r11 + 1]
    cmp     dword [rbx + rax*4], r10d
    jl      .w2
    mov     [rsp+40], r11d
    jmp     .f2d
.w2:
    inc     r11
    jmp     .f2
.f2d:
    mov     eax, [rsp+40]
    cmp     eax, -1
    je      .fail
    movsxd  rdx, r8d
    mov     [r15 + rdx*4], eax
    movsxd  r9, eax
    inc     r9
    inc     r8
    jmp     .gl
.gd:
    mov     rax, [rsp+16]
    mov     [rax], r13d
    mov     rax, r15
    jmp     .fin
.fail:
    mov     rax, [rsp+16]
    mov     dword [rax], 0
    mov     rax, r15
.fin:
    add     rsp, 64
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
