# LeetCode 64. Minimum Path Sum
# int minPathSum(int **grid, int m, int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = grid, esi = m, edx = n
# 一维滚动 DP：dp[j] = grid[i][j] + min(dp[j], dp[j-1])

    .text
    .globl  minPathSum
    .type   minPathSum, @function
minPathSum:
    leaq    mp_dp(%rip), %r8
    movq    (%rdi), %rax            # 第 0 行
    xorl    %ecx, %ecx
    xorl    %r9d, %r9d              # 前缀和
.Lmp_row0:
    cmpl    %edx, %ecx
    jge     .Lmp_rows
    addl    (%rax,%rcx,4), %r9d
    movl    %r9d, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lmp_row0
.Lmp_rows:
    movl    $1, %ecx
.Lmp_row:
    cmpl    %esi, %ecx
    jge     .Lmp_done
    movq    (%rdi,%rcx,8), %r11     # 当前行
    movl    (%r11), %eax
    addl    %eax, (%r8)             # 首列只能从上方来
    movl    $1, %r9d
.Lmp_col:
    cmpl    %edx, %r9d
    jge     .Lmp_next_row
    movl    (%r8,%r9,4), %eax       # 上方
    movl    %r9d, %r10d
    decl    %r10d
    movl    (%r8,%r10,4), %r10d     # 左方
    cmpl    %eax, %r10d
    jge     .Lmp_pick
    movl    %r10d, %eax
.Lmp_pick:
    movl    (%r11,%r9,4), %r10d
    addl    %r10d, %eax
    movl    %eax, (%r8,%r9,4)
    incl    %r9d
    jmp     .Lmp_col
.Lmp_next_row:
    incl    %ecx
    jmp     .Lmp_row
.Lmp_done:
    movl    %edx, %eax
    decl    %eax
    movl    (%r8,%rax,4), %eax
    ret
    .size   minPathSum, .-minPathSum

    .bss
    .align  4
mp_dp:
    .zero   800

    .section .note.GNU-stack,"",@progbits