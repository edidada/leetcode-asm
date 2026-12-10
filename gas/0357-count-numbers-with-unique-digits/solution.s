# LeetCode 357. Count Numbers with Unique Digits
# int countNumbersWithUniqueDigits(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 eax
# 逐位累加组合数：i 位数有 9 * 9 * 8 * ... 个

    .text
    .globl  countNumbersWithUniqueDigits
    .type   countNumbersWithUniqueDigits, @function
countNumbersWithUniqueDigits:
    movl    $1, %eax                # 0 位数（只有 0）
    cmpl    $10, %edi
    jle     .Lcu_cap
    movl    $10, %edi
.Lcu_cap:
    cmpl    $0, %edi
    jle     .Lcu_ret
    movl    $9, %ecx                # i 位数的个数
    movl    $1, %edx                # i
.Lcu_loop:
    addl    %ecx, %eax
    movl    $10, %r8d
    subl    %edx, %r8d
    imull   %r8d, %ecx
    incl    %edx
    cmpl    %edi, %edx
    jle     .Lcu_loop
.Lcu_ret:
    ret
    .size   countNumbersWithUniqueDigits, .-countNumbersWithUniqueDigits

    .section .note.GNU-stack,"",@progbits