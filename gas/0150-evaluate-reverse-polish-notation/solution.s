# LeetCode 150. Evaluate Reverse Polish Notation
# int evalRPN(char **tokens, int tokensSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = tokens, esi = n
# 整数栈 + 手写十进制解析（单字符 token 才可能是运算符）

    .text
    .globl  evalRPN
    .type   evalRPN, @function
evalRPN:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    leaq    rpn_stack(%rip), %r9
    xorl    %r8d, %r8d              # 栈深
    xorl    %ecx, %ecx
.Lrpn_loop:
    cmpl    %esi, %ecx
    jge     .Lrpn_done
    movq    (%rdi,%rcx,8), %r10
    cmpb    $0, 1(%r10)             # 长度 > 1 必是数字
    jne     .Lrpn_number
    movzbl  (%r10), %edx
    cmpl    $43, %edx               # '+'
    je      .Lrpn_add
    cmpl    $45, %edx               # '-'
    je      .Lrpn_sub
    cmpl    $42, %edx               # '*'
    je      .Lrpn_mul
    cmpl    $47, %edx               # '/'
    je      .Lrpn_div
    jmp     .Lrpn_number
.Lrpn_number:
    xorl    %eax, %eax
    xorl    %r11d, %r11d            # 负号标志
    movzbl  (%r10), %edx
    cmpl    $45, %edx
    jne     .Lrpn_digits
    movl    $1, %r11d
    incq    %r10
.Lrpn_digits:
    movzbl  (%r10), %edx
    testb   %dl, %dl
    jz      .Lrpn_push
    subl    $48, %edx
    imull   $10, %eax, %eax
    addl    %edx, %eax
    incq    %r10
    jmp     .Lrpn_digits
.Lrpn_push:
    testl   %r11d, %r11d
    jz      .Lrpn_store
    negl    %eax
.Lrpn_store:
    movl    %eax, (%r9,%r8,4)
    incl    %r8d
    jmp     .Lrpn_next
.Lrpn_add:
    decl    %r8d
    movl    (%r9,%r8,4), %ebx
    decl    %r8d
    movl    (%r9,%r8,4), %eax
    addl    %ebx, %eax
    movl    %eax, (%r9,%r8,4)
    incl    %r8d
    jmp     .Lrpn_next
.Lrpn_sub:
    decl    %r8d
    movl    (%r9,%r8,4), %ebx
    decl    %r8d
    movl    (%r9,%r8,4), %eax
    subl    %ebx, %eax
    movl    %eax, (%r9,%r8,4)
    incl    %r8d
    jmp     .Lrpn_next
.Lrpn_mul:
    decl    %r8d
    movl    (%r9,%r8,4), %ebx
    decl    %r8d
    movl    (%r9,%r8,4), %eax
    imull   %ebx, %eax
    movl    %eax, (%r9,%r8,4)
    incl    %r8d
    jmp     .Lrpn_next
.Lrpn_div:
    decl    %r8d
    movl    (%r9,%r8,4), %ebx
    decl    %r8d
    movl    (%r9,%r8,4), %eax
    cltd
    idivl   %ebx
    movl    %eax, (%r9,%r8,4)
    incl    %r8d
    jmp     .Lrpn_next
.Lrpn_next:
    incl    %ecx
    jmp     .Lrpn_loop
.Lrpn_done:
    movl    (%r9), %eax
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   evalRPN, .-evalRPN

    .bss
    .align  4
rpn_stack:
    .zero   16384

    .section .note.GNU-stack,"",@progbits