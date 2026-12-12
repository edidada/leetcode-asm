# LeetCode 60. Permutation Sequence
# char *getPermutation(int n, int k)

    .bss
    .align 8
.Lkp_avail:
    .zero 16
.Lkp_n:
    .zero 4

    .text
    .globl getPermutation
    .type getPermutation, @function
getPermutation:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movl    %edi, %r13d
    movl    %esi, %r15d
    leal    1(%rdi), %edi
    call    malloc@PLT
    movq    %rax, %r12
    movl    %r13d, .Lkp_n(%rip)

    leaq    .Lkp_avail(%rip), %rbx
    xorl    %ecx, %ecx
.Lkp_fill:
    cmpl    %r13d, %ecx
    jge     .Lkp_fill_done
    movl    %ecx, %eax
    incl    %eax
    addl    $48, %eax
    movslq  %ecx, %rdx
    movb    %al, (%rbx,%rdx)
    incl    %ecx
    jmp     .Lkp_fill
.Lkp_fill_done:
    xorl    %r14d, %r14d
    movl    %r13d, %ecx
.Lkp_pos:
    cmpl    %r13d, %r14d
    jge     .Lkp_finish
    movl    $1, %eax
    movl    %ecx, %edx
    decl    %edx
.Lkp_fac:
    testl   %edx, %edx
    jz      .Lkp_fac_done
    imull   %edx, %eax
    decl    %edx
    jmp     .Lkp_fac
.Lkp_fac_done:
    movl    %eax, %r9d
    movl    %r15d, %eax
    decl    %eax
    xorl    %edx, %edx
    divl    %r9d
    movl    %edx, %r15d
    incl    %r15d
    movl    %eax, %r10d
    xorl    %edx, %edx
    xorl    %esi, %esi
.Lkp_find:
    cmpl    .Lkp_n(%rip), %esi
    jge     .Lkp_finish
    movslq  %esi, %rax
    movzbl  (%rbx,%rax), %edi
    testl   %edi, %edi
    jz      .Lkp_find_next
    cmpl    %r10d, %edx
    je      .Lkp_found
    incl    %edx
.Lkp_find_next:
    incl    %esi
    jmp     .Lkp_find
.Lkp_found:
    movslq  %r14d, %rax
    movb    %dil, (%r12,%rax)
    movslq  %esi, %rax
    movb    $0, (%rbx,%rax)
    decl    %ecx
    incl    %r14d
    jmp     .Lkp_pos
.Lkp_finish:
    movslq  %r14d, %rax
    movb    $0, (%r12,%rax)
    movq    %r12, %rax

    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size getPermutation, .-getPermutation

    .section .note.GNU-stack,"",@progbits

