# LeetCode 2894. Divisible and Non-divisible Sums Difference
# int differenceOfSums(int n, int m)
# 遍历 1..n：不能被 m 整除的累加到结果，能被 m 整除的从结果中减去。
#
# System V AMD64 ABI: edi = n, esi = m, 返回值 eax

    .text
    .globl  differenceOfSums
    .type   differenceOfSums, @function
differenceOfSums:
    xorl    %r9d, %r9d              # result
    movl    $1, %ecx
.Lds_loop:
    cmpl    %edi, %ecx
    jg      .Lds_done
    movl    %ecx, %eax
    xorl    %edx, %edx
    divl    %esi                    # edx = i % m
    testl   %edx, %edx
    jz      .Lds_divisible
    addl    %ecx, %r9d
    jmp     .Lds_next
.Lds_divisible:
    subl    %ecx, %r9d
.Lds_next:
    incl    %ecx
    jmp     .Lds_loop
.Lds_done:
    movl    %r9d, %eax
    ret
    .size   differenceOfSums, .-differenceOfSums

    .section .note.GNU-stack,"",@progbits