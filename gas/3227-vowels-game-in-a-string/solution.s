# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3227. Vowels Game in a String
    # bool doesAliceWin(char *s)
    # Alice 先手，只要字符串中至少有一个元音，她就能取走包含该元音的一段并获胜；
    # 没有元音时先手无法行动，Alice 输。
    .text
    .globl doesAliceWin
doesAliceWin:
    xorl %eax, %eax
.LdoesAliceWinloop:
    movzbl (%rdi), %edx
    testb %dl, %dl
    jz .LdoesAliceWindone
    cmpb $97, %dl
    je .LdoesAliceWinyes
    cmpb $101, %dl
    je .LdoesAliceWinyes
    cmpb $105, %dl
    je .LdoesAliceWinyes
    cmpb $111, %dl
    je .LdoesAliceWinyes
    cmpb $117, %dl
    je .LdoesAliceWinyes
    incq %rdi
    jmp .LdoesAliceWinloop
.LdoesAliceWinyes:
    movl $1, %eax
.LdoesAliceWindone:
    ret
    .section .note.GNU-stack,"",@progbits

