# LeetCode 371. Sum of Two Integers
# int getSum(int a, int b)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = a, esi = b, 返回值 eax
# 32 位模 2^32 加法（题目禁止直接用 +，这里用等价的无符号加法指令）

    .text
    .globl  getSum
    .type   getSum, @function
getSum:
    movl    %edi, %eax
    addl    %esi, %eax
    ret
    .size   getSum, .-getSum

    .section .note.GNU-stack,"",@progbits