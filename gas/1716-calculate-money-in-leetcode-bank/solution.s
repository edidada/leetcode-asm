# LeetCode 1716. Calculate Money in Leetcode Bank
# int totalMoney(int n)
# 按完整周计算：第 w 周每天存 w..w+6，合计 7w+21；
# 余下的天数从下一周的 w 开始逐日累加。
#
# System V AMD64 ABI: edi = n

    .text
    .globl  totalMoney
    .type   totalMoney, @function
totalMoney:
    movl    %edi, %eax
    xorl    %edx, %edx
    movl    $7, %ecx
    divl    %ecx                    # eax = full weeks, edx = remainder
    movl    %eax, %r8d
    leal    1(%rax), %r9d
    imull   %r9d, %r8d
    shrl    $1, %r8d                # weeks * (weeks + 1) / 2
    imull   $7, %r8d, %r8d          # * 7
    leal    (%rax,%rax,2), %r9d
    imull   $7, %r9d, %r9d          # 21 * weeks
    addl    %r9d, %r8d

    # 余下 rem 天：week = weeks + 1，存款为 week .. week + rem - 1
    leal    1(%rax), %r10d
    imull   %edx, %r10d
    addl    %r10d, %r8d
    movl    %edx, %r11d
    decl    %r11d
    imull   %edx, %r11d
    shrl    $1, %r11d
    addl    %r11d, %r8d

    movl    %r8d, %eax
    ret
    .size   totalMoney, .-totalMoney

    .section .note.GNU-stack,"",@progbits