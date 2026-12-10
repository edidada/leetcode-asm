# LeetCode 1266. Minimum Time Visiting All Points
# int minTimeToVisitAllPoints(int **points, int pointsSize, int *pointsColSize)
# 两点之间的最短时间为 max(|dx|, |dy|)，累加相邻点即可。
#
# System V AMD64 ABI: rdi = points, esi = pointsSize, rdx = pointsColSize

    .text
    .globl  minTimeToVisitAllPoints
    .type   minTimeToVisitAllPoints, @function
minTimeToVisitAllPoints:
    movq    (%rdi), %r8             # 上一个点
    xorl    %r9d, %r9d              # 结果
    movl    $1, %r10d               # 点下标

.Lmt_loop:
    cmpl    %esi, %r10d
    jge     .Lmt_done
    movq    (%rdi,%r10,8), %r11     # 当前点

    movl    (%r11), %eax
    movl    4(%r11), %ecx
    subl    (%r8), %eax             # dx
    subl    4(%r8), %ecx            # dy

    movl    %eax, %edx
    sarl    $31, %edx
    xorl    %edx, %eax
    subl    %edx, %eax              # |dx|

    movl    %ecx, %edx
    sarl    $31, %edx
    xorl    %edx, %ecx
    subl    %edx, %ecx              # |dy|

    cmpl    %ecx, %eax
    jge     .Lmt_add_dx
    addl    %ecx, %r9d
    jmp     .Lmt_next
.Lmt_add_dx:
    addl    %eax, %r9d

.Lmt_next:
    movq    %r11, %r8
    incl    %r10d
    jmp     .Lmt_loop

.Lmt_done:
    movl    %r9d, %eax
    ret
    .size   minTimeToVisitAllPoints, .-minTimeToVisitAllPoints

    .section .note.GNU-stack,"",@progbits