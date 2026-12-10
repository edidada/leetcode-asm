# LeetCode 28. Find the Index of the First Occurrence in a String
# int strStr(char *haystack, char *needle)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = haystack, rsi = needle, 返回值 eax
# 逐个起点暴力匹配，needle 为空返回 0

    .text
    .globl  strStr
    .type   strStr, @function
strStr:
    movzbl  (%rsi), %edx
    testb   %dl, %dl
    jz      .Lss_empty
    xorl    %ecx, %ecx              # 起点 i
.Lss_outer:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lss_none
    xorl    %r8d, %r8d              # j
.Lss_inner:
    movzbl  (%rsi,%r8), %edx
    testb   %dl, %dl
    jz      .Lss_found
    leaq    (%rcx,%r8), %r10
    movzbl  (%rdi,%r10), %eax
    cmpb    %dl, %al
    jne     .Lss_next
    incl    %r8d
    jmp     .Lss_inner
.Lss_next:
    incl    %ecx
    jmp     .Lss_outer
.Lss_found:
    movl    %ecx, %eax
    ret
.Lss_none:
    movl    $-1, %eax
    ret
.Lss_empty:
    xorl    %eax, %eax
    ret
    .size   strStr, .-strStr

    .section .note.GNU-stack,"",@progbits