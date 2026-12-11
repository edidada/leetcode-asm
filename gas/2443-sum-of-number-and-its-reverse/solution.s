# LeetCode 2443. Sum of Number and Its Reverse
# bool sumOfNumberAndReverse(int num)
# 枚举 0..num 的每个数，检查它加上自身的十进制反转是否等于 num。
#
# System V AMD64 ABI: edi = num, 返回值 al

    .text
    .globl  sumOfNumberAndReverse
    .type   sumOfNumberAndReverse, @function
sumOfNumberAndReverse:
    xorl    %ecx, %ecx              # x
.Lsr_loop:
    cmpl    %edi, %ecx
    jg      .Lsr_no

    movl    %ecx, %eax
    xorl    %r9d, %r9d              # reverse(x)
.Lsr_rev:
    testl   %eax, %eax
    jz      .Lsr_rev_done
    xorl    %edx, %edx
    movl    $10, %r10d
    divl    %r10d                   # eax = eax / 10, edx = 余数
    imull   $10, %r9d
    addl    %edx, %r9d
    jmp     .Lsr_rev
.Lsr_rev_done:
    addl    %ecx, %r9d
    cmpl    %edi, %r9d
    je      .Lsr_yes
    incl    %ecx
    jmp     .Lsr_loop

.Lsr_yes:
    movl    $1, %eax
    ret
.Lsr_no:
    xorl    %eax, %eax
    ret
    .size   sumOfNumberAndReverse, .-sumOfNumberAndReverse

    .section .note.GNU-stack,"",@progbits