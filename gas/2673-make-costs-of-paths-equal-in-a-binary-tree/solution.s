# LeetCode 2673. Make Costs of Paths Equal in a Binary Tree
# int minIncrements(int n, int *cost, int costSize)
# 完全二叉树自底向上：把两个孩子的代价补齐到较大者，
# 差额累加进答案，父结点加上补齐后的较大值。
#
# System V AMD64 ABI: edi = n, rsi = cost, edx = costSize

    .text
    .globl  minIncrements
    .type   minIncrements, @function
minIncrements:
    pushq   %rbp
    pushq   %r12
    movl    %edi, %r12d             # n（1 基编号）
    xorl    %ebp, %ebp              # 答案（64 位）

    movl    %r12d, %eax
    shrl    $1, %eax                # i = n / 2
.Lmi_loop:
    testl   %eax, %eax
    jz      .Lmi_done

    movl    %eax, %ecx
    shll    $1, %ecx                # 2i
    movl    -4(%rsi,%rcx,4), %edx   # 左孩子 cost[2i-1]
    movl    (%rsi,%rcx,4), %edi     # 右孩子 cost[2i]

    # ans += |left - right|
    movl    %edx, %r8d
    subl    %edi, %r8d
    movslq  %r8d, %r8
    testq   %r8, %r8
    jns     .Lmi_abs_ok
    negq    %r8
.Lmi_abs_ok:
    addq    %r8, %rbp

    # 父结点 += max(left, right)
    cmpl    %edi, %edx
    jge     .Lmi_left_max
    movl    %edi, %edx
.Lmi_left_max:
    addl    %edx, -4(%rsi,%rax,4)

    decl    %eax
    jmp     .Lmi_loop

.Lmi_done:
    movq    %rbp, %rax
    popq    %r12
    popq    %rbp
    ret
    .size   minIncrements, .-minIncrements

    .section .note.GNU-stack,"",@progbits