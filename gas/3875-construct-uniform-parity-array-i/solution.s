# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3875. Construct Uniform Parity Array I
    # bool uniformArray(int *nums1, int nums1Size)
    # 元素可保留原值，或与另一个元素相减（相减会翻转奇偶性）。
    # 若全偶 -> 原样即全偶；若全奇 -> 原样即全奇；若奇偶混合 -> 所有偶数元素减去某个奇数元素变奇，
    # 奇数元素保留，即可以全奇。因此只要非空就可行。
    #
    # System V AMD64 ABI: rdi = nums1, esi = n
    .text
    .globl uniformArray
uniformArray:
    xorl %eax, %eax
    testl %esi, %esi
    jle .LuniformArraydone
    movl $1, %eax
.LuniformArraydone:
    ret
    .section .note.GNU-stack,"",@progbits

