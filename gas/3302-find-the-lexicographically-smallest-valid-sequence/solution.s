# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3302. Find the Lexicographically Smallest Valid Sequence
    # int* validSequence(char* word1, char* word2, int* returnSize)
    #
    .bss
    .balign 4
g2:
    .zero 300005 * 4
h2:
    .zero 300005 * 4
sq2:
    .zero 300005 * 4
    .text
    .globl validSequence
validSequence:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $64, %rsp
    movq %rdi, (%rsp)
    movq %rsi, 8(%rsp)
    movq %rdx, 16(%rsp)
    xorl %eax, %eax
.LvalidSequences1:
    cmpb $0, (%rdi,%rax,1)
    je .LvalidSequences1d
    incq %rax
    jmp .LvalidSequences1
.LvalidSequences1d:
    movq %rax, 24(%rsp)
    xorl %eax, %eax
    movq 8(%rsp), %rsi
.LvalidSequences2:
    cmpb $0, (%rsi,%rax,1)
    je .LvalidSequences2d
    incq %rax
    jmp .LvalidSequences2
.LvalidSequences2d:
    movq %rax, 32(%rsp)
    leaq g2(%rip), %rbx
    leaq h2(%rip), %rbp
    movq 24(%rsp), %r12
    movq 32(%rsp), %r13
    movq (%rsp), %rdi
    movq 8(%rsp), %rsi
    movl $0, (%rbx,%r13,4)
    movq %r13, %r8
    movq %r12, %r9
.LvalidSequenceg1:
    testq %r9, %r9
    jle .LvalidSequenceg1d
    decq %r9
    testq %r8, %r8
    jle .LvalidSequenceg1s
    movb (%rdi,%r9,1), %al
    movq %r8, %r10
    decq %r10
    cmpb (%rsi,%r10,1), %al
    jne .LvalidSequenceg1s
    decq %r8
.LvalidSequenceg1s:
    movq %r13, %rax
    subq %r8, %rax
    movl %eax, (%rbx,%r9,4)
    jmp .LvalidSequenceg1
.LvalidSequenceg1d:
    movl $0, (%rbp,%r12,4)
    movq %r12, %r9
.LvalidSequenceh1:
    testq %r9, %r9
    jle .LvalidSequenceh1d
    decq %r9
    leaq 1(%r9), %rax
    movl (%rbx,%rax,4), %eax
    incl %eax
    leaq 1(%r9), %r10
    movl (%rbp,%r10,4), %edx
    cmpl %edx, %eax
    jle .LvalidSequenceh1k
    movl %eax, %edx
.LvalidSequenceh1k:
    movl %edx, (%rbp,%r9,4)
    jmp .LvalidSequenceh1
.LvalidSequenceh1d:
    leaq sq2(%rip), %r15
    xorl %r8d, %r8d
    xorl %r9d, %r9d
    xorl %r14d, %r14d
.LvalidSequencegl:
    cmpq %r13, %r8
    jge .LvalidSequencegd
    movq %r13, %r10
    subq %r8, %r10
    decq %r10
    movq %r9, %r11
    movl $-1, 40(%rsp)
.LvalidSequencef2:
    cmpq %r12, %r11
    jge .LvalidSequencef2d
    movq (%rsp), %rdi
    movq 8(%rsp), %rdx
    testl %r14d, %r14d
    jnz .LvalidSequenceused
    movb (%rdi,%r11,1), %al
    cmpb (%rdx,%r8,1), %al
    jne .LvalidSequencew1
    leaq 1(%r11), %rax
    cmpl %r10d, (%rbp,%rax,4)
    jl .LvalidSequencew1
    movl %r11d, 40(%rsp)
    jmp .LvalidSequencef2d
.LvalidSequencew1:
    leaq 1(%r11), %rax
    cmpl %r10d, (%rbx,%rax,4)
    jl .LvalidSequencew2
    movl %r11d, 40(%rsp)
    movl $1, %r14d
    jmp .LvalidSequencef2d
.LvalidSequenceused:
    movb (%rdi,%r11,1), %al
    cmpb (%rdx,%r8,1), %al
    jne .LvalidSequencew2
    leaq 1(%r11), %rax
    cmpl %r10d, (%rbx,%rax,4)
    jl .LvalidSequencew2
    movl %r11d, 40(%rsp)
    jmp .LvalidSequencef2d
.LvalidSequencew2:
    incq %r11
    jmp .LvalidSequencef2
.LvalidSequencef2d:
    movl 40(%rsp), %eax
    cmpl $-1, %eax
    je .LvalidSequencefail
    movslq %r8d, %rdx
    movl %eax, (%r15,%rdx,4)
    movslq %eax, %r9
    incq %r9
    incq %r8
    jmp .LvalidSequencegl
.LvalidSequencegd:
    movq 16(%rsp), %rax
    movl %r13d, (%rax)
    movq %r15, %rax
    jmp .LvalidSequencefin
.LvalidSequencefail:
    movq 16(%rsp), %rax
    movl $0, (%rax)
    movq %r15, %rax
.LvalidSequencefin:
    addq $64, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

