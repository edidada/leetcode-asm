# LeetCode 2549. Count Distinct Numbers on Board
# int distinctIntegers(int n)
# n == 1 时只有 1；否则最终桌面上会出现 1..n-1，共 n-1 个数。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  distinctIntegers
    .type   distinctIntegers, @function
distinctIntegers:
    movl    %edi, %eax
    cmpl    $1, %edi
    jne     .Ldi_other
    movl    $1, %eax
    ret
.Ldi_other:
    decl    %eax
    ret
    .size   distinctIntegers, .-distinctIntegers

    .section .note.GNU-stack,"",@progbits