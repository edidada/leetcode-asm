# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 914. X of a Kind in a Deck of Cards
    # bool hasGroupsSizeX(int* deck, int deckSize)
    #
    # 统计每个点数出现次数，求所有次数的 gcd，gcd >= 2 才可行。
    .equ MAXV, 1000
    .bss
    .balign 4
cnt:
    .zero 1000 * 4
    .text
    .globl hasGroupsSizeX
hasGroupsSizeX:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    leaq cnt(%rip), %rdi
    xorl %eax, %eax
    xorl %ecx, %ecx
.LhasGroupsSizeXclr:
    cmpl $1000, %ecx
    jge .LhasGroupsSizeXclrd
    movl $0, (%rdi,%rcx,4)
    incl %ecx
    jmp .LhasGroupsSizeXclr
.LhasGroupsSizeXclrd:
    xorl %ecx, %ecx
.LhasGroupsSizeXcnt:
    cmpl %r12d, %ecx
    jge .LhasGroupsSizeXcntd
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %edx
    movslq %edx, %rdx
    leaq cnt(%rip), %rdi
    incl (%rdi,%rdx,4)
    incl %ecx
    jmp .LhasGroupsSizeXcnt
.LhasGroupsSizeXcntd:
    xorl %r13d, %r13d  # gcd
    leaq cnt(%rip), %rdi
    xorl %ecx, %ecx
.LhasGroupsSizeXgcdl:
    cmpl $1000, %ecx
    jge .LhasGroupsSizeXgcdd
    movslq %ecx, %rax
    movl (%rdi,%rax,4), %r8d
    testl %r8d, %r8d
    jz .LhasGroupsSizeXgn
    movl %r13d, %eax
    movl %r8d, %r9d
.LhasGroupsSizeXgg:
    testl %r9d, %r9d
    jz .LhasGroupsSizeXggd
    xorl %edx, %edx
    divl %r9d
    movl %r9d, %eax
    movl %edx, %r9d
    jmp .LhasGroupsSizeXgg
.LhasGroupsSizeXggd:
    movl %eax, %r13d
.LhasGroupsSizeXgn:
    incl %ecx
    jmp .LhasGroupsSizeXgcdl
.LhasGroupsSizeXgcdd:
    xorl %eax, %eax
    cmpl $2, %r13d
    jl .LhasGroupsSizeXout
    movl $1, %eax
.LhasGroupsSizeXout:
    addq $8, %rsp
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

