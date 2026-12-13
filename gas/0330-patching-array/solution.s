# LeetCode 330. Patching Array
# int minPatches(int *nums, int numsSize, int n)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 贪心维护 miss，全程 64 位。

    .text
    .globl  minPatches
    .type   minPatches, @function
minPatches:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14

    movq    %rdi, %r12
    movl    %esi, %r13d
    movslq  %edx, %r14
    movq    $1, %rbx
    xorl    %ebp, %ebp
    xorl    %ecx, %ecx
.Lmp_loop:
    cmpq    %r14, %rbx
    jg      .Lmp_done
    cmpl    %r13d, %ecx
    jge     .Lmp_patch
    movslq  %ecx, %rax
    movslq  (%r12,%rax,4), %rdx
    cmpq    %rbx, %rdx
    jg      .Lmp_patch
    addq    %rdx, %rbx
    incl    %ecx
    jmp     .Lmp_loop
.Lmp_patch:
    addq    %rbx, %rbx
    incl    %ebp
    jmp     .Lmp_loop
.Lmp_done:
    movl    %ebp, %eax
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   minPatches, .-minPatches

    .section .note.GNU-stack,"",@progbits