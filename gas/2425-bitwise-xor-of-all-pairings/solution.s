# LeetCode 2425. Bitwise XOR of All Pairings
# int xorAllNums(int *nums1, int nums1Size, int *nums2, int nums2Size)
# 每个元素被异或的次数等于另一数组的长度，
# 只需根据长度奇偶累加对应的整体异或和。
#
# System V AMD64 ABI: rdi = nums1, esi = nums1Size, rdx = nums2,
#                     ecx = nums2Size, 返回值 eax

    .text
    .globl  xorAllNums
    .type   xorAllNums, @function
xorAllNums:
    movq    %rdx, %r10
    movl    %ecx, %r11d

    xorl    %r8d, %r8d              # nums1 的异或和
    xorl    %ecx, %ecx
.Lxa_loop1:
    cmpl    %esi, %ecx
    jge     .Lxa_loop2_setup
    xorl    (%rdi,%rcx,4), %r8d
    incl    %ecx
    jmp     .Lxa_loop1

.Lxa_loop2_setup:
    xorl    %r9d, %r9d              # nums2 的异或和
    xorl    %ecx, %ecx
.Lxa_loop2:
    cmpl    %r11d, %ecx
    jge     .Lxa_combine
    xorl    (%r10,%rcx,4), %r9d
    incl    %ecx
    jmp     .Lxa_loop2

.Lxa_combine:
    xorl    %eax, %eax
    testl   $1, %r11d               # nums2 长度为奇数，nums1 元素出现奇数次
    jz      .Lxa_skip1
    xorl    %r8d, %eax
.Lxa_skip1:
    testl   $1, %esi                # nums1 长度为奇数，nums2 元素出现奇数次
    jz      .Lxa_skip2
    xorl    %r9d, %eax
.Lxa_skip2:
    ret
    .size   xorAllNums, .-xorAllNums

    .section .note.GNU-stack,"",@progbits