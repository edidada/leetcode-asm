# LeetCode 263. Ugly Number
# bool isUgly(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 al
# 不断除以 2、3、5，最后判断是否为 1

    .text
    .globl  isUgly
    .type   isUgly, @function
isUgly:
    testl   %edi, %edi
    jle     .Lug_false
.Lug_again:
    movl    %edi, %eax
    testl   $1, %eax
    jnz     .Lug_try3
    shrl    $1, %edi
    jmp     .Lug_again
.Lug_try3:
    movl    %edi, %eax
    xorl    %edx, %edx
    movl    $3, %ecx
    divl    %ecx
    testl   %edx, %edx
    jnz     .Lug_try5
    movl    %eax, %edi
    jmp     .Lug_again
.Lug_try5:
    movl    %edi, %eax
    xorl    %edx, %edx
    movl    $5, %ecx
    divl    %ecx
    testl   %edx, %edx
    jnz     .Lug_check
    movl    %eax, %edi
    jmp     .Lug_again
.Lug_check:
    cmpl    $1, %edi
    sete    %al
    movzbl  %al, %eax
    ret
.Lug_false:
    xorl    %eax, %eax
    ret
    .size   isUgly, .-isUgly

    .section .note.GNU-stack,"",@progbits