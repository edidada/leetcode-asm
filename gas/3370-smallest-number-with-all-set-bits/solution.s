# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3370. Smallest Number With All Set Bits
    # int smallestNumberAllSet(int n)
    # 统计 n 的二进制位数 bits，答案是 2^bits - 1（低 bits 位全为 1）。
    #
    # System V AMD64 ABI: edi = n, 返回值 eax
    .text
    .globl smallestNumberAllSet
smallestNumberAllSet:
    movl %edi, %ecx  # 逐位扫描
    xorl %eax, %eax  # 结果掩码
.LsmallestNumberAllSetfill:
    testl %ecx, %ecx
    je .LsmallestNumberAllSetdone
    shll $1, %eax
    orl $1, %eax
    shrl $1, %ecx
    jmp .LsmallestNumberAllSetfill
.LsmallestNumberAllSetdone:
    ret
    .section .note.GNU-stack,"",@progbits

