# LeetCode 365. Water and Jug Problem
# bool canMeasureWater(int x, int y, int target)
# GAS (AT&T syntax) / System V AMD64 ABI

    .text
    .globl  canMeasureWater
    .type   canMeasureWater, @function
canMeasureWater:
    pushq   %rbx
    pushq   %r12
    pushq   %r13

    movslq  %edi, %r12
    movslq  %esi, %r13
    movslq  %edx, %rbx

    movq    %r12, %rax
    addq    %r13, %rax
    cmpq    %rax, %rbx
    jg      .Lwm_no
    testq   %rbx, %rbx
    jz      .Lwm_yes
    testq   %r12, %r12
    jnz     .Lwm_gcd
    testq   %r13, %r13
    jz      .Lwm_no
    movq    %rbx, %rax
    xorq    %rdx, %rdx
    divq    %r13
    testq   %rdx, %rdx
    jz      .Lwm_yes
    jmp     .Lwm_no
.Lwm_gcd:
    testq   %r13, %r13
    jnz     .Lwm_gcd_loop
    movq    %rbx, %rax
    xorq    %rdx, %rdx
    divq    %r12
    testq   %rdx, %rdx
    jz      .Lwm_yes
    jmp     .Lwm_no
.Lwm_gcd_loop:
    movq    %r12, %r8
    movq    %r13, %r9
.Lwm_gl:
    movq    %r8, %rax
    xorq    %rdx, %rdx
    divq    %r9
    movq    %r9, %r8
    movq    %rdx, %r9
    testq   %r9, %r9
    jnz     .Lwm_gl
    movq    %rbx, %rax
    xorq    %rdx, %rdx
    divq    %r8
    testq   %rdx, %rdx
    jz      .Lwm_yes
.Lwm_no:
    xorl    %eax, %eax
    jmp     .Lwm_ret
.Lwm_yes:
    movl    $1, %eax
.Lwm_ret:
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   canMeasureWater, .-canMeasureWater

    .section .note.GNU-stack,"",@progbits