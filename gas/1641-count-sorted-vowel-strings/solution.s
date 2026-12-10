# LeetCode 1641. Count Sorted Vowel Strings
# int countVowelStrings(int n)
# 长度为 n、字符非递减的元音字符串数量等于 C(n+4, 4)。
# 直接计算 (n+1)(n+2)(n+3)(n+4) / 24。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  countVowelStrings
    .type   countVowelStrings, @function
countVowelStrings:
    movl    %edi, %eax
    incl    %eax                    # n + 1
    movl    %eax, %ecx
    incl    %ecx                    # n + 2
    imull   %ecx, %eax
    incl    %ecx                    # n + 3
    imull   %ecx, %eax
    incl    %ecx                    # n + 4
    imull   %ecx, %eax

    xorl    %edx, %edx
    movl    $24, %esi
    divl    %esi
    ret
    .size   countVowelStrings, .-countVowelStrings

    .section .note.GNU-stack,"",@progbits