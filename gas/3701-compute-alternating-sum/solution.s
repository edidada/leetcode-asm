# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3701. Compute Alternating Sum
    # int alternatingSum(int *nums, int numsSize)
    # 偶数下标取正，奇数下标取负，累加得到交替和。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax
    .text
    .globl alternatingSum
alternatingSum:
    xorl %eax, %eax  # sum = 0
    xorl %ecx, %ecx  # i = 0
.LalternatingSumloop:
    cmpl %esi, %ecx
    jge .LalternatingSumdone
    movl (%rdi,%rcx,4), %edx
    testl $1, %ecx
    jnz .LalternatingSumodd
    addl %edx, %eax
    jmp .LalternatingSumnext
.LalternatingSumodd:
    subl %edx, %eax
.LalternatingSumnext:
    incl %ecx
    jmp .LalternatingSumloop
.LalternatingSumdone:
    ret
    .section .note.GNU-stack,"",@progbits

