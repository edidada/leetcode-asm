# LeetCode 209. Minimum Size Subarray Sum
# int minSubArrayLen(int target, int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = target, rsi = nums, edx = numsSize
# 滑动窗口：右端扩张、满足条件后左端收缩

    .text
    .globl  minSubArrayLen
    .type   minSubArrayLen, @function
minSubArrayLen:
    xorl    %ecx, %ecx              # left
    xorl    %r9d, %r9d              # 窗口和
    xorl    %r10d, %r10d            # right
    movl    $0x7fffffff, %r8d       # best
.Lmsl_outer:
    cmpl    %edx, %r10d
    jge     .Lmsl_end
    movl    (%rsi,%r10,4), %eax
    addl    %eax, %r9d
.Lmsl_inner:
    cmpl    %edi, %r9d
    jl      .Lmsl_next
    movl    %r10d, %eax
    subl    %ecx, %eax
    incl    %eax                    # 窗口长度
    cmpl    %r8d, %eax
    jge     .Lmsl_shrink
    movl    %eax, %r8d
.Lmsl_shrink:
    movl    (%rsi,%rcx,4), %eax
    subl    %eax, %r9d
    incl    %ecx
    jmp     .Lmsl_inner
.Lmsl_next:
    incl    %r10d
    jmp     .Lmsl_outer
.Lmsl_end:
    movl    %r8d, %eax
    cmpl    $0x7fffffff, %eax
    jne     .Lmsl_ret
    xorl    %eax, %eax
.Lmsl_ret:
    ret
    .size   minSubArrayLen, .-minSubArrayLen

    .section .note.GNU-stack,"",@progbits