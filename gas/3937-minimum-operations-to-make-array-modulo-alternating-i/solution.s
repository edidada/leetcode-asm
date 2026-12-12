# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3937. Minimum Operations to Make Array Modulo Alternating I
    # int minOperations(int *nums, int numsSize, int k)
    # 对每个目标余数 t 预先算好「偶数下标 / 奇数下标」的总调整代价，
    # 再枚举 x != y 取最小代价和。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k
    .bss
    .balign 8
mo_even:
    .zero 1005 * 4
mo_odd:
    .zero 1005 * 4
    .text
    .globl minOperations
minOperations:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # nums
    movl %esi, %r13d  # n
    movl %edx, %r14d  # k
    leaq mo_even(%rip), %rbx
    leaq mo_odd(%rip), %r15
    xorl %ecx, %ecx
.LminOperationsclear:
    cmpl %r14d, %ecx
    jge .LminOperationsstart
    movslq %ecx, %rax
    movl $0, (%rbx,%rax,4)
    movl $0, (%r15,%rax,4)
    incl %ecx
    jmp .LminOperationsclear
.LminOperationsstart:
    xorl %ecx, %ecx
.LminOperationseach:
    cmpl %r13d, %ecx
    jge .LminOperationspick
    movl (%r12,%rcx,4), %eax
    xorl %edx, %edx
    divl %r14d  # edx = 余数
    movl %edx, %r8d
    xorl %r9d, %r9d  # 目标余数 t
.LminOperationsinner:
    cmpl %r14d, %r9d
    jge .LminOperationsnexti
    movl %r9d, %r10d
    subl %r8d, %r10d  # t - r
    jns .LminOperationspos
    addl %r14d, %r10d
.LminOperationspos:
    movl %r14d, %r11d
    subl %r10d, %r11d  # k - d
    cmpl %r10d, %r11d
    jge .LminOperationsuse
    movl %r11d, %r10d
.LminOperationsuse:
    testl $1, %ecx
    jnz .LminOperationsodd
    movslq %r9d, %rax
    addl %r10d, (%rbx,%rax,4)
    jmp .LminOperationsbump
.LminOperationsodd:
    movslq %r9d, %rax
    addl %r10d, (%r15,%rax,4)
.LminOperationsbump:
    incl %r9d
    jmp .LminOperationsinner
.LminOperationsnexti:
    incl %ecx
    jmp .LminOperationseach
.LminOperationspick:
    movl $2147483647, %r8d  # 最优代价
    xorl %ecx, %ecx  # x
.LminOperationsouter:
    cmpl %r14d, %ecx
    jge .LminOperationsdone
    xorl %r9d, %r9d  # y
.LminOperationsinnerc:
    cmpl %r14d, %r9d
    jge .LminOperationsnextx
    cmpl %ecx, %r9d
    je .LminOperationsskipy
    movslq %ecx, %rax
    movl (%rbx,%rax,4), %r10d
    movslq %r9d, %rax
    addl (%r15,%rax,4), %r10d
    cmpl %r8d, %r10d
    jge .LminOperationsskipy
    movl %r10d, %r8d
.LminOperationsskipy:
    incl %r9d
    jmp .LminOperationsinnerc
.LminOperationsnextx:
    incl %ecx
    jmp .LminOperationsouter
.LminOperationsdone:
    movl %r8d, %eax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

