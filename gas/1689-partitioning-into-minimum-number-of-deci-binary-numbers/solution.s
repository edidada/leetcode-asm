# LeetCode 1689. Partitioning Into Minimum Number Of Deci-Binary Numbers
# int minPartitions(char *n)
# deci-binary 是每位为 0 或 1 的十进制数，答案就是字符串中最大的数字。
#
# System V AMD64 ABI: rdi = n, 返回值 eax

    .text
    .globl  minPartitions
    .type   minPartitions, @function
minPartitions:
    xorl    %eax, %eax              # 最大数字
    xorl    %ecx, %ecx

.Lmp_loop:
    movzbl  (%rdi,%rcx), %edx
    testl   %edx, %edx
    je      .Lmp_done
    subl    $48, %edx               # '0'
    cmpl    %eax, %edx
    jle     .Lmp_next
    movl    %edx, %eax
.Lmp_next:
    incl    %ecx
    jmp     .Lmp_loop

.Lmp_done:
    ret
    .size   minPartitions, .-minPartitions

    .section .note.GNU-stack,"",@progbits