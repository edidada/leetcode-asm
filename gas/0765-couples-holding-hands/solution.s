# LeetCode 765. Couples Holding Hands
# int minSwapsCouples(int *row, int rowSize)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 16
pos765:
    .zero 128*4

    .text
    .globl  minSwapsCouples
    .type   minSwapsCouples, @function
minSwapsCouples:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rdi, %r12
    movl    %esi, %r13d
    leaq    pos765(%rip), %r14
    xorl    %ecx, %ecx
.Lch_p:
    cmpl    %r13d, %ecx
    jge     .Lch_pd
    movl    (%r12,%rcx,4), %eax
    movl    %ecx, (%r14,%rax,4)
    incl    %ecx
    jmp     .Lch_p
.Lch_pd:
    xorl    %ebx, %ebx
    xorl    %ecx, %ecx
.Lch_i:
    cmpl    %r13d, %ecx
    jge     .Lch_idone
    movl    (%r12,%rcx,4), %eax
    xorl    $1, %eax
    cmpl    4(%r12,%rcx,4), %eax
    je      .Lch_n
    movl    (%r14,%rax,4), %edx
    movl    4(%r12,%rcx,4), %esi
    movl    %eax, 4(%r12,%rcx,4)
    movl    %esi, (%r12,%rdx,4)
    leal    1(%rcx), %edi
    movl    %edi, (%r14,%rax,4)
    movl    %edx, (%r14,%rsi,4)
    incl    %ebx
.Lch_n:
    addl    $2, %ecx
    jmp     .Lch_i
.Lch_idone:
    movl    %ebx, %eax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minSwapsCouples, .-minSwapsCouples

    .section .note.GNU-stack,"",@progbits
