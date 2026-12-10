# LeetCode 1351. Count Negative Numbers in a Sorted Matrix
# int countNegatives(int **grid, int gridSize, int *gridColSize)
# 逐行逐列扫描整个矩阵，统计负数个数。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

    .text
    .globl  countNegatives
    .type   countNegatives, @function
countNegatives:
    xorl    %eax, %eax              # count = 0
    xorl    %ecx, %ecx              # row index

.Lcn_outer:
    cmpl    %esi, %ecx
    jge     .Lcn_done
    movq    (%rdi,%rcx,8), %r8      # row pointer
    movl    (%rdx,%rcx,4), %r9d     # column count
    xorl    %r10d, %r10d            # column index

.Lcn_inner:
    cmpl    %r9d, %r10d
    jge     .Lcn_next_row
    cmpl    $0, (%r8,%r10,4)
    jge     .Lcn_skip
    incl    %eax
.Lcn_skip:
    incl    %r10d
    jmp     .Lcn_inner

.Lcn_next_row:
    incl    %ecx
    jmp     .Lcn_outer

.Lcn_done:
    ret
    .size   countNegatives, .-countNegatives

    .section .note.GNU-stack,"",@progbits