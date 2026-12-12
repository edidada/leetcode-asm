# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3432. Count Partitions with Even Sum Difference
    # int countPartitions(int *nums, int numsSize)
    # 任意切分的左右和之差等于 total - 2 * 左半和，奇偶性与 total 相同。
    # 因此总和为偶数时有 numsSize - 1 个合法切分，否则为 0。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax
    .text
    .globl countPartitions
countPartitions:
    xorl %eax, %eax  # total
    xorl %ecx, %ecx  # i
.LcountPartitionsloop:
    cmpl %esi, %ecx
    jge .LcountPartitionscheck
    addl (%rdi,%rcx,4), %eax
    incl %ecx
    jmp .LcountPartitionsloop
.LcountPartitionscheck:
    testl $1, %eax
    jnz .LcountPartitionszero
    leal -1(%rsi), %eax
    ret
.LcountPartitionszero:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

