# LeetCode 1539. Kth Missing Positive Number
# int findKthPositive(int *arr, int arrSize, int k)
# 顺序扫描递增数组，累计每个元素之前缺失的正整数个数，定位第 k 个缺失值。
#
# System V AMD64 ABI: rdi = arr, esi = arrSize, edx = k

    .text
    .globl  findKthPositive
    .type   findKthPositive, @function
findKthPositive:
    movl    %edx, %eax              # remaining k
    xorl    %edx, %edx              # prev = 0
    xorl    %ecx, %ecx              # i = 0

.Lkp_loop:
    cmpl    %esi, %ecx
    jge     .Lkp_done
    movl    (%rdi,%rcx,4), %r8d
    movl    %r8d, %r9d
    subl    %edx, %r9d
    decl    %r9d                    # missing count in (prev, arr[i])
    cmpl    %r9d, %eax
    jle     .Lkp_done               # answer lies in this gap
    subl    %r9d, %eax
    movl    %r8d, %edx              # prev = arr[i]
    incl    %ecx
    jmp     .Lkp_loop

.Lkp_done:
    addl    %edx, %eax              # prev + remaining k
    ret
    .size   findKthPositive, .-findKthPositive

    .section .note.GNU-stack,"",@progbits