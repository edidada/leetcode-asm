# LeetCode 1844. Replace All Digits with Characters
# char *replaceAllDigitsWithCharacters(char *s)
# 题目保证偶数下标是字母、奇数下标是数字；把每个数字替换为前一个字母加上该数字。
#
# System V AMD64 ABI: rdi = s, 返回值 rax = s

    .text
    .globl  replaceDigits
    .type   replaceDigits, @function
replaceDigits:
    movq    %rdi, %rax
    leaq    1(%rdi), %rcx           # 从奇数下标开始

.Lrd_loop:
    movb    (%rcx), %dl
    testb   %dl, %dl
    jz      .Lrd_done
    movb    -1(%rcx), %r8b          # 前一个字母
    subb    $48, %dl                # '0'
    addb    %dl, %r8b
    movb    %r8b, (%rcx)
    addq    $2, %rcx                # 跳过下一对
    jmp     .Lrd_loop

.Lrd_done:
    ret
    .size   replaceDigits, .-replaceDigits

    .section .note.GNU-stack,"",@progbits