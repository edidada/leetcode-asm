# LeetCode 434. Number of Segments in a String
# int countSegments(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 逐字符扫描，从空白进入非空白时计数加一。

    .text
    .globl  countSegments
    .type   countSegments, @function
countSegments:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lns_loop:
    movzbl  (%rdi), %edx
    testb   %dl, %dl
    jz      .Lns_done
    cmpb    $32, %dl
    je      .Lns_sp
    testl   %ecx, %ecx
    jnz     .Lns_nw
    incl    %eax
    movl    $1, %ecx
    jmp     .Lns_nw
.Lns_sp:
    xorl    %ecx, %ecx
.Lns_nw:
    incq    %rdi
    jmp     .Lns_loop
.Lns_done:
    ret
    .size   countSegments, .-countSegments

    .section .note.GNU-stack,"",@progbits
