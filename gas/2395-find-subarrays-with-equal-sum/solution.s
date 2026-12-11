# LeetCode 2395. Find Subarrays With Equal Sum
# bool findSubarrays(int *nums, int numsSize)
# 枚举所有相邻元素之和，两两比较是否存在相等的一对。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax (0/1)

    .text
    .globl  findSubarrays
    .type   findSubarrays, @function
findSubarrays:
    leal    -2(%rsi), %r8d          # 最后一个可用的起始下标 i = n - 2
    xorl    %ecx, %ecx              # i
.Lfs_outer:
    cmpl    %r8d, %ecx
    jg      .Lfs_false              # 没有第二个子数组可比
    movl    (%rdi,%rcx,4), %r9d
    addl    4(%rdi,%rcx,4), %r9d

    movl    %ecx, %edx
    incl    %edx                    # j = i + 1
.Lfs_inner:
    cmpl    %r8d, %edx
    jg      .Lfs_o_next
    movl    (%rdi,%rdx,4), %r10d
    addl    4(%rdi,%rdx,4), %r10d
    cmpl    %r9d, %r10d
    je      .Lfs_true
    incl    %edx
    jmp     .Lfs_inner

.Lfs_o_next:
    incl    %ecx
    jmp     .Lfs_outer

.Lfs_true:
    movl    $1, %eax
    ret

.Lfs_false:
    xorl    %eax, %eax
    ret
    .size   findSubarrays, .-findSubarrays

    .section .note.GNU-stack,"",@progbits