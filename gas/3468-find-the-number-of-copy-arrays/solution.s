# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3468. Find the Number of Copy Arrays
    # int countArrays(int *original, int originalSize, int **bounds,
    #                 int boundsSize, int *boundsColSize)
    # copy[i] = copy[0] + original[i] - original[0], so every bound restricts
    # copy[0] to an interval.  Intersect all intervals and count the integers.
    #
    # System V AMD64 ABI: rdi = original, esi = n, rdx = bounds,
    #                      ecx = boundsSize, r8 = boundsColSize
    .text
    .globl countArrays
countArrays:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movslq (%rdi), %r10  # original[0]
    movq $-4000000000000000000, %r11  # L
    movq $4000000000000000000, %r12  # R
    xorl %ebx, %ebx  # i
.LcountArraysloop:
    cmpl %esi, %ebx
    jge .LcountArraysfinish
    movslq (%rdi,%rbx,4), %rax
    subq %r10, %rax  # diff = original[i] - original[0]
    movq (%rdx,%rbx,8), %r9
    movslq (%r9), %r13  # u
    subq %rax, %r13  # u - diff
    cmpq %r11, %r13
    cmovgq %r13, %r11
    movslq 4(%r9), %r13  # v
    subq %rax, %r13  # v - diff
    cmpq %r12, %r13
    cmovlq %r13, %r12
    incl %ebx
    jmp .LcountArraysloop
.LcountArraysfinish:
    xorl %eax, %eax
    cmpq %r11, %r12
    jl .LcountArraysout
    movq %r12, %rax
    subq %r11, %rax
    incq %rax
    # the number of valid arrays fits in 32 bits
    movl %eax, %eax
.LcountArraysout:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

