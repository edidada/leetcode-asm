# LeetCode 762. Prime Number of Set Bits in Binary Representation
# int countPrimeSetBits(int left, int right)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = left, esi = right, 返回值 eax
# 统计每个数 1 的个数，用位掩码查质数表（2,3,5,7,11,13,17,19）

    .text
    .globl  countPrimeSetBits
    .type   countPrimeSetBits, @function
countPrimeSetBits:
    movl    $665772, %r8d           # (1<<2)|(1<<3)|(1<<5)|(1<<7)|(1<<11)|(1<<13)|(1<<17)|(1<<19)
    xorl    %eax, %eax              # 答案
    movl    %edi, %ecx
.Lcpsb_loop:
    cmpl    %esi, %ecx
    jg      .Lcpsb_done
    movl    %ecx, %edx
    xorl    %r9d, %r9d
.Lcpsb_count_bits:
    testl   %edx, %edx
    jz      .Lcpsb_check_prime
    leal    -1(%rdx), %r10d
    andl    %r10d, %edx
    incl    %r9d
    jmp     .Lcpsb_count_bits
.Lcpsb_check_prime:
    btl     %r9d, %r8d
    jnc     .Lcpsb_next
    incl    %eax
.Lcpsb_next:
    incl    %ecx
    jmp     .Lcpsb_loop
.Lcpsb_done:
    ret
    .size   countPrimeSetBits, .-countPrimeSetBits

    .section .note.GNU-stack,"",@progbits
