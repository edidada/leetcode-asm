# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2225. Find Players With Zero or One Losses
    # int **findWinners(int **matches, int matchesSize, int *matchesColSize,
    #                   int *returnSize, int **returnColumnSizes)
    # 用三个计数数组记录胜场、负场、是否出场，再按编号顺序收集。
    #
    # System V AMD64 ABI: rdi = matches, esi = size, rdx = colSize,
    #                     rcx = returnSize, r8 = returnColumnSizes
    .equ PMAX, 100001
    .bss
    .balign 4
fw_wins:
    .zero 100001 * 4
fw_losses:
    .zero 100001 * 4
fw_played:
    .zero 100001 * 4
fw_v1:
    .zero 100001 * 4
fw_v2:
    .zero 100001 * 4
fw_cols:
    .zero 100001 * 4
    .balign 8
fw_ptrs:
    .zero 100001 * 8
    .text
    .globl findWinners
findWinners:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %r12  # matches
    movl %esi, %r13d  # n
    movq %rcx, %r14  # returnSize
    movq %r8, %r15  # returnColumnSizes
    leaq fw_wins(%rip), %rdi
    xorl %eax, %eax
    movl $100001, %ecx
    rep stosl
    leaq fw_losses(%rip), %rdi
    movl $100001, %ecx
    rep stosl
    leaq fw_played(%rip), %rdi
    movl $100001, %ecx
    rep stosl
    xorl %ecx, %ecx
.LfindWinnersio:
    cmpl %r13d, %ecx
    jge .LfindWinnersgroup
    movslq %ecx, %rax
    movq (%r12,%rax,8), %rdx
    movl (%rdx), %r8d
    movl 4(%rdx), %r9d
    leaq fw_wins(%rip), %rdi
    incl (%rdi,%r8,4)
    leaq fw_losses(%rip), %rdi
    incl (%rdi,%r9,4)
    leaq fw_played(%rip), %rdi
    movl $1, (%rdi,%r8,4)
    movl $1, (%rdi,%r9,4)
    incl %ecx
    jmp .LfindWinnersio
.LfindWinnersgroup:
    xorl %ebx, %ebx  # 选手编号
    xorl %ebp, %ebp  # 零负场人数
    xorl %r10d, %r10d  # 一负场人数
.LfindWinnersg:
    cmpl $100001, %ebx
    jge .LfindWinnersfin
    leaq fw_played(%rip), %rdi
    cmpl $0, (%rdi,%rbx,4)
    je .LfindWinnersgn
    leaq fw_losses(%rip), %rdi
    movl (%rdi,%rbx,4), %eax
    testl %eax, %eax
    jz .LfindWinnersg1
    cmpl $1, %eax
    jne .LfindWinnersgn
    leaq fw_v2(%rip), %rdi
    movl %ebx, (%rdi,%r10,4)
    incl %r10d
    jmp .LfindWinnersgn
.LfindWinnersg1:
    leaq fw_v1(%rip), %rdi
    movl %ebx, (%rdi,%rbp,4)
    incl %ebp
.LfindWinnersgn:
    incl %ebx
    jmp .LfindWinnersg
.LfindWinnersfin:
    leaq fw_ptrs(%rip), %rsi
    leaq fw_v1(%rip), %rax
    movq %rax, (%rsi)
    leaq fw_v2(%rip), %rax
    movq %rax, 8(%rsi)
.LfindWinnerscols:
    movl $2, (%r14)
    leaq fw_cols(%rip), %rdi
    movl %ebp, (%rdi)  # 第一组人数
    movl %r10d, 4(%rdi)  # 第二组人数
.LfindWinnersret:
    leaq fw_cols(%rip), %rax
    movq %rax, (%r15)
    leaq fw_ptrs(%rip), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

