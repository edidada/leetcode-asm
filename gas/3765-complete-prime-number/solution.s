# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3765. Complete Prime Number
    # bool completePrime(int num)
    # 检查所有前缀与所有后缀是否都是素数。
    #
    # System V AMD64 ABI: edi = num
    .bss
    .balign 4
cp_digits:
    .zero 12 * 4
    .text
    # 判断 edi 是否为素数，返回 eax = 0/1
is_prime:
    cmpl $2, %edi
    jl .Lis_primeno
    movl $2, %ecx
.Lis_primeloop:
    movl %ecx, %eax
    imull %ecx, %eax
    cmpl %edi, %eax
    jg .Lis_primeyes
    movl %edi, %eax
    xorl %edx, %edx
    divl %ecx
    testl %edx, %edx
    jz .Lis_primeno
    incl %ecx
    jmp .Lis_primeloop
.Lis_primeyes:
    movl $1, %eax
    ret
.Lis_primeno:
    xorl %eax, %eax
    ret
    .globl completePrime
completePrime:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edi, %r12d  # num
    leaq cp_digits(%rip), %r13
    movl %r12d, %eax
    xorl %r14d, %r14d  # 位数
.LcompletePrimeext:
    xorl %edx, %edx
    movl $10, %r8d
    divl %r8d
    movl %edx, (%r13,%r14,4)
    incl %r14d
    testl %eax, %eax
    jnz .LcompletePrimeext
    xorl %r15d, %r15d  # 已处理位数
    xorl %ebx, %ebx  # 累积前缀
.LcompletePrimeprefix:
    cmpl %r14d, %r15d
    jge .LcompletePrimesuffix_prep
    movl %r14d, %eax
    subl %r15d, %eax
    decl %eax
    cdqe 
    movl (%r13,%rax,4), %edx
    imull $10, %ebx, %ebx
    addl %edx, %ebx
    movl %ebx, %edi
    call is_prime
    testl %eax, %eax
    jz .LcompletePrimefalse
    incl %r15d
    jmp .LcompletePrimeprefix
.LcompletePrimesuffix_prep:
    movl $10, %ebx  # 10 的幂（num % 10 起）
    xorl %r15d, %r15d
.LcompletePrimesuffix:
    cmpl %r14d, %r15d
    jge .LcompletePrimetrue
    movl %r12d, %eax
    xorl %edx, %edx
    divl %ebx
    movl %edx, %edi
    call is_prime
    testl %eax, %eax
    jz .LcompletePrimefalse
    imull $10, %ebx, %ebx
    incl %r15d
    jmp .LcompletePrimesuffix
.LcompletePrimetrue:
    movl $1, %eax
    jmp .LcompletePrimeret
.LcompletePrimefalse:
    xorl %eax, %eax
.LcompletePrimeret:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

