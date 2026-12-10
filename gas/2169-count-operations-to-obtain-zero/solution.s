# LeetCode 2169. Count Operations to Obtain Zero
# int countOperations(int num1, int num2)
# 每次用较大数减去较小数，直到其中一个变成 0，统计操作次数。
#
# System V AMD64 ABI: edi = num1, esi = num2, 返回值 eax

    .text
    .globl  countOperations
    .type   countOperations, @function
countOperations:
    xorl    %eax, %eax              # 操作次数
.Lco_loop:
    testl   %edi, %edi
    jz      .Lco_done
    testl   %esi, %esi
    jz      .Lco_done
    incl    %eax
    cmpl    %esi, %edi
    jb      .Lco_smaller
    subl    %esi, %edi              # num1 不小于 num2
    jmp     .Lco_loop
.Lco_smaller:
    subl    %edi, %esi              # num1 小于 num2
    jmp     .Lco_loop
.Lco_done:
    ret
    .size   countOperations, .-countOperations

    .section .note.GNU-stack,"",@progbits