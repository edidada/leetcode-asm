# LeetCode 2089. Find Target Indices After Sorting Array
# int *targetIndices(int *nums, int numsSize, int target, int *returnSize)
# 统计小于 target 和等于 target 的元素个数，排序后目标下标就是一段连续区间。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = target, rcx = returnSize

    .text
    .globl  targetIndices
    .type   targetIndices, @function
targetIndices:
    movq    %rcx, %r11              # returnSize 指针
    movl    %edx, %r8d              # target
    xorl    %ecx, %ecx              # less count
    xorl    %edx, %edx              # equal count
    xorl    %eax, %eax              # i = 0

.Lti_count:
    cmpl    %esi, %eax
    jge     .Lti_fill
    movl    (%rdi,%rax,4), %r9d
    cmpl    %r8d, %r9d
    jl      .Lti_inc_less
    jg      .Lti_next
    incl    %edx
    jmp     .Lti_next

.Lti_inc_less:
    incl    %ecx

.Lti_next:
    incl    %eax
    jmp     .Lti_count

.Lti_fill:
    leaq    target_indices_result(%rip), %r10
    xorl    %eax, %eax              # j = 0

.Lti_fill_loop:
    cmpl    %edx, %eax
    jge     .Lti_done
    movl    %ecx, %r9d
    addl    %eax, %r9d              # less + j
    movl    %r9d, (%r10,%rax,4)
    incl    %eax
    jmp     .Lti_fill_loop

.Lti_done:
    movl    %edx, (%r11)
    movq    %r10, %rax
    ret
    .size   targetIndices, .-targetIndices

    .bss
    .align  4
target_indices_result:
    .zero   4000

    .section .note.GNU-stack,"",@progbits