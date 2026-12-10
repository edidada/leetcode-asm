# LeetCode 201. Bitwise AND of Numbers Range
# int rangeBitwiseAnd(int left, int right)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = left, esi = right, 返回值 eax
# 右移对齐求公共前缀，再左移复位

    .text
    .globl  rangeBitwiseAnd
    .type   rangeBitwiseAnd, @function
rangeBitwiseAnd:
    movl    %edi, %eax
    xorl    %ecx, %ecx
.Lra_loop:
    cmpl    %esi, %eax
    je      .Lra_done
    shrl    $1, %eax
    shrl    $1, %esi
    incl    %ecx
    jmp     .Lra_loop
.Lra_done:
    shll    %cl, %eax
    ret
    .size   rangeBitwiseAnd, .-rangeBitwiseAnd

    .section .note.GNU-stack,"",@progbits