# LeetCode 2824. Count Pairs Whose Sum is Less than Target
# int countPairs(int *nums, int numsSize, int target)
# 枚举所有 i < j，统计 nums[i] + nums[j] < target 的数对数量。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = target

    .text
    .globl  countPairs
    .type   countPairs, @function
countPairs:
    movl    %edx, %r10d             # target
    xorl    %r11d, %r11d            # 计数
    xorl    %ecx, %ecx              # i

.Lcp_outer:
    cmpl    %esi, %ecx
    jge     .Lcp_done
    movl    (%rdi,%rcx,4), %r8d
    movl    %ecx, %edx
    incl    %edx                    # j = i + 1

.Lcp_inner:
    cmpl    %esi, %edx
    jge     .Lcp_next_i
    movl    (%rdi,%rdx,4), %r9d
    movl    %r8d, %eax
    addl    %r9d, %eax
    cmpl    %r10d, %eax
    jge     .Lcp_skip
    incl    %r11d
.Lcp_skip:
    incl    %edx
    jmp     .Lcp_inner

.Lcp_next_i:
    incl    %ecx
    jmp     .Lcp_outer

.Lcp_done:
    movl    %r11d, %eax
    ret
    .size   countPairs, .-countPairs

    .section .note.GNU-stack,"",@progbits