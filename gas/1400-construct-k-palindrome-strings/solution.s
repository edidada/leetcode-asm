# LeetCode 1400. Construct K Palindrome Strings
# bool canConstruct(char *s, int k)
# 长度为 n 的字符串要拆成 k 个回文串，必须满足：
#   1. n >= k；
#   2. 出现奇数次的字符数 <= k，因为每个奇数字符需要占用一个回文串的中心。
#
# System V AMD64 ABI: rdi = s, esi = k, 返回值 eax (bool)

    .text
    .globl  canConstruct
    .type   canConstruct, @function
canConstruct:
    leaq    palindrome_counts(%rip), %r8

    xorl    %ecx, %ecx
    xorl    %eax, %eax
.Lcc_clear:
    cmpl    $26, %ecx
    jge     .Lcc_scan_start
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lcc_clear

.Lcc_scan_start:
    xorl    %ecx, %ecx              # 同时作为字符串长度
.Lcc_scan:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lcc_check_len
    subl    $97, %eax               # 'a'
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lcc_scan

.Lcc_check_len:
    cmpl    %esi, %ecx
    jl      .Lcc_no

    xorl    %edx, %edx              # 奇数频次字符数
    xorl    %eax, %eax
.Lcc_odd:
    cmpl    $26, %eax
    jge     .Lcc_check_odd
    movl    (%r8,%rax,4), %r9d
    testl   $1, %r9d
    jz      .Lcc_odd_next
    incl    %edx
.Lcc_odd_next:
    incl    %eax
    jmp     .Lcc_odd

.Lcc_check_odd:
    cmpl    %esi, %edx
    jg      .Lcc_no
    movl    $1, %eax
    ret

.Lcc_no:
    xorl    %eax, %eax
    ret
    .size   canConstruct, .-canConstruct

    .bss
    .align  4
palindrome_counts:
    .zero   104

    .section .note.GNU-stack,"",@progbits