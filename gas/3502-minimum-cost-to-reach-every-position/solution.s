# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3502. Minimum Cost to Reach Every Position
    # int *minCosts(int *cost, int costSize, int *returnSize)
    # 对每个位置输出从起点到该位置的最小花费，即前缀最小值。
    #
    # System V AMD64 ABI: rdi = cost, esi = costSize, rdx = returnSize
    .bss
    .balign 4
min_costs_result:
    .zero 512 * 4
    .text
    .globl minCosts
minCosts:
    leaq min_costs_result(%rip), %r8
    movl %esi, (%rdx)  # *returnSize = costSize
    xorl %ecx, %ecx  # i = 0
    movl $2147483647, %eax  # running minimum
.LminCostsloop:
    cmpl %esi, %ecx
    jge .LminCostsdone
    movl (%rdi,%rcx,4), %r9d
    cmpl %eax, %r9d
    jge .LminCostsstore
    movl %r9d, %eax
.LminCostsstore:
    movl %eax, (%r8,%rcx,4)
    incl %ecx
    jmp .LminCostsloop
.LminCostsdone:
    movq %r8, %rax
    ret
    .section .note.GNU-stack,"",@progbits

