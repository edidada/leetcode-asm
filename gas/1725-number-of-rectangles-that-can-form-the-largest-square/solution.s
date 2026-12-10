# LeetCode 1725. Number of Rectangles That Can Form the Largest Square
# int countGoodRectangles(int **rectangles, int rectanglesSize,
#                         int *rectanglesColSize)
# 每个矩形能形成的最大正方形边长为 min(w, h)；统计最大边长出现的次数。
#
# System V AMD64 ABI: rdi = rectangles, esi = rectanglesSize,
#                     rdx = rectanglesColSize

    .text
    .globl  countGoodRectangles
    .type   countGoodRectangles, @function
countGoodRectangles:
    xorl    %eax, %eax              # max side
    xorl    %edx, %edx              # count
    xorl    %ecx, %ecx              # i = 0

.Lcr_loop:
    cmpl    %esi, %ecx
    jge     .Lcr_done
    movq    (%rdi,%rcx,8), %r8
    movl    (%r8), %r9d
    movl    4(%r8), %r10d
    cmpl    %r10d, %r9d
    cmovg   %r10d, %r9d             # r9d = min(width, height)
    cmpl    %eax, %r9d
    jg      .Lcr_new_max
    jne     .Lcr_next
    incl    %edx
    jmp     .Lcr_next

.Lcr_new_max:
    movl    %r9d, %eax
    movl    $1, %edx

.Lcr_next:
    incl    %ecx
    jmp     .Lcr_loop

.Lcr_done:
    movl    %edx, %eax
    ret
    .size   countGoodRectangles, .-countGoodRectangles

    .section .note.GNU-stack,"",@progbits