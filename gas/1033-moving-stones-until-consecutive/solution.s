# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1033. Moving Stones Until Consecutive
    # int* numMovesStones(int a, int b, int c, int* returnSize)
    #
    # 排序成 x<y<z。最小步数：三颗已连续为 0；任一间隔 ≤ 2 可一步到位，否则 2。
    # 最大步数：z-x-2（每次只挪一颗到相邻空位）。
    .text
    .globl numMovesStones
numMovesStones:
    pushq %rbx
    pushq %r12
    subq $8, %rsp
    movq %rcx, (%rsp)
    movl %edi, %r8d
    movl %esi, %r9d
    movl %edx, %r10d
    cmpl %r9d, %r8d
    jle .LnumMovesStoness1
    xchgl %r9d, %r8d
.LnumMovesStoness1:
    cmpl %r10d, %r9d
    jle .LnumMovesStoness2
    xchgl %r10d, %r9d
.LnumMovesStoness2:
    cmpl %r9d, %r8d
    jle .LnumMovesStoness3
    xchgl %r9d, %r8d
.LnumMovesStoness3:
    movl %r9d, %eax
    subl %r8d, %eax
    movl %r10d, %edx
    subl %r9d, %edx
    cmpl $1, %eax
    jne .LnumMovesStonesnz
    cmpl $1, %edx
    jne .LnumMovesStonesnz
    xorl %ebx, %ebx
    xorl %r12d, %r12d
    jmp .LnumMovesStonesalloc
.LnumMovesStonesnz:
    movl $2, %ebx
    cmpl $2, %eax
    jle .LnumMovesStonesone
    cmpl $2, %edx
    jg .LnumMovesStonesmx
.LnumMovesStonesone:
    movl $1, %ebx
.LnumMovesStonesmx:
    movl %r10d, %r12d
    subl %r8d, %r12d
    subl $2, %r12d
.LnumMovesStonesalloc:
    movl $8, %edi
    call malloc@PLT
    movl %ebx, (%rax)
    movl %r12d, 4(%rax)
    movq (%rsp), %rcx
    movl $2, (%rcx)
    addq $8, %rsp
    popq %r12
    popq %rbx
    ret
    .section .note.GNU-stack,"",@progbits

