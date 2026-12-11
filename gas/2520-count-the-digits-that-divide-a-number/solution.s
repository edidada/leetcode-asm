# LeetCode 2520. Count the Digits That Divide a Number
# int countDigits(int num)
# 逐位取出 num 的每一位，统计能整除 num 的位数。
#
# System V AMD64 ABI: edi = num, 返回值 eax

    .text
    .globl  countDigits
    .type   countDigits, @function
countDigits:
    xorl    %r8d, %r8d              # count = 0
    movl    %edi, %eax              # 剩余待处理数字
    movl    $10, %r9d

.Lcd_loop:
    testl   %eax, %eax
    jz      .Lcd_done
    xorl    %edx, %edx
    divl    %r9d                    # eax = 商, edx = 当前位
    movl    %edx, %r10d             # digit
    movl    %eax, %r11d             # 暂存商
    testl   %r10d, %r10d
    jz      .Lcd_next               # 数字 0 不能整除任何数
    movl    %edi, %eax
    xorl    %edx, %edx
    divl    %r10d                   # edx = num % digit
    testl   %edx, %edx
    jnz     .Lcd_next
    incl    %r8d

.Lcd_next:
    movl    %r11d, %eax
    jmp     .Lcd_loop

.Lcd_done:
    movl    %r8d, %eax
    ret
    .size   countDigits, .-countDigits

    .section .note.GNU-stack,"",@progbits