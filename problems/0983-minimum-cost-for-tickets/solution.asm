; LeetCode 983. Minimum Cost For Tickets
; int mincostTickets(int* days, int daysSize, int* costs, int costsSize)
;
; dp[d] = 前 d 天的最小花费。非出行日 dp[d]=dp[d-1]；
; 出行日取 dp[d-1]+c1、dp[max(0,d-7)]+c7、dp[max(0,d-30)]+c30 的最小值。

section .bss
align 4
dp:   resd 366
trav: resb 366

section .text
global mincostTickets
mincostTickets:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13, rdx

    lea     rdi, [rel trav]
    xor     eax, eax
    mov     ecx, 366
    rep stosb

    xor     r14d, r14d
.mk:
    cmp     r14d, r12d
    jge     .mkd
    movsxd  rax, r14d
    mov     eax, [rbx + rax*4]
    movsxd  rdx, eax
    lea     rcx, [rel trav]
    mov     byte [rcx + rdx], 1
    inc     r14d
    jmp     .mk
.mkd:
    mov     dword [rel dp], 0
    mov     r15d, 1
.dl:
    cmp     r15d, 365
    jg      .dld
    movsxd  r8, r15d
    lea     rsi, [rel trav]
    cmp     byte [rsi + r8], 0
    jne     .tv
    lea     rsi, [rel dp]
    mov     eax, [rsi + r8*4 - 4]
    mov     [rsi + r8*4], eax
    jmp     .dn
.tv:
    lea     rsi, [rel dp]
    mov     eax, [rsi + r8*4 - 4]
    add     eax, [r13]
    mov     r9d, r15d
    sub     r9d, 7
    jns     .a7
    xor     r9d, r9d
.a7:
    movsxd  r9, r9d
    mov     ecx, [rsi + r9*4]
    add     ecx, [r13 + 4]
    cmp     ecx, eax
    jge     .a30
    mov     eax, ecx
.a30:
    mov     r9d, r15d
    sub     r9d, 30
    jns     .b30
    xor     r9d, r9d
.b30:
    movsxd  r9, r9d
    mov     ecx, [rsi + r9*4]
    add     ecx, [r13 + 8]
    cmp     ecx, eax
    jge     .st
    mov     eax, ecx
.st:
    mov     [rsi + r8*4], eax
.dn:
    inc     r15d
    jmp     .dl
.dld:
    lea     rsi, [rel dp]
    mov     eax, [rsi + 1460]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits