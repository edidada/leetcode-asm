# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 3688. Bitwise OR of Even Numbers in an Array
    # int evenNumberBitwiseORs(int *nums, int numsSize)
    # 遍历数组，只把偶数按位或到结果中。
    #
    # System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax
    .text
    .globl evenNumberBitwiseORs
evenNumberBitwiseORs:
    xorl %eax, %eax  # result = 0
    xorl %ecx, %ecx  # i = 0
.LevenNumberBitwiseORsloop:
    cmpl %esi, %ecx
    jge .LevenNumberBitwiseORsdone
    movl (%rdi,%rcx,4), %edx
    testb $1, %dl  # 最低位为 1 则是奇数
    jnz .LevenNumberBitwiseORsskip
    orl %edx, %eax
.LevenNumberBitwiseORsskip:
    incl %ecx
    jmp .LevenNumberBitwiseORsloop
.LevenNumberBitwiseORsdone:
    ret
    .section .note.GNU-stack,"",@progbits

