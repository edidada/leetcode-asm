# LeetCode 2319. Check if Matrix Is an X-Matrix
# bool checkXMatrix(int **grid, int gridSize, int *gridColSize)
# 主对角线（r == c）和副对角线（r + c == n - 1）上的元素必须非零，
# 其余位置的元素必须为零。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize, 返回值 eax

    .text
    .globl  checkXMatrix
    .type   checkXMatrix, @function
checkXMatrix:
    xorl    %r9d, %r9d              # 行下标
.Lcx_row:
    cmpl    %esi, %r9d
    jge     .Lcx_ok
    movq    (%rdi,%r9,8), %r11
    xorl    %r10d, %r10d            # 列下标
.Lcx_col:
    cmpl    %esi, %r10d
    jge     .Lcx_next_row
    movl    (%r11,%r10,4), %eax

    cmpl    %r10d, %r9d
    je      .Lcx_diag
    leal    (%r9,%r10), %ecx
    leal    -1(%rsi), %edx
    cmpl    %edx, %ecx
    je      .Lcx_diag

    testl   %eax, %eax              # 非对角线必须为 0
    jnz     .Lcx_fail
    jmp     .Lcx_next
.Lcx_diag:
    testl   %eax, %eax              # 对角线必须非 0
    jz      .Lcx_fail
.Lcx_next:
    incl    %r10d
    jmp     .Lcx_col
.Lcx_next_row:
    incl    %r9d
    jmp     .Lcx_row

.Lcx_ok:
    movl    $1, %eax
    ret
.Lcx_fail:
    xorl    %eax, %eax
    ret
    .size   checkXMatrix, .-checkXMatrix

    .section .note.GNU-stack,"",@progbits