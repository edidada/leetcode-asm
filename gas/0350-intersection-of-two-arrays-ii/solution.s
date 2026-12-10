# LeetCode 350. Intersection of Two Arrays II
# int *intersect(int *nums1, int nums1Size, int *nums2, int nums2Size,
#                int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums1, esi = n1, rdx = nums2, ecx = n2, r8 = returnSize
# 统计 nums1 每个值的出现次数，扫描 nums2 时依次消耗

    .text
    .globl  intersect
    .type   intersect, @function
intersect:
    leaq    intersect_counts(%rip), %r10
    xorl    %eax, %eax
.Li2_zero:
    movl    $0, (%r10,%rax,4)
    incl    %eax
    cmpl    $1001, %eax
    jl      .Li2_zero
    xorl    %eax, %eax
.Li2_count:
    cmpl    %esi, %eax
    jge     .Li2_scan
    movl    (%rdi,%rax,4), %r11d
    incl    (%r10,%r11,4)
    incl    %eax
    jmp     .Li2_count
.Li2_scan:
    leaq    intersect_result(%rip), %r9
    xorl    %edi, %edi              # 结果个数
    xorl    %eax, %eax
.Li2_loop:
    cmpl    %ecx, %eax
    jge     .Li2_done
    movl    (%rdx,%rax,4), %r11d
    cmpl    $0, (%r10,%r11,4)
    jle     .Li2_skip
    decl    (%r10,%r11,4)
    movl    %r11d, (%r9,%rdi,4)
    incl    %edi
.Li2_skip:
    incl    %eax
    jmp     .Li2_loop
.Li2_done:
    movl    %edi, (%r8)
    movq    %r9, %rax
    ret
    .size   intersect, .-intersect

    .bss
    .align  4
intersect_counts:
    .zero   4004
intersect_result:
    .zero   4000

    .section .note.GNU-stack,"",@progbits