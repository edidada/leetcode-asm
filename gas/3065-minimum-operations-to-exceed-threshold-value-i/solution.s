# LeetCode 3065. Minimum Operations to Exceed Threshold Value I
# int minOperationsThreshold(int *nums, int numsSize, int k)
# 每次只能移除一个严格小于 k 的元素，因此答案就是小于 k 的元素个数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

    .text
    .globl  minOperationsThreshold
    .type   minOperationsThreshold, @function
minOperationsThreshold:
    xorl    %eax, %eax              # count
    xorl    %ecx, %ecx              # index
.Lmot_loop:
    cmpl    %esi, %ecx
    jge     .Lmot_done
    movl    (%rdi,%rcx,4), %r8d
    cmpl    %edx, %r8d
    jge     .Lmot_next
    incl    %eax
.Lmot_next:
    incl    %ecx
    jmp     .Lmot_loop
.Lmot_done:
    ret
    .size   minOperationsThreshold, .-minOperationsThreshold

    .section .note.GNU-stack,"",@progbits