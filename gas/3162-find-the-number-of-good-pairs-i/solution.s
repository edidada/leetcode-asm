# LeetCode 3162. Find the Number of Good Pairs I
# int numberOfPairs(int *nums1, int nums1Size, int *nums2, int nums2Size, int k)
# 枚举所有 (i, j)，统计满足 nums1[i] % (nums2[j] * k) == 0 的对数。
#
# System V AMD64 ABI: rdi = nums1, esi = nums1Size, rdx = nums2,
#                     ecx = nums2Size, r8d = k

    .text
    .globl  numberOfPairs
    .type   numberOfPairs, @function
numberOfPairs:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdx, %r12              # nums2
    movl    %esi, %r13d             # nums1Size
    movl    %ecx, %ebx              # nums2Size
    movl    %r8d, %r14d             # k
    xorl    %r15d, %r15d            # pair count
    xorl    %r9d, %r9d              # i = 0

.Lnp_outer:
    cmpl    %r13d, %r9d
    jge     .Lnp_done
    movl    (%rdi,%r9,4), %r11d     # nums1[i]
    xorl    %r10d, %r10d            # j = 0

.Lnp_inner:
    cmpl    %ebx, %r10d
    jge     .Lnp_next_i
    movl    (%r12,%r10,4), %eax
    imull   %r14d, %eax             # nums2[j] * k
    movl    %eax, %r8d              # divisor
    movl    %r11d, %eax
    xorl    %edx, %edx
    divl    %r8d
    testl   %edx, %edx
    jne     .Lnp_skip
    incl    %r15d
.Lnp_skip:
    incl    %r10d
    jmp     .Lnp_inner

.Lnp_next_i:
    incl    %r9d
    jmp     .Lnp_outer

.Lnp_done:
    movl    %r15d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   numberOfPairs, .-numberOfPairs

    .section .note.GNU-stack,"",@progbits