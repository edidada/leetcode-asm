# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3755. Find Maximum Balanced XOR Subarray Length
    # int maxBalancedSubarray(int* nums, int numsSize)
    #
    .bss
    .balign 8
h1x:
    .zero 262144 * 8
h2x:
    .zero 262144 * 8
hvx:
    .zero 262144 * 4
    .text
    .globl maxBalancedSubarray
maxBalancedSubarray:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    movl %esi, %r13d
    leaq h1x(%rip), %rdi
    movq $-1, %rax
    movl $262144, %ecx
    rep stosq
    # 前缀 p=0：(0, 0) 首次位置 0
    movq $0, h1x(%rip)
    movq $0, h2x(%rip)
    movl $0, hvx(%rip)
    xorq %r14, %r14
    xorl %ebx, %ebx
    xorl %ebp, %ebp
    xorl %r15d, %r15d
.LmaxBalancedSubarrayl:
    cmpl %r13d, %r15d
    jge .LmaxBalancedSubarrayld
    movslq %r15d, %rax
    movl (%r12,%rax,4), %eax
    xorl %eax, %r14d
    testl $1, %eax
    jnz .LmaxBalancedSubarrayodd
    incl %ebx
    jmp .LmaxBalancedSubarrayu
.LmaxBalancedSubarrayodd:
    decl %ebx
.LmaxBalancedSubarrayu:
    incl %r15d
    movslq %r14d, %rdi
    movslq %ebx, %rsi
    movq %rdi, %rax
    imulq $1000003, %rax, %rax
    movq %rsi, %rcx
    imulq $1000033, %rcx, %rcx
    addq %rcx, %rax
    andq $262143, %rax
.LmaxBalancedSubarraypr:
    leaq h1x(%rip), %r8
    movq (%r8,%rax,8), %rcx
    cmpq $-1, %rcx
    je .LmaxBalancedSubarrayins
    cmpq %rdi, %rcx
    jne .LmaxBalancedSubarraynx
    leaq h2x(%rip), %r9
    cmpq %rsi, (%r9,%rax,8)
    je .LmaxBalancedSubarrayhit
.LmaxBalancedSubarraynx:
    incq %rax
    andq $262143, %rax
    jmp .LmaxBalancedSubarraypr
.LmaxBalancedSubarrayins:
    movq %rdi, (%r8,%rax,8)
    leaq h2x(%rip), %r9
    movq %rsi, (%r9,%rax,8)
    leaq hvx(%rip), %r9
    movl %r15d, (%r9,%rax,4)
    jmp .LmaxBalancedSubarrayl
.LmaxBalancedSubarrayhit:
    leaq hvx(%rip), %r9
    movl %r15d, %edx
    subl (%r9,%rax,4), %edx
    cmpl %ebp, %edx
    jle .LmaxBalancedSubarrayl
    movl %edx, %ebp
    jmp .LmaxBalancedSubarrayl
.LmaxBalancedSubarrayld:
    movl %ebp, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

