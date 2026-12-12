; LeetCode 931. Minimum Falling Path Sum
; int minFallingPathSum(int** matrix, int matrixSize, int* matrixColSize)
;
; 自底向上 DP：dp[j] = matrix[i][j] + min(dp[j-1], dp[j], dp[j+1])。

%define MAXN 110

section .bss
align 4
dp:  resd MAXN
tmp: resd MAXN

section .text
global minFallingPathSum
minFallingPathSum:
    push    rbx
    push    rbp
    push    r12
    push    r13
    push    r14
    push    r15
    sub     rsp, 8

    mov     rbx, rdi
    mov     r12d, esi
    mov     r13d, [rdx]        ; 列数

    ; 初始化 dp 为最后一行
    mov     eax, r12d
    dec     eax
    movsxd  rax, eax
    mov     rsi, [rbx + rax*8]
    lea     rdi, [rel dp]
    xor     ecx, ecx
.init:
    cmp     ecx, r13d
    jge     .initd
    movsxd  rax, ecx
    mov     edx, [rsi + rax*4]
    mov     [rdi + rax*4], edx
    inc     ecx
    jmp     .init
.initd:
    mov     r15d, r12d
    sub     r15d, 2            ; 行号自底向上
.row:
    test    r15d, r15d
    js      .out
    movsxd  rax, r15d
    mov     rsi, [rbx + rax*8]
    lea     rdi, [rel dp]
    lea     rbp, [rel tmp]
    xor     ecx, ecx
.col:
    cmp     ecx, r13d
    jge     .cold
    ; best = dp[j]
    movsxd  rax, ecx
    mov     r8d, [rdi + rax*4]
    ; 左
    test    ecx, ecx
    jz      .noleft
    dec     eax
    movsxd  rax, eax
    mov     edx, [rdi + rax*4]
    cmp     edx, r8d
    jle     .lmin
    jmp     .noleft
.lmin:
    mov     r8d, edx
.noleft:
    ; 右
    mov     eax, ecx
    inc     eax
    cmp     eax, r13d
    jge     .noright
    movsxd  rax, eax
    mov     edx, [rdi + rax*4]
    cmp     edx, r8d
    jle     .rmin
    jmp     .noright
.rmin:
    mov     r8d, edx
.noright:
    movsxd  rax, ecx
    mov     edx, [rsi + rax*4]
    add     r8d, edx
    mov     [rbp + rax*4], r8d
    inc     ecx
    jmp     .col
.cold:
    ; tmp -> dp
    lea     rsi, [rel tmp]
    lea     rdi, [rel dp]
    xor     ecx, ecx
.cp:
    cmp     ecx, r13d
    jge     .cpd
    movsxd  rax, ecx
    mov     edx, [rsi + rax*4]
    mov     [rdi + rax*4], edx
    inc     ecx
    jmp     .cp
.cpd:
    dec     r15d
    jmp     .row
.out:
    lea     rdi, [rel dp]
    mov     eax, [rdi]         ; 当前最小值
    mov     r8d, 1             ; 列下标
.min:
    cmp     r8d, r13d
    jge     .mind
    movsxd  rcx, r8d
    mov     edx, [rdi + rcx*4]
    cmp     edx, eax
    jle     .mset
    jmp     .mn
.mset:
    mov     eax, edx
.mn:
    inc     r8d
    jmp     .min
.mind:
    add     rsp, 8
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbp
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits