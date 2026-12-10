# LeetCode 1614. Maximum Nesting Depth of the Parentheses
# int maxDepthString(char *s)
# 扫描字符串，遇到左括号深度加一、遇到右括号深度减一，同时维护最大深度。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  maxDepthString
    .type   maxDepthString, @function
maxDepthString:
    xorl    %eax, %eax              # max depth
    xorl    %edx, %edx              # current depth
    xorl    %ecx, %ecx              # index

.Lmd_loop:
    movzbl  (%rdi,%rcx), %r8d
    testl   %r8d, %r8d
    jz      .Lmd_done
    cmpl    $40, %r8d               # '('
    jne     .Lmd_maybe_close
    incl    %edx
    cmpl    %edx, %eax
    cmovl   %edx, %eax
    jmp     .Lmd_next

.Lmd_maybe_close:
    cmpl    $41, %r8d               # ')'
    jne     .Lmd_next
    decl    %edx

.Lmd_next:
    incl    %ecx
    jmp     .Lmd_loop

.Lmd_done:
    ret
    .size   maxDepthString, .-maxDepthString

    .section .note.GNU-stack,"",@progbits