# LeetCode 331. Verify Preorder Serialization of a Binary Tree
# bool isValidSerialization(char *preorder)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 槽位计数法。

    .text
    .globl  isValidSerialization
    .type   isValidSerialization, @function
isValidSerialization:
    pushq   %rbx
    pushq   %r12

    movq    %rdi, %r12
    movl    $1, %ebx
    xorl    %ecx, %ecx
.Lvs_token:
    movzbl  (%r12,%rcx), %eax
    testb   %al, %al
    jz      .Lvs_end
    decl    %ebx
    cmpl    $0, %ebx
    jl      .Lvs_no
    cmpb    $35, %al
    je      .Lvs_skip
    addl    $2, %ebx
.Lvs_skip:
    movb    (%r12,%rcx), %al
    testb   %al, %al
    jz      .Lvs_end
    cmpb    $44, %al
    je      .Lvs_comma
    incl    %ecx
    jmp     .Lvs_skip
.Lvs_comma:
    incl    %ecx
    jmp     .Lvs_token
.Lvs_end:
    xorl    %eax, %eax
    testl   %ebx, %ebx
    jnz     .Lvs_ret
    movl    $1, %eax
    jmp     .Lvs_ret
.Lvs_no:
    xorl    %eax, %eax
.Lvs_ret:
    popq    %r12
    popq    %rbx
    ret
    .size   isValidSerialization, .-isValidSerialization

    .section .note.GNU-stack,"",@progbits