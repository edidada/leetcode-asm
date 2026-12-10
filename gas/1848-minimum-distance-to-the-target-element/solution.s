# LeetCode 1848. Minimum Distance to the Target Element
# int getMinDistance(int *nums, int numsSize, int target, int start)
# 扫描数组，对所有等于 target 的位置计算 |i - start|，取最小值。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = target, ecx = start,
#                     返回值 eax

    .text
    .globl  getMinDistance
    .type   getMinDistance, @function
getMinDistance:
    movl    $0x7fffffff, %r8d       # 最小距离
    xorl    %eax, %eax              # 下标

.Lgd_loop:
    cmpl    %esi, %eax
    jge     .Lgd_done
    cmpl    %edx, (%rdi,%rax,4)
    jne     .Lgd_next

    movl    %eax, %r9d
    subl    %ecx, %r9d              # i - start
    movl    %r9d, %r10d
    negl    %r10d
    cmovs   %r9d, %r10d             # |i - start|
    cmpl    %r8d, %r10d
    jge     .Lgd_next
    movl    %r10d, %r8d

.Lgd_next:
    incl    %eax
    jmp     .Lgd_loop

.Lgd_done:
    movl    %r8d, %eax
    ret
    .size   getMinDistance, .-getMinDistance

    .section .note.GNU-stack,"",@progbits