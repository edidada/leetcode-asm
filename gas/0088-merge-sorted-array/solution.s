# LeetCode 88. Merge Sorted Array
# void merge(int *nums1, int m, int *nums2, int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums1, esi = m, rdx = nums2, ecx = n
# 从后向前归并，避免覆盖 nums1 未处理元素

    .text
    .globl  merge
    .type   merge, @function
merge:
    leal    -1(%rsi), %eax          # i = m - 1
    leal    -1(%rcx), %r8d          # j = n - 1
    leal    -1(%rsi,%rcx), %r9d     # k = m + n - 1
.Lmg2_loop:
    testl   %r8d, %r8d
    js      .Lmg2_done
    movl    (%rdx,%r8,4), %r11d
    testl   %eax, %eax
    js      .Lmg2_take2
    movl    (%rdi,%rax,4), %r10d
    cmpl    %r11d, %r10d
    jle     .Lmg2_take2
    movl    %r10d, (%rdi,%r9,4)
    decl    %eax
    jmp     .Lmg2_next
.Lmg2_take2:
    movl    %r11d, (%rdi,%r9,4)
    decl    %r8d
.Lmg2_next:
    decl    %r9d
    jmp     .Lmg2_loop
.Lmg2_done:
    ret
    .size   merge, .-merge

    .section .note.GNU-stack,"",@progbits