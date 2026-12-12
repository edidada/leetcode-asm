# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3871. Count Commas in Range II
    # long long countCommas(long long n)
    # 与 3870 同一分层计数公式，改用 64 位数值与 10^18 溢出保护。
    #
    # System V AMD64 ABI: rdi = n
    .text
    .globl countCommas
countCommas:
    xorl %eax, %eax
    movq $1000, %r8
.LcountCommaslayer:
    cmpq %rdi, %r8
    jg .LcountCommasdone
    movq %rdi, %r9
    subq %r8, %r9
    leaq 1(%rax,%r9,1), %rax
    imulq $1000, %r8, %r8
    movq $1000000000000000000, %r10
    cmpq %r10, %r8
    jle .LcountCommaslayer
.LcountCommasdone:
    ret
    .section .note.GNU-stack,"",@progbits

