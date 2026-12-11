# LeetCode 2396. Strictly Palindromic Number
# bool isStrictlyPalindromic(int n)
# 对任意 n >= 5，n 在 n-2 进制下表示为 "12"，不是回文；
# n = 4 在 2 进制下为 "100"，也不是回文。因此答案恒为 false。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  isStrictlyPalindromic
    .type   isStrictlyPalindromic, @function
isStrictlyPalindromic:
    xorl    %eax, %eax              # 恒为 false
    ret
    .size   isStrictlyPalindromic, .-isStrictlyPalindromic

    .section .note.GNU-stack,"",@progbits