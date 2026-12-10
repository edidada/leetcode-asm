# LeetCode 1903. Largest Odd Number in String
# char *largestOddNumber(char *num)
# 找到最靠右的奇数字符，截断其后的所有字符；没有奇数位时返回空字符串。
#
# System V AMD64 ABI: rdi = num, 返回值 rax = num

    .text
    .globl  largestOddNumber
    .type   largestOddNumber, @function
largestOddNumber:
    movq    %rdi, %rax              # 返回值
    movq    $-1, %r8                # 最后一个奇数位的下标
    xorl    %ecx, %ecx

.Llo_loop:
    movb    (%rdi,%rcx), %dl
    testb   %dl, %dl
    jz      .Llo_done
    testb   $1, %dl                 # 奇数数字的 ASCII 码也是奇数
    jz      .Llo_next
    movq    %rcx, %r8

.Llo_next:
    incl    %ecx
    jmp     .Llo_loop

.Llo_done:
    testq   %r8, %r8
    js      .Llo_empty
    movb    $0, 1(%rdi,%r8)         # 截断到最后一个奇数位
    ret

.Llo_empty:
    movb    $0, (%rdi)
    ret
    .size   largestOddNumber, .-largestOddNumber

    .section .note.GNU-stack,"",@progbits