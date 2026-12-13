; LeetCode 712. Minimum ASCII Delete Sum for Two Strings
; int minimumDeleteSum(char *s1, char *s2)
;
; 二维 DP：dp[i][j] 为 s1[0..i) 与 s2[0..j) 的最小删除 ASCII 和。

default rel

section .bss
dp712: resd 1001*1001

section .text

global minimumDeleteSum
minimumDeleteSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    mov     r12, rdi
    mov     r13, rsi
    xor     ebx, ebx
.l1:
    cmp     byte [r12 + rbx], 0
    je      .l1d
    inc     ebx
    jmp     .l1
.l1d:
    xor     ebp, ebp
.l2:
    cmp     byte [r13 + rbp], 0
    je      .l2d
    inc     ebp
    jmp     .l2
.l2d:
    lea     r15, [dp712]
    mov     dword [r15], 0
    xor     ecx, ecx
    mov     edx, 1
.r0:
    cmp     edx, ebp
    jg      .r0d
    movzx   eax, byte [r13 + rdx - 1]
    add     ecx, eax
    mov     [r15 + rdx*4], ecx
    inc     edx
    jmp     .r0
.r0d:
    xor     ecx, ecx
    mov     edx, 1
.c0:
    cmp     edx, ebx
    jg      .c0d
    movzx   eax, byte [r12 + rdx - 1]
    add     ecx, eax
    mov     rax, rdx
    imul    rax, rax, 4004
    mov     [r15 + rax], ecx
    inc     edx
    jmp     .c0
.c0d:
    mov     r14d, 1
.mi:
    cmp     r14d, ebx
    jg      .mid
    mov     r8d, 1
.mj:
    cmp     r8d, ebp
    jg      .mjd
    movzx   r9d, byte [r12 + r14 - 1]
    movzx   r10d, byte [r13 + r8 - 1]
    mov     rax, r14
    imul    rax, rax, 4004
    lea     r11, [r15 + rax]
    lea     rdx, [r11 - 4004]
    cmp     r9d, r10d
    jne     .ne
    mov     eax, [rdx + r8*4 - 4]
    mov     [r11 + r8*4], eax
    jmp     .nxt
.ne:
    mov     eax, [rdx + r8*4]
    add     eax, r9d
    mov     ecx, [r11 + r8*4 - 4]
    add     ecx, r10d
    cmp     eax, ecx
    jle     .st
    mov     eax, ecx
.st:
    mov     [r11 + r8*4], eax
.nxt:
    inc     r8d
    jmp     .mj
.mjd:
    inc     r14d
    jmp     .mi
.mid:
    mov     rax, rbx
    imul    rax, rax, 4004
    lea     rax, [rax + rbp*4]
    mov     eax, [r15 + rax]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
