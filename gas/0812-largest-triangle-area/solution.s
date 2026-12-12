# LeetCode 812. Largest Triangle Area
# double largestTriangleArea(int **points, int pointsSize, int *pointsColSize)
#
# 枚举三点，叉积绝对值取最大，最后除以 2。
#
# System V AMD64 ABI: rdi = points, esi = pointsSize, rdx = pointsColSize,
#                     返回值 xmm0

    .text
    .globl  largestTriangleArea
    .type   largestTriangleArea, @function
largestTriangleArea:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movl    %esi, %r13d             # n
    xorpd   %xmm0, %xmm0
    xorl    %ecx, %ecx
.Llt_i:
    cmpl    %r13d, %ecx
    jge     .Llt_done
    leal    1(%rcx), %edx
.Llt_j:
    cmpl    %r13d, %edx
    jge     .Llt_i_next
    leal    1(%rdx), %r8d
.Llt_k:
    cmpl    %r13d, %r8d
    jge     .Llt_j_next

    movq    (%rdi,%rcx,8), %rax
    movl    (%rax), %r9d
    movl    4(%rax), %r10d
    movq    (%rdi,%rdx,8), %rax
    movl    (%rax), %r11d
    movl    4(%rax), %ebx
    movq    (%rdi,%r8,8), %rax
    movl    (%rax), %r14d
    movl    4(%rax), %ebp

    movl    %r11d, %esi
    subl    %r9d, %esi
    movl    %ebp, %eax
    subl    %r10d, %eax
    imull   %eax, %esi
    movl    %r14d, %r15d
    subl    %r9d, %r15d
    movl    %ebx, %r12d
    subl    %r10d, %r12d
    imull   %r12d, %r15d
    subl    %r15d, %esi
    movl    %esi, %eax
    sarl    $31, %eax
    xorl    %eax, %esi
    subl    %eax, %esi
    cvtsi2sdl %esi, %xmm1
    comisd  %xmm0, %xmm1
    jbe     .Llt_kn
    movapd  %xmm1, %xmm0
.Llt_kn:
    incl    %r8d
    jmp     .Llt_k
.Llt_j_next:
    incl    %edx
    jmp     .Llt_j
.Llt_i_next:
    incl    %ecx
    jmp     .Llt_i
.Llt_done:
    movsd   half(%rip), %xmm1
    mulsd   %xmm1, %xmm0
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   largestTriangleArea, .-largestTriangleArea

    .section .rodata
    .align  8
half:
    .quad   0x3FE0000000000000

    .section .note.GNU-stack,"",@progbits
