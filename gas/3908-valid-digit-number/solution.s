# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3908. Valid Digit Number
    # bool validDigit(int n, int x)
    # 要求：十进制里至少出现一次 x，且首位不是 x。
    #
    # System V AMD64 ABI: edi = n, esi = x
    .text
    .globl validDigit
validDigit:
    xorl %r8d, %r8d  # 是否包含 x
    xorl %r9d, %r9d  # 首位数字
    movl %edi, %eax
    movl $10, %r10d
.LvalidDigitloop:
    xorl %edx, %edx
    divl %r10d
    movl %edx, %r9d  # 最后剩下的就是最高位
    cmpl %esi, %edx
    jne .LvalidDigitskip
    movl $1, %r8d
.LvalidDigitskip:
    testl %eax, %eax
    jnz .LvalidDigitloop
    testl %r8d, %r8d
    jz .LvalidDigitno
    cmpl %esi, %r9d
    je .LvalidDigitno
    movl $1, %eax
    ret
.LvalidDigitno:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

