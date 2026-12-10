# LeetCode 1232. Check If It Is a Straight Line
# bool checkStraightLine(int **coordinates, int coordinatesSize,
#                        int *coordinatesColSize)
# 取前两个点确定方向向量 (dx, dy)，其余点必须满足叉积为 0：
# (x - x0) * dy == (y - y0) * dx。
#
# System V AMD64 ABI: rdi = coordinates, esi = coordinatesSize,
#                     rdx = coordinatesColSize, 返回值 eax (0/1)

    .text
    .globl  checkStraightLine
    .type   checkStraightLine, @function
checkStraightLine:
    movq    (%rdi), %r8             # p0
    movq    8(%rdi), %r9            # p1

    movl    (%r8), %eax             # x0
    movl    4(%r8), %ecx            # y0
    movl    (%r9), %edx             # x1
    movl    4(%r9), %r10d           # y1

    movl    %edx, %r11d
    subl    %eax, %r11d             # dx = x1 - x0
    movl    %r10d, %r8d
    subl    %ecx, %r8d              # dy = y1 - y0

    movslq  %r11d, %r11
    movslq  %r8d, %r8
    movslq  %eax, %r9               # x0
    movslq  %ecx, %r10              # y0

    movl    $2, %ecx                # 从第 3 个点开始
.Lsl_loop:
    cmpl    %esi, %ecx
    jge     .Lsl_true
    movq    (%rdi,%rcx,8), %rax
    movslq  (%rax), %rdx            # x
    movslq  4(%rax), %rax           # y
    subq    %r9, %rdx               # x - x0
    subq    %r10, %rax              # y - y0
    imulq   %r8, %rdx               # (x - x0) * dy
    imulq   %r11, %rax              # (y - y0) * dx
    cmpq    %rax, %rdx
    jne     .Lsl_false
    incl    %ecx
    jmp     .Lsl_loop

.Lsl_true:
    movl    $1, %eax
    ret
.Lsl_false:
    xorl    %eax, %eax
    ret
    .size   checkStraightLine, .-checkStraightLine

    .section .note.GNU-stack,"",@progbits