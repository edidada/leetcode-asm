# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3513. Number of Unique XOR Triplets I
    # int uniqueXorTriplets(int *nums, int numsSize)
    # nums 是 1..n 的排列，且下标可重复。
    # n <= 2 时答案为 n；n >= 3 时所有异或值恰好填满 [0, 2^bitlen(n) - 1]。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize
    .text
    .globl uniqueXorTriplets
uniqueXorTriplets:
    cmpl $2, %esi
    jg .LuniqueXorTripletsbig
    movl %esi, %eax
    ret
.LuniqueXorTripletsbig:
    bsrl %esi, %ecx  # 最高位下标
    movl $2, %eax
    shll %cl, %eax  # 2^(下标+1)
    ret
    .section .note.GNU-stack,"",@progbits

