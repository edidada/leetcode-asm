# LeetCode 2032. Two Out of Three
# int *twoOutOfThree(int *nums1, int nums1Size, int *nums2, int nums2Size,
#                    int *nums3, int nums3Size, int *returnSize)
# 用三个布尔集合记录每个数组中出现过的值，再收集出现在至少两个集合中的值。
#
# System V AMD64 ABI:
#   rdi = nums1, esi = nums1Size, rdx = nums2, ecx = nums2Size,
#   r8 = nums3, r9d = nums3Size, 8(%rsp) = returnSize

    .text
    .globl  twoOutOfThree
    .type   twoOutOfThree, @function
twoOutOfThree:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # nums1
    movl    %esi, %r12d             # nums1Size
    movq    %rdx, %r13              # nums2
    movl    %ecx, %r14d             # nums2Size
    movq    %r8, %r15               # nums3
    movl    %r9d, %ebp              # nums3Size
    # returnSize 位于 8(%rsp + 48) = 56(%rsp)

    leaq    two_set1(%rip), %rdi
    xorl    %eax, %eax
    movl    $128, %ecx
    cld
    rep stosb
    leaq    two_set2(%rip), %rdi
    movl    $128, %ecx
    rep stosb
    leaq    two_set3(%rip), %rdi
    movl    $128, %ecx
    rep stosb

    leaq    two_set1(%rip), %r10
    xorl    %ecx, %ecx
.Lto_fill1:
    cmpl    %r12d, %ecx
    jge     .Lto_fill2_start
    movl    (%rbx,%rcx,4), %eax
    movb    $1, (%r10,%rax)
    incl    %ecx
    jmp     .Lto_fill1

.Lto_fill2_start:
    leaq    two_set2(%rip), %r10
    xorl    %ecx, %ecx
.Lto_fill2:
    cmpl    %r14d, %ecx
    jge     .Lto_fill3_start
    movl    (%r13,%rcx,4), %eax
    movb    $1, (%r10,%rax)
    incl    %ecx
    jmp     .Lto_fill2

.Lto_fill3_start:
    leaq    two_set3(%rip), %r10
    xorl    %ecx, %ecx
.Lto_fill3:
    cmpl    %ebp, %ecx
    jge     .Lto_collect
    movl    (%r15,%rcx,4), %eax
    movb    $1, (%r10,%rax)
    incl    %ecx
    jmp     .Lto_fill3

.Lto_collect:
    leaq    two_set1(%rip), %r10
    leaq    two_set2(%rip), %r11
    leaq    two_set3(%rip), %rdi
    leaq    two_result(%rip), %r8
    xorl    %ecx, %ecx              # 结果个数
    movl    $1, %edx                # 当前值（1..100）
.Lto_collect_loop:
    cmpl    $100, %edx
    jg      .Lto_collect_done
    movzbl  (%r10,%rdx), %eax
    movzbl  (%r11,%rdx), %esi
    addl    %esi, %eax
    movzbl  (%rdi,%rdx), %esi
    addl    %esi, %eax
    cmpl    $2, %eax
    jl      .Lto_collect_next
    movl    %edx, (%r8,%rcx,4)
    incl    %ecx
.Lto_collect_next:
    incl    %edx
    jmp     .Lto_collect_loop

.Lto_collect_done:
    movq    56(%rsp), %rax
    movl    %ecx, (%rax)
    movq    %r8, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   twoOutOfThree, .-twoOutOfThree

    .bss
    .align  4
two_result:
    .zero   512
two_set1:
    .zero   128
two_set2:
    .zero   128
two_set3:
    .zero   128

    .section .note.GNU-stack,"",@progbits