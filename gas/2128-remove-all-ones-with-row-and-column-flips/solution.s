# LeetCode 2128. Remove All Ones With Row and Column Flips
# bool removeOnes(int **grid, int gridSize, int *gridColSize)
# 每一行要么与第一行完全相同，要么与第一行逐位相反。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

    .text
    .globl  removeOnes
    .type   removeOnes, @function
removeOnes:
    cmpl    $1, %esi
    jle     .Lro_true               # 0 或 1 行无需翻转
    movl    (%rdx), %ecx            # n = 列数
    movq    (%rdi), %r8             # row0
    movl    $1, %r9d                # i = 1

.Lro_row_loop:
    cmpl    %esi, %r9d
    jge     .Lro_true
    movq    (%rdi,%r9,8), %r10      # row i
    movl    (%r8), %eax
    xorl    (%r10), %eax            # 两行首元素是否不同
    xorl    %r11d, %r11d            # j = 0

.Lro_col_loop:
    cmpl    %ecx, %r11d
    jge     .Lro_next_row
    movl    (%r8,%r11,4), %edx
    xorl    (%r10,%r11,4), %edx
    cmpl    %eax, %edx
    jne     .Lro_false
    incl    %r11d
    jmp     .Lro_col_loop

.Lro_next_row:
    incl    %r9d
    jmp     .Lro_row_loop

.Lro_true:
    movl    $1, %eax
    ret

.Lro_false:
    xorl    %eax, %eax
    ret
    .size   removeOnes, .-removeOnes

    .section .note.GNU-stack,"",@progbits