# LeetCode 168. Excel Sheet Column Title
# char *convertToTitle(int columnNumber)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = columnNumber, 返回值 rax
# 反复 (n-1) % 26 取字母，逆序写入静态缓冲区

    .text
    .globl  convertToTitle
    .type   convertToTitle, @function
convertToTitle:
    leaq    ct_tmp(%rip), %r8
    xorl    %ecx, %ecx
    movl    %edi, %eax
    testl   %eax, %eax
    jle     .Lct_rev_setup
.Lct_loop:
    cmpl    $0, %eax
    jle     .Lct_rev_setup
    decl    %eax
    xorl    %edx, %edx
    movl    $26, %r9d
    divl    %r9d
    addl    $65, %edx               # 转成 'A'..
    movb    %dl, (%r8,%rcx)
    incl    %ecx
    jmp     .Lct_loop
.Lct_rev_setup:
    leaq    ct_buf(%rip), %r9
    xorl    %edx, %edx
.Lct_rev:
    cmpl    %ecx, %edx
    jge     .Lct_term
    movl    %ecx, %esi
    decl    %esi
    subl    %edx, %esi
    movb    (%r8,%rsi), %al
    movb    %al, (%r9,%rdx)
    incl    %edx
    jmp     .Lct_rev
.Lct_term:
    movb    $0, (%r9,%rdx)
    movq    %r9, %rax
    ret
    .size   convertToTitle, .-convertToTitle

    .bss
ct_tmp:
    .zero   16
ct_buf:
    .zero   16

    .section .note.GNU-stack,"",@progbits