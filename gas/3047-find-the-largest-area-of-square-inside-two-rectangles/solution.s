# LeetCode 3047. Find the Largest Area of Square Inside Two Rectangles
# long long largestSquareArea(int **bottomLeft, int bottomLeftSize,
#                             int *bottomLeftColSize,
#                             int **topRight, int topRightSize,
#                             int *topRightColSize)
# 枚举所有矩形对，求交集区域的较小边长，再平方取最大值。
#
# System V AMD64 ABI: rdi = bottomLeft, esi = size, rdx = bottomLeftColSize,
#                     rcx = topRight, r8d = topRightSize, r9 = topRightColSize

    .text
    .globl  largestSquareArea
    .type   largestSquareArea, @function
largestSquareArea:
    pushq   %rbx
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %rbx
    movq    %rcx, %r12
    movl    %esi, %r13d
    xorl    %r14d, %r14d
    xorl    %r8d, %r8d
.Llsa_ol:
    cmpl    %r13d, %r8d
    jge     .Llsa_old
    leal    1(%r8), %r9d
.Llsa_il:
    cmpl    %r13d, %r9d
    jge     .Llsa_ild
    movslq  %r8d, %rax
    movq    (%rbx,%rax,8), %rdi
    movq    (%r12,%rax,8), %rcx
    movslq  %r9d, %rax
    movq    (%rbx,%rax,8), %rsi
    movq    (%r12,%rax,8), %rdx
    movl    (%rdi), %eax
    cmpl    (%rsi), %eax
    jge     .Llsa_x1a
    movl    (%rsi), %eax
.Llsa_x1a:
    movl    (%rcx), %r10d
    cmpl    (%rdx), %r10d
    jle     .Llsa_x2a
    movl    (%rdx), %r10d
.Llsa_x2a:
    subl    %eax, %r10d
    movl    4(%rdi), %eax
    cmpl    4(%rsi), %eax
    jge     .Llsa_y1a
    movl    4(%rsi), %eax
.Llsa_y1a:
    movl    4(%rcx), %r11d
    cmpl    4(%rdx), %r11d
    jle     .Llsa_y2a
    movl    4(%rdx), %r11d
.Llsa_y2a:
    subl    %eax, %r11d
    movl    %r10d, %eax
    cmpl    %eax, %r11d
    jge     .Llsa_m
    movl    %r11d, %eax
.Llsa_m:
    movslq  %eax, %rax
    cmpq    %r14, %rax
    jle     .Llsa_nx
    movq    %rax, %r14
.Llsa_nx:
    incl    %r9d
    jmp     .Llsa_il
.Llsa_ild:
    incl    %r8d
    jmp     .Llsa_ol
.Llsa_old:
    movq    %r14, %rax
    imulq   %r14, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbx
    ret
    .size   largestSquareArea, .-largestSquareArea

    .section .note.GNU-stack,"",@progbits