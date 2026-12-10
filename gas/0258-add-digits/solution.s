# LeetCode 258. Add Digits
# int addDigits(int num)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = num, 返回值 eax
# 数根公式：num == 0 ? 0 : 1 + (num - 1) % 9

    .text
    .globl  addDigits
    .type   addDigits, @function
addDigits:
    testl   %edi, %edi
    jz      .Lad_zero
    leal    -1(%rdi), %eax
    xorl    %edx, %edx
    movl    $9, %ecx
    divl    %ecx
    leal    1(%rdx), %eax
    ret
.Lad_zero:
    xorl    %eax, %eax
    ret
    .size   addDigits, .-addDigits

    .section .note.GNU-stack,"",@progbits