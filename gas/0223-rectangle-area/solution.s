# LeetCode 223. Rectangle Area
# int computeArea(int ax1, int ay1, int ax2, int ay2,
#                 int bx1, int by1, int bx2, int by2)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi/esi/edx/ecx/r8d/r9d = ax1/ay1/ax2/ay2/bx1/by1
# 第 7、8 个参数在栈上：pushq %rbx 后位于 16(%rsp)、24(%rsp)

    .text
    .globl  computeArea
    .type   computeArea, @function
computeArea:
    pushq   %rbx
    movl    %edx, %r11d
    subl    %edi, %r11d             # w1
    movl    %ecx, %ebx
    subl    %esi, %ebx              # h1
    imull   %ebx, %r11d             # areaA
    movl    16(%rsp), %eax
    subl    %r8d, %eax              # w2
    movl    24(%rsp), %ebx
    subl    %r9d, %ebx              # h2
    imull   %ebx, %eax              # areaB
    addl    %eax, %r11d             # total
    movl    %edx, %eax
    cmpl    16(%rsp), %eax
    jle     .Lca_m1
    movl    16(%rsp), %eax          # min(ax2, bx2)
.Lca_m1:
    movl    %edi, %ebx
    cmpl    %r8d, %ebx
    jge     .Lca_m2
    movl    %r8d, %ebx              # max(ax1, bx1)
.Lca_m2:
    subl    %ebx, %eax              # overlap width
    jle     .Lca_done
    movl    %ecx, %ebx
    cmpl    24(%rsp), %ebx
    jle     .Lca_m3
    movl    24(%rsp), %ebx          # min(ay2, by2)
.Lca_m3:
    movl    %esi, %edi
    cmpl    %r9d, %edi
    jge     .Lca_m4
    movl    %r9d, %edi              # max(ay1, by1)
.Lca_m4:
    subl    %edi, %ebx              # overlap height
    jle     .Lca_done
    imull   %ebx, %eax
    subl    %eax, %r11d
.Lca_done:
    movl    %r11d, %eax
    popq    %rbx
    ret
    .size   computeArea, .-computeArea

    .section .note.GNU-stack,"",@progbits