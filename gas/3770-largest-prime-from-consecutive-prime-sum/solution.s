# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3770. Largest Prime from Consecutive Prime Sum
    # int largestPrime(int n)
    # 埃氏筛出 [0, n] 的素数，再从 2 起累加连续素数和，
    # 只要累加和本身也是素数就更新答案，和超过 n 就停止。
    #
    # System V AMD64 ABI: edi = n
    .bss
    .balign 8
sieve:
    .zero 500005 * 1
    .text
    .globl largestPrime
largestPrime:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # n
    leaq sieve(%rip), %r13
    xorl %eax, %eax
.LlargestPrimeclear:
    cmpl %r12d, %eax
    jg .LlargestPrimeclear_done
    movb $1, (%r13,%rax,1)
    incl %eax
    jmp .LlargestPrimeclear
.LlargestPrimeclear_done:
    movb $0, (%r13)
    cmpl $1, %r12d
    jl .LlargestPrimezero
    movb $0, 1(%r13)
    movl $2, %ecx
.LlargestPrimemark:
    movl %ecx, %eax
    imull %ecx, %eax
    cmpl %r12d, %eax
    jg .LlargestPrimesum_prep
    movslq %eax, %rdx
    cmpb $0, (%r13,%rdx,1)
    je .LlargestPrimemark_next
.LlargestPrimestep:
    cmpl %r12d, %edx
    jg .LlargestPrimemark_next
    movb $0, (%r13,%rdx,1)
    addl %ecx, %edx
    jmp .LlargestPrimestep
.LlargestPrimemark_next:
    incl %ecx
    jmp .LlargestPrimemark
.LlargestPrimesum_prep:
    xorl %r14d, %r14d  # 连续素数和
    xorl %r15d, %r15d  # 答案
    movl $2, %ecx
.LlargestPrimecsum:
    cmpl %r12d, %ecx
    jg .LlargestPrimefin
    movslq %ecx, %rdx
    cmpb $0, (%r13,%rdx,1)
    je .LlargestPrimecnext
    addl %ecx, %r14d
    cmpl %r12d, %r14d
    jg .LlargestPrimefin
    movslq %r14d, %rdx
    cmpb $0, (%r13,%rdx,1)
    je .LlargestPrimecnext
    movl %r14d, %r15d
.LlargestPrimecnext:
    incl %ecx
    jmp .LlargestPrimecsum
.LlargestPrimefin:
    movl %r15d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
.LlargestPrimezero:
    xorl %eax, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

