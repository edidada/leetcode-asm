# LeetCode 709. To Lower Case
# char *toLowerCase(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, 返回值 rax = s
# 原地把 'A'..'Z' 转成小写

    .text
    .globl  toLowerCase
    .type   toLowerCase, @function
toLowerCase:
    movq    %rdi, %rax
    xorl    %ecx, %ecx
.Llc_loop:
    movb    (%rdi,%rcx), %dl
    testb   %dl, %dl
    jz      .Llc_done
    cmpb    $65, %dl                # 'A'
    jb      .Llc_next
    cmpb    $90, %dl                # 'Z'
    ja      .Llc_next
    addb    $32, %dl
    movb    %dl, (%rdi,%rcx)
.Llc_next:
    incl    %ecx
    jmp     .Llc_loop
.Llc_done:
    ret
    .size   toLowerCase, .-toLowerCase

    .section .note.GNU-stack,"",@progbits