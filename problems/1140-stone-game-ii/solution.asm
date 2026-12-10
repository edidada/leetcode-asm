; LeetCode 1140. Stone Game II
; int stoneGameII(int* piles, int pilesSize)
;
; 后缀和 suf[i]；dp[i][m] 表示「从第 i 堆开始、当前 M = m」时先手能拿到的最大石子数。
; 转移：dp[i][m] = max_{x=1..2m, i+x<=n} (suf[i] - dp[i+x][min(m,x)])
; 从后往前填表，答案是 dp[0][1]。

section .bss
align 4
sg2_suf: resd 105
sg2_dp:  resd 11025

section .text
global stoneGameII
stoneGameII:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    mov     r12d, esi
    lea     r13, [rel sg2_suf]
    lea     r14, [rel sg2_dp]

    movsxd  rax, r12d
    mov     dword [r13 + rax*4], 0
    mov     ebp, r12d
    dec     ebp
.sum:
    test    ebp, ebp
    js      .sumd
    movsxd  rax, ebp
    mov     ecx, [rbx + rax*4]
    movsxd  rdx, ebp
    mov     eax, [r13 + rdx*4 + 4]
    add     eax, ecx
    mov     [r13 + rdx*4], eax
    dec     ebp
    jmp     .sum
.sumd:
    mov     r15d, r12d
    inc     r15d                     ; w = n + 1
    mov     eax, r15d
    imul    eax, r15d
    mov     ecx, eax
    xor     eax, eax
    mov     rdi, r14
    rep stosd

    mov     ebp, r12d
    dec     ebp
.i:
    test    ebp, ebp
    js      .id
    movsxd  rax, ebp
    mov     r11d, [r13 + rax*4]      ; suf[i]
    mov     ecx, r12d
.m:
    test    ecx, ecx
    jle     .md
    xor     r9d, r9d                 ; best
    mov     r8d, 1
.x:
    lea     eax, [rcx + rcx]
    cmp     r8d, eax
    jg      .xd
    mov     eax, ebp
    add     eax, r8d
    cmp     eax, r12d
    jg      .xd
    mov     edx, ecx
    cmp     r8d, edx
    jl      .mm
    mov     edx, r8d
.mm:
    imul    eax, r15d
    add     eax, edx
    cdqe
    mov     r10d, [r14 + rax*4]
    mov     eax, r11d
    sub     eax, r10d
    cmp     eax, r9d
    jle     .xn
    mov     r9d, eax
.xn:
    inc     r8d
    jmp     .x
.xd:
    mov     eax, ebp
    imul    eax, r15d
    add     eax, ecx
    cdqe
    mov     [r14 + rax*4], r9d
    dec     ecx
    jmp     .m
.md:
    dec     ebp
    jmp     .i
.id:
    mov     eax, [r14 + 4]           ; dp[0][1]
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits