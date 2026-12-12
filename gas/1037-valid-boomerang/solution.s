# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1037. Valid Boomerang
    # bool isBoomerang(int **points, int pointsSize, int *pointsColSize)
    # 三点不共线等价于叉积 (p1 - p0) x (p2 - p0) != 0，同时覆盖了重复点的情况。
    #
    # System V AMD64 ABI: rdi = points, esi = pointsSize, rdx = pointsColSize
    .text
    .globl isBoomerang
isBoomerang:
    cmpl $3, %esi
    jl .LisBoomerangno
    movq (%rdi), %rax  # p0
    movq 8(%rdi), %r8  # p1
    movq 16(%rdi), %r9  # p2
    movl (%rax), %ecx  # x0
    movl 4(%rax), %edx  # y0
    movl (%r8), %r10d  # x1
    movl 4(%r8), %r11d  # y1
    subl %ecx, %r10d  # dx1
    subl %edx, %r11d  # dy1
    movl (%r9), %esi  # x2
    movl 4(%r9), %edi  # y2
    subl %ecx, %esi  # dx2
    subl %edx, %edi  # dy2
    movl %r10d, %eax
    imull %edi, %eax  # dx1 * dy2
    movl %r11d, %ecx
    imull %esi, %ecx  # dy1 * dx2
    cmpl %ecx, %eax
    je .LisBoomerangno
    movl $1, %eax
    ret
.LisBoomerangno:
    xorl %eax, %eax
    ret
    .section .note.GNU-stack,"",@progbits

