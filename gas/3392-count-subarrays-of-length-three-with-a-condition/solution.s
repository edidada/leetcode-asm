# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3392. Count Subarrays of Length Three With a Condition
    # int countSubarrays(int *nums, int numsSize)
    # 枚举 i，判断 (nums[i] + nums[i+1]) * 2 是否等于 nums[i+2]。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax
    .text
    .globl countSubarrays
countSubarrays:
    xorl %eax, %eax  # 计数
    xorl %ecx, %ecx  # i
    leal -2(%rsi), %r8d  # 最多到 numsSize - 3
.LcountSubarraysloop:
    cmpl %r8d, %ecx
    jge .LcountSubarraysdone
    movl (%rdi,%rcx,4), %edx
    addl 4(%rdi,%rcx,4), %edx
    addl %edx, %edx
    cmpl 8(%rdi,%rcx,4), %edx
    jne .LcountSubarraysnext
    incl %eax
.LcountSubarraysnext:
    incl %ecx
    jmp .LcountSubarraysloop
.LcountSubarraysdone:
    ret
    .section .note.GNU-stack,"",@progbits

