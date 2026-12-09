; LeetCode 830. Positions of Large Groups
; int **largeGroupPositions(char *s, int *returnSize, int **returnColumnSizes)
; 顺序扫描连续相同字符的区间，长度 >= 3 的记录为 [start, end]。
;
; System V AMD64 ABI: rdi = s, esi = returnSize, rdx = returnColumnSizes

default rel

section .bss
align 8
lg_data:    resd 2000
lg_cols:    resd 1000
lg_ptrs:    resq 1000

section .text
global largeGroupPositions
largeGroupPositions:
    push    rbx
    push    r12
    push    r13
    push    r14
    push    r15

    mov     r12, rdi                ; s
    mov     r14, rsi                ; returnSize
    mov     r15, rdx                ; returnColumnSizes
    lea     rbx, [rel lg_data]
    lea     r13, [rel lg_ptrs]

    xor     r8d, r8d                ; 结果个数
    xor     ecx, ecx                ; 扫描下标
.loop:
    movzx   eax, byte [r12 + rcx]
    test    eax, eax
    jz      .done
    mov     r9d, ecx                ; 区间起点
    mov     r10d, eax               ; 当前字符
.run:
    inc     ecx
    movzx   eax, byte [r12 + rcx]
    test    eax, eax
    jz      .runend
    cmp     eax, r10d
    je      .run
.runend:
    mov     r11d, ecx
    sub     r11d, r9d               ; 区间长度
    cmp     r11d, 3
    jl      .loop
    ; 记录 [start, end]
    movsxd  rax, r8d
    mov     edx, r8d
    shl     edx, 1
    movsxd  rdx, edx
    mov     [rbx + rdx*4], r9d
    lea     r10d, [rcx - 1]
    mov     [rbx + rdx*4 + 4], r10d
    lea     r10, [rbx + rdx*4]
    mov     [r13 + rax*8], r10
    lea     r10, [rel lg_cols]
    mov     dword [r10 + rax*4], 2
    inc     r8d
    jmp     .loop

.done:
    mov     [r14], r8d
    mov     [r15], r10              ; 这里 r10 最后一次是 cols 基址，重新加载
    lea     rax, [rel lg_cols]
    mov     [r15], rax
    mov     rax, r13
    pop     r15
    pop     r14
    pop     r13
    pop     r12
    pop     rbx
    ret

section .note.GNU-stack noalloc noexec nowrite progbits