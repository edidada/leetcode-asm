# LeetCode 279. Perfect Squares
# int numSquares(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 eax
# 完全背包 DP：dp[i] = 1 + min(dp[i - j*j])

    .text
    .globl  numSquares
    .type   numSquares, @function
numSquares:
    leaq    ps_dp(%rip), %r8
    movl    $0, (%r8)
    movl    $1, %ecx
.Lps_i:
    cmpl    %edi, %ecx
    jg      .Lps_done
    movl    $100000000, (%r8,%rcx,4)
    movl    $1, %r9d
.Lps_j:
    movl    %r9d, %eax
    imull   %r9d, %eax              # j*j
    cmpl    %ecx, %eax
    jg      .Lps_next_i
    movl    %ecx, %r10d
    subl    %eax, %r10d
    movl    (%r8,%r10,4), %eax
    incl    %eax
    cmpl    (%r8,%rcx,4), %eax
    jge     .Lps_j_next
    movl    %eax, (%r8,%rcx,4)
.Lps_j_next:
    incl    %r9d
    jmp     .Lps_j
.Lps_next_i:
    incl    %ecx
    jmp     .Lps_i
.Lps_done:
    movl    (%r8,%rdi,4), %eax
    ret
    .size   numSquares, .-numSquares

    .bss
    .align  8
ps_dp:
    .zero   400004

    .section .note.GNU-stack,"",@progbits