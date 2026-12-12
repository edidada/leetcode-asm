# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 4092. Binary Digit Score
    # int calculateScore(int a, int b)
    # 分别统计二进制 1 的个数，按规则相乘或整除。
    #
    # System V AMD64 ABI: edi = a, esi = b
    .text
    .globl calculateScore
calculateScore:
    xorl %r8d, %r8d  # s1
    xorl %r9d, %r9d  # s2
    movl %edi, %eax
.LcalculateScorep1:
    testl %eax, %eax
    jz .LcalculateScorep2start
    movl %eax, %ecx
    andl $1, %ecx
    addl %ecx, %r8d
    shrl $1, %eax
    jmp .LcalculateScorep1
.LcalculateScorep2start:
    movl %esi, %eax
.LcalculateScorep2:
    testl %eax, %eax
    jz .LcalculateScorecmp
    movl %eax, %ecx
    andl $1, %ecx
    addl %ecx, %r9d
    shrl $1, %eax
    jmp .LcalculateScorep2
.LcalculateScorecmp:
    cmpl %r9d, %r8d
    jl .LcalculateScoredivcase
    movl %r8d, %eax
    imull %r9d, %eax
    ret
.LcalculateScoredivcase:
    testl %r8d, %r8d
    jz .LcalculateScorezero
    movl %r9d, %eax
    xorl %edx, %edx
    divl %r8d
    ret
.LcalculateScorezero:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

