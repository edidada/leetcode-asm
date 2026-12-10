# LeetCode 1551. Minimum Operations to Make Array Equal
# int minOperationsEqual(int n)
# 数组为 1,3,5,...。一次操作把一个元素加 1、另一个减 1，最少操作数就是把
# 较大的一半降低到平均值所需的差额之和：sum(n-1-2i)，i = 0..n/2-1。
#
# System V AMD64 ABI: edi = n

    .text
    .globl  minOperationsEqual
    .type   minOperationsEqual, @function
minOperationsEqual:
    xorl    %eax, %eax              # 答案
    movl    %edi, %ecx
    shrl    $1, %ecx                # n / 2
    xorl    %edx, %edx              # i
.Lmo_loop:
    cmpl    %ecx, %edx
    jge     .Lmo_done
    movl    %edi, %r8d
    subl    $1, %r8d                # n - 1
    leal    (%rdx,%rdx), %r9d
    subl    %r9d, %r8d              # n - 1 - 2i
    addl    %r8d, %eax
    incl    %edx
    jmp     .Lmo_loop

.Lmo_done:
    ret
    .size   minOperationsEqual, .-minOperationsEqual

    .section .note.GNU-stack,"",@progbits