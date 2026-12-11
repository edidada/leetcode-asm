; LeetCode 2218. Maximum Value of K Coins From Piles
; int maxValueOfCoins(int** piles, int pilesSize, int* pilesColSize, int k)
;
; 分组背包：dp[j] 表示用 j 枚硬币能取得的最大价值。
; 对每堆做前缀和，枚举从这堆取 t 枚（只能取顶部）。

section .bss
dp18:  resd 2005
ndp18: resd 2005
plen18: resd 1

section .text
global maxValueOfKCoins
maxValueOfKCoins:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15
    push    rbp
    mov     rbx, rdi                 ; piles
    mov     r12d, esi                ; pilesSize
    mov     r13, rdx                 ; pilesColSize
    mov     r14d, ecx                ; k
    lea     rdi, [rel dp18]
    xor     ecx, ecx
.z:
    cmp     ecx, 2005
    jge     .zd
    movsxd  rax, ecx
    mov     dword [rdi + rax*4], 0
    lea     rsi, [rel ndp18]
    mov     dword [rsi + rax*4], 0
    inc     ecx
    jmp     .z
.zd:
    xor     r15d, r15d               ; 堆下标
.p:
    cmp     r15d, r12d
    jge     .pd
    movsxd  rax, r15d
    mov     rbp, [rbx + rax*8]       ; 堆指针
    mov     eax, [r13 + rax*4]       ; 长度
    mov     [rel plen18], eax
    ; ndp = dp
    lea     rdi, [rel dp18]
    lea     rsi, [rel ndp18]
    xor     ecx, ecx
.cp:
    cmp     ecx, r14d
    jg      .cpd
    movsxd  rax, ecx
    mov     edx, [rdi + rax*4]
    mov     [rsi + rax*4], edx
    inc     ecx
    jmp     .cp
.cpd:
    ; 前缀和逐个累加，t = 1..min(len, k)
    xor     r8d, r8d                 ; pre
    mov     r9d, 1                   ; t
    xor     r10d, r10d               ; 堆内下标
.t:
    cmp     r9d, [rel plen18]
    jg      .td
    cmp     r9d, r14d
    jg      .td
    movsxd  rax, r10d
    mov     eax, [rbp + rax*4]
    add     r8d, eax
    ; j 从 k 到 t
    mov     ecx, r14d
.j:
    cmp     ecx, r9d
    jl      .jd
    ; ndp[j] = max(ndp[j], dp[j-t] + pre)
    mov     eax, ecx
    sub     eax, r9d
    movsxd  rax, eax
    lea     rdi, [rel dp18]
    mov     edx, [rdi + rax*4]
    add     edx, r8d
    movsxd  rax, ecx
    lea     rsi, [rel ndp18]
    cmp     edx, [rsi + rax*4]
    jle     .jn
    mov     [rsi + rax*4], edx
.jn:
    dec     ecx
    jmp     .j
.jd:
    inc     r10d
    inc     r9d
    jmp     .t
.td:
    ; dp = ndp
    lea     rdi, [rel dp18]
    lea     rsi, [rel ndp18]
    xor     ecx, ecx
.cb:
    cmp     ecx, r14d
    jg      .cbd
    movsxd  rax, ecx
    mov     edx, [rsi + rax*4]
    mov     [rdi + rax*4], edx
    inc     ecx
    jmp     .cb
.cbd:
    inc     r15d
    jmp     .p
.pd:
    lea     rdi, [rel dp18]
    movsxd  rax, r14d
    mov     eax, [rdi + rax*4]
    pop     rbp
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
