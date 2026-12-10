# LeetCode 476. Number Complement
# int findComplement(int num)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = num, 返回值 eax
# 构造与 num 位数相同的全 1 掩码后异或

    .text
    .globl  findComplement
    .type   findComplement, @function
findComplement:
    movl    %edi, %eax
    bsrl    %eax, %ecx              # 最高有效位下标（num >= 1）
    movl    $1, %edx
    shll    %cl, %edx
    addl    %edx, %edx
    decl    %edx                    # mask = 2^(k+1) - 1
    xorl    %edx, %eax
    ret
    .size   findComplement, .-findComplement

    .section .note.GNU-stack,"",@progbits