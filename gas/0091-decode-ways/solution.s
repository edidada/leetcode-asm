# LeetCode 91. Decode Ways
# int numDecodings(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, 返回值 eax
# 两变量滚动 DP：单字符解码 + 双字符解码

    .text
    .globl  numDecodings
    .type   numDecodings, @function
numDecodings:
    movzbl  (%rdi), %eax
    testb   %al, %al
    jz      .Ldw_zero
    movl    $1, %r8d                # f(i-2)
    xorl    %r9d, %r9d              # f(i-1)
    cmpb    $48, %al                # 首字符为 '0'
    je      .Ldw_start
    movl    $1, %r9d
.Ldw_start:
    movl    $1, %ecx
.Ldw_loop:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Ldw_done
    xorl    %r10d, %r10d
    cmpb    $48, %al
    je      .Ldw_no_single
    addl    %r9d, %r10d             # 单独解码当前字符
.Ldw_no_single:
    movl    %ecx, %edx
    decl    %edx
    movzbl  (%rdi,%rdx), %r11d
    cmpb    $49, %r11d              # 前一位 '1'
    je      .Ldw_pair
    cmpb    $50, %r11d              # 前一位 '2'
    jne     .Ldw_after_pair
    cmpb    $54, %al                # 当前位 <= '6'
    jg      .Ldw_after_pair
.Ldw_pair:
    addl    %r8d, %r10d             # 与前一位组合解码
.Ldw_after_pair:
    movl    %r9d, %r8d
    movl    %r10d, %r9d
    incl    %ecx
    jmp     .Ldw_loop
.Ldw_done:
    movl    %r9d, %eax
    ret
.Ldw_zero:
    xorl    %eax, %eax
    ret
    .size   numDecodings, .-numDecodings

    .section .note.GNU-stack,"",@progbits