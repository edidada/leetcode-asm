# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3724. Minimum Operations to Transform Array
    # long long minOperations(int* nums1, int nums1Size, int* nums2, int nums2Size)
    #
    .text
    .globl minOperations
minOperations:
    pushq %rbx
    pushq %rbp
    pushq %r12
    movq %rdx, %r12
    movslq %esi, %r9
    xorq %r8, %r8
    xorl %ecx, %ecx
.LminOperationssl:
    cmpq %r9, %rcx
    jge .LminOperationssld
    movslq %ecx, %rax
    movslq (%rdi,%rax,4), %r10
    movslq (%r12,%rax,4), %r11
    movq %r10, %rbx
    subq %r11, %rbx
    movq %rbx, %rax
    sarq $63, %rax
    xorq %rax, %rbx
    subq %rax, %rbx
    addq %rbx, %r8
    incq %rcx
    jmp .LminOperationssl
.LminOperationssld:
    movslq (%r12,%r9,4), %rsi
    movq $9223372036854775807, %r10
    xorl %ecx, %ecx
.LminOperationsml:
    cmpq %r9, %rcx
    jge .LminOperationsmld
    movslq %ecx, %rax
    movslq (%rdi,%rax,4), %r11
    movslq (%r12,%rax,4), %rbx
    movq %r11, %rax
    subq %rbx, %rax
    movq %rax, %rdx
    sarq $63, %rdx
    xorq %rdx, %rax
    subq %rdx, %rax
    movq %r11, %rdx
    cmpq %rbx, %rdx
    jge .LminOperationsm1
    movq %rbx, %rdx
.LminOperationsm1:
    cmpq %rsi, %rdx
    jge .LminOperationsm2
    movq %rsi, %rdx
.LminOperationsm2:
    movq %r11, %rbp
    cmpq %rbx, %rbp
    jle .LminOperationsm3
    movq %rbx, %rbp
.LminOperationsm3:
    cmpq %rsi, %rbp
    jle .LminOperationsm4
    movq %rsi, %rbp
.LminOperationsm4:
    subq %rbp, %rdx
    subq %rax, %rdx
    cmpq %r10, %rdx
    jge .LminOperationsn
    movq %rdx, %r10
.LminOperationsn:
    incq %rcx
    jmp .LminOperationsml
.LminOperationsmld:
    leaq 1(%r8), %rax
    addq %r10, %rax
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

