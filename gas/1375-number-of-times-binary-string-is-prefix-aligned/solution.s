# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1375. Number of Times Binary String Is Prefix-Aligned
    # int numTimesAllBlue(int* flips, int flipsSize)
    #
    # 前 i 个灯全亮 <=> 前 i 次翻转的最大编号正好是 i。
    .text
    .globl numTimesAllBlue
numTimesAllBlue:
    xorl %eax, %eax  # 答案
    xorl %r8d, %r8d  # 前缀最大
    xorl %ecx, %ecx
.LnumTimesAllBluel:
    cmpl %esi, %ecx
    jge .LnumTimesAllBlued
    movslq %ecx, %rdx
    movl (%rdi,%rdx,4), %r9d
    cmpl %r8d, %r9d
    jle .LnumTimesAllBluen
    movl %r9d, %r8d
.LnumTimesAllBluen:
    leal 1(%rcx), %edx
    cmpl %edx, %r8d
    jne .LnumTimesAllBluenx
    incl %eax
.LnumTimesAllBluenx:
    incl %ecx
    jmp .LnumTimesAllBluel
.LnumTimesAllBlued:
    ret
    .section .note.GNU-stack,"",@progbits

