# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3536. Maximum Product of Two Digits
    # int maxProductDigits(int n)
    # 逐位取出数字，维护最大的两个数字，返回它们的乘积。
    #
    # System V AMD64 ABI: edi = n
    .text
    .globl maxProductDigits
maxProductDigits:
    movl %edi, %eax
    xorl %r8d, %r8d  # largest digit
    xorl %r9d, %r9d  # second largest digit
.LmaxProductDigitsloop:
    testl %eax, %eax
    jz .LmaxProductDigitsdone
    xorl %edx, %edx
    movl $10, %ecx
    divl %ecx  # edx = digit = n % 10
    cmpl %r8d, %edx
    jle .LmaxProductDigitscheck_second
    movl %r8d, %r9d
    movl %edx, %r8d
    jmp .LmaxProductDigitsnext
.LmaxProductDigitscheck_second:
    cmpl %r9d, %edx
    jle .LmaxProductDigitsnext
    movl %edx, %r9d
.LmaxProductDigitsnext:
    jmp .LmaxProductDigitsloop
.LmaxProductDigitsdone:
    movl %r8d, %eax
    imull %r9d, %eax
    ret
    .section .note.GNU-stack,"",@progbits

