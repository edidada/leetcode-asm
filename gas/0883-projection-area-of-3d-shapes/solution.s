# LeetCode 883. Projection Area of 3D Shapes
# int projectionArea(int **grid, int gridSize, int *gridColSize)
#
# 俯视图：每个非零格贡献 1；正视图：每行最大值之和；侧视图：每列最大值之和。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

    .text
    .globl  projectionArea
    .type   projectionArea, @function
projectionArea:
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
    xorl    %r14d, %r14d            # 总面积

    leaq    colmax(%rip), %rdi
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lpa_cc:
    cmpl    %r13d, %ecx
    jge     .Lpa_ccd
    movl    %eax, (%rdi,%rcx,4)
    incl    %ecx
    jmp     .Lpa_cc
.Lpa_ccd:
    xorl    %r15d, %r15d            # 行
.Lpa_row:
    cmpl    %r12d, %r15d
    jge     .Lpa_done
    xorl    %ebp, %ebp              # 行最大值
    xorl    %ecx, %ecx
.Lpa_col:
    cmpl    %r13d, %ecx
    jge     .Lpa_rowd
    movslq  %r15d, %rax
    movq    (%rbx,%rax,8), %rsi
    movslq  %ecx, %rax
    movl    (%rsi,%rax,4), %edx
    testl   %edx, %edx
    jz      .Lpa_nonzero
    incl    %r14d                   # 俯视图
.Lpa_nonzero:
    cmpl    %ebp, %edx
    jle     .Lpa_nbm
    movl    %edx, %ebp
.Lpa_nbm:
    leaq    colmax(%rip), %rdi
    movslq  %ecx, %rax
    movl    (%rdi,%rax,4), %r8d
    cmpl    %r8d, %edx
    jle     .Lpa_ncm
    movl    %edx, (%rdi,%rax,4)
.Lpa_ncm:
    incl    %ecx
    jmp     .Lpa_col
.Lpa_rowd:
    addl    %ebp, %r14d             # 正视图
    incl    %r15d
    jmp     .Lpa_row
.Lpa_done:
    leaq    colmax(%rip), %rdi
    xorl    %ecx, %ecx
.Lpa_colsum:
    cmpl    %r13d, %ecx
    jge     .Lpa_sumd
    movslq  %ecx, %rax
    addl    (%rdi,%rax,4), %r14d
    incl    %ecx
    jmp     .Lpa_colsum
.Lpa_sumd:
    movl    %r14d, %eax
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   projectionArea, .-projectionArea

    .bss
    .align  4
colmax:
    .zero   240

    .section .note.GNU-stack,"",@progbits