# LeetCode 400. Nth Digit
# int findNthDigit(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 eax
# 先定位 n 落在几位数区间，再算出具体数字与偏移，最后取出该位数

    .text
    .globl  findNthDigit
    .type   findNthDigit, @function
findNthDigit:
    movslq  %edi, %rax              # 剩余位数
    movl    $1, %r8d                # 位数
    movq    $9, %r9                 # 该位数区间的数字个数
    movq    $1, %r10                # 该位数区间的起始数字
.Lnd_loop:
    movq    %r9, %r11
    imulq   %r8, %r11               # 该区间覆盖的位数
    cmpq    %r11, %rax
    jle     .Lnd_found
    subq    %r11, %rax
    incl    %r8d
    imulq   $10, %r9, %r9
    imulq   $10, %r10, %r10
    jmp     .Lnd_loop
.Lnd_found:
    movq    %rax, %r11
    decq    %r11
    movq    %r11, %rax
    xorl    %edx, %edx
    movslq  %r8d, %rcx
    divq    %rcx                    # rax = 数字偏移，rdx = 数位偏移
    movq    %rax, %r11
    addq    %r10, %r11              # 目标数字
    movq    %rdx, %r9
    movq    $1, %rax
    movl    %r8d, %ecx
    decl    %ecx
    subl    %r9d, %ecx              # 需要除的 10 的幂次
.Lnd_pow:
    testl   %ecx, %ecx
    jz      .Lnd_extract
    imulq   $10, %rax, %rax
    decl    %ecx
    jmp     .Lnd_pow
.Lnd_extract:
    movq    %rax, %rcx
    movq    %r11, %rax
    xorl    %edx, %edx
    divq    %rcx                    # 去掉右侧多余数位
    xorl    %edx, %edx
    movl    $10, %ecx
    divq    %rcx                    # 取最后一位
    movl    %edx, %eax
    ret
    .size   findNthDigit, .-findNthDigit

    .section .note.GNU-stack,"",@progbits