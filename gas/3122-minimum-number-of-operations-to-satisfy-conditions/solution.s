# LeetCode 3122. Minimum Number of Operations to Satisfy Conditions
# int minOperationsGridII(int **grid, int gridSize, int *gridColSize)
# 操作后每一列必须变成同一个数字，且相邻两列的数字不同。
# 由于数字只可能是 0..9，对每一列统计各数字出现次数，
# 再做列间 DP：dp[v] 表示当前列取 v 时的最小操作数。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

    .text
    .globl  minOperationsGridII
    .type   minOperationsGridII, @function
minOperationsGridII:
    movl    (%rdx), %r8d            # n = 列数
    subq    $128, %rsp              # freq[10] / dp[10] / ndp[10]
    xorl    %r9d, %r9d              # j = 当前列
.Lmog_col_loop:
    cmpl    %r8d, %r9d
    jge     .Lmog_done_cols
    xorl    %eax, %eax
.Lmog_clear_freq:
    cmpl    $10, %eax
    jge     .Lmog_freq_done
    movl    $0, (%rsp,%rax,4)
    incl    %eax
    jmp     .Lmog_clear_freq
.Lmog_freq_done:
    xorl    %r10d, %r10d            # i = 行
.Lmog_row_loop:
    cmpl    %esi, %r10d
    jge     .Lmog_rows_done
    movq    (%rdi,%r10,8), %rax
    movl    (%rax,%r9,4), %ecx
    incl    (%rsp,%rcx,4)
    incl    %r10d
    jmp     .Lmog_row_loop
.Lmog_rows_done:
    testl   %r9d, %r9d
    jnz     .Lmog_later_col
    # 第一列：dp[v] = m - freq[v]
    xorl    %ecx, %ecx
.Lmog_first:
    cmpl    $10, %ecx
    jge     .Lmog_next_col
    movl    %esi, %eax
    subl    (%rsp,%rcx,4), %eax
    movl    %eax, 40(%rsp,%rcx,4)
    incl    %ecx
    jmp     .Lmog_first
.Lmog_later_col:
    xorl    %ecx, %ecx              # v = 当前列取值
.Lmog_by_value:
    cmpl    $10, %ecx
    jge     .Lmog_copy_dp
    movl    $0x7fffffff, %r11d      # best = min(dp[u], u != v)
    xorl    %edx, %edx
.Lmog_scan_u:
    cmpl    $10, %edx
    jge     .Lmog_u_done
    cmpl    %ecx, %edx
    je      .Lmog_u_next
    movl    40(%rsp,%rdx,4), %eax
    cmpl    %r11d, %eax
    jge     .Lmog_u_next
    movl    %eax, %r11d
.Lmog_u_next:
    incl    %edx
    jmp     .Lmog_scan_u
.Lmog_u_done:
    movl    %esi, %eax
    subl    (%rsp,%rcx,4), %eax
    addl    %r11d, %eax
    movl    %eax, 80(%rsp,%rcx,4)
    incl    %ecx
    jmp     .Lmog_by_value
.Lmog_copy_dp:
    xorl    %ecx, %ecx
.Lmog_cp:
    cmpl    $10, %ecx
    jge     .Lmog_next_col
    movl    80(%rsp,%rcx,4), %eax
    movl    %eax, 40(%rsp,%rcx,4)
    incl    %ecx
    jmp     .Lmog_cp
.Lmog_next_col:
    incl    %r9d
    jmp     .Lmog_col_loop
.Lmog_done_cols:
    movl    $0x7fffffff, %eax
    xorl    %ecx, %ecx
.Lmog_min:
    cmpl    $10, %ecx
    jge     .Lmog_ret
    movl    40(%rsp,%rcx,4), %edx
    cmpl    %eax, %edx
    jge     .Lmog_min_next
    movl    %edx, %eax
.Lmog_min_next:
    incl    %ecx
    jmp     .Lmog_min
.Lmog_ret:
    addq    $128, %rsp
    ret
    .size   minOperationsGridII, .-minOperationsGridII

    .section .note.GNU-stack,"",@progbits