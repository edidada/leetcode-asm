# LeetCode 1828. Queries on Number of Points Inside a Circle
# int *countPoints(int **points, int pointsSize, int *pointsColSize,
#                  int **queries, int queriesSize, int *queriesColSize,
#                  int *returnSize)
# 对每个查询枚举所有点，比较平方距离与半径平方。返回静态数组。
#
# System V AMD64 ABI: rdi = points, esi = pointsSize, rdx = pointsColSize,
#                     rcx = queries, r8 = queriesSize, r9 = queriesColSize,
#                     8(%rsp) = returnSize

    .text
    .globl  countPoints
    .type   countPoints, @function
countPoints:
    movq    8(%rsp), %r10
    movl    %r8d, (%r10)
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    leaq    points_ans(%rip), %r11
    xorl    %eax, %eax              # 查询下标

.Lcp_qloop:
    cmpl    %r8d, %eax
    jge     .Lcp_done
    movq    (%rcx,%rax,8), %r10
    movl    (%r10), %ebx            # qx
    movl    4(%r10), %ebp           # qy
    movl    8(%r10), %r12d
    imull   %r12d, %r12d            # r^2
    xorl    %r13d, %r13d            # 圆内点数
    xorl    %edx, %edx              # 点下标

.Lcp_jloop:
    cmpl    %esi, %edx
    jge     .Lcp_store
    movq    (%rdi,%rdx,8), %r10
    movl    (%r10), %r14d
    subl    %ebx, %r14d
    imull   %r14d, %r14d
    movl    4(%r10), %r15d
    subl    %ebp, %r15d
    imull   %r15d, %r15d
    addl    %r15d, %r14d
    cmpl    %r12d, %r14d
    jg      .Lcp_jnext
    incl    %r13d
.Lcp_jnext:
    incl    %edx
    jmp     .Lcp_jloop

.Lcp_store:
    movl    %r13d, (%r11,%rax,4)
    incl    %eax
    jmp     .Lcp_qloop

.Lcp_done:
    movq    %r11, %rax
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   countPoints, .-countPoints

    .bss
    .align  4
points_ans:
    .zero   2000

    .section .note.GNU-stack,"",@progbits