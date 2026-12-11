# LeetCode 2600. K Items With the Maximum Sum
# int kItemsWithMaximumSum(int numOnes, int numZeros, int numNegOnes, int k)
# 优先取 1，其次取 0，最后取 -1。
#
# System V AMD64 ABI: edi = numOnes, esi = numZeros, edx = numNegOnes, ecx = k

    .text
    .globl  kItemsWithMaximumSum
    .type   kItemsWithMaximumSum, @function
kItemsWithMaximumSum:
    movl    %ecx, %eax              # 还需选取的个数
    xorl    %r8d, %r8d              # sum = 0

    cmpl    %edi, %eax
    jle     .Lkw_all_ones
    addl    %edi, %r8d              # 取完所有 1
    subl    %edi, %eax
    jmp     .Lkw_take_zeros

.Lkw_all_ones:
    addl    %eax, %r8d
    jmp     .Lkw_done

.Lkw_take_zeros:
    cmpl    %esi, %eax
    jle     .Lkw_done               # 0 不改变和
    subl    %esi, %eax
    subl    %eax, %r8d              # 剩余的都用 -1

.Lkw_done:
    movl    %r8d, %eax
    ret
    .size   kItemsWithMaximumSum, .-kItemsWithMaximumSum

    .section .note.GNU-stack,"",@progbits