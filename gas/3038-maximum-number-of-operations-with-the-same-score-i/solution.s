# LeetCode 3038. Maximum Number of Operations With the Same Score I
# int maxOperations(int *nums, int numsSize)
# 第一次操作的分数由前两个元素确定，之后只能不断删除接下来的两个元素，
# 统计相邻数对之和等于该分数的连续次数。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  maxOperations
    .type   maxOperations, @function
maxOperations:
    cmpl    $2, %esi
    jl      .Lmo_zero

    movl    (%rdi), %eax
    addl    4(%rdi), %eax           # score
    movl    $1, %edx                # count = 1
    movl    $2, %ecx                # i = 2

.Lmo_loop:
    leal    1(%rcx), %r8d
    cmpl    %esi, %r8d
    jge     .Lmo_done
    movl    (%rdi,%rcx,4), %r9d
    addl    4(%rdi,%rcx,4), %r9d
    cmpl    %eax, %r9d
    jne     .Lmo_done
    incl    %edx
    addl    $2, %ecx
    jmp     .Lmo_loop

.Lmo_done:
    movl    %edx, %eax
    ret

.Lmo_zero:
    xorl    %eax, %eax
    ret
    .size   maxOperations, .-maxOperations

    .section .note.GNU-stack,"",@progbits