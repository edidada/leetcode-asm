# LeetCode 1572. Matrix Diagonal Sum
# int diagonalSum(int **mat, int matSize, int *matColSize)
# 累加主对角线与副对角线，奇数阶时减去被重复计算的中心元素。
#
# System V AMD64 ABI: rdi = mat, esi = matSize, rdx = matColSize

    .text
    .globl  diagonalSum
    .type   diagonalSum, @function
diagonalSum:
    xorl    %eax, %eax              # sum = 0
    xorl    %ecx, %ecx              # i = 0
    leal    -1(%rsi), %r11d         # last column index

.Lds_loop:
    cmpl    %esi, %ecx
    jge     .Lds_center
    movq    (%rdi,%rcx,8), %r8      # row pointer
    addl    (%r8,%rcx,4), %eax      # mat[i][i]
    movl    %r11d, %r9d
    subl    %ecx, %r9d              # n - 1 - i
    addl    (%r8,%r9,4), %eax       # mat[i][n - 1 - i]
    incl    %ecx
    jmp     .Lds_loop

.Lds_center:
    testl   $1, %esi
    jz      .Lds_done
    movl    %esi, %ecx
    shrl    $1, %ecx
    movq    (%rdi,%rcx,8), %r8
    subl    (%r8,%rcx,4), %eax      # subtract mat[n/2][n/2]

.Lds_done:
    ret
    .size   diagonalSum, .-diagonalSum

    .section .note.GNU-stack,"",@progbits