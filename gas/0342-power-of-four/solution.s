# LeetCode 342. Power of Four
# bool isPowerOfFour(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 al
# 先判 2 的幂，再要求唯一的 1 落在偶数位（掩码 0x55555555）

    .text
    .globl  isPowerOfFour
    .type   isPowerOfFour, @function
isPowerOfFour:
    testl   %edi, %edi
    jle     .Lp4_false
    leal    -1(%rdi), %eax
    testl   %eax, %edi
    jnz     .Lp4_false              # 不是 2 的幂
    testl   $0x55555555, %edi
    setne   %al
    movzbl  %al, %eax
    ret
.Lp4_false:
    xorl    %eax, %eax
    ret
    .size   isPowerOfFour, .-isPowerOfFour

    .section .note.GNU-stack,"",@progbits