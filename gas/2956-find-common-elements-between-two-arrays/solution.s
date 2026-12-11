# LeetCode 2956. Find Common Elements Between Two Arrays
# int *findIntersectionValues(int *nums1, int nums1Size,
#                            int *nums2, int nums2Size, int *returnSize)
# 用两个布尔集合记录各数组出现过的值，再分别统计交集元素个数。
#
# System V AMD64 ABI: rdi = nums1, esi = nums1Size,
#                     rdx = nums2, ecx = nums2Size, r8 = returnSize

    .text
    .globl  findIntersectionValues
    .type   findIntersectionValues, @function
findIntersectionValues:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # nums1
    movl    %esi, %r13d             # nums1Size
    movq    %rdx, %r14              # nums2
    movl    %ecx, %r15d             # nums2Size
    movq    %r8, %rbx               # returnSize

    # 清空两个集合
    leaq    set1(%rip), %rdi
    xorl    %eax, %eax
    movl    $101, %ecx
    cld
    rep stosb
    leaq    set2(%rip), %rdi
    movl    $101, %ecx
    rep stosb

    # 标记 nums1
    xorl    %ecx, %ecx
.Lfiv_fill1:
    cmpl    %r13d, %ecx
    jge     .Lfiv_filled1
    movl    (%r12,%rcx,4), %eax
    leaq    set1(%rip), %rdi
    movb    $1, (%rdi,%rax)
    incl    %ecx
    jmp     .Lfiv_fill1

.Lfiv_filled1:
    # 标记 nums2
    xorl    %ecx, %ecx
.Lfiv_fill2:
    cmpl    %r15d, %ecx
    jge     .Lfiv_filled2
    movl    (%r14,%rcx,4), %eax
    leaq    set2(%rip), %rdi
    movb    $1, (%rdi,%rax)
    incl    %ecx
    jmp     .Lfiv_fill2

.Lfiv_filled2:
    # answer1: nums1 中出现在 nums2 的元素个数
    xorl    %r9d, %r9d
    xorl    %ecx, %ecx
.Lfiv_count1:
    cmpl    %r13d, %ecx
    jge     .Lfiv_counted1
    movl    (%r12,%rcx,4), %eax
    leaq    set2(%rip), %rdi
    cmpb    $0, (%rdi,%rax)
    je      .Lfiv_next1
    incl    %r9d
.Lfiv_next1:
    incl    %ecx
    jmp     .Lfiv_count1

.Lfiv_counted1:
    # answer2: nums2 中出现在 nums1 的元素个数
    xorl    %r10d, %r10d
    xorl    %ecx, %ecx
.Lfiv_count2:
    cmpl    %r15d, %ecx
    jge     .Lfiv_counted2
    movl    (%r14,%rcx,4), %eax
    leaq    set1(%rip), %rdi
    cmpb    $0, (%rdi,%rax)
    je      .Lfiv_next2
    incl    %r10d
.Lfiv_next2:
    incl    %ecx
    jmp     .Lfiv_count2

.Lfiv_counted2:
    leaq    common_result(%rip), %rax
    movl    %r9d, (%rax)
    movl    %r10d, 4(%rax)
    movl    $2, (%rbx)
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   findIntersectionValues, .-findIntersectionValues

    .bss
    .align  1
set1:
    .zero   101
set2:
    .zero   101

    .align  4
common_result:
    .zero   8

    .section .note.GNU-stack,"",@progbits