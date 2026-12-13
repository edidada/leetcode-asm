# LeetCode 233. Number of Digit One
# int countDigitOne(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 逐位统计，全程 64 位。

    .text
    .globl  countDigitOne
    .type   countDigitOne, @function
countDigitOne:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14

    movslq  %edi, %r12
    xorq    %r13, %r13
    movq    $1, %r14
.Lco_loop:
    cmpq    %r12, %r14
    jg      .Lco_done
    movq    %r12, %rax
    xorq    %rdx, %rdx
    movq    %r14, %rbx
    imulq   $10, %rbx, %rbx
    divq    %rbx
    movq    %rax, %r8
    movq    %r12, %rax
    xorq    %rdx, %rdx
    divq    %r14
    xorq    %rdx, %rdx
    movq    $10, %rcx
    divq    %rcx
    movq    %rdx, %r9
    movq    %r12, %rax
    xorq    %rdx, %rdx
    divq    %r14
    movq    %rdx, %r10
    movq    %r8, %rax
    imulq   %r14, %rax
    addq    %rax, %r13
    cmpq    $0, %r9
    je      .Lco_next
    cmpq    $1, %r9
    jne     .Lco_more
    leaq    1(%r10), %rax
    addq    %rax, %r13
    jmp     .Lco_next
.Lco_more:
    addq    %r14, %r13
.Lco_next:
    imulq   $10, %r14, %r14
    jmp     .Lco_loop
.Lco_done:
    movq    %r13, %rax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   countDigitOne, .-countDigitOne

    .section .note.GNU-stack,"",@progbits