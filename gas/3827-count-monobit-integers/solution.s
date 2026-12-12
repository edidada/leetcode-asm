# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3827. Count Monobit Integers
    # int countMonobit(int n)
    # 二进制各位相同的数只有 0 以及 2^k - 1，因此答案为 1 + 满足 2^k - 1 <= n 的 k 个数。
    #
    # System V AMD64 ABI: edi = n
    .text
    .globl countMonobit
countMonobit:
    movslq %edi, %r8  # n
    movl $1, %eax  # 0 本身
    movq $1, %r9  # 2^k - 1
.LcountMonobitloop:
    cmpq %r8, %r9
    jg .LcountMonobitdone
    incl %eax
    leaq 1(%r9,%r9,1), %r9  # 2 * r9 + 1
    jmp .LcountMonobitloop
.LcountMonobitdone:
    ret
    .section .note.GNU-stack,"",@progbits

