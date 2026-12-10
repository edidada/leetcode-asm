# LeetCode 240. Search a 2D Matrix II
# int searchMatrix2(int **matrix, int rows, int cols, int target)
# GAS (AT&T syntax) / System V AMD64 ABI
# rdi = matrix, esi = rows, edx = cols, ecx = target
# 从右上角出发的阶梯搜索：偏小下移、偏大左移

    .text
    .globl  searchMatrix2
    .type   searchMatrix2, @function
searchMatrix2:
    xorl    %r8d, %r8d              # 行
    movl    %edx, %r9d
    decl    %r9d                    # 列（右上角）
.Lsm2_loop:
    cmpl    %esi, %r8d
    jge     .Lsm2_no
    cmpl    $0, %r9d
    jl      .Lsm2_no
    movq    (%rdi,%r8,8), %rax
    movl    (%rax,%r9,4), %r10d
    cmpl    %ecx, %r10d
    je      .Lsm2_yes
    jl      .Lsm2_down              # 当前值偏小，向下
    decl    %r9d
    jmp     .Lsm2_loop
.Lsm2_down:
    incl    %r8d
    jmp     .Lsm2_loop
.Lsm2_yes:
    movl    $1, %eax
    ret
.Lsm2_no:
    xorl    %eax, %eax
    ret
    .size   searchMatrix2, .-searchMatrix2

    .section .note.GNU-stack,"",@progbits