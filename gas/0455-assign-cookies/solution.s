# LeetCode 455. Assign Cookies
# int findContentChildren(int *g, int gSize, int *s, int sSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 两个数组各自升序排序，然后双指针贪心匹配。

    .text
    .globl  findContentChildren
    .type   findContentChildren, @function
findContentChildren:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %rdx, %r14
    movl    %ecx, %r15d
    testl   %r13d, %r13d
    jle     .Lcc_zero
    testl   %r15d, %r15d
    jle     .Lcc_zero
    movq    %r12, %rdi
    movl    %r13d, %esi
    movl    $4, %edx
    leaq    cmp455(%rip), %rcx
    call    qsort@PLT
    movq    %r14, %rdi
    movl    %r15d, %esi
    movl    $4, %edx
    leaq    cmp455(%rip), %rcx
    call    qsort@PLT
    xorl    %ebx, %ebx
    xorl    %ebp, %ebp
    xorl    %r10d, %r10d
.Lcc_loop:
    cmpl    %r13d, %ebx
    jge     .Lcc_done
    cmpl    %r15d, %ebp
    jge     .Lcc_done
    movl    (%r12,%rbx,4), %eax
    cmpl    (%r14,%rbp,4), %eax
    jg      .Lcc_advj
    incl    %r10d
    incl    %ebx
    incl    %ebp
    jmp     .Lcc_loop
.Lcc_advj:
    incl    %ebp
    jmp     .Lcc_loop
.Lcc_done:
    movl    %r10d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
.Lcc_zero:
    xorl    %eax, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   findContentChildren, .-findContentChildren

    .globl  cmp455
    .type   cmp455, @function
cmp455:
    movl    (%rdi), %eax
    cmpl    (%rsi), %eax
    jl      .Lcc_l
    jg      .Lcc_gt
    xorl    %eax, %eax
    ret
.Lcc_l:
    movl    $-1, %eax
    ret
.Lcc_gt:
    movl    $1, %eax
    ret
    .size   cmp455, .-cmp455

    .section .note.GNU-stack,"",@progbits
