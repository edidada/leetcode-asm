# LeetCode 283. Move Zeroes
# void moveZeroes(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize
# 双指针：非零元素前移，再把尾部剩余位置清零

    .text
    .globl  moveZeroes
    .type   moveZeroes, @function
moveZeroes:
    xorl    %eax, %eax              # 写指针
    xorl    %ecx, %ecx              # 读指针
.Lmz_loop:
    cmpl    %esi, %ecx
    jge     .Lmz_fill
    movl    (%rdi,%rcx,4), %edx
    testl   %edx, %edx
    jz      .Lmz_skip
    movl    %edx, (%rdi,%rax,4)
    incl    %eax
.Lmz_skip:
    incl    %ecx
    jmp     .Lmz_loop
.Lmz_fill:
    cmpl    %esi, %eax
    jge     .Lmz_done
    movl    $0, (%rdi,%rax,4)
    incl    %eax
    jmp     .Lmz_fill
.Lmz_done:
    ret
    .size   moveZeroes, .-moveZeroes

    .section .note.GNU-stack,"",@progbits