# LeetCode 2304. Minimum Path Cost in a Grid
# int minPathCost(int **grid, int gridSize, int *gridColSize,
#                 int **moveCost, int moveCostSize, int *moveCostColSize)
# 逐行动态规划。dp[j] 表示到达当前行第 j 列的最小代价。
# 从上一行第 k 列移动到当前行第 j 列，代价为
#   dp[k] + moveCost[grid[prev][k]][j]
# 对每个 j 取所有 k 中的最小值，再加上当前格子的值。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize,
#                     rcx = moveCost, r8d = moveCostSize,
#                     r9 = moveCostColSize

    .text
    .globl  minPathCost
    .type   minPathCost, @function
minPathCost:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # grid
    movl    %esi, %r13d             # gridSize
    movl    (%rdx), %r14d           # 列数 n
    movq    %rcx, %r12              # moveCost
    leaq    path_dp(%rip), %r15
    leaq    path_ndp(%rip), %rbp

    movq    (%rbx), %rax            # 第一行
    xorl    %ecx, %ecx
.Lpc_init:
    cmpl    %r14d, %ecx
    jge     .Lpc_rows_init
    movl    (%rax,%rcx,4), %edx
    movl    %edx, (%r15,%rcx,4)
    incl    %ecx
    jmp     .Lpc_init

.Lpc_rows_init:
    movl    $1, %r8d

.Lpc_row_loop:
    cmpl    %r13d, %r8d
    jge     .Lpc_finish

    movq    -8(%rbx,%r8,8), %r10    # 上一行
    movq    (%rbx,%r8,8), %r11      # 当前行
    xorl    %r9d, %r9d              # j

.Lpc_col_loop:
    cmpl    %r14d, %r9d
    jge     .Lpc_next_row

    movl    $0x7fffffff, %esi       # best
    xorl    %ecx, %ecx              # k
.Lpc_k_loop:
    cmpl    %r14d, %ecx
    jge     .Lpc_set_cell
    movl    (%r10,%rcx,4), %eax     # 上一行第 k 列的值
    movq    (%r12,%rax,8), %rdx     # moveCost[value] 行
    movl    (%rdx,%r9,4), %edx      # 移动到第 j 列的代价
    addl    (%r15,%rcx,4), %edx     # + dp[k]
    cmpl    %esi, %edx
    jge     .Lpc_k_next
    movl    %edx, %esi
.Lpc_k_next:
    incl    %ecx
    jmp     .Lpc_k_loop

.Lpc_set_cell:
    movl    (%r11,%r9,4), %eax      # 当前格子的值
    addl    %esi, %eax
    movl    %eax, (%rbp,%r9,4)
    incl    %r9d
    jmp     .Lpc_col_loop

.Lpc_next_row:
    xchgq   %rbp, %r15
    incl    %r8d
    jmp     .Lpc_row_loop

.Lpc_finish:
    movl    (%r15), %eax
    movl    $1, %ecx
.Lpc_min_loop:
    cmpl    %r14d, %ecx
    jge     .Lpc_done
    movl    (%r15,%rcx,4), %edx
    cmpl    %eax, %edx
    jge     .Lpc_min_next
    movl    %edx, %eax
.Lpc_min_next:
    incl    %ecx
    jmp     .Lpc_min_loop

.Lpc_done:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minPathCost, .-minPathCost

    .bss
    .align  4
path_dp:
    .zero   512
    .align  4
path_ndp:
    .zero   512

    .section .note.GNU-stack,"",@progbits