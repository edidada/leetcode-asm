# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3644. Maximum K to Sort a Permutation
    # int sortPermutation(int *nums, int numsSize)
    # 只有错位的元素必须参与交换。若 k 合法，则每个错位值都要与某个元素交换，
    # 因此 k 的每一位都必须出现在所有错位值中，最大 k 就是所有错位值的按位与。
    # 数组已有序时返回 0。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl sortPermutation
sortPermutation:
    movl $-1, %eax
    xorl %ecx, %ecx
.LsortPermutationloop:
    cmpl %esi, %ecx
    jge .LsortPermutationdone
    movl (%rdi,%rcx,4), %edx
    cmpl %ecx, %edx
    je .LsortPermutationnext
    andl %edx, %eax
.LsortPermutationnext:
    incl %ecx
    jmp .LsortPermutationloop
.LsortPermutationdone:
    testl %eax, %eax
    jns .LsortPermutationret
    xorl %eax, %eax
.LsortPermutationret:
    ret
    .section .note.GNU-stack,"",@progbits

