# LeetCode 2352. Equal Row and Column Pairs
# int equalPairs(int **grid, int gridSize, int *gridColSize)
# 枚举每个 (行, 列) 组合，逐元素比较 grid[r][k] 与 grid[k][c]。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize, 返回值 eax

    .text
    .globl  equalPairs
    .type   equalPairs, @function
equalPairs:
    xorl    %r8d, %r8d              # 答案
    xorl    %r9d, %r9d              # 行 r
.Lep_row:
    cmpl    %esi, %r9d
    jge     .Lep_done
    movq    (%rdi,%r9,8), %r10      # 第 r 行
    xorl    %r11d, %r11d            # 列 c
.Lep_col:
    cmpl    %esi, %r11d
    jge     .Lep_next_row
    xorl    %ecx, %ecx              # 元素下标 k
.Lep_elem:
    cmpl    %esi, %ecx
    jge     .Lep_match
    movl    (%r10,%rcx,4), %eax     # grid[r][k]
    movq    (%rdi,%rcx,8), %rdx     # 第 k 行
    cmpl    (%rdx,%r11,4), %eax     # grid[k][c]
    jne     .Lep_next_col
    incl    %ecx
    jmp     .Lep_elem
.Lep_match:
    incl    %r8d
.Lep_next_col:
    incl    %r11d
    jmp     .Lep_col
.Lep_next_row:
    incl    %r9d
    jmp     .Lep_row
.Lep_done:
    movl    %r8d, %eax
    ret
    .size   equalPairs, .-equalPairs

    .section .note.GNU-stack,"",@progbits