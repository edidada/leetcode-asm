# LeetCode 2540. Minimum Common Value
# int getCommon(int *nums1, int nums1Size, int *nums2, int nums2Size)
# 两个数组均有序，用双指针寻找最小公共值，找不到返回 -1。
#
# System V AMD64 ABI: rdi = nums1, esi = nums1Size, rdx = nums2, ecx = nums2Size

    .text
    .globl  getCommon
    .type   getCommon, @function
getCommon:
    movl    %ecx, %r8d              # nums2Size
    xorl    %eax, %eax              # i = 0
    xorl    %ecx, %ecx              # j = 0

.Lgc_loop:
    cmpl    %esi, %eax
    jge     .Lgc_none
    cmpl    %r8d, %ecx
    jge     .Lgc_none
    movl    (%rdi,%rax,4), %r9d
    movl    (%rdx,%rcx,4), %r10d
    cmpl    %r10d, %r9d
    je      .Lgc_found
    jl      .Lgc_advance_i
    incl    %ecx
    jmp     .Lgc_loop
.Lgc_advance_i:
    incl    %eax
    jmp     .Lgc_loop

.Lgc_found:
    movl    %r9d, %eax
    ret
.Lgc_none:
    movl    $-1, %eax
    ret
    .size   getCommon, .-getCommon

    .section .note.GNU-stack,"",@progbits