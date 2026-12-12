# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3870. Count Commas in Range
    # int countCommas(int n)
    # 千位分隔符每三位一个，所以 10^3 及以上的每个数至少多一个逗号：
    # 第 k 层贡献为区间 [10^(3k), n] 内的个数。
    #
    # System V AMD64 ABI: edi = n
    .text
    .globl countCommas
countCommas:
    movslq %edi, %rdi
    xorl %eax, %eax
    movq $1000, %r8
.LcountCommaslayer:
    cmpq %rdi, %r8
    jg .LcountCommasdone
    movq %rdi, %r9
    subq %r8, %r9
    leaq 1(%rax,%r9,1), %rax
    imulq $1000, %r8, %r8
    jmp .LcountCommaslayer
.LcountCommasdone:
    ret
    .section .note.GNU-stack,"",@progbits

