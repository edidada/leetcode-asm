# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3918. Sum of Primes Between Number and Its Reverse
    # int sumOfPrimesInRange(int n)
    # 求 n 的十进制反转 r，取 [min(n,r), max(n,r)] 内所有质数之和。
    #
    # System V AMD64 ABI: edi = n
    .text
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
    .globl sumOfPrimesInRange
sumOfPrimesInRange:
    pushq %rbx
    pushq %r12
    pushq %r13
    movl %edi, %r12d  # 原数
    movl %edi, %eax
    xorl %r13d, %r13d  # 反转结果
.LsumOfPrimesInRangerev:
    xorl %edx, %edx
    movl $10, %ecx
    divl %ecx
    imull $10, %r13d, %r13d
    addl %edx, %r13d
    testl %eax, %eax
    jnz .LsumOfPrimesInRangerev
    movl %r12d, %r8d  # lo
    movl %r13d, %r9d  # hi
    cmpl %r9d, %r8d
    jle .LsumOfPrimesInRangeok
    movl %r13d, %r8d
    movl %r12d, %r9d
.LsumOfPrimesInRangeok:
    xorl %ebx, %ebx  # 和
.LsumOfPrimesInRangeloop:
    cmpl %r9d, %r8d
    jg .LsumOfPrimesInRangedone
    movl %r8d, %edi
    call is_prime
    testl %eax, %eax
    jz .LsumOfPrimesInRangenext
    addl %r8d, %ebx
.LsumOfPrimesInRangenext:
    incl %r8d
    jmp .LsumOfPrimesInRangeloop
.LsumOfPrimesInRangedone:
    movl %ebx, %eax
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

