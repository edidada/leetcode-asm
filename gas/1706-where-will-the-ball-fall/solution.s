# LeetCode 1706. Where Will the Ball Fall
# int *findBall(int **grid, int gridSize, int *gridColSize, int *returnSize)
# 对每一列的小球逐行模拟：遇到 1 需右侧也是 1，遇到 -1 需左侧也是 -1，
# 否则卡住。成功到达底部时记录最终列号。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize,
#                     rcx = returnSize

    .text
    .globl  findBall
    .type   findBall, @function
findBall:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # grid
    movl    %esi, %r13d             # gridSize
    movl    (%rdx), %r14d           # 列数
    movq    %rcx, %rbp              # returnSize
    leaq    ball_result(%rip), %r15
    movl    %r14d, (%rbp)

    xorl    %ebx, %ebx              # 起始列
.Lfb_colloop:
    cmpl    %r14d, %ebx
    jge     .Lfb_done

    xorl    %r8d, %r8d              # 当前行
    movl    %ebx, %r9d              # 当前列

.Lfb_rowloop:
    cmpl    %r13d, %r8d
    jge     .Lfb_success

    movq    (%r12,%r8,8), %rax
    movl    (%rax,%r9,4), %edx

    cmpl    $1, %edx
    je      .Lfb_right
    cmpl    $-1, %edx
    jne     .Lfb_fail

    # 向左：必须不是最左列，且左侧格子也是 -1
    testl   %r9d, %r9d
    jle     .Lfb_fail
    movl    %r9d, %r10d
    decl    %r10d
    movl    (%rax,%r10,4), %ecx
    cmpl    $-1, %ecx
    jne     .Lfb_fail
    movl    %r10d, %r9d
    incl    %r8d
    jmp     .Lfb_rowloop

.Lfb_right:
    # 向右：必须不是最右列，且右侧格子也是 1
    movl    %r9d, %r10d
    incl    %r10d
    cmpl    %r14d, %r10d
    jge     .Lfb_fail
    movl    (%rax,%r10,4), %ecx
    cmpl    $1, %ecx
    jne     .Lfb_fail
    movl    %r10d, %r9d
    incl    %r8d
    jmp     .Lfb_rowloop

.Lfb_success:
    movl    %r9d, (%r15,%rbx,4)
    jmp     .Lfb_nextcol
.Lfb_fail:
    movl    $-1, (%r15,%rbx,4)

.Lfb_nextcol:
    incl    %ebx
    jmp     .Lfb_colloop

.Lfb_done:
    movq    %r15, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   findBall, .-findBall

    .bss
    .align  4
ball_result:
    .zero   400

    .section .note.GNU-stack,"",@progbits