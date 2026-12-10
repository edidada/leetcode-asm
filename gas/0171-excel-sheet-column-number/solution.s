# LeetCode 171. Excel Sheet Column Number
# int titleToNumber(char *columnTitle)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = columnTitle, 返回值 eax
# 从左到右按 26 进制累加

    .text
    .globl  titleToNumber
    .type   titleToNumber, @function
titleToNumber:
    xorl    %eax, %eax
.Ltn_loop:
    movzbl  (%rdi), %edx
    testb   %dl, %dl
    jz      .Ltn_done
    imull   $26, %eax, %eax
    subl    $64, %edx               # 'A' 映射为 1
    addl    %edx, %eax
    incq    %rdi
    jmp     .Ltn_loop
.Ltn_done:
    ret
    .size   titleToNumber, .-titleToNumber

    .section .note.GNU-stack,"",@progbits