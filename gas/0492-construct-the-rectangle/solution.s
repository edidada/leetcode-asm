# LeetCode 492. Construct the Rectangle
# int *constructRectangle(int area, int *returnSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# edi = area, rsi = returnSize
# 从 floor(sqrt(area)) 向下找第一个能整除 area 的宽度

    .text
    .globl  constructRectangle
    .type   constructRectangle, @function
constructRectangle:
    leaq    rectangle_result(%rip), %r8
    movl    $2, (%rsi)
    xorl    %ecx, %ecx              # 候选宽度
.Lcr_sqrt:
    leal    1(%rcx), %edx
    movl    %edx, %eax
    imull   %edx, %eax
    cmpl    %edi, %eax
    jg      .Lcr_search
    movl    %edx, %ecx
    jmp     .Lcr_sqrt
.Lcr_search:
    movl    %edi, %eax
    xorl    %edx, %edx
    divl    %ecx
    testl   %edx, %edx
    jz      .Lcr_found
    decl    %ecx
    jmp     .Lcr_search
.Lcr_found:
    movl    %eax, (%r8)             # L
    movl    %ecx, 4(%r8)            # W
    movq    %r8, %rax
    ret
    .size   constructRectangle, .-constructRectangle

    .bss
    .align  4
rectangle_result:
    .zero   8

    .section .note.GNU-stack,"",@progbits