# LeetCode 496. Next Greater Element I
# int *nextGreaterElement(int *nums1, int nums1Size, int *nums2, int nums2Size,
#                         int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 对 nums1 每个元素在 nums2 中定位后向右找第一个更大的数，找不到记 -1。

    .bss
    .align  8
res496:
    .zero   4096*4

    .text
    .globl  nextGreaterElement
    .type   nextGreaterElement, @function
nextGreaterElement:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %rdx, %r14
    movl    %ecx, %r15d
    movq    %r8, %r9
    xorl    %ebx, %ebx
.Lng_out:
    cmpl    %r13d, %ebx
    jge     .Lng_done
    movl    (%r12,%rbx,4), %eax
    xorl    %ecx, %ecx
    movl    $-1, %edx
.Lng_find:
    cmpl    %r15d, %ecx
    jge     .Lng_store
    cmpl    %eax, (%r14,%rcx,4)
    je      .Lng_found
    incl    %ecx
    jmp     .Lng_find
.Lng_found:
    incl    %ecx
.Lng_nx:
    cmpl    %r15d, %ecx
    jge     .Lng_store
    movl    (%r14,%rcx,4), %edi
    cmpl    %eax, %edi
    jg      .Lng_set
    incl    %ecx
    jmp     .Lng_nx
.Lng_set:
    movl    %edi, %edx
.Lng_store:
    leaq    res496(%rip), %rdi
    movl    %edx, (%rdi,%rbx,4)
    incl    %ebx
    jmp     .Lng_out
.Lng_done:
    movl    %r13d, (%r9)
    leaq    res496(%rip), %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   nextGreaterElement, .-nextGreaterElement

    .section .note.GNU-stack,"",@progbits
