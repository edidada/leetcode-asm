# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3584. Maximum Product of First and Last Elements of a Subsequence
    # long long maximumProduct(int *nums, int numsSize)
    # 任意长度至少为 2 的子序列，其首尾乘积就是两个不同下标 i < j 的
    # nums[i] * nums[j]。扫描时维护前缀最小值和最大值，用当前元素分别
    # 与它们相乘即可覆盖所有符号情况。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl maximumProduct
maximumProduct:
    cmpl $2, %esi
    jl .LmaximumProductzero
    movslq (%rdi), %rdx
    movq %rdx, %r9  # 前缀最小值
    movq %rdx, %r10  # 前缀最大值
    movq $9223372036854775808, %r8  # 最优乘积
    movl $1, %ecx
.LmaximumProductloop:
    cmpl %esi, %ecx
    jge .LmaximumProductdone
    movslq (%rdi,%rcx,4), %rdx
    movq %rdx, %rax
    imulq %r9, %rax
    cmpq %r8, %rax
    jle .LmaximumProducttry_max
    movq %rax, %r8
.LmaximumProducttry_max:
    movq %rdx, %rax
    imulq %r10, %rax
    cmpq %r8, %rax
    jle .LmaximumProductupdate
    movq %rax, %r8
.LmaximumProductupdate:
    cmpq %r9, %rdx
    jge .LmaximumProductno_min
    movq %rdx, %r9
.LmaximumProductno_min:
    cmpq %r10, %rdx
    jle .LmaximumProductnext
    movq %rdx, %r10
.LmaximumProductnext:
    incl %ecx
    jmp .LmaximumProductloop
.LmaximumProductdone:
    movq %r8, %rax
    ret
.LmaximumProductzero:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

