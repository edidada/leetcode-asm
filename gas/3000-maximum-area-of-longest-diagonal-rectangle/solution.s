# LeetCode 3000. Maximum Area of Longest Diagonal Rectangle
# int areaOfMaxDiagonal(int **dimensions, int dimensionsSize, int *dimensionsColSize)
# 对角线平方 d2 = w^2 + h^2。先选 d2 最大的矩形；d2 相同时选面积最大的。
#
# System V AMD64 ABI: rdi = dimensions, esi = dimensionsSize, rdx = dimensionsColSize

    .text
    .globl  areaOfMaxDiagonal
    .type   areaOfMaxDiagonal, @function
areaOfMaxDiagonal:
    xorl    %eax, %eax              # best area
    xorl    %r9d, %r9d              # best d2
    xorl    %ecx, %ecx              # index
.Lamd_loop:
    cmpl    %esi, %ecx
    jge     .Lamd_done
    movq    (%rdi,%rcx,8), %r8      # dimensions[i]
    movl    (%r8), %r10d            # width
    movl    4(%r8), %r11d           # height

    movl    %r10d, %edx
    imull   %r10d, %edx
    movl    %r11d, %r8d
    imull   %r11d, %r8d
    addl    %r8d, %edx              # d2 = w^2 + h^2

    cmpl    %r9d, %edx
    jg      .Lamd_better
    jne     .Lamd_next
    # d2 相同，比较面积
    movl    %r10d, %r8d
    imull   %r11d, %r8d
    cmpl    %eax, %r8d
    jle     .Lamd_next
    movl    %r8d, %eax
    jmp     .Lamd_next

.Lamd_better:
    movl    %edx, %r9d
    movl    %r10d, %eax
    imull   %r11d, %eax
.Lamd_next:
    incl    %ecx
    jmp     .Lamd_loop

.Lamd_done:
    ret
    .size   areaOfMaxDiagonal, .-areaOfMaxDiagonal

    .section .note.GNU-stack,"",@progbits