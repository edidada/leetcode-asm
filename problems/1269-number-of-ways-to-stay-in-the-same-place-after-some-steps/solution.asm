; LeetCode 1269. Number of Ways to Stay in the Same Place After Some Steps
; int numWays(int steps, int arrLen)
;
; dp[p] = 走完当前步数后停在位置 p 的方案数；只需保留 0..min(arrLen-1, steps)。

section .bss
align 16
dpa: resd 512
dpb: resd 512

section .text
global numWays
numWays:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12d, edi                 ; steps
    mov     r13d, esi                 ; arrLen
    dec     r13d                      ; arrLen - 1
    cmp     r13d, r12d
    jle     .ok
    mov     r13d, r12d                ; maxP = min(arrLen-1, steps)
.ok:
    lea     r14, [rel dpa]
    lea     r15, [rel dpb]
    mov     ecx, r13d
    inc     ecx
    xor     eax, eax
    mov     rdi, r14
    rep stosd
    mov     dword [r14], 1            ; dp[0] = 1

    mov     r8d, 1000000007
    xor     ebx, ebx                  ; 步数
.sl:
    cmp     ebx, r12d
    jge     .fin
    xor     ecx, ecx
.pl:
    cmp     ecx, r13d
    jg      .pld
    mov     eax, [r14 + rcx*4]        ; 原地
    test    ecx, ecx
    jz      .noleft
    add     eax, [r14 + rcx*4 - 4]    ; 从 p-1 走过来
    cmp     eax, r8d
    jl      .noleft
    sub     eax, r8d
.noleft:
    cmp     ecx, r13d
    jge     .noright
    add     eax, [r14 + rcx*4 + 4]    ; 从 p+1 走过来
    cmp     eax, r8d
    jl      .noright
    sub     eax, r8d
.noright:
    mov     [r15 + rcx*4], eax
    inc     ecx
    jmp     .pl
.pld:
    ; 交换
    mov     rax, r14
    mov     r14, r15
    mov     r15, rax
    inc     ebx
    jmp     .sl
.fin:
    mov     eax, [r14]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits