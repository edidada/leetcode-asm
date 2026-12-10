# LeetCode 2148. Count Elements With Strictly Smaller and Greater Elements
# int countElements(int *nums, int numsSize)
# 先求最小值和最大值，再统计既不等于最小值也不等于最大值的元素个数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  countElements
    .type   countElements, @function
countElements:
    testl   %esi, %esi
    jle     .Lce_zero
    movl    (%rdi), %eax            # min
    movl    (%rdi), %edx            # max
    xorl    %ecx, %ecx

.Lce_minmax:
    movl    (%rdi,%rcx,4), %r8d
    cmpl    %eax, %r8d
    jge     .Lce_check_max
    movl    %r8d, %eax
.Lce_check_max:
    cmpl    %edx, %r8d
    jle     .Lce_mm_next
    movl    %r8d, %edx
.Lce_mm_next:
    incl    %ecx
    cmpl    %esi, %ecx
    jl      .Lce_minmax

    xorl    %r9d, %r9d              # 结果
    xorl    %ecx, %ecx
.Lce_count:
    movl    (%rdi,%rcx,4), %r8d
    cmpl    %eax, %r8d
    je      .Lce_c_next
    cmpl    %edx, %r8d
    je      .Lce_c_next
    incl    %r9d
.Lce_c_next:
    incl    %ecx
    cmpl    %esi, %ecx
    jl      .Lce_count
    movl    %r9d, %eax
    ret

.Lce_zero:
    xorl    %eax, %eax
    ret
    .size   countElements, .-countElements

    .section .note.GNU-stack,"",@progbits