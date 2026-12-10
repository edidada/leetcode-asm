; LeetCode 1000. Minimum Cost to Merge Stones
; int mergeStones(int* stones, int stonesSize, int k)
;
; 区间 DP：dp[i][j] 为把 i..j 合并成尽量少的堆的最小代价，
; 每次先按步长 k-1 枚举分割点，若区间长度满足 (len-1)%(k-1)==0 再加整段石子总和。

section .bss
align 4
dp:  resd 1024
pre: resd 32

section .text
global mergeStones
mergeStones:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, edx
    cmp     r13d, 1
    jne     .k2
    xor     eax, eax
    jmp     .out
.k2:
    mov     eax, r12d
    dec     eax
    mov     ecx, r13d
    dec     ecx
    xor     edx, edx
    div     ecx
    test    edx, edx
    jz      .ok
    mov     eax, -1
    jmp     .out
.ok:
    mov     dword [rel pre], 0
    xor     ecx, ecx
.pf:
    cmp     ecx, r12d
    jge     .pfd
    movsxd  rax, ecx
    mov     edx, [rbx + rax*4]
    lea     rsi, [rel pre]
    add     edx, [rsi + rax*4]
    mov     [rsi + rax*4 + 4], edx
    inc     ecx
    jmp     .pf
.pfd:
    xor     ecx, ecx
.di:
    cmp     ecx, r12d
    jge     .did
    xor     r8d, r8d
.dj:
    cmp     r8d, r12d
    jge     .djd
    mov     eax, ecx
    imul    eax, 31
    add     eax, r8d
    movsxd  rax, eax
    lea     rsi, [rel dp]
    cmp     ecx, r8d
    jne     .inf
    mov     dword [rsi + rax*4], 0
    jmp     .djn
.inf:
    mov     dword [rsi + rax*4], 0x3fffffff
.djn:
    inc     r8d
    jmp     .dj
.djd:
    inc     ecx
    jmp     .di
.did:
    mov     r14d, 2
.len:
    cmp     r14d, r12d
    jg      .lend
    xor     r15d, r15d
.ii:
    mov     eax, r12d
    sub     eax, r14d
    cmp     r15d, eax
    jg      .iid
    mov     ebp, r15d
    add     ebp, r14d
    dec     ebp
    mov     r8d, 0x3fffffff
    mov     r9d, r15d
.mm:
    cmp     r9d, ebp
    jge     .mmd
    mov     eax, r15d
    imul    eax, 31
    add     eax, r9d
    movsxd  rax, eax
    lea     rsi, [rel dp]
    mov     edx, [rsi + rax*4]
    mov     eax, r9d
    inc     eax
    imul    eax, 31
    add     eax, ebp
    movsxd  rax, eax
    add     edx, [rsi + rax*4]
    cmp     edx, r8d
    jge     .mmn
    mov     r8d, edx
.mmn:
    mov     eax, r13d
    dec     eax
    add     r9d, eax
    jmp     .mm
.mmd:
    mov     eax, r14d
    dec     eax
    mov     ecx, r13d
    dec     ecx
    xor     edx, edx
    div     ecx
    test    edx, edx
    jnz     .st
    lea     rsi, [rel pre]
    mov     eax, ebp
    inc     eax
    movsxd  rax, eax
    mov     edx, [rsi + rax*4]
    movsxd  rax, r15d
    sub     edx, [rsi + rax*4]
    add     r8d, edx
.st:
    mov     eax, r15d
    imul    eax, 31
    add     eax, ebp
    movsxd  rax, eax
    lea     rsi, [rel dp]
    mov     [rsi + rax*4], r8d
    inc     r15d
    jmp     .ii
.iid:
    inc     r14d
    jmp     .len
.lend:
    lea     rsi, [rel dp]
    mov     eax, r12d
    dec     eax
    movsxd  rax, eax
    mov     eax, [rsi + rax*4]
.out:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits