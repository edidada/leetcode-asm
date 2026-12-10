# LeetCode 1342. Number of Steps to Reduce a Number to Zero
# int numberOfSteps(int num)
# 偶数除以 2，奇数减 1，统计步数。
#
# System V AMD64 ABI: edi = num, 返回值 eax

    .text
    .globl  numberOfSteps
    .type   numberOfSteps, @function
numberOfSteps:
    xorl    %eax, %eax

.Lns_loop:
    testl   %edi, %edi
    jz      .Lns_done
    testl   $1, %edi
    jz      .Lns_even
    decl    %edi
    jmp     .Lns_count

.Lns_even:
    shrl    $1, %edi

.Lns_count:
    incl    %eax
    jmp     .Lns_loop

.Lns_done:
    ret
    .size   numberOfSteps, .-numberOfSteps

    .section .note.GNU-stack,"",@progbits