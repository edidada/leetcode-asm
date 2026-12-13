; LeetCode 506. Relative Ranks
; char **findRelativeRanks(int *score, int scoreSize, int *returnSize)

default rel

extern malloc
extern qsort

section .data
m506_g: db 'Gold Medal', 0
m506_s: db 'Silver Medal', 0
m506_b: db 'Bronze Medal', 0

section .bss
align 8
sf506: resq 1

section .text

cmp506:
    mov     eax, [rdi]
    mov     edx, [rsi]
    mov     rcx, [rel sf506]
    movsxd  r8, eax
    movsxd  r9, edx
    mov     r8d, [rcx + r8*4]
    mov     r9d, [rcx + r9*4]
    mov     eax, r9d
    sub     eax, r8d
    ret

; char *mk506(int value)
mk506:
    push    rbx
    push    r12
    push    r13
    mov     r12d, edi
    mov     edi, 12
    call    malloc wrt ..plt
    mov     r13, rax
    mov     eax, r12d
    mov     ecx, 10
    xor     ebx, ebx
.dig:
    xor     edx, edx
    div     ecx
    add     dl, '0'
    movsxd  r8, ebx
    mov     [r13 + r8], dl
    inc     ebx
    test    eax, eax
    jnz     .dig
    xor     ecx, ecx
    lea     edx, [rbx - 1]
.rev:
    cmp     ecx, edx
    jge     .revd
    movsxd  r8, ecx
    movsxd  r9, edx
    mov     al, [r13 + r8]
    mov     r10b, [r13 + r9]
    mov     [r13 + r8], r10b
    mov     [r13 + r9], al
    inc     ecx
    dec     edx
    jmp     .rev
.revd:
    movsxd  r8, ebx
    mov     byte [r13 + r8], 0
    mov     rax, r13
    pop     r13
    pop     r12
    pop     rbx
    ret

global findRelativeRanks
findRelativeRanks:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     r12, rdi
    mov     r13d, esi
    mov     [rsp], rdx
    mov     [rel sf506], rdi

    movsxd  rdi, r13d
    shl     rdi, 2
    call    malloc wrt ..plt
    mov     r14, rax
    xor     ecx, ecx
.init:
    cmp     ecx, r13d
    jge     .initd
    movsxd  rax, ecx
    mov     [r14 + rax*4], ecx
    inc     ecx
    jmp     .init
.initd:
    mov     rdi, r14
    movsxd  rsi, r13d
    mov     edx, 4
    lea     rcx, [rel cmp506]
    call    qsort wrt ..plt

    movsxd  rdi, r13d
    shl     rdi, 3
    call    malloc wrt ..plt
    mov     r15, rax
    mov     rax, [rsp]
    mov     [rax], r13d

    xor     ebx, ebx
.loop:
    cmp     ebx, r13d
    jge     .done
    movsxd  rax, ebx
    mov     ebp, [r14 + rax*4]       ; 原始下标
    test    ebx, ebx
    jnz     .c1
    lea     rax, [rel m506_g]
    jmp     .store
.c1:
    cmp     ebx, 1
    jne     .c2
    lea     rax, [rel m506_s]
    jmp     .store
.c2:
    cmp     ebx, 2
    jne     .c3
    lea     rax, [rel m506_b]
    jmp     .store
.c3:
    lea     edi, [rbx + 1]
    call    mk506
.store:
    movsxd  rcx, ebp
    mov     [r15 + rcx*8], rax
    inc     ebx
    jmp     .loop
.done:
    mov     rax, r15
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret