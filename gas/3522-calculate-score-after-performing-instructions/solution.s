# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3522. Calculate Score After Performing Instructions
    # long long calculateScore(char **instructions, int n, int *values)
    # 按指令模拟：add 累加后前进一格，jump 跳到 i+values[i]，遇到重复访问或越界即停止。
    #
    # System V AMD64 ABI
    .bss
    .balign 8
cs_vis:
    .zero 100002 * 1
    .text
    .globl calculateScore
calculateScore:
    leaq cs_vis(%rip), %r8
    xorl %eax, %eax
    xorl %ecx, %ecx
.LcalculateScoreclear:
    cmpl %esi, %ecx
    jge .LcalculateScoreloop_setup
    movb $0, (%r8,%rcx,1)
    incl %ecx
    jmp .LcalculateScoreclear
.LcalculateScoreloop_setup:
    xorl %ecx, %ecx
    xorl %eax, %eax
.LcalculateScoreloop:
    cmpl %esi, %ecx
    jge .LcalculateScoredone
    cmpl $0, %ecx
    jl .LcalculateScoredone
    cmpb $0, (%r8,%rcx,1)
    jne .LcalculateScoredone
    movb $1, (%r8,%rcx,1)
    movq (%rdi,%rcx,8), %r9
    cmpl $6579297, (%r9)
    jne .LcalculateScorejump
    movslq (%rdx,%rcx,4), %r10
    addq %r10, %rax
    incl %ecx
    jmp .LcalculateScoreloop
.LcalculateScorejump:
    movslq (%rdx,%rcx,4), %r10
    addl %r10d, %ecx
    jmp .LcalculateScoreloop
.LcalculateScoredone:
    ret
    .section .note.GNU-stack,"",@progbits

