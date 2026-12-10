# LeetCode 349. Intersection of Two Arrays
# int *intersection(int *nums1, int nums1Size, int *nums2, int nums2Size,
#                   int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums1, esi = n1, rdx = nums2, ecx = n2, r8 = returnSize
# 标记数组记录 nums1 的值，扫描 nums2 时去重收集

    .text
    .globl  intersection
    .type   intersection, @function
intersection:
    leaq    intersection_seen(%rip), %r10
    xorl    %eax, %eax
.Lis_zero:
    movb    $0, (%r10,%rax)
    incl    %eax
    cmpl    $1001, %eax
    jl      .Lis_zero
    xorl    %eax, %eax
.Lis_mark:
    cmpl    %esi, %eax
    jge     .Lis_scan
    movl    (%rdi,%rax,4), %r11d
    movb    $1, (%r10,%r11)
    incl    %eax
    jmp     .Lis_mark
.Lis_scan:
    leaq    intersection_result(%rip), %r9
    xorl    %edi, %edi              # 结果个数
    xorl    %eax, %eax              # nums2 下标
.Lis_loop:
    cmpl    %ecx, %eax
    jge     .Lis_done
    movl    (%rdx,%rax,4), %r11d
    cmpb    $0, (%r10,%r11)
    je      .Lis_skip
    movb    $0, (%r10,%r11)         # 去重
    movl    %r11d, (%r9,%rdi,4)
    incl    %edi
.Lis_skip:
    incl    %eax
    jmp     .Lis_loop
.Lis_done:
    movl    %edi, (%r8)
    movq    %r9, %rax
    ret
    .size   intersection, .-intersection

    .bss
intersection_seen:
    .zero   1001
    .align  4
intersection_result:
    .zero   4000

    .section .note.GNU-stack,"",@progbits