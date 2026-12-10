# LeetCode 1413. Minimum Value to Get Positive Step by Step Sum
# int minStartValue(int *nums, int numsSize)
# 维护前缀和及其最小值，答案 = 1 - 最小前缀和（最小前缀和 <= 0，故答案 >= 1）。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  minStartValue
    .type   minStartValue, @function
minStartValue:
    xorl    %eax, %eax              # prefix sum
    xorl    %ecx, %ecx              # minimum prefix sum
    xorl    %edx, %edx              # i

.Lmv_loop:
    cmpl    %esi, %edx
    jge     .Lmv_done
    addl    (%rdi,%rdx,4), %eax
    cmpl    %ecx, %eax
    jge     .Lmv_skip
    movl    %eax, %ecx
.Lmv_skip:
    incl    %edx
    jmp     .Lmv_loop

.Lmv_done:
    movl    $1, %eax
    subl    %ecx, %eax              # 1 - minPrefix
    cmpl    $1, %eax
    jge     .Lmv_fin
    movl    $1, %eax
.Lmv_fin:
    ret
    .size   minStartValue, .-minStartValue

    .section .note.GNU-stack,"",@progbits