# LeetCode 3025. Find the Number of Ways to Place People I
# int numberOfPairs(int **points, int pointsSize, int *pointsColSize)
# 枚举 Alice(i) 在左上、Bob(j) 在右下的点对，再枚举所有其他点，
# 判断是否落在闭矩形内。O(n^3)。
#
# System V AMD64 ABI: rdi = points, esi = pointsSize, rdx = pointsColSize,
#                     返回值 eax

    .text
    .globl  numberOfPairs
    .type   numberOfPairs, @function
numberOfPairs:
    pushq   %rbx
    pushq   %rbp
    pushq   %r12
    pushq   %r13
    pushq   %r14
    pushq   %r15
    subq    $16, %rsp

    movq    %rdi, %r12              # points
    movl    %esi, %r13d             # n
    xorl    %ebx, %ebx              # 答案
    xorl    %r14d, %r14d            # i

.Lnp_i_loop:
    cmpl    %r13d, %r14d
    jge     .Lnp_done
    xorl    %r15d, %r15d            # j
.Lnp_j_loop:
    cmpl    %r13d, %r15d
    jge     .Lnp_next_i
    cmpl    %r15d, %r14d
    je      .Lnp_next_j

    movq    (%r12,%r14,8), %rax
    movl    (%rax), %ecx            # xi
    movl    4(%rax), %edx           # yi
    movq    (%r12,%r15,8), %rax
    movl    (%rax), %esi            # xj
    movl    4(%rax), %edi           # yj

    cmpl    %esi, %ecx
    jg      .Lnp_next_j             # 需要 xi <= xj
    cmpl    %edi, %edx
    jl      .Lnp_next_j             # 需要 yi >= yj

    movl    %ecx, (%rsp)            # xi
    movl    %edx, 4(%rsp)           # yi
    movl    %esi, 8(%rsp)           # xj
    movl    %edi, 12(%rsp)          # yj

    xorl    %ebp, %ebp              # k
.Lnp_k_loop:
    cmpl    %r13d, %ebp
    jge     .Lnp_valid
    cmpl    %r14d, %ebp
    je      .Lnp_next_k
    cmpl    %r15d, %ebp
    je      .Lnp_next_k

    movq    (%r12,%rbp,8), %rax
    movl    (%rax), %ecx            # xk
    movl    4(%rax), %edx           # yk
    cmpl    (%rsp), %ecx
    jl      .Lnp_next_k
    cmpl    8(%rsp), %ecx
    jg      .Lnp_next_k
    cmpl    4(%rsp), %edx
    jg      .Lnp_next_k
    cmpl    12(%rsp), %edx
    jl      .Lnp_next_k
    jmp     .Lnp_next_j             # 矩形内有点，非法
.Lnp_next_k:
    incl    %ebp
    jmp     .Lnp_k_loop

.Lnp_valid:
    incl    %ebx
.Lnp_next_j:
    incl    %r15d
    jmp     .Lnp_j_loop
.Lnp_next_i:
    incl    %r14d
    jmp     .Lnp_i_loop

.Lnp_done:
    movl    %ebx, %eax
    addq    $16, %rsp
    popq    %r15
    popq    %r14
    popq    %r13
    popq    %r12
    popq    %rbp
    popq    %rbx
    ret
    .size   numberOfPairs, .-numberOfPairs

    .section .note.GNU-stack,"",@progbits