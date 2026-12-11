# LeetCode 2235. Add Two Integers
# int sum(int num1, int num2)
#
# System V AMD64 ABI: edi = num1, esi = num2, 返回值 eax

    .text
    .globl  sum
    .type   sum, @function
sum:
    movl    %edi, %eax
    addl    %esi, %eax
    ret
    .size   sum, .-sum

    .section .note.GNU-stack,"",@progbits