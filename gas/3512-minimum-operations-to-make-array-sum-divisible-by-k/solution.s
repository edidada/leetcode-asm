# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3512. Minimum Operations to Make Array Sum Divisible by K
    # int minOperationsDivK(int *nums, int numsSize, int k)
    # 每次操作把某个元素减 1，最少操作次数就是数组和除以 k 的余数。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k
    .text
    .globl minOperationsDivK
minOperationsDivK:
    xorl %eax, %eax  # sum = 0
    xorl %ecx, %ecx  # i = 0
.LminOperationsDivKloop:
    cmpl %esi, %ecx
    jge .LminOperationsDivKdone
    addl (%rdi,%rcx,4), %eax
    incl %ecx
    jmp .LminOperationsDivKloop
.LminOperationsDivKdone:
    movl %edx, %r8d  # k
    xorl %edx, %edx
    divl %r8d  # edx = sum % k
    movl %edx, %eax
    ret
    .section .note.GNU-stack,"",@progbits

