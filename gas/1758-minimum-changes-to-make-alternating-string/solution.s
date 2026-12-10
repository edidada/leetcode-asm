# LeetCode 1758. Minimum Changes To Make Alternating String
# int minOperationsString(char *s)
# 统计与 0101... 和 1010... 两种交替模式不同的位置数，取较小值。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  minOperationsString
    .type   minOperationsString, @function
minOperationsString:
    xorl    %eax, %eax              # 与 0101... 不同的字符数
    xorl    %ecx, %ecx              # 下标

.Lmo_loop:
    movb    (%rdi,%rcx), %dl
    testb   %dl, %dl
    jz      .Lmo_done
    movb    $48, %r8b               # '0'
    testb   $1, %cl
    jz      .Lmo_compare
    movb    $49, %r8b               # '1'

.Lmo_compare:
    cmpb    %r8b, %dl
    je      .Lmo_next
    incl    %eax

.Lmo_next:
    incl    %ecx
    jmp     .Lmo_loop

.Lmo_done:
    movl    %ecx, %edx              # 字符串长度
    subl    %eax, %edx              # 与 1010... 不同的字符数
    cmpl    %edx, %eax
    cmovg   %edx, %eax
    ret
    .size   minOperationsString, .-minOperationsString

    .section .note.GNU-stack,"",@progbits