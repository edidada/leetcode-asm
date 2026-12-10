# LeetCode 1021. Remove Outermost Parentheses
# char *removeOuterParentheses(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, 返回值 rax
# 深度计数器：只有深度大于 0 时才把字符写入结果缓冲区

    .text
    .globl  removeOuterParentheses
    .type   removeOuterParentheses, @function
removeOuterParentheses:
    leaq    rop_res(%rip), %r8
    xorl    %ecx, %ecx              # 输入下标
    xorl    %edx, %edx              # 深度
    xorl    %r9d, %r9d              # 输出下标
.Lrop_loop:
    movb    (%rdi,%rcx), %al
    testb   %al, %al
    jz      .Lrop_done
    cmpb    $40, %al                # '('
    jne     .Lrop_close
    testl   %edx, %edx
    jz      .Lrop_open_skip
    movb    %al, (%r8,%r9)
    incl    %r9d
.Lrop_open_skip:
    incl    %edx
    jmp     .Lrop_next
.Lrop_close:
    decl    %edx
    testl   %edx, %edx
    jz      .Lrop_next
    movb    %al, (%r8,%r9)
    incl    %r9d
.Lrop_next:
    incl    %ecx
    jmp     .Lrop_loop
.Lrop_done:
    movb    $0, (%r8,%r9)
    movq    %r8, %rax
    ret
    .size   removeOuterParentheses, .-removeOuterParentheses

    .bss
rop_res:
    .zero   100001

    .section .note.GNU-stack,"",@progbits