# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3741. Minimum Distance Between Three Equal Elements II
    # int minimumDistance(int* nums, int numsSize)
    #
    .bss
    .balign 4
l1a:
    .zero 100005 * 4
l2a:
    .zero 100005 * 4
    .text
    .globl minimumDistance
minimumDistance:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r15
    leaq l1a(%rip), %rdi
    movl $50002, %ecx
    movl $-1, %eax
    rep stosl
    leaq l2a(%rip), %rdi
    movl $50002, %ecx
    movl $-1, %eax
    rep stosl
    leaq l1a(%rip), %r12
    leaq l2a(%rip), %r13
    movq $9223372036854775807, %r14
    xorl %ebx, %ebx
.LminimumDistancel:
    cmpl %esi, %ebx
    jge .LminimumDistanceld
    movslq %ebx, %rax
    movl (%r15,%rax,4), %eax
    movslq %eax, %rax
    movl (%r13,%rax,4), %ecx
    cmpl $-1, %ecx
    je .LminimumDistancenw
    movl %ebx, %edx
    subl %ecx, %edx
    addl %edx, %edx
    movslq %edx, %rdx
    cmpq %r14, %rdx
    jge .LminimumDistancenw
    movq %rdx, %r14
.LminimumDistancenw:
    movl (%r12,%rax,4), %ecx
    movl %ecx, (%r13,%rax,4)
    movl %ebx, (%r12,%rax,4)
    incl %ebx
    jmp .LminimumDistancel
.LminimumDistanceld:
    movabsq $9223372036854775807, %rax
    cmpq %rax, %r14
    jne .LminimumDistancefin
    movl $-1, %eax
    jmp .LminimumDistanceret
.LminimumDistancefin:
    movl %r14d, %eax
.LminimumDistanceret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

