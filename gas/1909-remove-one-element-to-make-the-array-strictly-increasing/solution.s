# LeetCode 1909. Remove One Element to Make the Array Strictly Increasing
# bool canBeIncreasing(int *nums, int numsSize)
# 最多删除一个元素。维护最后保留的两个值：
#   p1 = 最后一个保留值，p2 = 倒数第二个保留值。
# 遇到 nums[i] 不大于 p1 时，贪心地优先删除 p1（当 nums[i] 大于 p2 时），
# 否则删除 nums[i]；删除次数超过 1 即失败。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  canBeIncreasing
    .type   canBeIncreasing, @function
canBeIncreasing:
    cmpl    $2, %esi
    jl      .Lcb_true
    movl    (%rdi), %eax            # p1 = nums[0]
    xorl    %r9d, %r9d              # 是否存在 p2
    xorl    %r10d, %r10d            # 删除次数
    movl    $1, %ecx                # i

.Lcb_loop:
    cmpl    %esi, %ecx
    jge     .Lcb_true
    movl    (%rdi,%rcx,4), %r8d
    cmpl    %eax, %r8d
    jg      .Lcb_accept
    incl    %r10d
    cmpl    $1, %r10d
    jg      .Lcb_false
    testl   %r9d, %r9d
    jz      .Lcb_keep_cur           # 没有 p2，删除前一个元素
    cmpl    %edx, %r8d
    jle     .Lcb_drop_cur           # nums[i] 不大于 p2，只能删除 nums[i]
.Lcb_keep_cur:
    movl    %r8d, %eax              # 删除前一个元素，当前值成为最后保留值
    jmp     .Lcb_next
.Lcb_drop_cur:
    jmp     .Lcb_next
.Lcb_accept:
    movl    %eax, %edx              # p2 = p1
    movl    %r8d, %eax              # p1 = nums[i]
    movl    $1, %r9d
.Lcb_next:
    incl    %ecx
    jmp     .Lcb_loop

.Lcb_true:
    movl    $1, %eax
    ret
.Lcb_false:
    xorl    %eax, %eax
    ret
    .size   canBeIncreasing, .-canBeIncreasing

    .section .note.GNU-stack,"",@progbits