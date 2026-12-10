# LeetCode 1780. Check if Number is a Sum of Powers of Three
# bool checkPowersOfThree(int n)
# 三进制表示的每一位只能是 0 或 1；若出现数字 2，则无法表示成互不相同的 3 的幂之和。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  checkPowersOfThree
    .type   checkPowersOfThree, @function
checkPowersOfThree:
    movl    %edi, %eax
.Lcp_loop:
    testl   %eax, %eax
    jz      .Lcp_true
    xorl    %edx, %edx
    movl    $3, %ecx
    divl    %ecx
    cmpl    $2, %edx
    je      .Lcp_false
    jmp     .Lcp_loop
.Lcp_true:
    movl    $1, %eax
    ret
.Lcp_false:
    xorl    %eax, %eax
    ret
    .size   checkPowersOfThree, .-checkPowersOfThree

    .section .note.GNU-stack,"",@progbits