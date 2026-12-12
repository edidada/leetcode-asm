# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3733. Minimum Time to Complete All Deliveries
    # long long minimumTime(int* d, int dSize, int* r, int rSize)
    #
    .text
    .globl minimumTime
minimumTime:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl (%rdi), %r8d
    movl 4(%rdi), %r9d
    movl (%rdx), %r14d
    movl 4(%rdx), %r15d
    movl %r14d, %eax
    movl %r15d, %ecx
.LminimumTimeg:
    testl %ecx, %ecx
    jz .LminimumTimegd
    xorl %edx, %edx
    divl %ecx
    movl %ecx, %eax
    movl %edx, %ecx
    jmp .LminimumTimeg
.LminimumTimegd:
    movl %eax, %ecx
    movl %r14d, %eax
    xorl %edx, %edx
    divl %ecx
    imull %r15d, %eax
    movl %eax, %ebx
    movslq %ebx, %rbx
    movl %r8d, %ebp
    addl %r9d, %ebp
    movq $1, %r12
    movslq %ebp, %r13
    shlq $2, %r13
    addq $4, %r13
.LminimumTimebs:
    cmpq %r13, %r12
    jge .LminimumTimedone
    movq %r12, %rax
    addq %r13, %rax
    shrq $1, %rax
    movq %rax, %r10
    # cap1
    xorl %edx, %edx
    movslq %r14d, %rcx
    divq %rcx
    movq %r10, %r11
    subq %rax, %r11
    movslq %r8d, %rax
    cmpq %rax, %r11
    jl .LminimumTimeno
    # cap2
    movq %r10, %rax
    xorl %edx, %edx
    movslq %r15d, %rcx
    divq %rcx
    movq %r10, %r11
    subq %rax, %r11
    movslq %r9d, %rax
    cmpq %rax, %r11
    jl .LminimumTimeno
    # union
    movq %r10, %rax
    xorl %edx, %edx
    divq %rbx
    movq %r10, %r11
    subq %rax, %r11
    movslq %ebp, %rax
    cmpq %rax, %r11
    jl .LminimumTimeno
    movq %r10, %r13
    jmp .LminimumTimebs
.LminimumTimeno:
    leaq 1(%r10), %r12
    jmp .LminimumTimebs
.LminimumTimedone:
    movq %r12, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

