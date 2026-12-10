# LeetCode 2133. Check if Every Row and Column Contains All Numbers
# bool checkValid(int **matrix, int matrixSize, int *matrixColSize)
# 分别检查每一行和每一列：值必须落在 1..n，且不能重复。
#
# System V AMD64 ABI: rdi = matrix, esi = matrixSize, rdx = matrixColSize

    .text
    .globl  checkValid
    .type   checkValid, @function
checkValid:
    leaq    valid_counts(%rip), %r8
    xorl    %r9d, %r9d              # 行下标
.Lcv_row:
    cmpl    %esi, %r9d
    jge     .Lcv_columns
    movl    $1, %ecx                # 清空 1..n 的计数
.Lcv_zero_row:
    cmpl    %esi, %ecx
    jg      .Lcv_zero_row_done
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lcv_zero_row
.Lcv_zero_row_done:
    movq    (%rdi,%r9,8), %r11
    xorl    %r10d, %r10d            # 列下标
.Lcv_row_col:
    cmpl    %esi, %r10d
    jge     .Lcv_next_row
    movl    (%r11,%r10,4), %eax
    cmpl    $1, %eax
    jl      .Lcv_fail
    cmpl    %esi, %eax
    jg      .Lcv_fail
    cmpl    $0, (%r8,%rax,4)
    jne     .Lcv_fail
    movl    $1, (%r8,%rax,4)
    incl    %r10d
    jmp     .Lcv_row_col
.Lcv_next_row:
    incl    %r9d
    jmp     .Lcv_row

.Lcv_columns:
    xorl    %r9d, %r9d              # 列下标
.Lcv_col:
    cmpl    %esi, %r9d
    jge     .Lcv_ok
    movl    $1, %ecx
.Lcv_zero_col:
    cmpl    %esi, %ecx
    jg      .Lcv_zero_col_done
    movl    $0, (%r8,%rcx,4)
    incl    %ecx
    jmp     .Lcv_zero_col
.Lcv_zero_col_done:
    xorl    %r10d, %r10d            # 行下标
.Lcv_col_row:
    cmpl    %esi, %r10d
    jge     .Lcv_next_col
    movq    (%rdi,%r10,8), %r11
    movl    (%r11,%r9,4), %eax
    cmpl    $1, %eax
    jl      .Lcv_fail
    cmpl    %esi, %eax
    jg      .Lcv_fail
    cmpl    $0, (%r8,%rax,4)
    jne     .Lcv_fail
    movl    $1, (%r8,%rax,4)
    incl    %r10d
    jmp     .Lcv_col_row
.Lcv_next_col:
    incl    %r9d
    jmp     .Lcv_col

.Lcv_ok:
    movl    $1, %eax
    ret
.Lcv_fail:
    xorl    %eax, %eax
    ret
    .size   checkValid, .-checkValid

    .bss
    .align  4
valid_counts:
    .zero   404

    .section .note.GNU-stack,"",@progbits