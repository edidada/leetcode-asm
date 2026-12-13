; LeetCode 826. Most Profit Assigning Work
; int maxProfitAssignment(int *difficulty, int difficultySize, int *profit, int profitSize,
;                         int *worker, int workerSize)
;
; 难度不超过 1e5，用桶 best[d] = 难度 d 的最大利润，再沿难度做前缀最大值，
; 这样 best[d] 就是「难度 <= d 能拿到的最大利润」，逐个工人累加即可。

default rel

section .bss
best826: resd 100008

section .text

global maxProfitAssignment
maxProfitAssignment:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rdx
    mov     r14, r8
    mov     r15d, r9d
    mov     ebp, esi
    lea     rbx, [best826]
    mov     rdi, rbx
    mov     ecx, 100008
    xor     eax, eax
    rep     stosd
    xor     ecx, ecx
.f:
    cmp     ecx, ebp
    jge     .fd
    mov     eax, [r12 + rcx*4]
    mov     edx, [r13 + rcx*4]
    cmp     edx, [rbx + rax*4]
    jle     .fn
    mov     [rbx + rax*4], edx
.fn:
    inc     ecx
    jmp     .f
.fd:
    xor     ecx, ecx
    xor     edx, edx
.p:
    cmp     ecx, 100008
    jge     .pd
    mov     eax, [rbx + rcx*4]
    cmp     eax, edx
    jle     .ps
    mov     edx, eax
.ps:
    mov     [rbx + rcx*4], edx
    inc     ecx
    jmp     .p
.pd:
    xor     r10d, r10d
    xor     ecx, ecx
.s:
    cmp     ecx, r15d
    jge     .sd
    mov     eax, [r14 + rcx*4]
    add     r10d, [rbx + rax*4]
    inc     ecx
    jmp     .s
.sd:
    mov     eax, r10d
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
