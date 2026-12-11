# LeetCode 2302. Count Subarrays With Score Less Than K
# long long countSubarrays(int *nums, int numsSize, long long k)
# 数组元素都是正数，因此固定右端点时，区间和随左端点右移而减小，
# 可以使用滑动窗口。对每个 right，把 nums[right] 加入窗口；当
#   sum * (right - left + 1) >= k
# 时不断移出左端点。之后以 right 结尾的合法子数组数量为 right - left + 1。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = k，返回值 rax

    .text
    .globl  countSubarrays
    .type   countSubarrays, @function
countSubarrays:
    xorl    %r8d, %r8d              # window sum
    xorl    %r9d, %r9d              # left
    xorl    %r10d, %r10d            # answer
    xorl    %ecx, %ecx              # right
.Lcs_loop:
    cmpl    %esi, %ecx
    jge     .Lcs_done
    movslq  (%rdi,%rcx,4), %rax
    addq    %rax, %r8

.Lcs_shrink:
    cmpl    %ecx, %r9d
    jg      .Lcs_add_count          # 空窗口，分数为 0
    leal    1(%rcx), %eax
    subl    %r9d, %eax              # length
    movslq  %eax, %rax
    movq    %r8, %r11
    imulq   %rax, %r11              # score = sum * length
    cmpq    %rdx, %r11
    jl      .Lcs_add_count
    movslq  (%rdi,%r9,4), %rax
    subq    %rax, %r8
    incl    %r9d
    jmp     .Lcs_shrink

.Lcs_add_count:
    leal    1(%rcx), %eax
    subl    %r9d, %eax
    movslq  %eax, %rax
    addq    %rax, %r10
    incl    %ecx
    jmp     .Lcs_loop

.Lcs_done:
    movq    %r10, %rax
    ret
    .size   countSubarrays, .-countSubarrays

    .section .note.GNU-stack,"",@progbits