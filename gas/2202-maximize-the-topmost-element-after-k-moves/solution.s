# LeetCode 2202. Maximize the Topmost Element After K Moves
# int maximumTop(int *nums, int numsSize, int k)
# 先移除 k-1 个元素，再把其中最大的放回顶部；或者直接移除 k 个元素，
# 让 nums[k] 成为顶部。只有一个元素时，奇数步必然清空。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

    .text
    .globl  maximumTop
    .type   maximumTop, @function
maximumTop:
    testl   %edx, %edx
    jz      .Lmt_first

    cmpl    $1, %esi
    jne     .Lmt_general

    # 只有一个元素：奇数步后为空
    testl   $1, %edx
    jnz     .Lmt_minus_one
    movl    (%rdi), %eax
    ret
.Lmt_minus_one:
    movl    $-1, %eax
    ret

.Lmt_first:
    movl    (%rdi), %eax
    ret

.Lmt_general:
    movl    $-1, %eax               # 目前的最大值
    movl    %edx, %ecx
    decl    %ecx                    # k - 1
    cmpl    %esi, %ecx
    jle     .Lmt_lim_ready
    movl    %esi, %ecx
.Lmt_lim_ready:
    xorl    %r8d, %r8d
.Lmt_loop:
    cmpl    %ecx, %r8d
    jge     .Lmt_after
    movl    (%rdi,%r8,4), %r9d
    cmpl    %eax, %r9d
    cmovgl  %r9d, %eax
    incl    %r8d
    jmp     .Lmt_loop

.Lmt_after:
    cmpl    %esi, %edx
    jge     .Lmt_done
    movl    (%rdi,%rdx,4), %r9d
    cmpl    %eax, %r9d
    cmovgl  %r9d, %eax
.Lmt_done:
    ret
    .size   maximumTop, .-maximumTop

    .section .note.GNU-stack,"",@progbits