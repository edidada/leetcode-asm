# LeetCode 2088. Count Fertile Pyramids in a Land
# int countPyramids(int **grid, int gridSize, int *gridColSize)
# DP：f[i][j] 表示以 (i,j) 为顶点的金字塔高度（覆盖的行数）。
# 正金字塔自底向上、倒金字塔自上而下各做一遍，答案累加 f[i][j]-1。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

    .text
    .globl  countPyramids
    .type   countPyramids, @function
countPyramids:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # grid
    movl    %esi, %r13d             # m
    movl    (%rdx), %r15d           # n（矩形网格）
    leaq    pyramid_dp(%rip), %r14
    xorl    %ebx, %ebx              # answer

    # ---------- 正金字塔：i 从 m-1 递减到 0 ----------
    movl    %r13d, %r10d
    decl    %r10d
.Lcp_up_row:
    testl   %r10d, %r10d
    js      .Lcp_up_done
    movq    (%r12,%r10,8), %r8      # grid[i]
    movl    %r10d, %eax
    imull   %r15d, %eax
    shll    $2, %eax
    leaq    (%r14,%rax), %rbp       # dp[i]
    leal    0(,%r15,4), %eax
    leaq    (%rbp,%rax), %rdi       # dp[i+1]
    xorl    %ecx, %ecx              # j
.Lcp_up_col:
    cmpl    %r15d, %ecx
    jge     .Lcp_up_next_row
    movl    (%r8,%rcx,4), %eax
    testl   %eax, %eax
    jz      .Lcp_up_zero
    movl    $1, %eax                # 高度至少为 1
    leal    1(%r10), %edx
    cmpl    %r13d, %edx
    jge     .Lcp_up_store           # 最后一行不能再扩展
    testl   %ecx, %ecx
    jz      .Lcp_up_store           # 左边界
    leal    1(%rcx), %edx
    cmpl    %r15d, %edx
    jge     .Lcp_up_store           # 右边界
    # 高度 = 1 + min(dp[i+1][j-1], dp[i+1][j], dp[i+1][j+1])
    movl    -4(%rdi,%rcx,4), %esi
    movl    (%rdi,%rcx,4), %edx
    cmpl    %esi, %edx
    cmovl   %edx, %esi
    movl    4(%rdi,%rcx,4), %edx
    cmpl    %esi, %edx
    cmovl   %edx, %esi
    incl    %esi
    movl    %esi, %eax
.Lcp_up_store:
    movl    %eax, (%rbp,%rcx,4)
    decl    %eax
    jle     .Lcp_up_skip_add
    addl    %eax, %ebx
.Lcp_up_skip_add:
    incl    %ecx
    jmp     .Lcp_up_col
.Lcp_up_zero:
    movl    $0, (%rbp,%rcx,4)
    incl    %ecx
    jmp     .Lcp_up_col
.Lcp_up_next_row:
    decl    %r10d
    jmp     .Lcp_up_row
.Lcp_up_done:

    # ---------- 倒金字塔：i 从 0 递增到 m-1 ----------
    xorl    %r10d, %r10d
.Lcp_down_row:
    cmpl    %r13d, %r10d
    jge     .Lcp_down_done
    movq    (%r12,%r10,8), %r8
    movl    %r10d, %eax
    imull   %r15d, %eax
    shll    $2, %eax
    leaq    (%r14,%rax), %rbp       # dp[i]
    movq    %rbp, %rdi
    movl    %r15d, %eax
    shll    $2, %eax
    subq    %rax, %rdi              # dp[i-1]
    xorl    %ecx, %ecx
.Lcp_down_col:
    cmpl    %r15d, %ecx
    jge     .Lcp_down_next_row
    movl    (%r8,%rcx,4), %eax
    testl   %eax, %eax
    jz      .Lcp_down_zero
    movl    $1, %eax
    testl   %r10d, %r10d
    jz      .Lcp_down_store         # 第一行不能再扩展
    testl   %ecx, %ecx
    jz      .Lcp_down_store
    leal    1(%rcx), %edx
    cmpl    %r15d, %edx
    jge     .Lcp_down_store
    # 高度 = 1 + min(dp[i-1][j-1], dp[i-1][j], dp[i-1][j+1])
    movl    -4(%rdi,%rcx,4), %esi
    movl    (%rdi,%rcx,4), %edx
    cmpl    %esi, %edx
    cmovl   %edx, %esi
    movl    4(%rdi,%rcx,4), %edx
    cmpl    %esi, %edx
    cmovl   %edx, %esi
    incl    %esi
    movl    %esi, %eax
.Lcp_down_store:
    movl    %eax, (%rbp,%rcx,4)
    decl    %eax
    jle     .Lcp_down_skip_add
    addl    %eax, %ebx
.Lcp_down_skip_add:
    incl    %ecx
    jmp     .Lcp_down_col
.Lcp_down_zero:
    movl    $0, (%rbp,%rcx,4)
    incl    %ecx
    jmp     .Lcp_down_col
.Lcp_down_next_row:
    incl    %r10d
    jmp     .Lcp_down_row
.Lcp_down_done:

    movl    %ebx, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   countPyramids, .-countPyramids

    .bss
    .align  4
pyramid_dp:
    .zero   400020

    .section .note.GNU-stack,"",@progbits