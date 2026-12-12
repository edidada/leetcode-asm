# LeetCode 773. Sliding Puzzle
# int slidingPuzzle(int **board, int boardSize, int *boardColSize)
#
# 2x3 棋盘用 6 进制整数编码（第 i 位 = 格子 i 的数字），状态总数 6^6 = 46656。
# BFS 到目标 7465（[1,2,3,4,5,0]）。一次移动是把 0 与相邻格互换：
# 新状态 = v + digit(p) * (6^z - 6^p)，z 是 0 的位置。
#
# System V AMD64 ABI: rdi = board, esi = boardSize, rdx = boardColSize

    .text
    .globl  slidingPuzzle
    .type   slidingPuzzle, @function
slidingPuzzle:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $8, %rsp

    movq    (%rdi), %rbx
    movq    8(%rdi), %rbp

    leaq    g_pow(%rip), %rsi
    movl    $1, (%rsi)
    movl    $6, 4(%rsi)
    movl    $36, 8(%rsi)
    movl    $216, 12(%rsi)
    movl    $1296, 16(%rsi)
    movl    $7776, 20(%rsi)

    movl    8(%rbp), %eax
    imull   $7776, %eax
    movl    4(%rbp), %ecx
    imull   $1296, %ecx
    addl    %ecx, %eax
    movl    (%rbp), %ecx
    imull   $216, %ecx
    addl    %ecx, %eax
    movl    8(%rbx), %ecx
    imull   $36, %ecx
    addl    %ecx, %eax
    movl    4(%rbx), %ecx
    imull   $6, %ecx
    addl    %ecx, %eax
    addl    (%rbx), %eax
    movl    %eax, %r12d
    leaq    g_pow(%rip), %rbx
    movl    $7465, %r13d

    leaq    g_dist(%rip), %rdi
    movl    $-1, %eax
    movl    $46656, %ecx
    cld
    rep stosl

    leaq    g_dist(%rip), %rsi
    movslq  %r12d, %rax
    movl    $0, (%rsi,%rax,4)
    leaq    g_q(%rip), %rsi
    movl    %r12d, (%rsi)
    movl    $0, g_head(%rip)
    movl    $1, g_tail(%rip)

.Lsp_bfs:
    movl    g_head(%rip), %eax
    cmpl    g_tail(%rip), %eax
    jge     .Lsp_nosol
    leaq    g_q(%rip), %rsi
    movslq  %eax, %rcx
    movl    (%rsi,%rcx,4), %eax
    movl    %eax, g_cur(%rip)
    incl    g_head(%rip)
    cmpl    %r13d, %eax
    je      .Lsp_found

    # 求 0 的位置
    movl    g_cur(%rip), %eax
    xorl    %ecx, %ecx
    movl    $6, %edi
.Lsp_findz:
    xorl    %edx, %edx
    divl    %edi
    testl   %edx, %edx
    jz      .Lsp_zgot
    incl    %ecx
    jmp     .Lsp_findz
.Lsp_zgot:
    cmpl    $5, %ecx
    ja      .Lsp_bfs                # 非法状态直接跳过
    movl    %ecx, g_z(%rip)

    # 行列
    movl    %ecx, %eax
    xorl    %edx, %edx
    movl    $3, %esi
    divl    %esi
    movl    %eax, %r15d             # row
    movl    %edx, %r14d             # col

    xorl    %ebp, %ebp
.Lsp_kloop:
    cmpl    $4, %ebp
    jge     .Lsp_bfs
    movl    g_z(%rip), %r10d
    cmpl    $0, %ebp
    je      .Lsp_up
    cmpl    $1, %ebp
    je      .Lsp_down
    cmpl    $2, %ebp
    je      .Lsp_left
    # 右
    cmpl    $2, %r14d
    jae     .Lsp_knext
    incl    %r10d
    jmp     .Lsp_havep
.Lsp_up:
    testl   %r15d, %r15d
    jz      .Lsp_knext
    subl    $3, %r10d
    jmp     .Lsp_havep
.Lsp_down:
    cmpl    $1, %r15d
    jae     .Lsp_knext
    addl    $3, %r10d
    jmp     .Lsp_havep
.Lsp_left:
    testl   %r14d, %r14d
    jz      .Lsp_knext
    decl    %r10d
.Lsp_havep:
    # digit(p)
    movl    g_cur(%rip), %eax
    xorl    %edx, %edx
    movl    %r10d, %ecx
    movl    (%rbx,%rcx,4), %esi
    divl    %esi
    xorl    %edx, %edx
    movl    $6, %esi
    divl    %esi
    movl    %edx, %r11d

    # newv
    movl    %r10d, %ecx
    movl    (%rbx,%rcx,4), %eax     # 6^p
    movl    g_z(%rip), %ecx
    movl    (%rbx,%rcx,4), %edx     # 6^z
    subl    %eax, %edx
    imull   %r11d, %edx
    addl    g_cur(%rip), %edx
    movl    %edx, %r10d

    leaq    g_dist(%rip), %rsi
    movslq  %r10d, %rax
    cmpl    $-1, (%rsi,%rax,4)
    jne     .Lsp_knext
    leaq    g_dist(%rip), %rdi
    movl    g_cur(%rip), %ecx
    movslq  %ecx, %rcx
    movl    (%rdi,%rcx,4), %edx
    incl    %edx
    movl    %edx, (%rsi,%rax,4)
    leaq    g_q(%rip), %rdi
    movl    g_tail(%rip), %ecx
    movslq  %ecx, %rcx
    movl    %r10d, (%rdi,%rcx,4)
    incl    g_tail(%rip)
.Lsp_knext:
    incl    %ebp
    jmp     .Lsp_kloop

.Lsp_found:
    leaq    g_dist(%rip), %rsi
    movl    g_cur(%rip), %ecx
    movslq  %ecx, %rcx
    movl    (%rsi,%rcx,4), %eax
    jmp     .Lsp_out
.Lsp_nosol:
    movl    $-1, %eax
.Lsp_out:
    addq    $8, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   slidingPuzzle, .-slidingPuzzle

    .bss
    .align  4
g_dist:
    .zero   186624
g_q:
    .zero   3600
g_pow:
    .zero   24
g_head:
    .zero   4
g_tail:
    .zero   4
g_z:
    .zero   4
g_cur:
    .zero   4

    .section .note.GNU-stack,"",@progbits
