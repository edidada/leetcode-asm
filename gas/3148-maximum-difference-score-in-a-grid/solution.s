# LeetCode 3148. Maximum Difference Score in a Grid
# int maxScoreGrid(int **grid, int gridSize, int *gridColSize)
# 路径只能向右或向下跳，得分是终点值减起点值。
# 对每个终点 (r,c)，最优起点是它左上区域（同行左侧、同列上方）的最小值。
# 用一维数组 mn[c] 维护上方所有行在 0..c 列的最小值，left 维护当前行左侧最小值。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

    .text
    .globl  maxScoreGrid
    .type   maxScoreGrid, @function
maxScoreGrid:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    movl    (%rdx), %r8d            # n = 列数
    leaq    mg_mn(%rip), %r9
    xorl    %ecx, %ecx
.Lmg_init:
    cmpl    %r8d, %ecx
    jge     .Lmg_rows
    movl    $0x7fffffff, (%r9,%rcx,4)
    incl    %ecx
    jmp     .Lmg_init
.Lmg_rows:
    xorl    %r10d, %r10d            # r = 行
    movl    $0x80000000, %ebx       # best = INT_MIN
.Lmg_row:
    cmpl    %esi, %r10d
    jge     .Lmg_done
    movq    (%rdi,%r10,8), %r11
    movl    $0x7fffffff, %r12d      # left = 当前行左侧最小值
    xorl    %ecx, %ecx              # c = 列
.Lmg_col:
    cmpl    %r8d, %ecx
    jge     .Lmg_next_row
    movl    (%r11,%rcx,4), %eax
    movl    %eax, %r13d             # 当前格子值
    movl    %r10d, %edx
    orl     %ecx, %edx
    jz      .Lmg_after_cand         # 左上角没有可用的起点
    # prev = min(mn[c], left)
    movl    (%r9,%rcx,4), %edx
    cmpl    %edx, %r12d
    jge     .Lmg_have_prev
    movl    %r12d, %edx
.Lmg_have_prev:
    movl    %r13d, %eax
    subl    %edx, %eax
    cmpl    %ebx, %eax
    jle     .Lmg_after_cand
    movl    %eax, %ebx
.Lmg_after_cand:
    cmpl    %r12d, %r13d
    jge     .Lmg_left_ok
    movl    %r13d, %r12d
.Lmg_left_ok:
    movl    (%r9,%rcx,4), %eax
    cmpl    %eax, %r12d
    jge     .Lmg_mn_ok
    movl    %r12d, (%r9,%rcx,4)
.Lmg_mn_ok:
    incl    %ecx
    jmp     .Lmg_col
.Lmg_next_row:
    incl    %r10d
    jmp     .Lmg_row
.Lmg_done:
    movl    %ebx, %eax
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   maxScoreGrid, .-maxScoreGrid

    .bss
    .align  4
mg_mn:
    .zero   4020

    .section .note.GNU-stack,"",@progbits