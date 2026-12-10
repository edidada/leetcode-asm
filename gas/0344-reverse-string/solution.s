# LeetCode 344. Reverse String
# void reverseString(char *s, int sSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, esi = sSize
# 双指针从两端向中间交换字符

    .text
    .globl  reverseString
    .type   reverseString, @function
reverseString:
    testl   %esi, %esi
    jle     .Lrs_done
    xorl    %ecx, %ecx              # left
    leal    -1(%rsi), %edx          # right
.Lrs_loop:
    cmpl    %edx, %ecx
    jge     .Lrs_done
    movb    (%rdi,%rcx), %al
    movb    (%rdi,%rdx), %r8b
    movb    %r8b, (%rdi,%rcx)
    movb    %al, (%rdi,%rdx)
    incl    %ecx
    decl    %edx
    jmp     .Lrs_loop
.Lrs_done:
    ret
    .size   reverseString, .-reverseString

    .section .note.GNU-stack,"",@progbits