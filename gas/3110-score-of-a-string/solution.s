# LeetCode 3110. Score of a String
# int scoreOfString(char *s)
# 累加相邻字符 ASCII 码之差的绝对值。
#
# System V AMD64 ABI: rdi = s, 返回值 eax

    .text
    .globl  scoreOfString
    .type   scoreOfString, @function
scoreOfString:
    xorl    %eax, %eax              # sum = 0
    xorl    %ecx, %ecx              # i = 0

.Lsos_loop:
    movzbl  (%rdi,%rcx), %edx       # s[i]
    testl   %edx, %edx
    je      .Lsos_done
    movzbl  1(%rdi,%rcx), %r8d      # s[i + 1]
    testl   %r8d, %r8d
    je      .Lsos_done
    subl    %r8d, %edx              # diff = s[i] - s[i + 1]
    movl    %edx, %r9d
    sarl    $31, %r9d               # sign mask
    xorl    %r9d, %edx
    subl    %r9d, %edx              # |diff|
    addl    %edx, %eax
    incl    %ecx
    jmp     .Lsos_loop

.Lsos_done:
    ret
    .size   scoreOfString, .-scoreOfString

    .section .note.GNU-stack,"",@progbits