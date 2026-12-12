# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3658. GCD of Odd and Even Sums
    # int gcdOfOddEvenSums(int n)
    # 前 n 个奇数之和为 n^2，前 n 个偶数之和为 n(n+1)，求二者最大公约数。
    #
    # System V AMD64 ABI: edi = n
    .text
    .globl gcdOfOddEvenSums
gcdOfOddEvenSums:
    movl %edi, %eax
    imull %eax, %eax  # sumOdd = n^2
    movl %edi, %ecx
    incl %ecx
    imull %edi, %ecx  # sumEven = n * (n + 1)
.LgcdOfOddEvenSumsgcd:
    testl %ecx, %ecx
    jz .LgcdOfOddEvenSumsdone
    xorl %edx, %edx
    divl %ecx
    movl %ecx, %eax
    movl %edx, %ecx
    jmp .LgcdOfOddEvenSumsgcd
.LgcdOfOddEvenSumsdone:
    ret
    .section .note.GNU-stack,"",@progbits

