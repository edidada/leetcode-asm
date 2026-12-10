# LeetCode 1793. Maximum Score of a Good Subarray
# int maximumScore(int *nums, int numsSize, int k)
# 最优子数组一定包含下标 k。从 [k, k] 开始向两侧扩展，每次把较小的一侧纳入，
# 维护区间最小值 mn，分数为 mn * 区间长度，取最大值。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k, 返回值 eax

    .text
    .globl  maximumScore
    .type   maximumScore, @function
maximumScore:
    movl    (%rdi,%rdx,4), %r10d    # mn = nums[k]
    movl    %r10d, %r11d            # best
    movl    %edx, %ecx              # i = k
    movl    %edx, %r9d              # j = k

.Lms_loop:
    testl   %ecx, %ecx
    jg      .Lms_can_left
    movl    %esi, %eax
    decl    %eax
    cmpl    %eax, %r9d
    jge     .Lms_done
    jmp     .Lms_expand_right

.Lms_can_left:
    movl    %esi, %eax
    decl    %eax
    cmpl    %eax, %r9d
    jge     .Lms_expand_left

    # 比较左右相邻元素，先纳入较大的一侧
    movl    -4(%rdi,%rcx,4), %eax
    movl    4(%rdi,%r9,4), %r8d
    cmpl    %r8d, %eax
    jge     .Lms_expand_left

.Lms_expand_right:
    incl    %r9d
    movl    (%rdi,%r9,4), %eax
    jmp     .Lms_update_mn

.Lms_expand_left:
    decl    %ecx
    movl    (%rdi,%rcx,4), %eax

.Lms_update_mn:
    cmpl    %r10d, %eax
    jge     .Lms_mn_ok
    movl    %eax, %r10d
.Lms_mn_ok:
    movl    %r9d, %eax
    subl    %ecx, %eax
    incl    %eax
    imull   %r10d, %eax
    cmpl    %r11d, %eax
    jle     .Lms_loop
    movl    %eax, %r11d
    jmp     .Lms_loop

.Lms_done:
    movl    %r11d, %eax
    ret
    .size   maximumScore, .-maximumScore

    .section .note.GNU-stack,"",@progbits