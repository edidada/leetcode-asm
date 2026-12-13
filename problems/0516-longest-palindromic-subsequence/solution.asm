; LeetCode 516. Longest Palindromic Subsequence
; int longestPalindromeSubseq(char *s)
;
; 区间 DP，只保留相邻两行：dp[i][j] 与 dp[i+1][*]。

default rel

section .bss
align 4
prev516: resd 1001
cur516: resd 1001

section .text

global longestPalindromeSubseq
longestPalindromeSubseq:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi
    xor     r13d, r13d
.slen:
    cmp     byte [r12 + r13], 0
    je      .slend
    inc     r13d
    jmp     .slen
.slend:
    test    r13d, r13d
    jz      .zero
    lea     r14, [rel prev516]
    lea     r15, [rel cur516]
    xor     ecx, ecx
.z:
    cmp     ecx, r13d
    jge     .zd
    movsxd  rax, ecx
    mov     dword [r14 + rax*4], 0
    mov     dword [r15 + rax*4], 0
    inc     ecx
    jmp     .z
.zd:
    mov     ebx, r13d
    dec     ebx                      ; i = n-1
.outer:
    test    ebx, ebx
    js      .done
    movsxd  rax, ebx
    mov     dword [r15 + rax*4], 1
    lea     ebp, [rbx + 1]           ; j
.inner:
    cmp     ebp, r13d
    jge     .innerd
    movsxd  rax, ebx
    movsx   edx, byte [r12 + rax]
    movsxd  rax, ebp
    movsx   ecx, byte [r12 + rax]
    cmp     edx, ecx
    jne     .neq
    cmp     ebp, ebx
    jle     .neq
    mov     r8d, 2
    lea     eax, [rbp - 1]
    cmp     eax, ebx
    jle     .setv
    movsxd  rax, eax
    add     r8d, [r14 + rax*4]
    jmp     .setv
.neq:
    movsxd  rax, ebp
    mov     r8d, [r14 + rax*4]       ; dp[i+1][j]
    lea     eax, [rbp - 1]
    movsxd  rax, eax
    mov     ecx, [r15 + rax*4]       ; dp[i][j-1]
    cmp     ecx, r8d
    jle     .setv
    mov     r8d, ecx
.setv:
    movsxd  rax, ebp
    mov     [r15 + rax*4], r8d
    inc     ebp
    jmp     .inner
.innerd:
    mov     ecx, ebx
.copy:
    cmp     ecx, r13d
    jge     .copyd
    movsxd  rax, ecx
    mov     edx, [r15 + rax*4]
    mov     [r14 + rax*4], edx
    inc     ecx
    jmp     .copy
.copyd:
    dec     ebx
    jmp     .outer
.done:
    mov     ecx, r13d
    dec     ecx
    movsxd  rcx, ecx
    mov     eax, [r14 + rcx*4]
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret
.zero:
    xor     eax, eax
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret