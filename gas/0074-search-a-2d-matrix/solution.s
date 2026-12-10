# LeetCode 74. Search a 2D Matrix
# int searchMatrix(int **matrix, int m, int n, int target)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = matrix, esi = m, edx = n, ecx = target
# 按行主序展平后二分查找

    .text
    .globl  searchMatrix
    .type   searchMatrix, @function
searchMatrix:
    movl    %esi, %r8d
    imull   %edx, %r8d              # 元素总数
    movl    %edx, %esi              # 每行列数
    xorl    %r9d, %r9d              # lo
    movl    %r8d, %r10d
    decl    %r10d                   # hi
.Lsm_loop:
    cmpl    %r10d, %r9d
    jg      .Lsm_no
    movl    %r9d, %eax
    addl    %r10d, %eax
    shrl    $1, %eax                # mid
    movl    %eax, %r11d
    xorl    %edx, %edx
    divl    %esi                    # eax = 行，edx = 列
    movq    (%rdi,%rax,8), %r8
    movl    %edx, %eax
    movl    (%r8,%rax,4), %r8d
    cmpl    %ecx, %r8d
    je      .Lsm_found
    jl      .Lsm_right
    movl    %r11d, %r10d
    decl    %r10d
    jmp     .Lsm_loop
.Lsm_right:
    movl    %r11d, %r9d
    incl    %r9d
    jmp     .Lsm_loop
.Lsm_found:
    movl    $1, %eax
    ret
.Lsm_no:
    xorl    %eax, %eax
    ret
    .size   searchMatrix, .-searchMatrix

    .section .note.GNU-stack,"",@progbits