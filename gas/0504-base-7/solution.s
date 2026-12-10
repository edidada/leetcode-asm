# LeetCode 504. Base 7
# char *convertToBase7(int num)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = num, 返回值 rax
# 反复除以 7 取余，最后反转字符串并补负号

    .text
    .globl  convertToBase7
    .type   convertToBase7, @function
convertToBase7:
    leaq    base7_buffer(%rip), %r8
    testl   %edi, %edi
    jnz     .Lb7_convert
    movb    $48, (%r8)              # '0'
    movb    $0, 1(%r8)
    movq    %r8, %rax
    ret
.Lb7_convert:
    movl    %edi, %eax
    xorl    %ecx, %ecx              # 输出长度
    xorl    %r9d, %r9d              # 负号标志
    testl   %eax, %eax
    jns     .Lb7_digits
    movl    $1, %r9d
    negl    %eax
.Lb7_digits:
    testl   %eax, %eax
    jz      .Lb7_sign
    xorl    %edx, %edx
    movl    $7, %r10d
    divl    %r10d
    addb    $48, %dl
    movb    %dl, (%r8,%rcx)
    incl    %ecx
    jmp     .Lb7_digits
.Lb7_sign:
    testl   %r9d, %r9d
    jz      .Lb7_reverse
    movb    $45, (%r8,%rcx)         # '-'
    incl    %ecx
.Lb7_reverse:
    xorl    %eax, %eax
    leal    -1(%rcx), %edx
.Lb7_rev_loop:
    cmpl    %edx, %eax
    jge     .Lb7_finish
    movb    (%r8,%rax), %r10b
    movb    (%r8,%rdx), %r11b
    movb    %r11b, (%r8,%rax)
    movb    %r10b, (%r8,%rdx)
    incl    %eax
    decl    %edx
    jmp     .Lb7_rev_loop
.Lb7_finish:
    movb    $0, (%r8,%rcx)
    movq    %r8, %rax
    ret
    .size   convertToBase7, .-convertToBase7

    .bss
base7_buffer:
    .zero   16

    .section .note.GNU-stack,"",@progbits