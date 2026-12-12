# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3896. Minimum Operations to Transform Array into Alternating Prime
    # int minOperations(int *nums, int numsSize)
    # 偶数下标必须变成质数，奇数下标必须变成非质数；只能加 1，所以取最近的目标值。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    # is_prime(edi) -> eax = 1/0，只动 eax/ecx/edx
is_prime:
    cmpl $2, %edi
    jl .Lis_primeno
    je .Lis_primeyes
    testl $1, %edi
    jz .Lis_primeno
    movl $3, %ecx
.Lis_primetry:
    movl %ecx, %eax
    imull %ecx, %eax
    cmpl %edi, %eax
    jg .Lis_primeyes
    movl %edi, %eax
    xorl %edx, %edx
    divl %ecx
    testl %edx, %edx
    jz .Lis_primeno
    addl $2, %ecx
    jmp .Lis_primetry
.Lis_primeyes:
    movl $1, %eax
    ret
.Lis_primeno:
    xorl %eax, %eax
    ret
    .globl minOperations
minOperations:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r13  # nums
    xorl %r15d, %r15d  # 答案
    xorl %r14d, %r14d  # 下标
.LminOperationsloop:
    cmpl %esi, %r14d
    jge .LminOperationsdone
    movl (%r13,%r14,4), %r12d  # 原值
    movl %r12d, %edi
    pushq %rsi
    call is_prime
    popq %rsi
    testl %eax, %eax
    setnz %bl  # bl = 原本是质数
    testl $1, %r14d
    jnz .LminOperationsodd
    testb %bl, %bl
    jnz .LminOperationsnext
    movl %r12d, %ebx
.LminOperationspfind:
    incl %ebx
    movl %ebx, %edi
    pushq %rsi
    call is_prime
    popq %rsi
    testl %eax, %eax
    jz .LminOperationspfind
    movl %ebx, %eax
    subl %r12d, %eax
    addl %eax, %r15d
    jmp .LminOperationsnext
.LminOperationsodd:
    testb %bl, %bl
    jz .LminOperationsnext
    movl %r12d, %edi
    incl %edi
    pushq %rsi
    call is_prime
    popq %rsi
    testl %eax, %eax
    jz .LminOperationsone
    addl $2, %r15d  # 2 -> 4
    jmp .LminOperationsnext
.LminOperationsone:
    incl %r15d
.LminOperationsnext:
    incl %r14d
    jmp .LminOperationsloop
.LminOperationsdone:
    movl %r15d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

