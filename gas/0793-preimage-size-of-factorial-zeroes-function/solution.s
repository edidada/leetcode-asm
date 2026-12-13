# LeetCode 793. Preimage Size of Factorial Zeroes Function
# int preimageSizeFZF(int k)
# GAS (AT&T syntax) / System V AMD64 ABI

    .text
    .globl  preimageSizeFZF
    .type   preimageSizeFZF, @function
preimageSizeFZF:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movl    %edi, %r14d
    xorq    %r12, %r12
    leaq    (%r14,%r14,4), %r13
    addq    $5, %r13
.Lzf_search:
    cmpq    %r13, %r12
    jge     .Lzf_done
    movq    %r12, %r15
    addq    %r13, %r15
    shrq    $1, %r15
    movq    %r15, %rdi
    call    .Lzf_f
    cmpl    %r14d, %eax
    jge     .Lzf_hi
    leaq    1(%r15), %r12
    jmp     .Lzf_search
.Lzf_hi:
    movq    %r15, %r13
    jmp     .Lzf_search
.Lzf_done:
    movq    %r12, %rdi
    call    .Lzf_f
    cmpl    %r14d, %eax
    jne     .Lzf_zero
    movl    $5, %eax
    jmp     .Lzf_ret
.Lzf_zero:
    xorl    %eax, %eax
.Lzf_ret:
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
.Lzf_f:
    xorl    %ecx, %ecx
    movq    %rdi, %r8
.Lzf_f1:
    testq   %r8, %r8
    jz      .Lzf_f2
    movq    %r8, %rax
    xorl    %edx, %edx
    movl    $5, %r9d
    divq    %r9
    addl    %eax, %ecx
    movq    %rax, %r8
    jmp     .Lzf_f1
.Lzf_f2:
    movl    %ecx, %eax
    ret
    .size   preimageSizeFZF, .-preimageSizeFZF

    .section .note.GNU-stack,"",@progbits
