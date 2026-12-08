# LeetCode 136. Single Number
# int singleNumber(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI

    .text
    .globl  singleNumber
    .type   singleNumber, @function
singleNumber:
    xorl    %eax, %eax            # acc = 0
    xorl    %ecx, %ecx            # i = 0
.Lloop:
    cmpl    %esi, %ecx
    jge     .Ldone
    xorl    (%rdi,%rcx,4), %eax   # acc ^= nums[i]
    incl    %ecx
    jmp     .Lloop
.Ldone:
    ret
    .size   singleNumber, .-singleNumber

    .section .note.GNU-stack,"",@progbits
