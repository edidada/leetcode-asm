# LeetCode 1905. Count Sub Islands
# int countSubIslands(int **grid1, int grid1Size, int *grid1ColSize,
#                     int **grid2, int grid2Size, int *grid2ColSize)
# 遍历 grid2，对每个未访问的岛屿做显式栈 DFS。若岛屿中所有格子
# 在 grid1 中也是陆地，则该岛是子岛。visited 与栈使用静态数组。
#
# System V AMD64 ABI: rdi = grid1, esi = grid1Size, rdx = grid1ColSize,
#                     rcx = grid2, r8 = grid2Size, r9 = grid2ColSize

    .text
    .globl  countSubIslands
    .type   countSubIslands, @function
countSubIslands:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %rbx              # grid1
    movq    %rcx, %r12              # grid2
    movl    %r8d, %r15d             # 行数
    movl    (%r9), %ebp             # 列数

    leaq    gi_visited(%rip), %r13
    leaq    gi_stack(%rip), %r14

    # 清空访问标记
    movl    %r15d, %ecx
    imulq   %rbp, %rcx
    movq    %r13, %rdi
    xorl    %eax, %eax
    cld
    rep stosb

    movl    $0, gi_count(%rip)
    xorl    %r10d, %r10d            # row
.Lgi_row_loop:
    cmpl    %r15d, %r10d
    jge     .Lgi_done
    xorl    %r11d, %r11d            # col
.Lgi_col_loop:
    cmpl    %ebp, %r11d
    jge     .Lgi_next_row

    movq    (%r12,%r10,8), %rax
    cmpl    $1, (%rax,%r11,4)
    jne     .Lgi_next_col

    movl    %r10d, %eax
    imull   %ebp, %eax
    addl    %r11d, %eax             # 线性下标
    cmpb    $0, (%r13,%rax)
    jne     .Lgi_next_col

    # 开始一个新的岛屿
    movl    $1, gi_ok(%rip)
    xorl    %r8d, %r8d              # 栈大小
    movl    %eax, (%r14)
    incl    %r8d
    movb    $1, (%r13,%rax)

.Lgi_bfs:
    testl   %r8d, %r8d
    jz      .Lgi_bfs_done
    decl    %r8d
    movl    (%r14,%r8,4), %r9d

    movl    %r9d, %eax
    xorl    %edx, %edx
    divl    %ebp
    movl    %eax, %ecx              # row
    # edx = col

    movq    (%rbx,%rcx,8), %rax
    cmpl    $1, (%rax,%rdx,4)
    je      .Lgi_g1_ok
    movl    $0, gi_ok(%rip)
.Lgi_g1_ok:

    # 上
    testl   %ecx, %ecx
    jz      .Lgi_down
    movl    %r9d, %esi
    subl    %ebp, %esi
    cmpb    $0, (%r13,%rsi)
    jne     .Lgi_down
    movq    -8(%r12,%rcx,8), %rax
    cmpl    $1, (%rax,%rdx,4)
    jne     .Lgi_down
    movb    $1, (%r13,%rsi)
    movl    %esi, (%r14,%r8,4)
    incl    %r8d
.Lgi_down:
    leal    1(%rcx), %eax
    cmpl    %r15d, %eax
    jge     .Lgi_left
    leal    (%r9,%rbp), %esi
    cmpb    $0, (%r13,%rsi)
    jne     .Lgi_left
    movq    8(%r12,%rcx,8), %rax
    cmpl    $1, (%rax,%rdx,4)
    jne     .Lgi_left
    movb    $1, (%r13,%rsi)
    movl    %esi, (%r14,%r8,4)
    incl    %r8d
.Lgi_left:
    testl   %edx, %edx
    jz      .Lgi_right
    leal    -1(%r9), %esi
    cmpb    $0, (%r13,%rsi)
    jne     .Lgi_right
    movq    (%r12,%rcx,8), %rax
    leal    -1(%rdx), %edi
    cmpl    $1, (%rax,%rdi,4)
    jne     .Lgi_right
    movb    $1, (%r13,%rsi)
    movl    %esi, (%r14,%r8,4)
    incl    %r8d
.Lgi_right:
    leal    1(%rdx), %eax
    cmpl    %ebp, %eax
    jge     .Lgi_bfs
    leal    1(%r9), %esi
    cmpb    $0, (%r13,%rsi)
    jne     .Lgi_bfs
    movq    (%r12,%rcx,8), %rax
    cmpl    $1, 4(%rax,%rdx,4)
    jne     .Lgi_bfs
    movb    $1, (%r13,%rsi)
    movl    %esi, (%r14,%r8,4)
    incl    %r8d
    jmp     .Lgi_bfs

.Lgi_bfs_done:
    cmpl    $0, gi_ok(%rip)
    je      .Lgi_next_col
    incl    gi_count(%rip)

.Lgi_next_col:
    incl    %r11d
    jmp     .Lgi_col_loop
.Lgi_next_row:
    incl    %r10d
    jmp     .Lgi_row_loop

.Lgi_done:
    movl    gi_count(%rip), %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   countSubIslands, .-countSubIslands

    .bss
gi_visited:
    .zero   1000000
    .align  4
gi_stack:
    .zero   4000000
gi_ok:
    .zero   4
gi_count:
    .zero   4

    .section .note.GNU-stack,"",@progbits