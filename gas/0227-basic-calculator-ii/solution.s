# LeetCode 227. Basic Calculator II
# int calculateII(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 单次扫描：term 累积乘除，result 累积加减；最后补上最后一个 term。

    .text
    .globl  calculateII
    .type   calculateII, @function
calculateII:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    movq    %rdi, %r12
    xorl    %r13d, %r13d
    xorl    %r14d, %r14d
    movl    $43, %ebp
.Lcc_loop:
.Lcc_sp:
    cmpb    $32, (%r12)
    jne     .Lcc_spd
    incq    %r12
    jmp     .Lcc_sp
.Lcc_spd:
    xorl    %ebx, %ebx
.Lcc_dg:
    movzbl  (%r12), %eax
    cmpl    $48, %eax
    jb      .Lcc_dgd
    cmpl    $57, %eax
    ja      .Lcc_dgd
    imull   $10, %ebx, %ebx
    subl    $48, %eax
    addl    %eax, %ebx
    incq    %r12
    jmp     .Lcc_dg
.Lcc_dgd:
    cmpl    $43, %ebp
    jne     .Lcc_nplus
    addl    %r14d, %r13d
    movl    %ebx, %r14d
    jmp     .Lcc_next
.Lcc_nplus:
    cmpl    $45, %ebp
    jne     .Lcc_nminus
    addl    %r14d, %r13d
    negl    %ebx
    movl    %ebx, %r14d
    jmp     .Lcc_next
.Lcc_nminus:
    cmpl    $42, %ebp
    jne     .Lcc_nmul
    imull   %ebx, %r14d
    jmp     .Lcc_next
.Lcc_nmul:
    movl    %r14d, %eax
    cltd
    idivl   %ebx
    movl    %eax, %r14d
.Lcc_next:
.Lcc_ns:
    cmpb    $32, (%r12)
    jne     .Lcc_nsd
    incq    %r12
    jmp     .Lcc_ns
.Lcc_nsd:
    movzbl  (%r12), %eax
    testl   %eax, %eax
    jz      .Lcc_fin
    movl    %eax, %ebp
    incq    %r12
    jmp     .Lcc_loop
.Lcc_fin:
    addl    %r14d, %r13d
    movl    %r13d, %eax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   calculateII, .-calculateII

    .section .note.GNU-stack,"",@progbits