# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 2980. Check if Bitwise OR Has Trailing Zeros
    # bool hasTrailingZeros(int* nums, int numsSize)
    #
    .text
    .globl hasTrailingZeros
hasTrailingZeros:
    xorl %eax, %eax
    xorl %ecx, %ecx
.LhasTrailingZerosl:
    cmpl %esi, %ecx
    jge .LhasTrailingZerosld
    movslq %ecx, %rdx
    movl (%rdi,%rdx,4), %edx
    testl $1, %edx
    jnz .LhasTrailingZerosnx
    incl %eax
.LhasTrailingZerosnx:
    incl %ecx
    jmp .LhasTrailingZerosl
.LhasTrailingZerosld:
    cmpl $2, %eax
    jl .LhasTrailingZerosf
    movl $1, %eax
    ret
.LhasTrailingZerosf:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

