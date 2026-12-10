# LeetCode 1855. Maximum Distance Between a Pair of Values
# int maxDistance(int *nums1, int nums1Size, int *nums2, int nums2Size)
# 两个数组都非递增，使用双指针：若 nums1[i] 不大于 nums2[j] 则更新答案并右移 j，
# 否则右移 i。
#
# System V AMD64 ABI: rdi = nums1, esi = nums1Size, rdx = nums2, ecx = nums2Size

    .text
    .globl  maxDistance
    .type   maxDistance, @function
maxDistance:
    xorl    %eax, %eax              # i
    xorl    %r8d, %r8d              # j
    xorl    %r9d, %r9d              # best
.Lmd_loop:
    cmpl    %esi, %eax
    jge     .Lmd_done
    cmpl    %ecx, %r8d
    jge     .Lmd_done
    movl    (%rdi,%rax,4), %r10d
    cmpl    (%rdx,%r8,4), %r10d
    jle     .Lmd_advance_j
    incl    %eax
    jmp     .Lmd_loop
.Lmd_advance_j:
    movl    %r8d, %r11d
    subl    %eax, %r11d
    cmpl    %r9d, %r11d
    jle     .Lmd_jnext
    movl    %r11d, %r9d
.Lmd_jnext:
    incl    %r8d
    jmp     .Lmd_loop
.Lmd_done:
    movl    %r9d, %eax
    ret
    .size   maxDistance, .-maxDistance

    .section .note.GNU-stack,"",@progbits