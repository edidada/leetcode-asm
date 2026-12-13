# LeetCode 504. Base 7
# char *convertToBase7(int num)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 从缓冲区尾部向前写余数，再补负号。

    .bss
    .align  8
buf504:
    .zero   64

    .text
    .globl  convertToBase7
    .type   convertToBase7, @function
convertToBase7:
    movl    %edi, %eax
    leaq    buf504+20(%rip), %rdi
    movb    $0, (%rdi)
    xorl    %ecx, %ecx
    testl   %eax, %eax
    jns     .Lb7_pos
    movl    $1, %ecx
    negl    %eax
.Lb7_pos:
    movl    $7, %r8d
.Lb7_dl:
    xorl    %edx, %edx
    divl    %r8d
    addb    $48, %dl
    decq    %rdi
    movb    %dl, (%rdi)
    testl   %eax, %eax
    jnz     .Lb7_dl
    testl   %ecx, %ecx
    jz      .Lb7_done
    decq    %rdi
    movb    $45, (%rdi)
.Lb7_done:
    movq    %rdi, %rax
    ret
    .size   convertToBase7, .-convertToBase7

    .section .note.GNU-stack,"",@progbits
