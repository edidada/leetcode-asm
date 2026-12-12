# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1217. Minimum Cost to Move Chips to The Same Position
    # int minCostToMoveChips(int* position, int positionSize)
    #
    # 移动 2 格免费、移动 1 格花 1。所以奇偶内部可任意免费聚合，
    # 答案 = min(奇数个数, 偶数个数)。
    .text
    .globl minCostToMoveChips
minCostToMoveChips:
    xorl %eax, %eax  # 偶数计数
    xorl %ecx, %ecx  # 奇数计数
    xorl %edx, %edx
.LminCostToMoveChipsl:
    cmpl %esi, %edx
    jge .LminCostToMoveChipsd
    movslq %edx, %r8
    movl (%rdi,%r8,4), %r8d
    testl $1, %r8d
    jnz .LminCostToMoveChipsodd
    incl %eax
    jmp .LminCostToMoveChipsn
.LminCostToMoveChipsodd:
    incl %ecx
.LminCostToMoveChipsn:
    incl %edx
    jmp .LminCostToMoveChipsl
.LminCostToMoveChipsd:
    cmpl %ecx, %eax
    jle .LminCostToMoveChipsret
    movl %ecx, %eax
.LminCostToMoveChipsret:
    ret
    .section .note.GNU-stack,"",@progbits

