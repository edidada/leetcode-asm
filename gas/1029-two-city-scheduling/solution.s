# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1029. Two City Scheduling
    # int twoCitySchedCost(int** costs, int costsSize, int* costsColSize)
    #
    # 先假设全部去 B，再挑 n/2 个人改去 A，改动的收益是 costB-costA，
    # 按该收益从大到小取前 n/2 个。这里用下标插入排序实现。
    .bss
    .balign 4
tcs_idx:
    .zero 256 * 4
    .text
    .globl twoCitySchedCost
twoCitySchedCost:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movl %esi, %r13d
    shrl $1, %r13d
    leaq tcs_idx(%rip), %rdi
    xorl %ecx, %ecx
.LtwoCitySchedCostini:
    cmpl %r12d, %ecx
    jge .LtwoCitySchedCostinid
    movl %ecx, (%rdi,%rcx,4)
    incl %ecx
    jmp .LtwoCitySchedCostini
.LtwoCitySchedCostinid:
    movl $1, %r14d
.LtwoCitySchedCostis:
    cmpl %r12d, %r14d
    jge .LtwoCitySchedCostisd
    movl (%rdi,%r14,4), %eax
    movslq %eax, %r8
    movq (%rbx,%r8,8), %r9
    movl (%r9), %r10d
    subl 4(%r9), %r10d
    movl %r14d, %ecx
    decl %ecx
.LtwoCitySchedCostsi:
    testl %ecx, %ecx
    js .LtwoCitySchedCostsip
    movl (%rdi,%rcx,4), %edx
    movslq %edx, %r11
    movq (%rbx,%r11,8), %r9
    movl (%r9), %r15d
    subl 4(%r9), %r15d
    cmpl %r10d, %r15d
    jle .LtwoCitySchedCostsip
    movl %edx, 4(%rdi,%rcx,4)
    decl %ecx
    jmp .LtwoCitySchedCostsi
.LtwoCitySchedCostsip:
    incl %ecx
    movl %eax, (%rdi,%rcx,4)
    incl %r14d
    jmp .LtwoCitySchedCostis
.LtwoCitySchedCostisd:
    xorl %r14d, %r14d
    xorl %ecx, %ecx
.LtwoCitySchedCostsum:
    cmpl %r12d, %ecx
    jge .LtwoCitySchedCostsumd
    movl (%rdi,%rcx,4), %eax
    movslq %eax, %rax
    movq (%rbx,%rax,8), %r9
    cmpl %r13d, %ecx
    jl .LtwoCitySchedCostca
    addl 4(%r9), %r14d
    jmp .LtwoCitySchedCostsn
.LtwoCitySchedCostca:
    addl (%r9), %r14d
.LtwoCitySchedCostsn:
    incl %ecx
    jmp .LtwoCitySchedCostsum
.LtwoCitySchedCostsumd:
    movl %r14d, %eax
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

