# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2178. Maximum Split of Positive Even Integers
    # long long* maximumEvenSplit(long long finalSum, int* returnSize)
    #
    # 贪心：依次拿 2,4,6,...，只要「剩下 - 当前 > 当前」就继续，否则把剩余整块塞进最后一项。
    .bss
res78:
    .zero 100005 * 8
    .text
    .globl maximumEvenSplit
maximumEvenSplit:
    pushq %rbx
    pushq %r12
    movq %rdi, %r8  # 剩余
    testq $1, %r8
    jz .LmaximumEvenSpliteven
    movl $0, (%rsi)
    leaq res78(%rip), %rax
    popq %r12
    popq %rbx
    ret
.LmaximumEvenSpliteven:
    leaq res78(%rip), %rbx
    xorl %r12d, %r12d  # 个数
    movq $2, %r9  # 当前候选
.LmaximumEvenSplitloop:
    movq %r8, %rax
    subq %r9, %rax
    cmpq %r9, %rax
    jle .LmaximumEvenSplitlast
    movslq %r12d, %rcx
    movq %r9, (%rbx,%rcx,8)
    incl %r12d
    subq %r9, %r8
    addq $2, %r9
    jmp .LmaximumEvenSplitloop
.LmaximumEvenSplitlast:
    movslq %r12d, %rcx
    movq %r8, (%rbx,%rcx,8)
    incl %r12d
    movl %r12d, (%rsi)
    movq %rbx, %rax
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

