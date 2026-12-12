; LeetCode 1072. Flip Columns For Maximum Number of Equal Rows
; int maxEqualRowsAfterFlips(int** matrix, int matrixSize, int* matrixColSize)
;
; 翻转某一列会把该列所有行同时取反，所以两行最终能变成一样，当且仅当它们
; 要么完全相同，要么逐位相反。对每一行统计满足这两种关系的行数，取最大值。

section .text
global maxEqualRowsAfterFlips
maxEqualRowsAfterFlips:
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
    xor     ebp, ebp

    xor     r14d, r14d
.i:
    cmp     r14d, r12d
    jge     .id
    movsxd  rax, r14d
    mov     rax, [rbx + rax*8]
    mov     [rsp + 0], rax
    xor     r15d, r15d
    xor     r8d, r8d
.j:
    cmp     r8d, r12d
    jge     .jd
    movsxd  rax, r8d
    mov     r11, [rbx + rax*8]
    mov     r9d, 1
    mov     r10d, 1
    xor     ecx, ecx
.c:
    cmp     ecx, r13d
    jge     .cd
    mov     rax, [rsp + 0]
    movsxd  rdx, ecx
    mov     edx, [rax + rdx*4]
    movsxd  rax, ecx
    mov     esi, [r11 + rax*4]
    cmp     edx, esi
    jne     .diff
    mov     r10d, 0
    jmp     .cn
.diff:
    mov     r9d, 0
.cn:
    inc     ecx
    jmp     .c
.cd:
    or      r9d, r10d
    jz      .jn
    inc     r15d
.jn:
    inc     r8d
    jmp     .j
.jd:
    cmp     r15d, ebp
    jle     .in
    mov     ebp, r15d
.in:
    inc     r14d
    jmp     .i
.id:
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