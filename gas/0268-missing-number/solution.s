# LeetCode 268. Missing Number
# int missingNumber(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI

    .text
    .globl  missingNumber
    .type   missingNumber, @function
missingNumber:
    xorl    %eax, %eax            # acc = 0
    xorl    %ecx, %ecx            # i = 0
.Lloop:
    cmpl    %esi, %ecx
    jge     .Ldone
    xorl    (%rdi,%rcx,4), %eax   # acc ^= nums[i]
    xorl    %ecx, %eax            # acc ^= i
    incl    %ecx
    jmp     .Lloop
.Ldone:
    xorl    %esi, %eax            # acc ^= n
    ret
    .size   missingNumber, .-missingNumber

    .section .note.GNU-stack,"",@progbits
