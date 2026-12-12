# LeetCode 836. Rectangle Overlap
# bool isRectangleOverlap(int *rec1, int rec1Size, int *rec2, int rec2Size)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = rec1, rsi = rec1Size, rdx = rec2, rcx = rec2Size
# 矩形格式 [x1, y1, x2, y2]；两个矩形重叠当且仅当 x、y 两个方向区间都相交

    .text
    .globl  isRectangleOverlap
    .type   isRectangleOverlap, @function
isRectangleOverlap:
    movl    (%rdx), %eax            # rec2.x1
    cmpl    8(%rdi), %eax           # rec1.x2
    jge     .Lro_false
    movl    (%rdi), %eax            # rec1.x1
    cmpl    8(%rdx), %eax           # rec2.x2
    jge     .Lro_false
    movl    4(%rdx), %eax           # rec2.y1
    cmpl    12(%rdi), %eax          # rec1.y2
    jge     .Lro_false
    movl    4(%rdi), %eax           # rec1.y1
    cmpl    12(%rdx), %eax          # rec2.y2
    jge     .Lro_false
    movl    $1, %eax
    ret
.Lro_false:
    xorl    %eax, %eax
    ret
    .size   isRectangleOverlap, .-isRectangleOverlap

    .section .note.GNU-stack,"",@progbits
