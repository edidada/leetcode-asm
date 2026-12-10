# LeetCode 2087. Minimum Cost Homecoming of a Robot in a Grid
# int minCost(int *startPos, int startPosSize, int *homePos, int homePosSize,
#             int *rowCosts, int rowCostsSize, int *colCosts, int colCostsSize)
# 所有单调路径经过的行、列相同。向下或右走时经过 [start+1, home]，
# 向上或左走时经过 [home, start-1]；行、列分别累加即可。
#
# System V AMD64 ABI:
#   rdi = startPos, rsi = startPosSize, rdx = homePos, rcx = homePosSize
#   r8 = rowCosts, r9 = rowCostsSize
#   8(%rsp) = colCosts, 16(%rsp) = colCostsSize

    .text
    .globl  minCost
    .type   minCost, @function
minCost:
    movl    (%rdi), %r10d           # start row
    movl    4(%rdi), %r11d          # start col
    movl    (%rdx), %eax            # home row
    movl    4(%rdx), %ecx           # home col
    movq    8(%rsp), %rdi           # colCosts

    xorl    %esi, %esi              # total cost

    # ---- 行 ----
    cmpl    %eax, %r10d
    je      .Lmc_rows_done
    jl      .Lmc_rows_down
    # start 大于 home：[home, start-1]
    movl    %eax, %edx
    leal    -1(%r10), %r9d
    jmp     .Lmc_row_loop
.Lmc_rows_down:
    # start 小于 home：[start+1, home]
    leal    1(%r10), %edx
    movl    %eax, %r9d
.Lmc_row_loop:
    cmpl    %r9d, %edx
    jg      .Lmc_rows_done
    addl    (%r8,%rdx,4), %esi
    incl    %edx
    jmp     .Lmc_row_loop
.Lmc_rows_done:

    # ---- 列 ----
    cmpl    %ecx, %r11d
    je      .Lmc_done
    jl      .Lmc_cols_right
    # start 大于 home：[home, start-1]
    movl    %ecx, %edx
    leal    -1(%r11), %r9d
    jmp     .Lmc_col_loop
.Lmc_cols_right:
    # start 小于 home：[start+1, home]
    leal    1(%r11), %edx
    movl    %ecx, %r9d
.Lmc_col_loop:
    cmpl    %r9d, %edx
    jg      .Lmc_done
    addl    (%rdi,%rdx,4), %esi
    incl    %edx
    jmp     .Lmc_col_loop

.Lmc_done:
    movl    %esi, %eax
    ret
    .size   minCost, .-minCost

    .section .note.GNU-stack,"",@progbits