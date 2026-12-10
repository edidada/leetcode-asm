# LeetCode 1252. Cells with Odd Values in a Matrix
# int oddCells(int m, int n, int **indices, int indicesSize, int *indicesColSize)
# 用一个 m*n 的字节矩阵模拟所有行、列加一操作，最后统计奇数值格子。
#
# System V AMD64 ABI: edi = m, esi = n, rdx = indices,
#                     ecx = indicesSize, r8 = indicesColSize

    .text
    .globl  oddCells
    .type   oddCells, @function
oddCells:
    leaq    odd_cells_matrix(%rip), %r9

    # 清空 m*n 个格子
    movl    %edi, %eax
    imull   %esi, %eax
    xorl    %r10d, %r10d
.Loc_clear:
    cmpl    %eax, %r10d
    jge     .Loc_apply_init
    movb    $0, (%r9,%r10)
    incl    %r10d
    jmp     .Loc_clear

.Loc_apply_init:
    xorl    %r10d, %r10d            # 操作下标
.Loc_apply:
    cmpl    %ecx, %r10d
    jge     .Loc_count_init
    movq    (%rdx,%r10,8), %rax
    movl    (%rax), %r11d           # row
    movl    4(%rax), %r8d           # col

    # 整行加一
    movl    %r11d, %eax
    imull   %esi, %eax              # row * n
    leaq    (%r9,%rax), %r11
    xorl    %eax, %eax
.Loc_row:
    cmpl    %esi, %eax
    jge     .Loc_col_init
    incb    (%r11,%rax)
    incl    %eax
    jmp     .Loc_row

    # 整列加一
.Loc_col_init:
    xorl    %eax, %eax
.Loc_col:
    cmpl    %edi, %eax
    jge     .Loc_next
    movl    %eax, %r11d
    imull   %esi, %r11d
    addl    %r8d, %r11d
    incb    (%r9,%r11)
    incl    %eax
    jmp     .Loc_col

.Loc_next:
    incl    %r10d
    jmp     .Loc_apply

.Loc_count_init:
    movl    %edi, %r10d
    imull   %esi, %r10d             # 总格子数
    xorl    %r11d, %r11d
    xorl    %eax, %eax
.Loc_count:
    cmpl    %r10d, %r11d
    jge     .Loc_done
    movzbl  (%r9,%r11), %r8d
    testl   $1, %r8d
    jz      .Loc_count_next
    incl    %eax
.Loc_count_next:
    incl    %r11d
    jmp     .Loc_count

.Loc_done:
    ret
    .size   oddCells, .-oddCells

    .bss
odd_cells_matrix:
    .zero   2500

    .section .note.GNU-stack,"",@progbits