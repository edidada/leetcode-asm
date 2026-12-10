# LeetCode 463. Island Perimeter
# int islandPerimeter(int **grid, int gridSize, int *gridColSize)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = grid, esi = rows, rdx = gridColSize
# 每个陆地格子先算 4 条边，再减去与上方、左方相邻陆地的 2 条重复边

    .text
    .globl  islandPerimeter
    .type   islandPerimeter, @function
islandPerimeter:
    xorl    %eax, %eax              # 周长
    xorl    %ecx, %ecx              # 行
.Lip_outer:
    cmpl    %esi, %ecx
    jge     .Lip_done
    movq    (%rdi,%rcx,8), %r8      # 当前行
    movl    (%rdx,%rcx,4), %r9d     # 列数
    xorl    %r10d, %r10d            # 列
.Lip_inner:
    cmpl    %r9d, %r10d
    jge     .Lip_next_row
    cmpl    $0, (%r8,%r10,4)
    je      .Lip_next_cell
    addl    $4, %eax
    testl   %ecx, %ecx
    jz      .Lip_check_left
    movq    -8(%rdi,%rcx,8), %r11   # 上一行
    cmpl    $0, (%r11,%r10,4)
    je      .Lip_check_left
    subl    $2, %eax
.Lip_check_left:
    testl   %r10d, %r10d
    jz      .Lip_next_cell
    cmpl    $0, -4(%r8,%r10,4)
    je      .Lip_next_cell
    subl    $2, %eax
.Lip_next_cell:
    incl    %r10d
    jmp     .Lip_inner
.Lip_next_row:
    incl    %ecx
    jmp     .Lip_outer
.Lip_done:
    ret
    .size   islandPerimeter, .-islandPerimeter

    .section .note.GNU-stack,"",@progbits