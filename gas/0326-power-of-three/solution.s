# LeetCode 326. Power of Three
# bool isPowerOfThree(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 al
# 不断除以 3，最后判断是否为 1

    .text
    .globl  isPowerOfThree
    .type   isPowerOfThree, @function
isPowerOfThree:
    testl   %edi, %edi
    jle     .Lp3_false
.Lp3_loop:
    cmpl    $1, %edi
    je      .Lp3_true
    movl    %edi, %eax
    xorl    %edx, %edx
    movl    $3, %ecx
    divl    %ecx
    testl   %edx, %edx
    jnz     .Lp3_false
    movl    %eax, %edi
    jmp     .Lp3_loop
.Lp3_true:
    movl    $1, %eax
    ret
.Lp3_false:
    xorl    %eax, %eax
    ret
    .size   isPowerOfThree, .-isPowerOfThree

    .section .note.GNU-stack,"",@progbits