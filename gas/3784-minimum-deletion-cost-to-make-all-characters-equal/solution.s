# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3784. Minimum Deletion Cost to Make All Characters Equal
    # long long minCost(char *s, int *cost, int costSize)
    # 保留某一种字符、删掉其余；答案 = 总代价 - 各字符代价之和的最大值。
    #
    # System V AMD64 ABI: rdi = s, rsi = cost, edx = costSize
    .bss
    .balign 8
char_cost:
    .zero 26 * 8
    .text
    .globl minCost
minCost:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # s
    movq %rsi, %r13  # cost
    movl %edx, %r14d  # n
    leaq char_cost(%rip), %r15
    xorl %ecx, %ecx
.LminCostclr:
    cmpl $26, %ecx
    jge .LminCostsum_prep
    movq $0, (%r15,%rcx,8)
    incl %ecx
    jmp .LminCostclr
.LminCostsum_prep:
    xorq %r8, %r8  # 总代价
    xorl %ecx, %ecx
.LminCostsum:
    cmpl %r14d, %ecx
    jge .LminCostbest_prep
    movslq (%r13,%rcx,4), %rax
    addq %rax, %r8
    movzbl (%r12,%rcx,1), %edx
    subl $97, %edx
    movslq %edx, %rdx
    addq %rax, (%r15,%rdx,8)
    incl %ecx
    jmp .LminCostsum
.LminCostbest_prep:
    xorq %r9, %r9  # 最大分组代价
    xorl %ecx, %ecx
.LminCostbest:
    cmpl $26, %ecx
    jge .LminCostfin
    movq (%r15,%rcx,8), %rax
    cmpq %r9, %rax
    jle .LminCostbnext
    movq %rax, %r9
.LminCostbnext:
    incl %ecx
    jmp .LminCostbest
.LminCostfin:
    movq %r8, %rax
    subq %r9, %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

