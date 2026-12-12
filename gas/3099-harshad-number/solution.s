# LeetCode 3099. Harshad Number
# int sumOfTheDigitsOfHarshadNumber(int x)
# 计算 x 的各位数字之和。若 x 能被该和整除，返回数字和，否则返回 -1。
#
# System V AMD64 ABI: edi = x, 返回值 eax

    .text
    .globl  sumOfTheDigitsOfHarshadNumber
    .type   sumOfTheDigitsOfHarshadNumber, @function
sumOfTheDigitsOfHarshadNumber:
    movl    %edi, %eax
    xorl    %ecx, %ecx              # digit sum
    movl    $10, %r8d
.Lsd_digit_loop:
    testl   %eax, %eax
    jz      .Lsd_check
    xorl    %edx, %edx
    divl    %r8d                    # eax = quotient, edx = digit
    addl    %edx, %ecx
    jmp     .Lsd_digit_loop

.Lsd_check:
    movl    %edi, %eax
    xorl    %edx, %edx
    divl    %ecx                    # edx = x % sum
    testl   %edx, %edx
    jnz     .Lsd_not_harshad
    movl    %ecx, %eax
    ret

.Lsd_not_harshad:
    movl    $-1, %eax
    ret
    .size   sumOfTheDigitsOfHarshadNumber, .-sumOfTheDigitsOfHarshadNumber

    .section .note.GNU-stack,"",@progbits