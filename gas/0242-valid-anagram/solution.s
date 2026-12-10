# LeetCode 242. Valid Anagram
# bool isAnagram(char *s, char *t)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, rsi = t, 返回值 al
# 26 字母计数：s 累加、t 抵消，最后要求计数全为 0 且长度相同

    .text
    .globl  isAnagram
    .type   isAnagram, @function
isAnagram:
    leaq    anagram_counts(%rip), %r8
    xorl    %ecx, %ecx
.Lan_zero:
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    cmpl    $26, %ecx
    jl      .Lan_zero
    xorl    %ecx, %ecx
.Lan_count_s:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lan_start_t
    subl    $97, %eax               # - 'a'
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lan_count_s
.Lan_start_t:
    movl    %ecx, %r9d              # s 的长度
    xorl    %ecx, %ecx
.Lan_count_t:
    movzbl  (%rsi,%rcx), %eax
    testb   %al, %al
    jz      .Lan_check_length
    subl    $97, %eax
    decl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lan_count_t
.Lan_check_length:
    cmpl    %r9d, %ecx
    jne     .Lan_false
    xorl    %ecx, %ecx
.Lan_verify:
    cmpl    $0, (%r8,%rcx,4)
    jne     .Lan_false
    incl    %ecx
    cmpl    $26, %ecx
    jl      .Lan_verify
    movl    $1, %eax
    ret
.Lan_false:
    xorl    %eax, %eax
    ret
    .size   isAnagram, .-isAnagram

    .bss
    .align  4
anagram_counts:
    .zero   104

    .section .note.GNU-stack,"",@progbits