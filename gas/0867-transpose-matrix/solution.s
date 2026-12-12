# LeetCode 867. Transpose Matrix
# int **transpose(int **matrix, int matrixSize, int *matrixColSize,
#                 int *returnSize, int **returnColumnSizes)
# 转置后行数等于原列数，列数等于原行数，逐元素搬运即可。
#
# System V AMD64 ABI: rdi = matrix, esi = rows, rdx = matrixColSize,
#                     rcx = returnSize, r8 = returnColumnSizes

    .text
    .globl  transpose
    .type   transpose, @function
transpose:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # matrix
    movl    %esi, %r13d             # rows
    movl    (%rdx), %r14d           # cols
    movq    %rcx, %r15              # returnSize
    movq    %r8, %rbx               # returnColumnSizes

    leaq    tm_data(%rip), %r8
    leaq    tm_ptrs(%rip), %r9
    leaq    tm_cols(%rip), %r10

    # 建立返回行指针：共 r14 行，每行 r13 列
    xorl    %ecx, %ecx
.Ltm_rowptr:
    cmpl    %r14d, %ecx
    jge     .Ltm_fill
    movslq  %ecx, %rax
    movl    %ecx, %edx
    imull   %r13d, %edx
    movslq  %edx, %rdx
    leaq    (%r8,%rdx,4), %r11
    movq    %r11, (%r9,%rax,8)
    movl    %r13d, (%r10,%rax,4)
    incl    %ecx
    jmp     .Ltm_rowptr

.Ltm_fill:
    xorl    %ecx, %ecx              # 原行
.Ltm_outer:
    cmpl    %r13d, %ecx
    jge     .Ltm_done
    movslq  %ecx, %rax
    movq    (%r12,%rax,8), %rsi
    xorl    %edx, %edx              # 原列
.Ltm_inner:
    cmpl    %r14d, %edx
    jge     .Ltm_nextrow
    movslq  %edx, %rax
    movslq  %edx, %r11
    movl    (%rsi,%r11,4), %r11d
    # 目标 [col][row]
    movl    %edx, %eax
    imull   %r13d, %eax
    addl    %ecx, %eax
    cltq
    movl    %r11d, (%r8,%rax,4)
    incl    %edx
    jmp     .Ltm_inner
.Ltm_nextrow:
    incl    %ecx
    jmp     .Ltm_outer

.Ltm_done:
    movl    %r14d, (%r15)
    movq    %r10, (%rbx)
    movq    %r9, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   transpose, .-transpose

    .bss
    .align  8
tm_data:
    .zero   160000
tm_cols:
    .zero   800
tm_ptrs:
    .zero   1600

    .section .note.GNU-stack,"",@progbits