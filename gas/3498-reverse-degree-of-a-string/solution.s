# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3498. Reverse Degree of a String
    # int reverseDegree(char *s)
    # 对每个字符计算 (26 - (c - 'a')) * (i + 1) 并累加。
    #
    # System V AMD64 ABI: rdi = s
    .text
    .globl reverseDegree
reverseDegree:
    xorl %eax, %eax  # sum = 0
    xorl %ecx, %ecx  # i = 0
.LreverseDegreeloop:
    movzbl (%rdi,%rcx,1), %edx
    testb %dl, %dl
    jz .LreverseDegreedone
    subl $97, %edx
    movl $26, %r8d
    subl %edx, %r8d  # 26 - (c - 'a')
    leal 1(%rcx), %edx  # i + 1
    imull %edx, %r8d
    addl %r8d, %eax
    incl %ecx
    jmp .LreverseDegreeloop
.LreverseDegreedone:
    ret
    .section .note.GNU-stack,"",@progbits

