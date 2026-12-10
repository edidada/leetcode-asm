# LeetCode 405. Convert a Number to Hexadecimal
# char *toHex(int num)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = num, 返回值 rax
# 按 32 位无符号数每 4 位取一个十六进制字符，最后反转

    .text
    .globl  toHex
    .type   toHex, @function
toHex:
    leaq    hex_buffer(%rip), %r8
    movl    %edi, %eax              # 32 位无符号视角
    testl   %eax, %eax
    jnz     .Lhx_convert
    movb    $48, (%r8)              # '0'
    movb    $0, 1(%r8)
    movq    %r8, %rax
    ret
.Lhx_convert:
    leaq    hex_digits(%rip), %r9
    xorl    %ecx, %ecx
.Lhx_loop:
    testl   %eax, %eax
    jz      .Lhx_reverse
    movl    %eax, %edx
    andl    $15, %edx
    movb    (%r9,%rdx), %dl
    movb    %dl, (%r8,%rcx)
    incl    %ecx
    shrl    $4, %eax
    jmp     .Lhx_loop
.Lhx_reverse:
    xorl    %eax, %eax
    leal    -1(%rcx), %edx
.Lhx_rev_loop:
    cmpl    %edx, %eax
    jge     .Lhx_finish
    movb    (%r8,%rax), %r10b
    movb    (%r8,%rdx), %r11b
    movb    %r11b, (%r8,%rax)
    movb    %r10b, (%r8,%rdx)
    incl    %eax
    decl    %edx
    jmp     .Lhx_rev_loop
.Lhx_finish:
    movb    $0, (%r8,%rcx)          # 终止符
    movq    %r8, %rax
    ret
    .size   toHex, .-toHex

    .section .rodata
hex_digits:
    .ascii  "0123456789abcdef"

    .bss
hex_buffer:
    .zero   9

    .section .note.GNU-stack,"",@progbits