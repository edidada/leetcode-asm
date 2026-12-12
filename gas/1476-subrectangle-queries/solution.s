# GAS (AT&T syntax) translation of NASM solution
# System V AMD64 ABI

    # LeetCode 1476. Subrectangle Queries
    # SubrectangleQueries* subrectangleQueriesCreate(int **rectangle, int rectangleSize, int *rectangleColSize)
    # void subrectangleQueriesUpdateSubrectangle(SubrectangleQueries *obj, int row1, int col1, int row2, int col2, int newValue)
    # int  subrectangleQueriesGetValue(SubrectangleQueries *obj, int row, int col)
    # void subrectangleQueriesFree(SubrectangleQueries *obj)
    #
    # 用一块静态缓冲区保存矩阵副本（行优先），更新时直接改范围内的单元，查询时按下标读。
    #
    # create 的 ABI：rdi = rectangle, esi = rows, rdx = colSize
    # update 的 ABI：rdi = obj, esi = row1, edx = col1, ecx = row2, r8d = col2, r9d = newValue
    # getValue 的 ABI：rdi = obj, esi = row, edx = col
    .equ MAXCELL, 40000
    .bss
    .balign 4
sq_dims:
    .zero 2 * 4
sq_data:
    .zero 40000 * 4
    .text
    .globl subrectangleQueriesCreate
    .globl subrectangleQueriesUpdateSubrectangle
    .globl subrectangleQueriesGetValue
    .globl subrectangleQueriesFree
subrectangleQueriesCreate:
    pushq %rbp
    pushq %rbx
    movq %rdi, %rbx  # 原矩阵
    leaq sq_data(%rip), %rbp
    leaq sq_dims(%rip), %r10
    movl %esi, (%r10)  # rows
    movl (%rdx), %eax
    movl %eax, 4(%r10)  # cols
    movl %esi, %r8d  # rows
    movl %eax, %r9d  # cols
    xorl %r11d, %r11d  # i
.LsubrectangleQueriesCreaterow:
    cmpl %r8d, %r11d
    jge .LsubrectangleQueriesCreateret
    movslq %r11d, %rcx
    movq (%rbx,%rcx,8), %rdx  # 第 i 行
    xorl %ecx, %ecx  # j
.LsubrectangleQueriesCreatecol:
    cmpl %r9d, %ecx
    jge .LsubrectangleQueriesCreatenext
    movl %r11d, %eax
    imull %r9d, %eax
    addl %ecx, %eax
    movl (%rdx,%rcx,4), %esi
    movl %esi, (%rbp,%rax,4)
    incl %ecx
    jmp .LsubrectangleQueriesCreatecol
.LsubrectangleQueriesCreatenext:
    incl %r11d
    jmp .LsubrectangleQueriesCreaterow
.LsubrectangleQueriesCreateret:
    leaq sq_dims(%rip), %rax
    popq %rbx
    popq %rbp
    ret
subrectangleQueriesUpdateSubrectangle:
    pushq %rbp
    leaq sq_data(%rip), %rbp
    leaq sq_dims(%rip), %r10
    movl 4(%r10), %r10d  # cols
    movl %esi, %r11d  # i = row1
.LsubrectangleQueriesCreateurow:
    cmpl %ecx, %r11d  # row2
    jg .LsubrectangleQueriesCreateuend
    movl %r11d, %eax
    imull %r10d, %eax
    addl %edx, %eax  # i*cols + col1
    movl %edx, %esi  # j = col1
.LsubrectangleQueriesCreateucol:
    cmpl %r8d, %esi  # col2
    jg .LsubrectangleQueriesCreateunext
    movl %r9d, (%rbp,%rax,4)  # newValue
    incl %eax
    incl %esi
    jmp .LsubrectangleQueriesCreateucol
.LsubrectangleQueriesCreateunext:
    incl %r11d
    jmp .LsubrectangleQueriesCreateurow
.LsubrectangleQueriesCreateuend:
    popq %rbp
    ret
subrectangleQueriesGetValue:
    leaq sq_dims(%rip), %r10
    movl 4(%r10), %ecx  # cols
    movl %esi, %eax
    imull %ecx, %eax
    addl %edx, %eax
    leaq sq_data(%rip), %r10
    movl (%r10,%rax,4), %eax
    ret
subrectangleQueriesFree:
    ret
    .section .note.GNU-stack,"",@progbits

