# LeetCode 2923. Find Champion I
# int findChampion(int **grid, int gridSize, int *gridColSize)
# 冠军所在行除对角线外应全为 1，即该行 1 的个数等于 gridSize - 1。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize

    .text
    .globl  findChampion
    .type   findChampion, @function
findChampion:
    xorl    %eax, %eax              # row
.Lfc_row_loop:
    cmpl    %esi, %eax
    jge     .Lfc_done               # 题目保证存在冠军
    movq    (%rdi,%rax,8), %r8      # grid[row]
    xorl    %ecx, %ecx              # col
    xorl    %edx, %edx              # ones
.Lfc_col_loop:
    cmpl    %esi, %ecx
    jge     .Lfc_row_checked
    cmpl    $1, (%r8,%rcx,4)
    jne     .Lfc_col_next
    incl    %edx
.Lfc_col_next:
    incl    %ecx
    jmp     .Lfc_col_loop
.Lfc_row_checked:
    leal    -1(%rsi), %r9d
    cmpl    %r9d, %edx
    je      .Lfc_done
    incl    %eax
    jmp     .Lfc_row_loop
.Lfc_done:
    ret
    .size   findChampion, .-findChampion

    .section .note.GNU-stack,"",@progbits