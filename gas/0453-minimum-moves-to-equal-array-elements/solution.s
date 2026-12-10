# LeetCode 453. Minimum Moves to Equal Array Elements
# int minMoves(int *nums, int numsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = nums, esi = numsSize, 返回值 eax
# 总步数 = sum(nums) - min(nums) * n（64 位累加避免溢出）

    .text
    .globl  minMoves
    .type   minMoves, @function
minMoves:
    movl    (%rdi), %r8d            # min
    movslq  (%rdi), %rdx            # sum
    movl    $1, %ecx
.Lmm_loop:
    cmpl    %esi, %ecx
    jge     .Lmm_done
    movslq  (%rdi,%rcx,4), %rax
    addq    %rax, %rdx
    cmpl    %r8d, %eax
    cmovl   %eax, %r8d
    incl    %ecx
    jmp     .Lmm_loop
.Lmm_done:
    movslq  %r8d, %rax
    movslq  %esi, %rcx
    imulq   %rcx, %rax
    subq    %rax, %rdx
    movq    %rdx, %rax
    ret
    .size   minMoves, .-minMoves

    .section .note.GNU-stack,"",@progbits