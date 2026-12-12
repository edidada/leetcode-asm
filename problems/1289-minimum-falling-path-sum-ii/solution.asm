; LeetCode 1289. Minimum Falling Path Sum II
; int minFallingPathSum(int** grid, int gridSize, int* gridColSize)
;
; 逐行 DP。当前行的最优转移只可能需要上一行的最小值与次小值：
; 若列号等于上一行最小值的列号，则用次小值，否则用最小值。

section .bss
align 16
dp89: resd 40000

section .text
global minFallingPathSum
minFallingPathSum:
    push    rbp
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r15, rdi
    mov     r14d, esi
    mov     r13d, [rdx]

    lea     r12, [rel dp89]
    mov     rax, [r15]
    xor     ecx, ecx
.f0:
    cmp     ecx, r13d
    jge     .rows
    mov     edx, [rax + rcx*4]
    mov     [r12 + rcx*4], edx
    inc     ecx
    jmp     .f0

.rows:
    mov     ebx, 1
.ri:
    cmp     ebx, r14d
    jge     .last
    mov     r8d, 0x7fffffff
    mov     r9d, 0x7fffffff
    mov     r10d, -1
    xor     ecx, ecx
.mm:
    cmp     ecx, r13d
    jge     .fill
    mov     eax, ebx
    dec     eax
    imul    eax, r13d
    add     eax, ecx
    movsxd  rax, eax
    mov     edx, [r12 + rax*4]
    cmp     edx, r8d
    jge     .notmin
    mov     r9d, r8d
    mov     r8d, edx
    mov     r10d, ecx
    jmp     .mn
.notmin:
    cmp     edx, r9d
    jge     .mn
    mov     r9d, edx
.mn:
    inc     ecx
    jmp     .mm

.fill:
    mov     rbp, [r15 + rbx*8]
    mov     eax, ebx
    imul    eax, r13d
    movsxd  r11, eax
    xor     ecx, ecx
.fi:
    cmp     ecx, r13d
    jge     .rin
    mov     edx, r8d
    cmp     ecx, r10d
    jne     .use
    mov     edx, r9d
.use:
    mov     eax, [rbp + rcx*4]
    add     edx, eax
    movsxd  rax, ecx
    add     rax, r11
    mov     [r12 + rax*4], edx
    inc     ecx
    jmp     .fi
.rin:
    inc     ebx
    jmp     .ri

.last:
    mov     eax, r14d
    dec     eax
    imul    eax, r13d
    movsxd  rdx, eax
    mov     esi, 0x7fffffff
    xor     ecx, ecx
.res:
    cmp     ecx, r13d
    jge     .out
    movsxd  rax, ecx
    add     rax, rdx
    mov     r8d, [r12 + rax*4]
    cmp     r8d, esi
    jge     .nx
    mov     esi, r8d
.nx:
    inc     ecx
    jmp     .res
.out:
    mov     eax, esi
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    pop     rbp
    ret

section .note.GNU-stack noalloc noexec nowrite progbits