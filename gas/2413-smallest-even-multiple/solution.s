# LeetCode 2413. Smallest Even Multiple
# int smallestEvenMultiple(int n)
# 若 n 为偶数，答案是 n；否则答案是 2n。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  smallestEvenMultiple
    .type   smallestEvenMultiple, @function
smallestEvenMultiple:
    movl    %edi, %eax
    testl   $1, %edi
    jz      .Lsem_done
    addl    %eax, %eax
.Lsem_done:
    ret
    .size   smallestEvenMultiple, .-smallestEvenMultiple

    .section .note.GNU-stack,"",@progbits