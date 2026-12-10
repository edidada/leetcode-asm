# LeetCode 1779. Find Nearest Point That Has the Same X or Y Coordinate
# int nearestValidPoint(int x, int y, int **points, int pointsSize,
#                       int *pointsColSize)
# 遍历所有点，只考虑与 (x, y) 同 x 或同 y 的点，取曼哈顿距离最小者；
# 距离相同时保留下标更小的点。
#
# System V AMD64 ABI: edi = x, esi = y, rdx = points, ecx = pointsSize,
#                     r8 = pointsColSize, 返回值 eax

    .text
    .globl  nearestValidPoint
    .type   nearestValidPoint, @function
nearestValidPoint:
    pushq   %r12
    pushq   %r13

    xorl    %r9d, %r9d              # 下标 i
    movl    $0x7fffffff, %r10d      # 最小距离
    movl    $-1, %r11d              # 最小距离对应的下标

.Lnv_loop:
    cmpl    %ecx, %r9d
    jge     .Lnv_done
    movq    (%rdx,%r9,8), %rax
    movl    (%rax), %r8d            # px
    movl    4(%rax), %r12d          # py

    cmpl    %edi, %r8d
    je      .Lnv_valid
    cmpl    %esi, %r12d
    jne     .Lnv_next

.Lnv_valid:
    subl    %edi, %r8d              # px - x
    movl    %r8d, %r13d
    negl    %r13d
    cmovs   %r8d, %r13d             # |px - x|

    subl    %esi, %r12d             # py - y
    movl    %r12d, %eax
    negl    %eax
    cmovs   %r12d, %eax             # |py - y|

    addl    %eax, %r13d             # 曼哈顿距离
    cmpl    %r10d, %r13d
    jge     .Lnv_next               # 只有严格更小才更新，保证取最小下标
    movl    %r13d, %r10d
    movl    %r9d, %r11d

.Lnv_next:
    incl    %r9d
    jmp     .Lnv_loop

.Lnv_done:
    movl    %r11d, %eax
    popq    %r13
    popq    %r12
    ret
    .size   nearestValidPoint, .-nearestValidPoint

    .section .note.GNU-stack,"",@progbits