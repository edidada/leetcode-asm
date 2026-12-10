; LeetCode 1074. Number of Submatrices That Sum to Target
; int numSubmatrixSumTarget(int** matrix, int matrixSize, int* matrixColSize, int target)
;
; 枚举上边界 top，向下累加得到每列的和 colsum[]；此时问题变成
; "colsum 中和为 target 的连续子数组个数"，用前缀和 + 双重枚举统计。
; 行数、列数都不超过 100，整体 O(m^2 n^2) 足够。

section .bss
align 4
ns_colsum: resd 128
ns_pre:    resd 132

section .text
global numSubmatrixSumTarget
numSubmatrixSumTarget:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 24

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, [rdx]
    mov     [rsp + 0], ecx
    xor     ebp, ebp

    xor     r14d, r14d
.top:
    cmp     r14d, r12d
    jge     .topd
    lea     rdi, [rel ns_colsum]
    xor     eax, eax
    mov     ecx, r13d
    rep stosd
    mov     r15d, r14d
.bot:
    cmp     r15d, r12d
    jge     .botd
    movsxd  rax, r15d
    mov     rsi, [rbx + rax*8]
    lea     rdi, [rel ns_colsum]
    xor     ecx, ecx
.acc:
    cmp     ecx, r13d
    jge     .accd
    movsxd  rax, ecx
    mov     edx, [rsi + rax*4]
    add     [rdi + rax*4], edx
    inc     ecx
    jmp     .acc
.accd:
    lea     rsi, [rel ns_colsum]
    lea     rdi, [rel ns_pre]
    mov     dword [rdi], 0
    xor     ecx, ecx
.pf:
    cmp     ecx, r13d
    jge     .pfd
    movsxd  rax, ecx
    mov     edx, [rsi + rax*4]
    mov     r8d, [rdi + rax*4]
    add     edx, r8d
    mov     [rdi + rax*4 + 4], edx
    inc     ecx
    jmp     .pf
.pfd:
    xor     r8d, r8d
.i2:
    cmp     r8d, r13d
    jge     .i2d
    mov     r9d, r8d
    inc     r9d
.j2:
    cmp     r9d, r13d
    jg      .j2d
    movsxd  rax, r9d
    mov     edx, [rdi + rax*4]
    movsxd  rax, r8d
    sub     edx, [rdi + rax*4]
    cmp     edx, [rsp + 0]
    jne     .jn
    inc     ebp
.jn:
    inc     r9d
    jmp     .j2
.j2d:
    inc     r8d
    jmp     .i2
.i2d:
    inc     r15d
    jmp     .bot
.botd:
    inc     r14d
    jmp     .top
.topd:
    mov     eax, ebp
    add     rsp, 24
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits