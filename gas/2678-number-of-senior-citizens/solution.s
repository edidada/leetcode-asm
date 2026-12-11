# LeetCode 2678. Number of Senior Citizens
# int countSeniors(char **details, int detailsSize)
# 每个字符串第 11、12 位（0 起始）是年龄的两位数字，统计年龄 > 60 的人数。
#
# System V AMD64 ABI: rdi = details, esi = detailsSize, 返回值 eax

    .text
    .globl  countSeniors
    .type   countSeniors, @function
countSeniors:
    xorl    %eax, %eax              # count = 0
    xorl    %ecx, %ecx
.Lcs_loop:
    cmpl    %esi, %ecx
    jge     .Lcs_done
    movq    (%rdi,%rcx,8), %r8

    movzbl  11(%r8), %edx
    subl    $48, %edx               # '0'
    imull   $10, %edx
    movzbl  12(%r8), %r9d
    subl    $48, %r9d
    addl    %r9d, %edx

    cmpl    $60, %edx
    jle     .Lcs_next
    incl    %eax
.Lcs_next:
    incl    %ecx
    jmp     .Lcs_loop

.Lcs_done:
    ret
    .size   countSeniors, .-countSeniors

    .section .note.GNU-stack,"",@progbits