; LeetCode 735. Asteroid Collision
; int *asteroidCollision(int *asteroids, int asteroidsSize, int *returnSize)
;
; 用数组当栈模拟：栈顶向右、当前向左才会相遇，比较绝对值决定谁留下。

default rel

section .bss
stk735: resd 10000
out735: resd 10000

section .text

global asteroidCollision
asteroidCollision:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13d, esi
    mov     r14, rdx
    lea     r15, [stk735]
    xor     ebx, ebx
    xor     ecx, ecx
.iloop:
    cmp     ecx, r13d
    jge     .idone
    mov     r8d, [r12 + rcx*4]
.res:
    test    ebx, ebx
    jz      .push
    mov     eax, [r15 + rbx*4 - 4]
    test    eax, eax
    jle     .push
    test    r8d, r8d
    jge     .push
    mov     edx, eax
    add     edx, r8d
    jg      .gone
    jl      .pop
    dec     ebx
    jmp     .nexti
.pop:
    dec     ebx
    jmp     .res
.gone:
    xor     r8d, r8d
    jmp     .nexti
.push:
    mov     [r15 + rbx*4], r8d
    inc     ebx
.nexti:
    inc     ecx
    jmp     .iloop
.idone:
    lea     r8, [out735]
    xor     ecx, ecx
.cp:
    cmp     ecx, ebx
    jge     .cpd
    mov     eax, [r15 + rcx*4]
    mov     [r8 + rcx*4], eax
    inc     ecx
    jmp     .cp
.cpd:
    mov     [r14], ebx
    mov     rax, r8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
