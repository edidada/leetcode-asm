# LeetCode 63. Unique Paths II
# int uniquePathsWithObstacles(int **grid, int m, int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = grid, esi = m, edx = n
# 一维滚动 DP，障碍格置 0

    .text
    .globl  uniquePathsWithObstacles
    .type   uniquePathsWithObstacles, @function
uniquePathsWithObstacles:
    leaq    uo_dp(%rip), %r8
    movq    (%rdi), %rax            # 第 0 行
    xorl    %r9d, %r9d
    cmpl    $0, (%rax)
    jne     .Luo_first_zero
    movl    $1, %r9d
.Luo_first_zero:
    movl    %r9d, (%r8)
    movl    $1, %r10d
.Luo_row0:
    cmpl    %edx, %r10d
    jge     .Luo_rows
    xorl    %r9d, %r9d
    cmpl    $0, (%rax,%r10,4)
    jne     .Luo_row0_store
    movl    -4(%r8,%r10,4), %r9d
.Luo_row0_store:
    movl    %r9d, (%r8,%r10,4)
    incl    %r10d
    jmp     .Luo_row0
.Luo_rows:
    movl    $1, %ecx                # 行号
.Luo_row:
    cmpl    %esi, %ecx
    jge     .Luo_done
    movq    (%rdi,%rcx,8), %r11     # 当前行
    cmpl    $0, (%r11)
    je      .Luo_j_setup
    movl    $0, (%r8)               # 首列被障碍挡住
.Luo_j_setup:
    movl    $1, %r9d
.Luo_col:
    cmpl    %edx, %r9d
    jge     .Luo_next_row
    cmpl    $0, (%r11,%r9,4)
    je      .Luo_free
    movl    $0, (%r8,%r9,4)
    jmp     .Luo_col_next
.Luo_free:
    movl    (%r8,%r9,4), %r10d
    movl    %r9d, %eax
    decl    %eax
    addl    (%r8,%rax,4), %r10d     # 上 + 左
    movl    %r10d, (%r8,%r9,4)
.Luo_col_next:
    incl    %r9d
    jmp     .Luo_col
.Luo_next_row:
    incl    %ecx
    jmp     .Luo_row
.Luo_done:
    movl    %edx, %eax
    decl    %eax
    movl    (%r8,%rax,4), %eax
    ret
    .size   uniquePathsWithObstacles, .-uniquePathsWithObstacles

    .bss
    .align  4
uo_dp:
    .zero   800

    .section .note.GNU-stack,"",@progbits