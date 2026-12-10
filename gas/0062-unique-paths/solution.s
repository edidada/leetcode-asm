# LeetCode 62. Unique Paths
# int uniquePaths(int m, int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = m, esi = n，返回值 eax
# 一维滚动 DP：dp[j] += dp[j-1]

    .text
    .globl  uniquePaths
    .type   uniquePaths, @function
uniquePaths:
    leaq    up_dp(%rip), %r8
    movl    %esi, %r11d             # n
    xorl    %ecx, %ecx
.Lup_init:
    cmpl    %r11d, %ecx
    jge     .Lup_rows
    movl    $1, (%r8,%rcx,4)        # 第一行全为 1
    incl    %ecx
    jmp     .Lup_init
.Lup_rows:
    movl    $1, %ecx                # 从第二行开始
.Lup_row:
    cmpl    %edi, %ecx
    jge     .Lup_done
    movl    $1, %r9d
.Lup_col:
    cmpl    %r11d, %r9d
    jge     .Lup_next_row
    movl    (%r8,%r9,4), %eax
    movl    %r9d, %r10d
    decl    %r10d
    addl    (%r8,%r10,4), %eax
    movl    %eax, (%r8,%r9,4)
    incl    %r9d
    jmp     .Lup_col
.Lup_next_row:
    incl    %ecx
    jmp     .Lup_row
.Lup_done:
    movl    %r11d, %eax
    decl    %eax
    movl    (%r8,%rax,4), %eax
    ret
    .size   uniquePaths, .-uniquePaths

    .bss
    .align  4
up_dp:
    .zero   800

    .section .note.GNU-stack,"",@progbits