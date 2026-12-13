# LeetCode 735. Asteroid Collision
# int *asteroidCollision(int *asteroids, int asteroidsSize, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 16
stk735:
    .zero 10000*4
out735:
    .zero 10000*4

    .text
    .globl  asteroidCollision
    .type   asteroidCollision, @function
asteroidCollision:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movq    %rdx, %r14
    leaq    stk735(%rip), %r15
    xorl    %ebx, %ebx
    xorl    %ecx, %ecx
.Lac_iloop:
    cmpl    %r13d, %ecx
    jge     .Lac_idone
    movl    (%r12,%rcx,4), %r8d
.Lac_res:
    testl   %ebx, %ebx
    jz      .Lac_push
    movl    -4(%r15,%rbx,4), %eax
    testl   %eax, %eax
    jle     .Lac_push
    testl   %r8d, %r8d
    jge     .Lac_push
    movl    %eax, %edx
    addl    %r8d, %edx
    jg      .Lac_gone
    jl      .Lac_pop
    decl    %ebx
    jmp     .Lac_nexti
.Lac_pop:
    decl    %ebx
    jmp     .Lac_res
.Lac_gone:
    xorl    %r8d, %r8d
    jmp     .Lac_nexti
.Lac_push:
    movl    %r8d, (%r15,%rbx,4)
    incl    %ebx
.Lac_nexti:
    incl    %ecx
    jmp     .Lac_iloop
.Lac_idone:
    leaq    out735(%rip), %r8
    xorl    %ecx, %ecx
.Lac_cp:
    cmpl    %ebx, %ecx
    jge     .Lac_cpd
    movl    (%r15,%rcx,4), %eax
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lac_cp
.Lac_cpd:
    movl    %ebx, (%r14)
    movq    %r8, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   asteroidCollision, .-asteroidCollision

    .section .note.GNU-stack,"",@progbits
