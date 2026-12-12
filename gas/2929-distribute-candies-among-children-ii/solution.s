# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2929. Distribute Candies Among Children II
    # long long distributeCandies(int n, int limit)
    #
    .text
    .globl distributeCandies
distributeCandies:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    movslq %edi, %rbx
    movslq %esi, %r12
    movq %rbx, %rdi
    call g29
    movq %rax, %r13
    movq %rbx, %rdi
    subq %r12, %rdi
    decq %rdi
    call g29
    leaq (%rax,%rax,2), %r14
    subq %r14, %r13
    movq %r12, %rdi
    addq %r12, %rdi
    movq %rbx, %rax
    subq %rdi, %rax
    subq $2, %rax
    movq %rax, %rdi
    call g29
    leaq (%rax,%rax,2), %r14
    addq %r14, %r13
    leaq (%r12,%r12,2), %rdi
    movq %rbx, %rax
    subq %rdi, %rax
    subq $3, %rax
    movq %rax, %rdi
    call g29
    subq %rax, %r13
    movq %r13, %rax
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    # ---- g29: rdi = m，返回 (m+1)(m+2)/2（m<0 时为 0）----
g29:
    testq %rdi, %rdi
    js .Lg29zero
    leaq 1(%rdi), %rax
    leaq 2(%rdi), %rdx
    imulq %rdx, %rax
    sarq $1, %rax
    ret
.Lg29zero:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

