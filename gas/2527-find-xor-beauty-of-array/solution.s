# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2527. Find Xor-Beauty of Array
    # int xorBeauty(int* nums, int numsSize)
    #
    # (i|j)&k 的异或结果等于所有元素的异或：每个元素在与自身配对的项里出现奇数次。
    .text
    .globl xorBeauty
xorBeauty:
    xorl %eax, %eax
    xorl %ecx, %ecx
.LxorBeautyl:
    cmpl %esi, %ecx
    jge .LxorBeautyld
    movslq %ecx, %rdx
    xorl (%rdi,%rdx,4), %eax
    incl %ecx
    jmp .LxorBeautyl
.LxorBeautyld:
    ret
    .section .note.GNU-stack,"",@progbits

