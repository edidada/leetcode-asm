# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3725. Count Ways to Choose Coprime Integers from Rows
    # int countCoprime(int** mat, int matSize, int* matColSize)
    #
    .bss
    .balign 4
mu5:
    .zero 202 * 4
    .text
    .globl countCoprime
countCoprime:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    movl %esi, %r13d
    movq %rdx, %r14
    movl $1, mu5+4(%rip)
    movl $2, %ecx
.LcountCoprimemu:
    cmpl $150, %ecx
    jg .LcountCoprimemud
    movl %ecx, %r8d
    movl $2, %r9d
    xorl %r10d, %r10d
.LcountCoprimefac:
    cmpl $1, %r8d
    jle .LcountCoprimefacd
    movl %r8d, %eax
    xorl %edx, %edx
    divl %r9d
    testl %edx, %edx
    jnz .LcountCoprimenextd
    movl %eax, %r8d
    incl %r10d
    movl %r8d, %eax
    xorl %edx, %edx
    divl %r9d
    testl %edx, %edx
    jz .LcountCoprimezero
    jmp .LcountCoprimefac
.LcountCoprimenextd:
    incl %r9d
    jmp .LcountCoprimefac
.LcountCoprimefacd:
    movl $1, %eax
    testl $1, %r10d
    jz .LcountCoprimestore
    movl $-1, %eax
.LcountCoprimestore:
    movslq %ecx, %rdx
    leaq mu5(%rip), %rsi
    movl %eax, (%rsi,%rdx,4)
.LcountCoprimenexti:
    incl %ecx
    jmp .LcountCoprimemu
.LcountCoprimezero:
    movslq %ecx, %rdx
    leaq mu5(%rip), %rsi
    movl $0, (%rsi,%rdx,4)
    jmp .LcountCoprimenexti
.LcountCoprimemud:
    xorq %r15, %r15
    movl $1, %ecx
.LcountCoprimedl:
    cmpl $150, %ecx
    jg .LcountCoprimedld
    leaq mu5(%rip), %rsi
    movslq %ecx, %rdx
    movl (%rsi,%rdx,4), %r8d
    testl %r8d, %r8d
    jz .LcountCoprimedn
    movq $1, %rbx
    xorl %ebp, %ebp
.LcountCoprimerow:
    cmpl %r13d, %ebp
    jge .LcountCoprimerowd
    movslq %ebp, %rax
    movq (%r12,%rax,8), %rsi
    movslq %ebp, %rax
    movl (%r14,%rax,4), %r9d
    xorl %r10d, %r10d
    xorl %r11d, %r11d
.LcountCoprimecol:
    cmpl %r9d, %r10d
    jge .LcountCoprimecold
    movslq %r10d, %rax
    movl (%rsi,%rax,4), %eax
    xorl %edx, %edx
    divl %ecx
    testl %edx, %edx
    jnz .LcountCoprimecn
    incl %r11d
.LcountCoprimecn:
    incl %r10d
    jmp .LcountCoprimecol
.LcountCoprimecold:
    imulq %r11, %rbx
    movq %rbx, %rax
    cqo 
    movq $1000000007, %rdi
    idivq %rdi
    movq %rdx, %rbx
    incl %ebp
    jmp .LcountCoprimerow
.LcountCoprimerowd:
    testl %r8d, %r8d
    js .LcountCoprimeneg
    addq %rbx, %r15
    jmp .LcountCoprimedn
.LcountCoprimeneg:
    subq %rbx, %r15
.LcountCoprimedn:
    movq %r15, %rax
    cqo 
    movq $1000000007, %rdi
    idivq %rdi
    movq %rdx, %r15
    incl %ecx
    jmp .LcountCoprimedl
.LcountCoprimedld:
    movq %r15, %rax
    testq %rax, %rax
    jge .LcountCoprimefin
    addq $1000000007, %rax
.LcountCoprimefin:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

