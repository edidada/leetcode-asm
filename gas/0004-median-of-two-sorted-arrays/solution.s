# LeetCode 4. Median of Two Sorted Arrays
# double findMedianSortedArrays(int *nums1, int nums1Size, int *nums2, int nums2Size)
#
# 双指针归并遍历，只走到中位位置就停：合并后总长 t 时分别取第 (t-1)/2 与 t/2
# 个元素（0 基）。两个值转 double 后取平均，用 xmm0 返回。
#
# System V AMD64 ABI: rdi = nums1, esi = m, rdx = nums2, ecx = n

    .section .rodata
    .align 8
.Lmd_two:
    .double 2.0

    .text
    .globl findMedianSortedArrays
    .type findMedianSortedArrays, @function
findMedianSortedArrays:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $32, %rsp

    movq    %rdi, %r8               # nums1
    movq    %rdx, %r9               # nums2
    movl    %esi, (%rsp)            # m
    movl    %ecx, 4(%rsp)           # n

    movl    %esi, %eax
    addl    %ecx, %eax              # t = m + n
    movl    %eax, %edx
    decl    %edx
    shrl    $1, %edx                # k1 = (t-1)/2
    movl    %edx, 8(%rsp)
    movl    %eax, %edx
    shrl    $1, %edx                # k2 = t/2
    movl    %edx, 12(%rsp)

    xorl    %r10d, %r10d            # i
    xorl    %r11d, %r11d            # j
    xorl    %r12d, %r12d            # k
    xorl    %r13d, %r13d            # v1
    xorl    %r14d, %r14d            # v2
.Lloop:
    movl    (%rsp), %eax            # m
    cmpl    %eax, %r10d
    jge     .Ltake2
    movl    4(%rsp), %eax           # n
    cmpl    %eax, %r11d
    jge     .Ltake1
    movslq  %r10d, %rax
    movl    (%r8,%rax,4), %eax
    movslq  %r11d, %rcx
    movl    (%r9,%rcx,4), %ecx
    cmpl    %ecx, %eax
    jle     .Ltake1
    jmp     .Ltake2
.Ltake1:
    movslq  %r10d, %rax
    movl    (%r8,%rax,4), %ebx
    incl    %r10d
    jmp     .Lgot
.Ltake2:
    movslq  %r11d, %rax
    movl    (%r9,%rax,4), %ebx
    incl    %r11d
.Lgot:
    cmpl    8(%rsp), %r12d
    jne     .Lskip1
    movl    %ebx, %r13d
.Lskip1:
    cmpl    12(%rsp), %r12d
    jne     .Lskip2
    movl    %ebx, %r14d
    jmp     .Ldone
.Lskip2:
    incl    %r12d
    jmp     .Lloop
.Ldone:
    movslq  %r13d, %rax
    movslq  %r14d, %rdx
    addq    %rdx, %rax
    cvtsi2sdq %rax, %xmm0
    divsd   .Lmd_two(%rip), %xmm0

    addq    $32, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size findMedianSortedArrays, .-findMedianSortedArrays

    .section .note.GNU-stack,"",@progbits
