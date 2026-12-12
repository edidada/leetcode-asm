# LeetCode 3128. Right Triangles
# long long numberOfRightTriangles(int **grid, int gridSize, int *gridColSize)
# 先统计每行、每列的 1 的个数。对每个值为 1 的格子，
# 以它为直角顶点可以形成 (rowCount-1)*(colCount-1) 个直角三角形。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

    .text
    .globl  numberOfRightTriangles
    .type   numberOfRightTriangles, @function
numberOfRightTriangles:
    pushq   %rbx
    pushq   %rbp
    movl    (%rdx), %r8d            # n = 列数
    leaq    rt_row(%rip), %r9
    leaq    rt_col(%rip), %r10
    xorl    %ecx, %ecx
.Lnrt_clr_r:
    cmpl    %esi, %ecx
    jge     .Lnrt_clr_c_init
    movl    $0, (%r9,%rcx,4)
    incl    %ecx
    jmp     .Lnrt_clr_r
.Lnrt_clr_c_init:
    xorl    %ecx, %ecx
.Lnrt_clr_c:
    cmpl    %r8d, %ecx
    jge     .Lnrt_count_init
    movl    $0, (%r10,%rcx,4)
    incl    %ecx
    jmp     .Lnrt_clr_c
.Lnrt_count_init:
    xorl    %ecx, %ecx              # i = 行
.Lnrt_row:
    cmpl    %esi, %ecx
    jge     .Lnrt_sum_init
    movq    (%rdi,%rcx,8), %r11
    xorl    %edx, %edx              # j = 列
.Lnrt_col:
    cmpl    %r8d, %edx
    jge     .Lnrt_row_next
    cmpl    $0, (%r11,%rdx,4)
    je      .Lnrt_col_next
    incl    (%r9,%rcx,4)
    incl    (%r10,%rdx,4)
.Lnrt_col_next:
    incl    %edx
    jmp     .Lnrt_col
.Lnrt_row_next:
    incl    %ecx
    jmp     .Lnrt_row
.Lnrt_sum_init:
    xorl    %ebx, %ebx              # 64 位答案
    xorl    %ecx, %ecx
.Lnrt_srow:
    cmpl    %esi, %ecx
    jge     .Lnrt_done
    movq    (%rdi,%rcx,8), %r11
    xorl    %edx, %edx
.Lnrt_scol:
    cmpl    %r8d, %edx
    jge     .Lnrt_srow_next
    cmpl    $0, (%r11,%rdx,4)
    je      .Lnrt_scol_next
    movl    (%r9,%rcx,4), %ebp
    decl    %ebp
    movl    (%r10,%rdx,4), %eax
    decl    %eax
    imulq   %rbp, %rax
    addq    %rax, %rbx
.Lnrt_scol_next:
    incl    %edx
    jmp     .Lnrt_scol
.Lnrt_srow_next:
    incl    %ecx
    jmp     .Lnrt_srow
.Lnrt_done:
    movq    %rbx, %rax
    popq    %rbp
    popq    %rbx
    ret
    .size   numberOfRightTriangles, .-numberOfRightTriangles

    .bss
    .align  4
rt_row:
    .zero   4020
rt_col:
    .zero   4020

    .section .note.GNU-stack,"",@progbits