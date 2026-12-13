# LeetCode 817. Linked List Components
# int numComponents(struct ListNode *head, int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
    .align 16
mark817:
    .zero 10008

    .text
    .globl  numComponents
    .type   numComponents, @function
numComponents:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rdi, %r12
    movq    %rsi, %r13
    movl    %edx, %r14d
    leaq    mark817(%rip), %rbx
    movq    %rbx, %rdi
    movl    $10008, %ecx
    xorl    %eax, %eax
    rep     stosb
    xorl    %ecx, %ecx
.Llc_m:
    cmpl    %r14d, %ecx
    jge     .Llc_md
    movl    (%r13,%rcx,4), %eax
    movb    $1, (%rbx,%rax)
    incl    %ecx
    jmp     .Llc_m
.Llc_md:
    xorl    %r8d, %r8d
    xorl    %r9d, %r9d
.Llc_loop:
    testq   %r12, %r12
    jz      .Llc_done
    movl    (%r12), %eax
    cmpb    $0, (%rbx,%rax)
    je      .Llc_out
    testl   %r9d, %r9d
    jnz     .Llc_keep
    incl    %r8d
.Llc_keep:
    movl    $1, %r9d
    jmp     .Llc_next
.Llc_out:
    xorl    %r9d, %r9d
.Llc_next:
    movq    8(%r12), %r12
    jmp     .Llc_loop
.Llc_done:
    movl    %r8d, %eax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   numComponents, .-numComponents

    .section .note.GNU-stack,"",@progbits
