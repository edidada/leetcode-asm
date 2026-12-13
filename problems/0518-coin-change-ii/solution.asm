; LeetCode 518. Coin Change II
; int change(int amount, int *coins, int coinsSize)
;
; 完全背包计数：外层硬币、内层金额正序，dp[0] = 1。

default rel

section .bss
align 4
dp518: resd 5001

section .text

global change
change:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi                ; amount
    mov     r13, rsi                 ; coins
    mov     r14d, edx                ; coinsSize
    lea     rbx, [rel dp518]

    lea     ecx, [r12 + 1]
    xor     edx, edx
.z:
    cmp     edx, ecx
    jge     .zd
    movsxd  rax, edx
    mov     dword [rbx + rax*4], 0
    inc     edx
    jmp     .z
.zd:
    mov     dword [rbx], 1
    xor     ebp, ebp
.coin:
    cmp     ebp, r14d
    jge     .ret
    movsxd  rax, ebp
    mov     r8d, [r13 + rax*4]
    mov     r9d, r8d
.j:
    cmp     r9d, r12d
    jg      .next
    mov     eax, r9d
    sub     eax, r8d
    movsxd  rax, eax
    movsxd  rdx, r9d
    mov     ecx, [rbx + rax*4]
    add     [rbx + rdx*4], ecx
    inc     r9d
    jmp     .j
.next:
    inc     ebp
    jmp     .coin
.ret:
    movsxd  rax, r12d
    mov     eax, [rbx + rax*4]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret