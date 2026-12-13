# LeetCode 738. Monotone Increasing Digits
# int monotoneIncreasingDigits(int n)
# GAS (AT&T syntax) / System V AMD64 ABI

    .bss
buf738:
    .zero 16

    .text
    .globl  monotoneIncreasingDigits
    .type   monotoneIncreasingDigits, @function
monotoneIncreasingDigits:
    movl    %edi, %eax
    leaq    buf738(%rip), %r8
    xorl    %ecx, %ecx
.Lmn_d:
    xorl    %edx, %edx
    movl    $10, %r9d
    divl    %r9d
    movb    %dl, (%r8,%rcx)
    incl    %ecx
    testl   %eax, %eax
    jnz     .Lmn_d
    movl    %ecx, %r10d
    xorl    %r9d, %r9d
    movl    $1, %r11d
.Lmn_scan:
    cmpl    %r10d, %r11d
    jge     .Lmn_scand
    movzbl  (%r8,%r11), %eax
    movzbl  -1(%r8,%r11), %edx
    cmpl    %edx, %eax
    jle     .Lmn_sn
    decl    %eax
    movb    %al, (%r8,%r11)
    movl    %r11d, %r9d
.Lmn_sn:
    incl    %r11d
    jmp     .Lmn_scan
.Lmn_scand:
    testl   %r9d, %r9d
    jz      .Lmn_build
    xorl    %ecx, %ecx
.Lmn_f9:
    cmpl    %r9d, %ecx
    jge     .Lmn_build
    movb    $9, (%r8,%rcx)
    incl    %ecx
    jmp     .Lmn_f9
.Lmn_build:
    xorl    %eax, %eax
    movl    %r10d, %ecx
.Lmn_b:
    testl   %ecx, %ecx
    jz      .Lmn_bd
    decl    %ecx
    imull   $10, %eax, %eax
    movzbl  (%r8,%rcx), %edx
    addl    %edx, %eax
    jmp     .Lmn_b
.Lmn_bd:
    ret
    .size   monotoneIncreasingDigits, .-monotoneIncreasingDigits

    .section .note.GNU-stack,"",@progbits
