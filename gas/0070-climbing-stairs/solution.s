# LeetCode 70. Climbing Stairs
# int climbStairs(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 eax
# 斐波那契迭代：f(n) = f(n-1) + f(n-2)

    .text
    .globl  climbStairs
    .type   climbStairs, @function
climbStairs:
    movl    $1, %eax                # f(n-2)
    movl    $1, %edx                # f(n-1)
    movl    %edi, %ecx
    decl    %ecx
    jle     .Lcs_done
.Lcs_loop:
    leal    (%rax,%rdx), %r8d
    movl    %edx, %eax
    movl    %r8d, %edx
    decl    %ecx
    jnz     .Lcs_loop
.Lcs_done:
    movl    %edx, %eax
    ret
    .size   climbStairs, .-climbStairs

    .section .note.GNU-stack,"",@progbits