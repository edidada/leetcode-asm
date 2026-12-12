# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3931. Check Adjacent Digit Differences
    # bool isAdjacentDiffAtMostTwo(char *s)
    # 逐位比较相邻数字，差值绝对值大于 2 立即返回 false。
    #
    # System V AMD64 ABI: rdi = s
    .text
    .globl isAdjacentDiffAtMostTwo
isAdjacentDiffAtMostTwo:
    movzbl (%rdi), %r8d
    xorl %ecx, %ecx
.LisAdjacentDiffAtMostTwoloop:
    movzbl 1(%rdi,%rcx,1), %eax
    testl %eax, %eax
    jz .LisAdjacentDiffAtMostTwoyes
    subl %r8d, %eax
    movl %eax, %edx
    negl %edx
    cmpl $0, %eax
    jge .LisAdjacentDiffAtMostTwoabs
    movl %edx, %eax
.LisAdjacentDiffAtMostTwoabs:
    cmpl $2, %eax
    jg .LisAdjacentDiffAtMostTwono
    movzbl 1(%rdi,%rcx,1), %r8d
    incl %ecx
    jmp .LisAdjacentDiffAtMostTwoloop
.LisAdjacentDiffAtMostTwoyes:
    movl $1, %eax
    ret
.LisAdjacentDiffAtMostTwono:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

