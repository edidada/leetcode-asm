# LeetCode 2180. Count Integers With Even Digit Sum
# int countEven(int num)
# 枚举 1..num，计算每个数的数位和，统计数位和为偶数的个数。
#
# System V AMD64 ABI: edi = num, 返回值 eax

    .text
    .globl  countEven
    .type   countEven, @function
countEven:
    xorl    %r10d, %r10d            # 答案计数
    movl    $1, %ecx                # i = 1

.Lce_outer:
    cmpl    %edi, %ecx
    jg      .Lce_done
    movl    %ecx, %r9d              # 临时值
    xorl    %r8d, %r8d              # 数位和

.Lce_digits:
    movl    %r9d, %eax
    xorl    %edx, %edx
    movl    $10, %r11d
    divl    %r11d                   # eax = 商, edx = 余数
    addl    %edx, %r8d
    movl    %eax, %r9d
    testl   %r9d, %r9d
    jnz     .Lce_digits

    testl   $1, %r8d
    jnz     .Lce_next
    incl    %r10d
.Lce_next:
    incl    %ecx
    jmp     .Lce_outer

.Lce_done:
    movl    %r10d, %eax
    ret
    .size   countEven, .-countEven

    .section .note.GNU-stack,"",@progbits