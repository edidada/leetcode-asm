# LeetCode 190. Reverse Bits
# uint32_t reverseBits(uint32_t n)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = n, 返回值 eax
# 循环 32 次，把输入最低位依次塞到结果低位

    .text
    .globl  reverseBits
    .type   reverseBits, @function
reverseBits:
    xorl    %eax, %eax
    movl    $32, %ecx
.Lrb_loop:
    shll    $1, %eax
    movl    %edi, %edx
    andl    $1, %edx
    orl     %edx, %eax
    shrl    $1, %edi
    decl    %ecx
    jnz     .Lrb_loop
    ret
    .size   reverseBits, .-reverseBits

    .section .note.GNU-stack,"",@progbits