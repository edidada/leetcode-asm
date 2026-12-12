# LeetCode 3195. Find the Minimum Area to Cover All Ones I
# int minimumArea(int **grid, int gridSize, int *gridColSize)
# 遍历所有格子，记录所有 1 的最小/最大行号与列号，返回包围盒面积。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

    .text
    .globl  minimumArea
    .type   minimumArea, @function
minimumArea:
    pushq   %rbx
    pushq   %r12
    movq    %rdi, %rbx              # grid
    movq    %rdx, %r12              # gridColSize
    xorl    %ecx, %ecx              # 行
    movl    $0x7fffffff, %r8d       # minRow
    movl    $-1, %r9d               # maxRow
    movl    $0x7fffffff, %r10d      # minCol
    movl    $-1, %r11d              # maxCol
.Lma_rowloop:
    cmpl    %esi, %ecx
    jge     .Lma_done
    movq    (%rbx,%rcx,8), %rax
    movl    (%r12,%rcx,4), %edx
    xorl    %edi, %edi              # 列
.Lma_colloop:
    cmpl    %edx, %edi
    jge     .Lma_nextrow
    cmpl    $1, (%rax,%rdi,4)
    jne     .Lma_nextcol
    cmpl    %r8d, %ecx
    jge     .Lma_skip_minr
    movl    %ecx, %r8d
.Lma_skip_minr:
    cmpl    %r9d, %ecx
    jle     .Lma_skip_maxr
    movl    %ecx, %r9d
.Lma_skip_maxr:
    cmpl    %r10d, %edi
    jge     .Lma_skip_minc
    movl    %edi, %r10d
.Lma_skip_minc:
    cmpl    %r11d, %edi
    jle     .Lma_skip_maxc
    movl    %edi, %r11d
.Lma_skip_maxc:
.Lma_nextcol:
    incl    %edi
    jmp     .Lma_colloop
.Lma_nextrow:
    incl    %ecx
    jmp     .Lma_rowloop
.Lma_done:
    cmpl    $0, %r9d
    jl      .Lma_empty
    movl    %r9d, %eax
    subl    %r8d, %eax
    incl    %eax
    movl    %r11d, %edx
    subl    %r10d, %edx
    incl    %edx
    imull   %edx, %eax
    jmp     .Lma_ret
.Lma_empty:
    xorl    %eax, %eax
.Lma_ret:
    popq    %r12
    popq    %rbx
    ret
    .size   minimumArea, .-minimumArea

    .section .note.GNU-stack,"",@progbits