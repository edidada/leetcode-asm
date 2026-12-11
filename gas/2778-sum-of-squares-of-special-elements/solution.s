# LeetCode 2778. Sum of Squares of Special Elements
# int sumOfSquares(int *nums, int numsSize)
# 对 1-based 下标 i，若 numsSize % i == 0，则把 nums[i-1]^2 累加。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  sumOfSquares
    .type   sumOfSquares, @function
sumOfSquares:
    xorl    %r8d, %r8d              # 平方和
    movl    $1, %ecx                # i（1-based）

.Lsos_loop:
    cmpl    %esi, %ecx
    jg      .Lsos_done
    movl    %esi, %eax
    xorl    %edx, %edx
    divl    %ecx                    # edx = numsSize % i
    testl   %edx, %edx
    jnz     .Lsos_skip
    movl    -4(%rdi,%rcx,4), %r9d
    imull   %r9d, %r9d
    addl    %r9d, %r8d
.Lsos_skip:
    incl    %ecx
    jmp     .Lsos_loop

.Lsos_done:
    movl    %r8d, %eax
    ret
    .size   sumOfSquares, .-sumOfSquares

    .section .note.GNU-stack,"",@progbits