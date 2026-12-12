# LeetCode 3034. Number of Subarrays That Match a Pattern I
# int countMatchingSubarrays(int *nums, int numsSize,
#                           int *pattern, int patternSize)
# 对每个长度为 patternSize + 1 的子数组，比较相邻差值的符号序列。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, rdx = pattern,
#                     ecx = patternSize, 返回值 eax

    .text
    .globl  countMatchingSubarrays
    .type   countMatchingSubarrays, @function
countMatchingSubarrays:
    movl    %esi, %r10d
    subl    %ecx, %r10d             # 合法起点个数 = n - m
    movq    %rdx, %rsi              # pattern
    xorl    %r8d, %r8d              # 答案
    xorl    %r9d, %r9d              # 起点 s

.Lcms_outer:
    cmpl    %r10d, %r9d
    jge     .Lcms_done
    xorl    %r11d, %r11d            # k
.Lcms_inner:
    cmpl    %ecx, %r11d
    jge     .Lcms_match
    leal    (%r9,%r11), %eax
    movl    (%rdi,%rax,4), %edx
    movl    4(%rdi,%rax,4), %eax
    subl    %edx, %eax
    xorl    %edx, %edx
    testl   %eax, %eax
    setg    %dl                     # diff > 0
    setl    %al                     # diff < 0
    movzbl  %al, %eax
    subl    %eax, %edx              # 符号：-1 / 0 / 1
    cmpl    (%rsi,%r11,4), %edx
    jne     .Lcms_next_start
    incl    %r11d
    jmp     .Lcms_inner

.Lcms_match:
    incl    %r8d
.Lcms_next_start:
    incl    %r9d
    jmp     .Lcms_outer
.Lcms_done:
    movl    %r8d, %eax
    ret
    .size   countMatchingSubarrays, .-countMatchingSubarrays

    .section .note.GNU-stack,"",@progbits