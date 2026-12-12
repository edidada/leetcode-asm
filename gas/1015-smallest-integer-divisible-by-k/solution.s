# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1015. Smallest Integer Divisible by K
    # int smallestRepunitDivByK(int k)
    #
    # k 含因子 2 或 5 时无解；否则最多试 k 次余数必有循环，逐步求 (r*10+1)%k。
    .text
    .globl smallestRepunitDivByK
smallestRepunitDivByK:
    movl %edi, %r11d
    testl $1, %r11d
    jz .LsmallestRepunitDivByKbad
    movl %r11d, %eax
    xorl %edx, %edx
    movl $5, %ecx
    divl %ecx
    testl %edx, %edx
    jz .LsmallestRepunitDivByKbad
    xorl %r9d, %r9d
    movl $1, %r10d
.LsmallestRepunitDivByKl:
    cmpl %r11d, %r10d
    jg .LsmallestRepunitDivByKbad
    imull $10, %r9d, %r9d
    incl %r9d
    movl %r9d, %eax
    xorl %edx, %edx
    movl %r11d, %ecx
    divl %ecx
    movl %edx, %r9d
    testl %r9d, %r9d
    jz .LsmallestRepunitDivByKok
    incl %r10d
    jmp .LsmallestRepunitDivByKl
.LsmallestRepunitDivByKok:
    movl %r10d, %eax
    ret
.LsmallestRepunitDivByKbad:
    movl $-1, %eax
    ret
    .section .note.GNU-stack,"",@progbits

