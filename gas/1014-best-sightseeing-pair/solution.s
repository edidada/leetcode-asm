# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1014. Best Sightseeing Pair
    # int maxScoreSightseeingPair(int* values, int valuesSize)
    #
    # 枚举右端点 j，维护左侧最大的 values[i]+i，答案取 best + values[j] - j。
    .text
    .globl maxScoreSightseeingPair
maxScoreSightseeingPair:
    xorl %eax, %eax
    movl (%rdi), %r8d
    movl $1, %ecx
.LmaxScoreSightseeingPairl:
    cmpl %esi, %ecx
    jge .LmaxScoreSightseeingPaird
    movslq %ecx, %rdx
    movl (%rdi,%rdx,4), %r9d
    movl %r8d, %r10d
    addl %r9d, %r10d
    subl %ecx, %r10d
    cmpl %eax, %r10d
    jle .LmaxScoreSightseeingPairnb
    movl %r10d, %eax
.LmaxScoreSightseeingPairnb:
    movl %r9d, %r10d
    addl %ecx, %r10d
    cmpl %r8d, %r10d
    jle .LmaxScoreSightseeingPairnx
    movl %r10d, %r8d
.LmaxScoreSightseeingPairnx:
    incl %ecx
    jmp .LmaxScoreSightseeingPairl
.LmaxScoreSightseeingPaird:
    ret
    .section .note.GNU-stack,"",@progbits

