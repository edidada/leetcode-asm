# LeetCode 389. Find the Difference
# char findTheDifference(char *s, char *t)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = s, rsi = t, 返回值 al
# 两个字符串所有字符异或，剩下的就是多出来的字符

    .text
    .globl  findTheDifference
    .type   findTheDifference, @function
findTheDifference:
    xorl    %eax, %eax
.Lfd2_loop_s:
    movb    (%rdi), %dl
    testb   %dl, %dl
    jz      .Lfd2_loop_t
    xorb    %dl, %al
    incq    %rdi
    jmp     .Lfd2_loop_s
.Lfd2_loop_t:
    movb    (%rsi), %dl
    testb   %dl, %dl
    jz      .Lfd2_done
    xorb    %dl, %al
    incq    %rsi
    jmp     .Lfd2_loop_t
.Lfd2_done:
    ret
    .size   findTheDifference, .-findTheDifference

    .section .note.GNU-stack,"",@progbits