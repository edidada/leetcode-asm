# LeetCode 387. First Unique Character in a String
# int firstUniqChar(char *s)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, 返回值 eax
# 统计 26 个字母出现次数，再找第一个次数为 1 的下标

    .text
    .globl  firstUniqChar
    .type   firstUniqChar, @function
firstUniqChar:
    leaq    unique_counts(%rip), %r8
    xorl    %ecx, %ecx
.Lfu_zero:
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    cmpl    $26, %ecx
    jl      .Lfu_zero
    xorl    %ecx, %ecx
.Lfu_count:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lfu_scan
    subl    $97, %eax
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lfu_count
.Lfu_scan:
    xorl    %ecx, %ecx
.Lfu_scan_loop:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lfu_not_found
    subl    $97, %eax
    cmpl    $1, (%r8,%rax,4)
    je      .Lfu_found
    incl    %ecx
    jmp     .Lfu_scan_loop
.Lfu_found:
    movl    %ecx, %eax
    ret
.Lfu_not_found:
    movl    $-1, %eax
    ret
    .size   firstUniqChar, .-firstUniqChar

    .bss
    .align  4
unique_counts:
    .zero   104

    .section .note.GNU-stack,"",@progbits