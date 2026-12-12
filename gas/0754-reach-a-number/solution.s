# LeetCode 754. Reach a Number
# int reachNumber(int target)
# 走到第 k 步时总位移为 k(k+1)/2 且与总和同奇偶即可
# （多出的距离可以靠翻转某一步抵消 2 的倍数）。
#
# System V AMD64 ABI: edi = target, 返回值 eax

    .text
    .globl  reachNumber
    .type   reachNumber, @function
reachNumber:
    movl    %edi, %eax
    cltd
    xorl    %edx, %eax
    subl    %edx, %eax              # |target|
    movl    %eax, %r8d              # t
    xorl    %ecx, %ecx              # k
    xorl    %r9d, %r9d              # sum
.Lrn_loop:
    cmpl    %r8d, %r9d
    jge     .Lrn_check
    incl    %ecx
    addl    %ecx, %r9d
    jmp     .Lrn_loop
.Lrn_check:
    movl    %r9d, %eax
    subl    %r8d, %eax
    testl   $1, %eax
    jz      .Lrn_done
    incl    %ecx
    addl    %ecx, %r9d
    jmp     .Lrn_check
.Lrn_done:
    movl    %ecx, %eax
    ret
    .size   reachNumber, .-reachNumber

    .section .note.GNU-stack,"",@progbits
