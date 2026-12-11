# LeetCode 2428. Maximum Sum of an Hourglass
# int maxSum(int **grid, int gridSize, int *gridColSize)
# 枚举所有 3x3 沙漏，按上三格 + 中心 + 下三格求和取最大。
#
# System V AMD64 ABI: rdi = grid, esi = gridSize, rdx = gridColSize, 返回值 eax

    .text
    .globl  maxSum
    .type   maxSum, @function
maxSum:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15

    movq    %rdi, %r12              # grid
    movl    %esi, %r13d             # 行数
    movl    (%rdx), %r14d           # 列数
    movl    $0x80000000, %r15d      # 最大值初值 INT_MIN

    xorl    %ebx, %ebx              # 行下标 i
.Lms_outer:
    movl    %r13d, %eax
    subl    $3, %eax
    cmpl    %eax, %ebx
    jg      .Lms_done

    movq    (%r12,%rbx,8), %r8
    movq    8(%r12,%rbx,8), %r9
    movq    16(%r12,%rbx,8), %r10

    xorl    %ebp, %ebp              # 列下标 j
.Lms_inner:
    movl    %r14d, %eax
    subl    $3, %eax
    cmpl    %eax, %ebp
    jg      .Lms_next_outer

    movl    (%r8,%rbp,4), %eax
    addl    4(%r8,%rbp,4), %eax
    addl    8(%r8,%rbp,4), %eax
    addl    4(%r9,%rbp,4), %eax
    addl    (%r10,%rbp,4), %eax
    addl    4(%r10,%rbp,4), %eax
    addl    8(%r10,%rbp,4), %eax

    cmpl    %r15d, %eax
    jle     .Lms_next_inner
    movl    %eax, %r15d
.Lms_next_inner:
    incl    %ebp
    jmp     .Lms_inner
.Lms_next_outer:
    incl    %ebx
    jmp     .Lms_outer

.Lms_done:
    movl    %r15d, %eax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   maxSum, .-maxSum

    .section .note.GNU-stack,"",@progbits