# LeetCode 2643. Row With Maximum Ones
# int *rowAndMaximumOnes(int **mat, int matSize, int *matColSize, int *returnSize)
# 逐行统计 1 的个数，记录数量最多的行；数量相同时取行号最小者。
#
# System V AMD64 ABI: rdi = mat, esi = matSize, rdx = matColSize,
#                     rcx = returnSize, 返回值 rax 指向静态数组 [row, count]

    .text
    .globl  rowAndMaximumOnes
    .type   rowAndMaximumOnes, @function
rowAndMaximumOnes:
    movl    $2, (%rcx)
    movl    (%rdx), %r8d            # 列数
    xorl    %r9d, %r9d              # 最佳行号
    xorl    %r10d, %r10d            # 最佳 1 的个数
    xorl    %r11d, %r11d            # 行下标

.Lrmo_row_loop:
    cmpl    %esi, %r11d
    jge     .Lrmo_done
    movq    (%rdi,%r11,8), %rax
    xorl    %edx, %edx              # 本行 1 的个数
    xorl    %ecx, %ecx              # 列下标
.Lrmo_col_loop:
    cmpl    %r8d, %ecx
    jge     .Lrmo_row_done
    cmpl    $0, (%rax,%rcx,4)
    je      .Lrmo_skip
    incl    %edx
.Lrmo_skip:
    incl    %ecx
    jmp     .Lrmo_col_loop

.Lrmo_row_done:
    cmpl    %r10d, %edx
    jle     .Lrmo_next_row
    movl    %edx, %r10d
    movl    %r11d, %r9d
.Lrmo_next_row:
    incl    %r11d
    jmp     .Lrmo_row_loop

.Lrmo_done:
    leaq    rmo_result(%rip), %rax
    movl    %r9d, (%rax)
    movl    %r10d, 4(%rax)
    ret
    .size   rowAndMaximumOnes, .-rowAndMaximumOnes

    .bss
    .align  4
rmo_result:
    .zero   8

    .section .note.GNU-stack,"",@progbits