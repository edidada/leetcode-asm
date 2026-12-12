# LeetCode 3032. Count Numbers With Unique Digits II
# int numberCount(int a, int b)
# 逐个枚举 [a, b] 中的数字，用 10 位掩码检查是否有重复数字。
#
# System V AMD64 ABI: edi = a, esi = b, 返回值 eax

    .text
    .globl  numberCount
    .type   numberCount, @function
numberCount:
    pushq   %rbx
    movl    %edi, %r8d              # 当前数字
    movl    %esi, %r9d              # b
    xorl    %edi, %edi              # 答案
.Lnc_num_loop:
    cmpl    %r9d, %r8d
    jg      .Lnc_finish
    xorl    %ebx, %ebx              # 已出现数字的掩码
    movl    %r8d, %ecx
.Lnc_digit_loop:
    testl   %ecx, %ecx
    jz      .Lnc_unique
    movl    %ecx, %eax
    xorl    %edx, %edx
    movl    $10, %r10d
    divl    %r10d
    movl    %eax, %ecx              # 商
    btsl    %edx, %ebx              # 置位，CF = 原值
    jc      .Lnc_next_num           # 该数字已经出现过
    jmp     .Lnc_digit_loop
.Lnc_unique:
    incl    %edi
.Lnc_next_num:
    incl    %r8d
    jmp     .Lnc_num_loop
.Lnc_finish:
    movl    %edi, %eax
    popq    %rbx
    ret
    .size   numberCount, .-numberCount

    .section .note.GNU-stack,"",@progbits