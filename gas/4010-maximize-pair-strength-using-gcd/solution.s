# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4010. Maximize Pair Strength Using GCD
    # long long maxPairStrength(int *nums, int numsSize)
    # 强度 = (a*b) / gcd(a,b)^2 = (a/g) * (b/g)，枚举所有点对取最大。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl maxPairStrength
maxPairStrength:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    xorq %r14, %r14  # 当前最大
    xorl %ecx, %ecx  # i
.LmaxPairStrengthouter:
    cmpl %r13d, %ecx
    jge .LmaxPairStrengthdone
    leal 1(%rcx), %r15d  # j
.LmaxPairStrengthinner:
    cmpl %r13d, %r15d
    jge .LmaxPairStrengthouternext
    movslq %ecx, %rax
    movl (%r12,%rax,4), %r8d  # a
    movslq %r15d, %rax
    movl (%r12,%rax,4), %r9d  # b
    movl %r8d, %ebx  # gcd 工作寄存器
    movl %r9d, %r11d
.LmaxPairStrengthgcd:
    testl %r11d, %r11d
    jz .LmaxPairStrengthfin
    movl %ebx, %eax
    xorl %edx, %edx
    divl %r11d
    movl %r11d, %ebx
    movl %edx, %r11d
    jmp .LmaxPairStrengthgcd
.LmaxPairStrengthfin:
    movl %r8d, %eax
    xorl %edx, %edx
    divl %ebx
    movl %eax, %r8d  # a / g
    movl %r9d, %eax
    xorl %edx, %edx
    divl %ebx
    movl %eax, %r9d  # b / g
    movl %r8d, %eax
    imulq %r9, %rax
    cmpq %r14, %rax
    jle .LmaxPairStrengthnext
    movq %rax, %r14
.LmaxPairStrengthnext:
    incl %r15d
    jmp .LmaxPairStrengthinner
.LmaxPairStrengthouternext:
    incl %ecx
    jmp .LmaxPairStrengthouter
.LmaxPairStrengthdone:
    movq %r14, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

