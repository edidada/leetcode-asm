# LeetCode 2310. Sum of Numbers With Units Digit K
# int minimumNumbers(int num, int k)
# 枚举数字个数 count = 1..10。若 count 个数都以 k 为个位，
# 它们贡献的个位部分是 count * k。只要 count * k <= num 且
# (num - count * k) % 10 == 0，剩余部分可以用整十数补齐，
# 当前 count 就是合法答案。从小到大枚举，第一个合法值即最少个数。
#
# System V AMD64 ABI: edi = num, esi = k, 返回值 eax

    .text
    .globl  minimumNumbers
    .type   minimumNumbers, @function
minimumNumbers:
    testl   %edi, %edi
    jz      .Lmn_zero
    movl    $1, %ecx
.Lmn_loop:
    cmpl    $10, %ecx
    jg      .Lmn_fail
    movl    %ecx, %eax
    imull   %esi, %eax              # count * k
    cmpl    %edi, %eax
    jg      .Lmn_next
    movl    %edi, %edx
    subl    %eax, %edx
    movl    %edx, %eax
    xorl    %edx, %edx
    movl    $10, %r8d
    divl    %r8d
    testl   %edx, %edx
    jz      .Lmn_found
.Lmn_next:
    incl    %ecx
    jmp     .Lmn_loop
.Lmn_found:
    movl    %ecx, %eax
    ret
.Lmn_fail:
    movl    $-1, %eax
    ret
.Lmn_zero:
    xorl    %eax, %eax
    ret
    .size   minimumNumbers, .-minimumNumbers

    .section .note.GNU-stack,"",@progbits