# LeetCode 744. Find Smallest Letter Greater Than Target
# char nextGreatestLetter(char *letters, int lettersSize, char target)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = letters, esi = size, dl = target, 返回值 al
# 二分查找第一个严格大于 target 的字符，越界则回绕到 letters[0]

    .text
    .globl  nextGreatestLetter
    .type   nextGreatestLetter, @function
nextGreatestLetter:
    xorl    %eax, %eax              # lo
    movl    %esi, %ecx              # hi（开区间）
.Lngl_loop:
    cmpl    %ecx, %eax
    jge     .Lngl_wrap
    leal    (%rax,%rcx), %r8d
    shrl    $1, %r8d                # mid
    movb    (%rdi,%r8), %r9b
    cmpb    %dl, %r9b
    jbe     .Lngl_right
    movl    %r8d, %ecx
    jmp     .Lngl_loop
.Lngl_right:
    leal    1(%r8), %eax
    jmp     .Lngl_loop
.Lngl_wrap:
    cmpl    %esi, %eax
    jl      .Lngl_found
    xorl    %eax, %eax              # 回绕
.Lngl_found:
    movzbl  (%rdi,%rax), %eax
    ret
    .size   nextGreatestLetter, .-nextGreatestLetter

    .section .note.GNU-stack,"",@progbits