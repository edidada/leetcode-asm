# LeetCode 135. Candy
# int candy(int *ratings, int ratingsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 先全给 1 颗，再从左到右、从右到左各修正一次，最后求和。

    .text
    .globl  candy
    .type   candy, @function
candy:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14

    movq    %rdi, %r12
    movl    %esi, %r13d
    testl   %r13d, %r13d
    jz      .Lcn_zero

    movl    %r13d, %edi
    imull   $4, %edi, %edi
    call    malloc@PLT
    movq    %rax, %r14

    xorl    %ecx, %ecx
.Lcn_init:
    cmpl    %r13d, %ecx
    jge     .Lcn_init2
    movl    $1, (%r14,%rcx,4)
    incl    %ecx
    jmp     .Lcn_init
.Lcn_init2:
    movl    $1, %ecx
.Lcn_ll:
    cmpl    %r13d, %ecx
    jge     .Lcn_ll2
    movl    (%r12,%rcx,4), %eax
    movl    -4(%r12,%rcx,4), %edx
    cmpl    %edx, %eax
    jle     .Lcn_lln
    movl    -4(%r14,%rcx,4), %eax
    incl    %eax
    movl    %eax, (%r14,%rcx,4)
.Lcn_lln:
    incl    %ecx
    jmp     .Lcn_ll
.Lcn_ll2:
    movl    %r13d, %ecx
    subl    $2, %ecx
.Lcn_rl:
    testl   %ecx, %ecx
    js      .Lcn_rl2
    movl    (%r12,%rcx,4), %eax
    movl    4(%r12,%rcx,4), %edx
    cmpl    %edx, %eax
    jle     .Lcn_rln
    movl    (%r14,%rcx,4), %eax
    movl    4(%r14,%rcx,4), %edx
    cmpl    %edx, %eax
    jg      .Lcn_rln
    leal    1(%rdx), %edx
    movl    %edx, (%r14,%rcx,4)
.Lcn_rln:
    decl    %ecx
    jmp     .Lcn_rl
.Lcn_rl2:
    xorl    %ebx, %ebx
    xorl    %ecx, %ecx
.Lcn_sum:
    cmpl    %r13d, %ecx
    jge     .Lcn_sd
    addl    (%r14,%rcx,4), %ebx
    incl    %ecx
    jmp     .Lcn_sum
.Lcn_sd:
    movq    %r14, %rdi
    call    free@PLT
    movl    %ebx, %eax
    jmp     .Lcn_ret
.Lcn_zero:
    xorl    %eax, %eax
.Lcn_ret:
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   candy, .-candy

    .section .note.GNU-stack,"",@progbits