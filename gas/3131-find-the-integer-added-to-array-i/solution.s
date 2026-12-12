# LeetCode 3131. Find the Integer Added to Array I
# int addedInteger(int *nums1, int nums1Size, int *nums2, int nums2Size)
# 两个数组加上同一个整数 x，所以 x = min(nums2) - min(nums1)。
#
# System V AMD64 ABI: rdi = nums1, esi = nums1Size, rdx = nums2, ecx = nums2Size

    .text
    .globl  addedInteger
    .type   addedInteger, @function
addedInteger:
    movl    (%rdi), %eax            # min1 = nums1[0]
    xorl    %r8d, %r8d              # i = 0
.Lai_min1:
    incl    %r8d
    cmpl    %esi, %r8d
    jge     .Lai_min2_init
    movl    (%rdi,%r8,4), %r9d
    cmpl    %eax, %r9d
    jge     .Lai_min1
    movl    %r9d, %eax
    jmp     .Lai_min1

.Lai_min2_init:
    movl    (%rdx), %r9d            # min2 = nums2[0]
    xorl    %r8d, %r8d
.Lai_min2:
    incl    %r8d
    cmpl    %ecx, %r8d
    jge     .Lai_done
    movl    (%rdx,%r8,4), %r10d
    cmpl    %r9d, %r10d
    jge     .Lai_min2
    movl    %r10d, %r9d
    jmp     .Lai_min2

.Lai_done:
    subl    %eax, %r9d              # min2 - min1
    movl    %r9d, %eax
    ret
    .size   addedInteger, .-addedInteger

    .section .note.GNU-stack,"",@progbits