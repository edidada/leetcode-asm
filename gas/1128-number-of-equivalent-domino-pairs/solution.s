# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1128. Number of Equivalent Domino Pairs
    # int numEquivDominoPairs(int **dominoes, int dominoesSize, int *dominoesColSize)
    # 把每块多米诺规范化成 (小数, 大数)，用 10*小+大 作为键计数，答案累加已有的同键数量。
    #
    # System V AMD64 ABI: rdi = dominoes, esi = n, rdx = colSize
    .bss
    .balign 4
dp_cnt:
    .zero 100 * 4
    .text
    .globl numEquivDominoPairs
numEquivDominoPairs:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12
    movl %esi, %r13d
    leaq dp_cnt(%rip), %rdi
    xorl %eax, %eax
    movl $100, %ecx
    rep stosl
    xorl %r8d, %r8d  # i
    xorl %eax, %eax  # 答案
.LnumEquivDominoPairsloop:
    cmpl %r13d, %r8d
    jge .LnumEquivDominoPairsdone
    movslq %r8d, %rdx
    movq (%r12,%rdx,8), %rdx
    movl (%rdx), %ecx  # a
    movl 4(%rdx), %edx  # b
    movl %ecx, %esi
    cmpl %edx, %ecx
    jle .LnumEquivDominoPairsordered
    movl %edx, %esi
    movl %ecx, %edx
.LnumEquivDominoPairsordered:
    imull $10, %esi
    addl %edx, %esi  # key = lo*10 + hi
    leaq dp_cnt(%rip), %rdi
    movl (%rdi,%rsi,4), %ecx
    addl %ecx, %eax
    incl (%rdi,%rsi,4)
    incl %r8d
    jmp .LnumEquivDominoPairsloop
.LnumEquivDominoPairsdone:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

