# LeetCode 115. Distinct Subsequences
# int numDistinct(char *s, char *t)
# GAS (AT&T syntax) / System V AMD64 ABI

    .text
    .globl  numDistinct
    .type   numDistinct, @function
numDistinct:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movq    %rsi, %r13

    xorl    %r14d, %r14d
.Ld15_lt:
    movslq  %r14d, %rax
    cmpb    $0, (%r13,%rax)
    je      .Ld15_ltd
    incl    %r14d
    jmp     .Ld15_lt
.Ld15_ltd:
    leaq    d15_dp(%rip), %rdi
    xorl    %ecx, %ecx
.Ld15_z:
    cmpl    %r14d, %ecx
    jg      .Ld15_zd
    movl    $0, (%rdi,%rcx,4)
    incl    %ecx
    jmp     .Ld15_z
.Ld15_zd:
    movl    $1, d15_dp(%rip)

    xorl    %ebx, %ebx
.Ld15_sloop:
    movslq  %ebx, %rax
    movzbl  (%r12,%rax), %r15d
    testl   %r15d, %r15d
    jz      .Ld15_done
    movl    %r14d, %ecx
.Ld15_jloop:
    testl   %ecx, %ecx
    jle     .Ld15_snext
    movslq  %ecx, %rdx
    movzbl  -1(%r13,%rdx), %eax
    cmpl    %r15d, %eax
    jne     .Ld15_jnext
    leaq    d15_dp(%rip), %rdi
    movl    -4(%rdi,%rdx,4), %eax
    addl    %eax, (%rdi,%rdx,4)
.Ld15_jnext:
    decl    %ecx
    jmp     .Ld15_jloop
.Ld15_snext:
    incl    %ebx
    jmp     .Ld15_sloop
.Ld15_done:
    leaq    d15_dp(%rip), %rax
    movslq  %r14d, %rcx
    movl    (%rax,%rcx,4), %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   numDistinct, .-numDistinct

    .bss
    .align  4
d15_dp:
    .zero   1024*4

    .section .note.GNU-stack,"",@progbits
