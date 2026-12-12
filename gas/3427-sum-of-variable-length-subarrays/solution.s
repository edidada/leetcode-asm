# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3427. Sum of Variable Length Subarrays
    # int subarraySum(int *nums, int numsSize)
    # nums[i] is contained in exactly (i + 1) * (n - i) subarrays, so the
    # answer is sum(nums[i] * (i + 1) * (n - i)).
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, return value eax
    .text
    .globl subarraySum
subarraySum:
    xorl %r8d, %r8d  # total
    xorl %ecx, %ecx  # i
.LsubarraySumloop:
    cmpl %esi, %ecx
    jge .LsubarraySumdone
    movslq (%rdi,%rcx,4), %rdx
    leaq 1(%rcx), %r9  # i + 1
    movl %esi, %r10d
    subl %ecx, %r10d  # n - i
    imulq %r10, %r9
    imulq %r9, %rdx
    addq %rdx, %r8
    incl %ecx
    jmp .LsubarraySumloop
.LsubarraySumdone:
    movl %r8d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

