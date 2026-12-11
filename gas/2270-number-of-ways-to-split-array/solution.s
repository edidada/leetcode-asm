# LeetCode 2270. Number of Ways to Split Array
# int waysToSplitArray(int *nums, int numsSize)
# 先求整个数组的和；再从左到右累加前缀和，
# 对每个 i < numsSize - 1，若 prefix >= suffix 则方案数加一。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  waysToSplitArray
    .type   waysToSplitArray, @function
waysToSplitArray:
    xorl    %r8d, %r8d              # total = 0
    xorl    %ecx, %ecx
.Lws_sum_loop:
    cmpl    %esi, %ecx
    jge     .Lws_sum_done
    movslq  (%rdi,%rcx,4), %rax
    addq    %rax, %r8
    incl    %ecx
    jmp     .Lws_sum_loop

.Lws_sum_done:
    xorl    %eax, %eax              # answer
    xorl    %ecx, %ecx              # i
    xorl    %r9d, %r9d              # prefix
    leal    -1(%rsi), %edx          # 只允许切到 n-1 之前

.Lws_split_loop:
    cmpl    %edx, %ecx
    jge     .Lws_done
    movslq  (%rdi,%rcx,4), %r10
    addq    %r10, %r9
    movq    %r8, %r11
    subq    %r9, %r11               # suffix = total - prefix
    cmpq    %r11, %r9
    jl      .Lws_next
    incl    %eax
.Lws_next:
    incl    %ecx
    jmp     .Lws_split_loop

.Lws_done:
    ret
    .size   waysToSplitArray, .-waysToSplitArray

    .section .note.GNU-stack,"",@progbits