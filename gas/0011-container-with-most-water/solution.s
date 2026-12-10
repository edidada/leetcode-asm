# LeetCode 11. Container With Most Water
# int maxArea(int *height, int heightSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = height, esi = heightSize, 返回值 eax
# 双指针从两端收缩，每次移动较短的一侧

    .text
    .globl  maxArea
    .type   maxArea, @function
maxArea:
    xorl    %eax, %eax              # best = 0
    xorl    %ecx, %ecx              # left = 0
    leal    -1(%rsi), %edx          # right = n - 1
.Larea_loop:
    cmpl    %edx, %ecx
    jge     .Larea_done
    movl    (%rdi,%rcx,4), %r8d     # height[left]
    movl    (%rdi,%rdx,4), %r9d     # height[right]
    movl    %r8d, %r10d
    cmpl    %r9d, %r10d
    cmovg   %r9d, %r10d             # min(height[left], height[right])
    movl    %edx, %r11d
    subl    %ecx, %r11d             # right - left
    imull   %r11d, %r10d            # area
    cmpl    %eax, %r10d
    cmovg   %r10d, %eax             # best = max(best, area)
    cmpl    %r9d, %r8d
    jle     .Larea_left
    decl    %edx
    jmp     .Larea_loop
.Larea_left:
    incl    %ecx
    jmp     .Larea_loop
.Larea_done:
    ret
    .size   maxArea, .-maxArea

    .section .note.GNU-stack,"",@progbits