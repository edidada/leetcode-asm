; LeetCode 3725. Count Ways to Choose Coprime Integers from Rows
; int countCoprime(int** mat, int matSize, int* matColSize)
;
default rel

section .bss
align 4
mu5:    resd 202

section .text
global countCoprime
countCoprime:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    mov     dword [rel mu5 + 4], 1
    mov     ecx, 2
.mu:
    cmp     ecx, 150
    jg      .mud
    mov     r8d, ecx
    mov     r9d, 2
    xor     r10d, r10d
.fac:
    cmp     r8d, 1
    jle     .facd
    mov     eax, r8d
    xor     edx, edx
    div     r9d
    test    edx, edx
    jnz     .nextd
    mov     r8d, eax
    inc     r10d
    mov     eax, r8d
    xor     edx, edx
    div     r9d
    test    edx, edx
    jz      .zero
    jmp     .fac
.nextd:
    inc     r9d
    jmp     .fac
.facd:
    mov     eax, 1
    test    r10d, 1
    jz      .store
    mov     eax, -1
.store:
    movsxd  rdx, ecx
    lea     rsi, [rel mu5]
    mov     [rsi + rdx*4], eax
.nexti:
    inc     ecx
    jmp     .mu
.zero:
    movsxd  rdx, ecx
    lea     rsi, [rel mu5]
    mov     dword [rsi + rdx*4], 0
    jmp     .nexti
.mud:
    xor     r15, r15
    mov     ecx, 1
.dl:
    cmp     ecx, 150
    jg      .dld
    lea     rsi, [rel mu5]
    movsxd  rdx, ecx
    mov     r8d, [rsi + rdx*4]
    test    r8d, r8d
    jz      .dn
    mov     rbx, 1
    xor     ebp, ebp
.row:
    cmp     ebp, r13d
    jge     .rowd
    movsxd  rax, ebp
    mov     rsi, [r12 + rax*8]
    movsxd  rax, ebp
    mov     r9d, [r14 + rax*4]
    xor     r10d, r10d
    xor     r11d, r11d
.col:
    cmp     r10d, r9d
    jge     .cold
    movsxd  rax, r10d
    mov     eax, [rsi + rax*4]
    xor     edx, edx
    div     ecx
    test    edx, edx
    jnz     .cn
    inc     r11d
.cn:
    inc     r10d
    jmp     .col
.cold:
    imul    rbx, r11
    mov     rax, rbx
    cqo
    mov     rdi, 1000000007
    idiv    rdi
    mov     rbx, rdx
    inc     ebp
    jmp     .row
.rowd:
    test    r8d, r8d
    js      .neg
    add     r15, rbx
    jmp     .dn
.neg:
    sub     r15, rbx
.dn:
    mov     rax, r15
    cqo
    mov     rdi, 1000000007
    idiv    rdi
    mov     r15, rdx
    inc     ecx
    jmp     .dl
.dld:
    mov     rax, r15
    test    rax, rax
    jge     .fin
    add     rax, 1000000007
.fin:
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
