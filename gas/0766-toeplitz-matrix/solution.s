# LeetCode 766. Toeplitz Matrix
# bool isToeplitzMatrix(int **matrix, int matrixSize, int *matrixColSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = matrix, esi = rows, rdx = matrixColSize, 返回值 al
# 检查每个元素是否等于左上角相邻元素

    .text
    .globl  isToeplitzMatrix
    .type   isToeplitzMatrix, @function
isToeplitzMatrix:
    xorl    %ecx, %ecx              # 行
.Ltm2_outer:
    cmpl    %esi, %ecx
    jge     .Ltm2_true
    testl   %ecx, %ecx
    jz      .Ltm2_next_row
    movq    (%rdi,%rcx,8), %r8      # 当前行
    movq    -8(%rdi,%rcx,8), %r9    # 上一行
    movl    (%rdx,%rcx,4), %r10d    # 列数
    movl    $1, %r11d               # 列
.Ltm2_inner:
    cmpl    %r10d, %r11d
    jge     .Ltm2_next_row
    movl    (%r8,%r11,4), %eax
    cmpl    -4(%r9,%r11,4), %eax
    jne     .Ltm2_false
    incl    %r11d
    jmp     .Ltm2_inner
.Ltm2_next_row:
    incl    %ecx
    jmp     .Ltm2_outer
.Ltm2_true:
    movl    $1, %eax
    ret
.Ltm2_false:
    xorl    %eax, %eax
    ret
    .size   isToeplitzMatrix, .-isToeplitzMatrix

    .section .note.GNU-stack,"",@progbits
