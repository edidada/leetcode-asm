# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3719. Longest Balanced Subarray I
    # int longestBalanced(int* nums, int numsSize)
    #
    .bss
    .balign 4
ls9:
    .zero 100005 * 4
    .text
    .globl longestBalanced
longestBalanced:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %esi, %r12d
    movq %rdi, %r13
    leaq ls9(%rip), %rdi
    movl $100005, %ecx
    xorl %eax, %eax
    rep stosl
    xorl %r8d, %r8d
    xorl %r9d, %r9d
.LlongestBalancedol:
    cmpl %r12d, %r8d
    jge .LlongestBalancedod
    movl %r8d, %r11d
    incl %r11d
    movl %r8d, %ebx
    xorl %r10d, %r10d
    xorl %ebp, %ebp
.LlongestBalancedir:
    cmpl %r12d, %ebx
    jge .LlongestBalancednol
    movslq %ebx, %rax
    movl (%r13,%rax,4), %eax
    leaq ls9(%rip), %rsi
    movslq %eax, %rdx
    cmpl %r11d, (%rsi,%rdx,4)
    je .LlongestBalancedseen
    movl %r11d, (%rsi,%rdx,4)
    testl $1, %eax
    jnz .LlongestBalancedodd
    incl %r10d
    jmp .LlongestBalancedseen
.LlongestBalancedodd:
    incl %ebp
.LlongestBalancedseen:
    cmpl %ebp, %r10d
    jne .LlongestBalancednxt
    movl %ebx, %eax
    subl %r8d, %eax
    incl %eax
    cmpl %r9d, %eax
    jle .LlongestBalancednxt
    movl %eax, %r9d
.LlongestBalancednxt:
    incl %ebx
    jmp .LlongestBalancedir
.LlongestBalancednol:
    incl %r8d
    jmp .LlongestBalancedol
.LlongestBalancedod:
    movl %r9d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

