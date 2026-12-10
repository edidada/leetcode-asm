# LeetCode 1347. Minimum Number of Steps to Make Two Strings Anagram
# int minSteps(char *s, char *t)
# 统计每个字母在 s 与 t 中的出现次数之差。
# s 中多出来的字符数量就是需要替换的次数。
#
# System V AMD64 ABI: rdi = s, rsi = t, 返回值 eax

    .text
    .globl  minSteps
    .type   minSteps, @function
minSteps:
    leaq    anagram_counts(%rip), %r8

    xorl    %ecx, %ecx
    xorl    %eax, %eax
.Lms_clear:
    cmpl    $26, %ecx
    jge     .Lms_scan_start
    movl    %eax, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lms_clear

.Lms_scan_start:
    xorl    %ecx, %ecx
.Lms_scan:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lms_sum_start
    subl    $97, %eax               # 'a'
    incl    (%r8,%rax,4)

    movzbl  (%rsi,%rcx), %eax
    subl    $97, %eax
    decl    (%r8,%rax,4)

    incl    %ecx
    jmp     .Lms_scan

.Lms_sum_start:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lms_sum:
    cmpl    $26, %ecx
    jge     .Lms_done
    movl    (%r8,%rcx,4), %edx
    testl   %edx, %edx
    jle     .Lms_next
    addl    %edx, %eax
.Lms_next:
    incl    %ecx
    jmp     .Lms_sum

.Lms_done:
    ret
    .size   minSteps, .-minSteps

    .bss
    .align  4
anagram_counts:
    .zero   104

    .section .note.GNU-stack,"",@progbits