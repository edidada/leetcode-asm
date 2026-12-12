# LeetCode 31. Next Permutation
# void nextPermutation(int *nums, int numsSize)
#
# 原地算法：从右往左找第一个 nums[i] < nums[i+1] 的位置 i；
#   - 找不到说明整个数组降序，直接整体反转；
#   - 找到则再从右往左找第一个 nums[j] > nums[i]，交换后反转 i+1 到末尾。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl nextPermutation
    .type nextPermutation, @function
nextPermutation:
    movslq  %esi, %rsi              # n
    movq    %rdi, %rax              # nums
    leaq    -2(%rsi), %rcx          # i = n-2
.Lnp_find_i:
    cmpq    $0, %rcx
    jl      .Lnp_reverse_all
    movl    (%rax,%rcx,4), %edx
    movl    4(%rax,%rcx,4), %r8d
    cmpl    %r8d, %edx
    jl      .Lnp_found
    decq    %rcx
    jmp     .Lnp_find_i
.Lnp_found:
    leaq    -1(%rsi), %r9           # j = n-1
.Lnp_find_j:
    movl    (%rax,%r9,4), %r8d
    movl    (%rax,%rcx,4), %edx
    cmpl    %edx, %r8d
    jg      .Lnp_swap
    decq    %r9
    jmp     .Lnp_find_j
.Lnp_swap:
    movl    (%rax,%rcx,4), %edx
    movl    (%rax,%r9,4), %r8d
    movl    %r8d, (%rax,%rcx,4)
    movl    %edx, (%rax,%r9,4)
    leaq    1(%rcx), %r9
    leaq    -1(%rsi), %r10
    jmp     .Lnp_reverse
.Lnp_reverse_all:
    xorl    %r9d, %r9d
    leaq    -1(%rsi), %r10
.Lnp_reverse:
    cmpq    %r10, %r9
    jge     .Lnp_ret
    movl    (%rax,%r9,4), %edx
    movl    (%rax,%r10,4), %r8d
    movl    %r8d, (%rax,%r9,4)
    movl    %edx, (%rax,%r10,4)
    incq    %r9
    decq    %r10
    jmp     .Lnp_reverse
.Lnp_ret:
    ret
    .size nextPermutation, .-nextPermutation

    .section .note.GNU-stack,"",@progbits
