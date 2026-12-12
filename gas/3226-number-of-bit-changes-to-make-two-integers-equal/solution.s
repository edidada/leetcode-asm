# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3226. Number of Bit Changes to Make Two Integers Equal
    # int minChanges(int n, int k)
    # k 中为 1 的每一位在 n 中也必须为 1，否则不可能相等，返回 -1。
    # 否则答案是 n 与 k 不同二进制位的个数，即 popcount(n XOR k)。
    #
    # System V AMD64 ABI: edi = n, esi = k, 返回值 eax
    .text
    .globl minChanges
minChanges:
    movl %edi, %eax
    notl %eax
    andl %esi, %eax  # ~n & k
    testl %eax, %eax
    jnz .LminChangesimpossible
    movl %edi, %eax
    xorl %esi, %eax  # n ^ k
    xorl %edx, %edx  # popcount
.LminChangespop_loop:
    testl %eax, %eax
    je .LminChangesdone
    movl %eax, %ecx
    andl $1, %ecx
    addl %ecx, %edx
    shrl $1, %eax
    jmp .LminChangespop_loop
.LminChangesdone:
    movl %edx, %eax
    ret
.LminChangesimpossible:
    movl $-1, %eax
    ret
    .section .note.GNU-stack,"",@progbits

