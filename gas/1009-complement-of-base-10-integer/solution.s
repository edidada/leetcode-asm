# LeetCode 1009. Complement of Base 10 Integer
# int bitwiseComplement(int n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 eax
# n = 0 返回 1；否则构造与最高位等长的全 1 掩码后异或

    .text
    .globl  bitwiseComplement
    .type   bitwiseComplement, @function
bitwiseComplement:
    movl    %edi, %eax
    testl   %eax, %eax
    jnz     .Lbc3_complement
    movl    $1, %eax
    ret
.Lbc3_complement:
    bsrl    %eax, %ecx
    movl    $1, %edx
    shll    %cl, %edx
    addl    %edx, %edx
    decl    %edx                    # mask = 2^(k+1) - 1
    xorl    %edx, %eax
    ret
    .size   bitwiseComplement, .-bitwiseComplement

    .section .note.GNU-stack,"",@progbits