# LeetCode 2104. Sum of Subarray Ranges
# long long subArrayRanges(int *nums, int numsSize)
# O(n^2) 枚举所有子数组，扩展时维护当前最小值和最大值。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize

    .text
    .globl  subArrayRanges
    .type   subArrayRanges, @function
subArrayRanges:
    xorl    %eax, %eax              # total (64 位)
    xorl    %ecx, %ecx              # 起点 i
.Lsr_outer:
    cmpl    %esi, %ecx
    jge     .Lsr_done
    movl    (%rdi,%rcx,4), %r8d     # min
    movl    %r8d, %r9d              # max
    movl    %ecx, %edx              # 终点 j
.Lsr_inner:
    cmpl    %esi, %edx
    jge     .Lsr_next_start
    movl    (%rdi,%rdx,4), %r10d
    cmpl    %r8d, %r10d
    cmovl   %r10d, %r8d
    cmpl    %r9d, %r10d
    cmovg   %r10d, %r9d
    movl    %r9d, %r11d
    subl    %r8d, %r11d
    movslq  %r11d, %r11
    addq    %r11, %rax
    incl    %edx
    jmp     .Lsr_inner
.Lsr_next_start:
    incl    %ecx
    jmp     .Lsr_outer
.Lsr_done:
    ret
    .size   subArrayRanges, .-subArrayRanges

    .section .note.GNU-stack,"",@progbits