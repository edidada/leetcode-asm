# LeetCode 1995. Count Special Quadruplets
# int countQuadruplets(int *nums, int numsSize)
# 暴力枚举 i 小于 j 小于 k 小于 l，统计 nums[i]+nums[j]+nums[k] 等于 nums[l] 的四元组。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  countQuadruplets
    .type   countQuadruplets, @function
countQuadruplets:
    xorl    %eax, %eax              # count = 0
    xorl    %r8d, %r8d              # i = 0

.Lcq_i:
    cmpl    %esi, %r8d
    jge     .Lcq_done
    movl    %r8d, %r9d
    incl    %r9d                    # j = i + 1

.Lcq_j:
    cmpl    %esi, %r9d
    jge     .Lcq_next_i
    movl    %r9d, %r10d
    incl    %r10d                   # k = j + 1

.Lcq_k:
    cmpl    %esi, %r10d
    jge     .Lcq_next_j
    movl    %r10d, %r11d
    incl    %r11d                   # l = k + 1

.Lcq_l:
    cmpl    %esi, %r11d
    jge     .Lcq_next_k
    movl    (%rdi,%r8,4), %ecx
    addl    (%rdi,%r9,4), %ecx
    addl    (%rdi,%r10,4), %ecx
    cmpl    (%rdi,%r11,4), %ecx
    jne     .Lcq_skip_l
    incl    %eax

.Lcq_skip_l:
    incl    %r11d
    jmp     .Lcq_l

.Lcq_next_k:
    incl    %r10d
    jmp     .Lcq_k

.Lcq_next_j:
    incl    %r9d
    jmp     .Lcq_j

.Lcq_next_i:
    incl    %r8d
    jmp     .Lcq_i

.Lcq_done:
    ret
    .size   countQuadruplets, .-countQuadruplets

    .section .note.GNU-stack,"",@progbits