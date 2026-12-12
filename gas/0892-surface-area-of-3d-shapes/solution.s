# LeetCode 892. Surface Area of 3D Shapes
# int surfaceArea(int **grid, int gridSize, int *gridColSize)
#
# 每个高 h 的柱子贡献 2 + 4h，再减去与右/下邻居贴合被遮住的面 2*min(h1,h2)。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

    .text
    .globl  surfaceArea
    .type   surfaceArea, @function
surfaceArea:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    %rdi, %rbx
    movl    %esi, %r12d             # n（行）
    movl    (%rdx), %r13d           # n（列）
    xorl    %r14d, %r14d            # 面积
    xorl    %r15d, %r15d            # 行
.Lsa2_row:
    cmpl    %r12d, %r15d
    jge     .Lsa2_done
    xorl    %ebp, %ebp              # 列
.Lsa2_col:
    cmpl    %r13d, %ebp
    jge     .Lsa2_rowd
    movslq  %r15d, %rax
    movq    (%rbx,%rax,8), %rsi
    movslq  %ebp, %rax
    movl    (%rsi,%rax,4), %edx     # h
    testl   %edx, %edx
    jz      .Lsa2_next
    leal    2(,%rdx,4), %eax
    addl    %eax, %r14d
    # 与右侧邻居
    movl    %ebp, %ecx
    incl    %ecx
    cmpl    %r13d, %ecx
    jge     .Lsa2_nodown
    movslq  %r15d, %rax
    movq    (%rbx,%rax,8), %rsi
    movslq  %ecx, %rax
    movl    (%rsi,%rax,4), %eax
    cmpl    %edx, %eax
    jle     .Lsa2_rmin
    movl    %edx, %eax
.Lsa2_rmin:
    addl    %eax, %eax
    subl    %eax, %r14d
.Lsa2_nodown:
    # 与下方邻居
    movl    %r15d, %ecx
    incl    %ecx
    cmpl    %r12d, %ecx
    jge     .Lsa2_next
    movslq  %ecx, %rax
    movq    (%rbx,%rax,8), %rsi
    movslq  %ebp, %rax
    movl    (%rsi,%rax,4), %eax
    cmpl    %edx, %eax
    jle     .Lsa2_dmin
    movl    %edx, %eax
.Lsa2_dmin:
    addl    %eax, %eax
    subl    %eax, %r14d
.Lsa2_next:
    incl    %ebp
    jmp     .Lsa2_col
.Lsa2_rowd:
    incl    %r15d
    jmp     .Lsa2_row
.Lsa2_done:
    movl    %r14d, %eax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   surfaceArea, .-surfaceArea

    .section .note.GNU-stack,"",@progbits