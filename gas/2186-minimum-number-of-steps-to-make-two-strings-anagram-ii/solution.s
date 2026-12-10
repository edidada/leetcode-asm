# LeetCode 2186. Minimum Number of Steps to Make Two Strings Anagram II
# int minSteps(char *s, char *t)
# 统计 s 与 t 中各字母的频次差。对每个字母，多出来的字符都必须删除，
# 因此答案是对所有字母的频次绝对差求和。
#
# System V AMD64 ABI: rdi = s, rsi = t, 返回值 eax

    .text
    .globl  minSteps
    .type   minSteps, @function
minSteps:
    leaq    anagram_diff(%rip), %r8
    xorl    %ecx, %ecx
.Lms_clear:
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    cmpl    $26, %ecx
    jl      .Lms_clear

    xorl    %ecx, %ecx
.Lms_count_s:
    movzbl  (%rdi,%rcx), %eax
    testb   %al, %al
    jz      .Lms_count_t_init
    subl    $97, %eax               # 'a'
    incl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lms_count_s

.Lms_count_t_init:
    xorl    %ecx, %ecx
.Lms_count_t:
    movzbl  (%rsi,%rcx), %eax
    testb   %al, %al
    jz      .Lms_sum_init
    subl    $97, %eax
    decl    (%r8,%rax,4)
    incl    %ecx
    jmp     .Lms_count_t

.Lms_sum_init:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lms_sum:
    cmpl    $26, %ecx
    jge     .Lms_done
    movl    (%r8,%rcx,4), %edx
    testl   %edx, %edx
    jge     .Lms_positive
    negl    %edx
.Lms_positive:
    addl    %edx, %eax
    incl    %ecx
    jmp     .Lms_sum

.Lms_done:
    ret
    .size   minSteps, .-minSteps

    .bss
    .align  4
anagram_diff:
    .zero   104

    .section .note.GNU-stack,"",@progbits