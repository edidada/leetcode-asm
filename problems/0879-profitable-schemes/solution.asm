; 879. Profitable Schemes
; int profitableSchemes(int n, int minProfit, int *group, int groupSize, int *profit)
; dp[g][p]：g 个人、利润封顶到 minProfit 的方案数；按物品逆序更新，答案取 p == minProfit 各行之和。
default rel
section .bss
align 32
dp879: resd 16384
section .text
global profitableSchemes
profitableSchemes:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8
    mov     r12d, edi
    mov     r13d, esi
    mov     r14, rdx
    mov     r15d, ecx
    mov     [rsp], r8
    lea     rbx, [rel dp879]
    mov     eax, r13d
    inc     eax
    imul    eax, r12d
    add     eax, eax
    xor     ecx, ecx
.z:
    cmp     ecx, eax
    jge     .zd
    mov     dword [rbx + rcx*4], 0
    inc     ecx
    jmp     .z
.zd:
    mov     dword [rbx], 1
    xor     ebp, ebp
.it:
    cmp     ebp, r15d
    jge     .itd
    mov     r8d, r13d
    inc     r8d
    movsxd  rax, ebp
    mov     r9d, [r14 + rax*4]
    mov     rax, [rsp]
    mov     r10d, [rax + rbp*4]
    mov     ecx, r12d
.g:
    cmp     ecx, r9d
    jl      .gd
    mov     eax, ecx
    imul    eax, r8d
    movsxd  rsi, eax
    lea     rsi, [rbx + rsi*4]
    mov     eax, ecx
    sub     eax, r9d
    imul    eax, r8d
    movsxd  rdi, eax
    lea     rdi, [rbx + rdi*4]
    xor     edx, edx
.p:
    cmp     edx, r13d
    jg      .pd
    movsxd  rax, edx
    mov     r11d, [rdi + rax*4]
    test    r11d, r11d
    jz      .pn
    mov     eax, edx
    add     eax, r10d
    cmp     eax, r13d
    jle     .cap
    mov     eax, r13d
.cap:
    cdqe
    add     [rsi + rax*4], r11d
    cmp     dword [rsi + rax*4], 1000000007
    jl      .pn
    sub     dword [rsi + rax*4], 1000000007
.pn:
    inc     edx
    jmp     .p
.pd:
    dec     ecx
    jmp     .g
.gd:
    inc     ebp
    jmp     .it
.itd:
    xor     r9d, r9d
    xor     ecx, ecx
.sum:
    cmp     ecx, r12d
    jg      .sumd
    mov     esi, r13d
    inc     esi
    mov     eax, ecx
    imul    eax, esi
    add     eax, r13d
    movsxd  rax, eax
    mov     eax, [rbx + rax*4]
    add     r9d, eax
    cmp     r9d, 1000000007
    jl      .sumn
    sub     r9d, 1000000007
.sumn:
    inc     ecx
    jmp     .sum
.sumd:
    mov     eax, r9d
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
section .note.GNU-stack noalloc noexec nowrite progbits