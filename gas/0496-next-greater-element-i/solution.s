# LeetCode 496. Next Greater Element I
# int *nextGreaterElement(int *nums1, int nums1Size,
#                         int *nums2, int nums2Size, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums1, esi = n1, rdx = nums2, ecx = n2, r8 = returnSize
# 对 nums1 每个元素在 nums2 中定位后向右找第一个更大值，找不到记 -1

    .text
    .globl  nextGreaterElement
    .type   nextGreaterElement, @function
nextGreaterElement:
    pushq   %rbx
    leaq    next_greater_result(%rip), %r9
    movl    %esi, (%r8)
    xorl    %r10d, %r10d            # 输出下标
    xorl    %eax, %eax              # nums1 下标
.Lnge_outer:
    cmpl    %esi, %eax
    jge     .Lnge_done
    movl    (%rdi,%rax,4), %r11d    # 目标值
    xorl    %r8d, %r8d              # nums2 下标
.Lnge_find:
    cmpl    %ecx, %r8d
    jge     .Lnge_not_found
    cmpl    %r11d, (%rdx,%r8,4)
    je      .Lnge_scan_right
    incl    %r8d
    jmp     .Lnge_find
.Lnge_scan_right:
    incl    %r8d
    cmpl    %ecx, %r8d
    jge     .Lnge_not_found
    movl    (%rdx,%r8,4), %ebx
    cmpl    %r11d, %ebx
    jle     .Lnge_scan_right
    movl    %ebx, (%r9,%r10,4)
    incl    %r10d
    jmp     .Lnge_next
.Lnge_not_found:
    movl    $-1, (%r9,%r10,4)
    incl    %r10d
.Lnge_next:
    incl    %eax
    jmp     .Lnge_outer
.Lnge_done:
    movq    %r9, %rax
    popq    %rbx
    ret
    .size   nextGreaterElement, .-nextGreaterElement

    .bss
    .align  4
next_greater_result:
    .zero   4000

    .section .note.GNU-stack,"",@progbits