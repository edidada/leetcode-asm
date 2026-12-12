# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3345. Smallest Divisible Digit Product I
    # int smallestNumber(int n, int t)
    # 从 n 开始逐个尝试，直到某个数的各位数字之积能被 t 整除。
    #
    # System V AMD64 ABI: edi = n, esi = t, 返回值 eax
    .text
    .globl smallestNumber
smallestNumber:
.LsmallestNumberloop:
    movl %edi, %eax  # x
    movl $1, %r8d  # product = 1
.LsmallestNumberdigit:
    testl %eax, %eax
    je .LsmallestNumbercheck
    xorl %edx, %edx
    movl $10, %ecx
    divl %ecx  # eax = x / 10, edx = x % 10
    imull %edx, %r8d
    jmp .LsmallestNumberdigit
.LsmallestNumbercheck:
    movl %r8d, %eax
    xorl %edx, %edx
    divl %esi  # edx = product % t
    testl %edx, %edx
    je .LsmallestNumberfound
    incl %edi
    jmp .LsmallestNumberloop
.LsmallestNumberfound:
    movl %edi, %eax
    ret
    .section .note.GNU-stack,"",@progbits

