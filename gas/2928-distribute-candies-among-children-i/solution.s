# LeetCode 2928. Distribute Candies Among Children I
# int distributeCandies(int n, int limit)
# 枚举前两个孩子拿到的糖果数，第三个孩子的数量由总和确定，
# 并检查三个数量都不超过 limit。
#
# System V AMD64 ABI: edi = n, esi = limit, 返回值 eax

    .text
    .globl  distributeCandies
    .type   distributeCandies, @function
distributeCandies:
    xorl    %eax, %eax              # count = 0
    xorl    %ecx, %ecx              # a = 0

.Ldc_outer:
    cmpl    %esi, %ecx
    jg      .Ldc_done
    xorl    %edx, %edx              # b = 0

.Ldc_inner:
    cmpl    %esi, %edx
    jg      .Ldc_next_a
    movl    %edi, %r8d
    subl    %ecx, %r8d
    subl    %edx, %r8d              # c = n - a - b
    js      .Ldc_next_b
    cmpl    %esi, %r8d
    jg      .Ldc_next_b
    incl    %eax

.Ldc_next_b:
    incl    %edx
    jmp     .Ldc_inner

.Ldc_next_a:
    incl    %ecx
    jmp     .Ldc_outer

.Ldc_done:
    ret
    .size   distributeCandies, .-distributeCandies

    .section .note.GNU-stack,"",@progbits