# LeetCode 2544. Alternating Digit Sum
# int alternateDigitSum(int n)
# 从最高位开始按 + - + - 交替求和。
# 先求位数确定最低位的符号，再从低位向高位处理并翻转符号。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  alternateDigitSum
    .type   alternateDigitSum, @function
alternateDigitSum:
    # 统计位数
    movl    %edi, %eax
    xorl    %ecx, %ecx
    movl    $10, %r8d
.Lads_count:
    testl   %eax, %eax
    jz      .Lads_count_done
    xorl    %edx, %edx
    divl    %r8d
    incl    %ecx
    jmp     .Lads_count

.Lads_count_done:
    # 位数为奇数时最低位取正号，否则取负号
    movl    $1, %r9d
    testl   $1, %ecx
    jnz     .Lads_sign_ready
    movl    $-1, %r9d
.Lads_sign_ready:
    movl    %edi, %eax
    xorl    %r10d, %r10d            # sum = 0
.Lads_digit_loop:
    testl   %eax, %eax
    jz      .Lads_done
    xorl    %edx, %edx
    divl    %r8d
    imull   %r9d, %edx
    addl    %edx, %r10d
    negl    %r9d
    jmp     .Lads_digit_loop

.Lads_done:
    movl    %r10d, %eax
    ret
    .size   alternateDigitSum, .-alternateDigitSum

    .section .note.GNU-stack,"",@progbits