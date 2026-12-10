# LeetCode 231. Power of Two
# bool isPowerOfTwo(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 al
# n > 0 且 n & (n - 1) == 0

    .text
    .globl  isPowerOfTwo
    .type   isPowerOfTwo, @function
isPowerOfTwo:
    testl   %edi, %edi
    jle     .Lpt_false
    leal    -1(%rdi), %eax
    testl   %eax, %edi
    sete    %al
    movzbl  %al, %eax
    ret
.Lpt_false:
    xorl    %eax, %eax
    ret
    .size   isPowerOfTwo, .-isPowerOfTwo

    .section .note.GNU-stack,"",@progbits