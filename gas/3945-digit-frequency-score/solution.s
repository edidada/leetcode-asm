# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3945. Digit Frequency Score
    # int digitFrequencyScore(int n)
    # 统计每个数字出现次数，再把 d * freq(d) 累加。
    #
    # System V AMD64 ABI: edi = n
    .bss
    .balign 8
df_cnt:
    .zero 10 * 4
    .text
    .globl digitFrequencyScore
digitFrequencyScore:
    leaq df_cnt(%rip), %r8
    xorl %ecx, %ecx
.LdigitFrequencyScoreclear:
    cmpl $10, %ecx
    jge .LdigitFrequencyScoresplit
    movl $0, (%r8,%rcx,4)
    incl %ecx
    jmp .LdigitFrequencyScoreclear
.LdigitFrequencyScoresplit:
    movl %edi, %eax
    movl $10, %r9d
.LdigitFrequencyScoreloop:
    xorl %edx, %edx
    divl %r9d
    movslq %edx, %rcx
    incl (%r8,%rcx,4)
    testl %eax, %eax
    jnz .LdigitFrequencyScoreloop
.LdigitFrequencyScoresum:
    xorl %eax, %eax
    xorl %ecx, %ecx
.LdigitFrequencyScoreeach:
    cmpl $10, %ecx
    jge .LdigitFrequencyScoredone
    movslq %ecx, %rdx
    movl (%r8,%rdx,4), %r9d
    imull %ecx, %r9d
    addl %r9d, %eax
    incl %ecx
    jmp .LdigitFrequencyScoreeach
.LdigitFrequencyScoredone:
    ret
    .section .note.GNU-stack,"",@progbits

