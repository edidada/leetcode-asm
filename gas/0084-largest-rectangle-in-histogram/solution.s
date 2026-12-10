# LeetCode 84. Largest Rectangle in Histogram
# int largestRectangleArea(int *heights, int heightsSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = heights, esi = n
# 单调递增栈：每弹出一次用宽度结算面积

    .text
    .globl  largestRectangleArea
    .type   largestRectangleArea, @function
largestRectangleArea:
    pushq   %rbx
    leaq    lr_stack(%rip), %r8
    xorl    %r9d, %r9d              # 栈深
    xorl    %r10d, %r10d            # best
    xorl    %ecx, %ecx              # i（取到 n，末尾哨兵高度 0）
.Llr_loop:
    cmpl    %esi, %ecx
    jg      .Llr_done
    xorl    %edx, %edx
    cmpl    %esi, %ecx
    jge     .Llr_cur_ready
    movl    (%rdi,%rcx,4), %edx     # 当前高度
.Llr_cur_ready:
.Llr_pop:
    testl   %r9d, %r9d
    jz      .Llr_push
    movl    -4(%r8,%r9,4), %eax     # 栈顶下标
    movl    (%rdi,%rax,4), %r11d    # 栈顶高度
    cmpl    %edx, %r11d
    jle     .Llr_push
    decl    %r9d
    movl    %r11d, %ebx             # 高度
    testl   %r9d, %r9d
    jz      .Llr_width_all
    movl    -4(%r8,%r9,4), %r11d    # 新的栈顶下标
    movl    %ecx, %eax
    subl    %r11d, %eax
    decl    %eax                    # 宽度 = i - stack.top - 1
    jmp     .Llr_area
.Llr_width_all:
    movl    %ecx, %eax              # 宽度 = i
.Llr_area:
    imull   %eax, %ebx
    cmpl    %r10d, %ebx
    jle     .Llr_pop
    movl    %ebx, %r10d
    jmp     .Llr_pop
.Llr_push:
    movl    %ecx, (%r8,%r9,4)
    incl    %r9d
    incl    %ecx
    jmp     .Llr_loop
.Llr_done:
    movl    %r10d, %eax
    popq    %rbx
    ret
    .size   largestRectangleArea, .-largestRectangleArea

    .bss
    .align  4
lr_stack:
    .zero   40008

    .section .note.GNU-stack,"",@progbits