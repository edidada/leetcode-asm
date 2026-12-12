# LeetCode 856. Score of Parentheses
# int scoreOfParentheses(char *s)
#
# 栈：'(' 压 0；')' 弹出 v，若 v==0 则该对得 1，否则 2v，累加到新的栈顶。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  scoreOfParentheses
    .type   scoreOfParentheses, @function
scoreOfParentheses:
    leaq    stk(%rip), %r8
    xorl    %r9d, %r9d              # sp
    xorl    %ecx, %ecx
.Lsp_loop:
    movzbl  (%rdi,%rcx), %eax
    testl   %eax, %eax
    jz      .Lsp_done
    cmpl    $40, %eax               # '('
    jne     .Lsp_close
    movslq  %r9d, %rax
    movl    $0, (%r8,%rax,4)
    incl    %r9d
    incl    %ecx
    jmp     .Lsp_loop
.Lsp_close:
    decl    %r9d
    movslq  %r9d, %rax
    movl    (%r8,%rax,4), %eax
    testl   %eax, %eax
    jnz     .Lsp_dbl
    movl    $1, %eax
    jmp     .Lsp_acc
.Lsp_dbl:
    addl    %eax, %eax
.Lsp_acc:
    testl   %r9d, %r9d
    jz      .Lsp_pushback
    movslq  %r9d, %rdx
    addl    %eax, -4(%r8,%rdx,4)
    incl    %ecx
    jmp     .Lsp_loop
.Lsp_pushback:
    movl    %eax, (%r8)
    movl    $1, %r9d
    incl    %ecx
    jmp     .Lsp_loop
.Lsp_done:
    movl    (%r8), %eax
    ret
    .size   scoreOfParentheses, .-scoreOfParentheses

    .bss
    .align  4
stk:
    .zero   4000

    .section .note.GNU-stack,"",@progbits