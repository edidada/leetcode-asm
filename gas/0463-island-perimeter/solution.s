# LeetCode 463. Island Perimeter
# int islandPerimeter(int **grid, int gridSize, int *gridColSize)
# GAS (AT&T syntax) / System V AMD64 ABI
#
# 每个陆地格先记 4 条边，相邻两块陆地各减去 2 条共享边。

    .text
    .globl  islandPerimeter
    .type   islandPerimeter, @function
islandPerimeter:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    movq    %rdi, %r12
    movl    %esi, %r13d
    movl    (%rdx), %r14d
    xorl    %r15d, %r15d
    xorl    %ebx, %ebx
.Lip_row:
    cmpl    %r13d, %ebx
    jge     .Lip_done
    xorl    %ebp, %ebp
.Lip_col:
    cmpl    %r14d, %ebp
    jge     .Lip_cold
    movq    (%r12,%rbx,8), %rax
    cmpl    $0, (%rax,%rbp,4)
    je      .Lip_next
    addl    $4, %r15d
    testl   %ebx, %ebx
    jz      .Lip_nu
    movq    -8(%r12,%rbx,8), %rax
    cmpl    $0, (%rax,%rbp,4)
    je      .Lip_nu
    subl    $2, %r15d
.Lip_nu:
    leal    1(%rbx), %eax
    cmpl    %r13d, %eax
    jge     .Lip_nd
    movq    8(%r12,%rbx,8), %rax
    cmpl    $0, (%rax,%rbp,4)
    je      .Lip_nd
    subl    $2, %r15d
.Lip_nd:
    testl   %ebp, %ebp
    jz      .Lip_nl
    movq    (%r12,%rbx,8), %rax
    cmpl    $0, -4(%rax,%rbp,4)
    je      .Lip_nl
    subl    $2, %r15d
.Lip_nl:
    leal    1(%rbp), %eax
    cmpl    %r14d, %eax
    jge     .Lip_next
    movq    (%r12,%rbx,8), %rax
    cmpl    $0, 4(%rax,%rbp,4)
    je      .Lip_next
    subl    $2, %r15d
.Lip_next:
    incl    %ebp
    jmp     .Lip_col
.Lip_cold:
    incl    %ebx
    jmp     .Lip_row
.Lip_done:
    movl    %r15d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   islandPerimeter, .-islandPerimeter

    .section .note.GNU-stack,"",@progbits
