# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3330. Find the Original Typed String I
    # int possibleStringCount(char *word)
    # 每个长度为 L 的连续相同字符块可少打 0..L-1 个字符，
    # 因此答案为 1 + 相邻相等字符的对数。
    #
    # System V AMD64 ABI: rdi = word, 返回值 eax
    .text
    .globl possibleStringCount
possibleStringCount:
    movl $1, %eax  # 至少一种可能
    xorl %ecx, %ecx
.LpossibleStringCountloop:
    movb (%rdi,%rcx,1), %dl
    testb %dl, %dl
    je .LpossibleStringCountdone
    movb 1(%rdi,%rcx,1), %r8b
    cmpb %r8b, %dl
    jne .LpossibleStringCountnext
    incl %eax  # 多一个可删字符的位置
.LpossibleStringCountnext:
    incl %ecx
    jmp .LpossibleStringCountloop
.LpossibleStringCountdone:
    ret
    .section .note.GNU-stack,"",@progbits

