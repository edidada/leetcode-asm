# LeetCode 1576. Replace All ?'s to Avoid Consecutive Repeating Characters
# char *modifyString(char *s)
# 原地替换每个问号：从 'a' 开始找第一个不等于左右相邻字符的字母。
#
# System V AMD64 ABI: rdi = s, 返回值 rax = s

    .text
    .globl  modifyString
    .type   modifyString, @function
modifyString:
    xorl    %ecx, %ecx              # i = 0

.Lms_loop:
    movb    (%rdi,%rcx), %dl
    testb   %dl, %dl
    jz      .Lms_done
    cmpb    $63, %dl                # '?'
    jne     .Lms_next

    movb    $97, %dl                # 'a'

.Lms_try:
    testl   %ecx, %ecx
    jz      .Lms_check_next
    cmpb    %dl, -1(%rdi,%rcx)
    je      .Lms_bump

.Lms_check_next:
    movb    1(%rdi,%rcx), %r8b
    testb   %r8b, %r8b
    jz      .Lms_store
    cmpb    %dl, %r8b
    je      .Lms_bump

.Lms_store:
    movb    %dl, (%rdi,%rcx)
    jmp     .Lms_next

.Lms_bump:
    incb    %dl
    jmp     .Lms_try

.Lms_next:
    incl    %ecx
    jmp     .Lms_loop

.Lms_done:
    movq    %rdi, %rax
    ret
    .size   modifyString, .-modifyString

    .section .note.GNU-stack,"",@progbits