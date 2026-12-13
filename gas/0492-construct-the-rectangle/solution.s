# LeetCode 492. Construct the Rectangle
# int *constructRectangle(int area, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 从 floor(sqrt(area)) 向下找第一个能整除 area 的宽度 w，长度即 area/w。

    .bss
    .align  8
res492:
    .zero   8

    .text
    .globl  constructRectangle
    .type   constructRectangle, @function
constructRectangle:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    movl    %edi, %r12d
    movq    %rsi, %r13
    movl    $1, %ecx
    movl    $1, %r8d
.Lcr_loop:
    movl    %ecx, %eax
    imull   %ecx, %eax
    cmpl    %r12d, %eax
    jg      .Lcr_sq
    movl    %ecx, %r8d
    incl    %ecx
    jmp     .Lcr_loop
.Lcr_sq:
.Lcr_dv:
    movl    %r12d, %eax
    xorl    %edx, %edx
    divl    %r8d
    testl   %edx, %edx
    jz      .Lcr_found
    decl    %r8d
    jmp     .Lcr_dv
.Lcr_found:
    leaq    res492(%rip), %rcx
    movl    %eax, (%rcx)
    movl    %r8d, 4(%rcx)
    movl    $2, (%r13)
    leaq    res492(%rip), %rax
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   constructRectangle, .-constructRectangle

    .section .note.GNU-stack,"",@progbits
