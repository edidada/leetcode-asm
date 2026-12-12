# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3813. Vowel-Consonant Score
    # int vowelConsonantScore(char *s)
    # 统计元音数 v 与辅音数 c（跳过空格和数字），返回 c > 0 ? v / c : 0。
    #
    # System V AMD64 ABI: rdi = s
    .text
    .globl vowelConsonantScore
vowelConsonantScore:
    xorl %r8d, %r8d  # v
    xorl %r9d, %r9d  # c
.LvowelConsonantScoreloop:
    movzbl (%rdi), %eax
    testl %eax, %eax
    jz .LvowelConsonantScorefin
    cmpl $97, %eax
    jl .LvowelConsonantScorenext
    cmpl $122, %eax
    jg .LvowelConsonantScorenext
    cmpl $97, %eax
    je .LvowelConsonantScoreisv
    cmpl $101, %eax
    je .LvowelConsonantScoreisv
    cmpl $105, %eax
    je .LvowelConsonantScoreisv
    cmpl $111, %eax
    je .LvowelConsonantScoreisv
    cmpl $117, %eax
    je .LvowelConsonantScoreisv
    incl %r9d
    jmp .LvowelConsonantScorenext
.LvowelConsonantScoreisv:
    incl %r8d
.LvowelConsonantScorenext:
    incq %rdi
    jmp .LvowelConsonantScoreloop
.LvowelConsonantScorefin:
    testl %r9d, %r9d
    jz .LvowelConsonantScorezero
    movl %r8d, %eax
    xorl %edx, %edx
    divl %r9d
    ret
.LvowelConsonantScorezero:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

