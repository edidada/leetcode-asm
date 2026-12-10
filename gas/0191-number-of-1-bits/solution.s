# LeetCode 191. Number of 1 Bits
# int hammingWeight(uint32_t n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 eax
# n &= n - 1 每次消掉最低位的 1

    .text
    .globl  hammingWeight
    .type   hammingWeight, @function
hammingWeight:
    xorl    %eax, %eax
.Lhw_loop:
    testl   %edi, %edi
    jz      .Lhw_done
    leal    -1(%rdi), %edx
    andl    %edx, %edi
    incl    %eax
    jmp     .Lhw_loop
.Lhw_done:
    ret
    .size   hammingWeight, .-hammingWeight

    .section .note.GNU-stack,"",@progbits