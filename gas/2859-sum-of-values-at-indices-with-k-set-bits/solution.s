# LeetCode 2859. Sum of Values at Indices With K Set Bits
# int sumIndicesWithKSetBits(int *nums, int numsSize, int k)
# 枚举每个下标，手动统计其二进制中 1 的个数，等于 k 时累加对应元素。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, edx = k

    .text
    .globl  sumIndicesWithKSetBits
    .type   sumIndicesWithKSetBits, @function
sumIndicesWithKSetBits:
    xorl    %eax, %eax              # sum
    xorl    %ecx, %ecx              # index
.Lsi_loop:
    cmpl    %esi, %ecx
    jge     .Lsi_done

    movl    %ecx, %r8d              # 待统计的 index
    xorl    %r9d, %r9d              # popcount
.Lsi_popcount:
    testl   %r8d, %r8d
    jz      .Lsi_pop_done
    movl    %r8d, %r10d
    andl    $1, %r10d
    addl    %r10d, %r9d
    shrl    $1, %r8d
    jmp     .Lsi_popcount
.Lsi_pop_done:
    cmpl    %edx, %r9d
    jne     .Lsi_next
    addl    (%rdi,%rcx,4), %eax
.Lsi_next:
    incl    %ecx
    jmp     .Lsi_loop

.Lsi_done:
    ret
    .size   sumIndicesWithKSetBits, .-sumIndicesWithKSetBits

    .section .note.GNU-stack,"",@progbits