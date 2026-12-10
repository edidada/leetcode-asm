# LeetCode 20. Valid Parentheses
# bool isValid(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, 返回值 al
# 静态数组模拟栈

    .text
    .globl  isValid
    .type   isValid, @function
isValid:
    leaq    paren_stack(%rip), %r8
    xorl    %ecx, %ecx              # 栈顶
.Lpar_loop:
    movzbl  (%rdi), %eax
    testb   %al, %al
    jz      .Lpar_end
    cmpb    $'(', %al
    je      .Lpar_push
    cmpb    $'[', %al
    je      .Lpar_push
    cmpb    $'{', %al
    je      .Lpar_push
    testl   %ecx, %ecx
    jz      .Lpar_false
    decl    %ecx
    movb    (%r8,%rcx), %dl         # 栈顶字符
    cmpb    $')', %al
    jne     .Lpar_bracket
    cmpb    $'(', %dl
    jne     .Lpar_false
    jmp     .Lpar_next
.Lpar_bracket:
    cmpb    $']', %al
    jne     .Lpar_brace
    cmpb    $'[', %dl
    jne     .Lpar_false
    jmp     .Lpar_next
.Lpar_brace:
    cmpb    $'{', %dl
    jne     .Lpar_false
    jmp     .Lpar_next
.Lpar_push:
    movb    %al, (%r8,%rcx)
    incl    %ecx
.Lpar_next:
    incq    %rdi
    jmp     .Lpar_loop
.Lpar_end:
    testl   %ecx, %ecx
    sete    %al
    movzbl  %al, %eax
    ret
.Lpar_false:
    xorl    %eax, %eax
    ret
    .size   isValid, .-isValid

    .bss
paren_stack:
    .zero   16384

    .section .note.GNU-stack,"",@progbits