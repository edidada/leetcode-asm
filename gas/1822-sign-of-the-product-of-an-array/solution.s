# LeetCode 1822. Sign of the Product of an Array
# int arraySign(int *nums, int numsSize)
# 乘积的符号由负数的个数决定；出现 0 时乘积为 0。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  arraySign
    .type   arraySign, @function
arraySign:
    xorl    %eax, %eax              # 负数个数的奇偶性
    xorl    %ecx, %ecx

.Las_loop:
    cmpl    %esi, %ecx
    jge     .Las_done
    movl    (%rdi,%rcx,4), %edx
    testl   %edx, %edx
    jz      .Las_zero
    jns     .Las_next
    xorl    $1, %eax

.Las_next:
    incl    %ecx
    jmp     .Las_loop

.Las_done:
    testl   %eax, %eax
    jz      .Las_positive
    movl    $-1, %eax
    ret

.Las_positive:
    movl    $1, %eax
    ret

.Las_zero:
    xorl    %eax, %eax
    ret
    .size   arraySign, .-arraySign

    .section .note.GNU-stack,"",@progbits