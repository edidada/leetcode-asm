# LeetCode 795. Number of Subarrays with Bounded Maximum
# int numSubarrayBoundedMax(int *nums, int numsSize, int left, int right)
#
# 枚举左端点，向右维护最大值；一旦最大值超过 right 则后续区间都不合法。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = left, ecx = right

    .text
    .globl  numSubarrayBoundedMax
    .type   numSubarrayBoundedMax, @function
numSubarrayBoundedMax:
    xorl    %r8d, %r8d              # 答案
    xorl    %r9d, %r9d              # 左端点
.Lnb_ol:
    cmpl    %esi, %r9d
    jge     .Lnb_done
    movslq  %r9d, %rax
    movl    (%rdi,%rax,4), %r10d    # 当前最大值
    movl    %r9d, %r11d             # 右端点
.Lnb_il:
    cmpl    %esi, %r11d
    jge     .Lnb_on
    movslq  %r11d, %rax
    movl    (%rdi,%rax,4), %eax
    cmpl    %r10d, %eax
    jle     .Lnb_mx
    movl    %eax, %r10d
.Lnb_mx:
    cmpl    %ecx, %r10d             # > right 则跳出
    jg      .Lnb_on
    cmpl    %edx, %r10d             # >= left 才计数
    jl      .Lnb_inext
    incl    %r8d
.Lnb_inext:
    incl    %r11d
    jmp     .Lnb_il
.Lnb_on:
    incl    %r9d
    jmp     .Lnb_ol
.Lnb_done:
    movl    %r8d, %eax
    ret
    .size   numSubarrayBoundedMax, .-numSubarrayBoundedMax

    .section .note.GNU-stack,"",@progbits
