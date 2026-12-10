# LeetCode 96. Unique Binary Search Trees
# int numTrees(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 eax
# 卡特兰数 DP：dp[i] = Σ dp[j] * dp[i-1-j]（内部 64 位累加）

    .text
    .globl  numTrees
    .type   numTrees, @function
numTrees:
    leaq    nt_dp(%rip), %r8
    movq    $1, (%r8)               # dp[0] = 1
    movl    $1, %ecx
.Lnt_i:
    cmpl    %edi, %ecx
    jg      .Lnt_done
    xorq    %r9, %r9                # 累加器
    xorl    %edx, %edx
.Lnt_j:
    cmpl    %ecx, %edx
    jge     .Lnt_store
    movq    (%r8,%rdx,8), %rax
    movl    %ecx, %r10d
    decl    %r10d
    subl    %edx, %r10d             # i - 1 - j
    imulq   (%r8,%r10,8), %rax
    addq    %rax, %r9
    incl    %edx
    jmp     .Lnt_j
.Lnt_store:
    movq    %r9, (%r8,%rcx,8)
    incl    %ecx
    jmp     .Lnt_i
.Lnt_done:
    movl    (%r8,%rdi,8), %eax
    ret
    .size   numTrees, .-numTrees

    .bss
    .align  8
nt_dp:
    .zero   256

    .section .note.GNU-stack,"",@progbits