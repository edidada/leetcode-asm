# LeetCode 2439. Minimize Maximum of Array
# int minimizeArrayValue(int *nums, int numsSize)
# 答案为所有前缀平均值的上取整的最大值。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  minimizeArrayValue
    .type   minimizeArrayValue, @function
minimizeArrayValue:
    xorl    %r8d, %r8d              # 前缀和（64 位）
    xorl    %ecx, %ecx              # 下标
    xorl    %r9d, %r9d              # 最优值
.Lma_loop:
    cmpl    %esi, %ecx
    jge     .Lma_done
    movslq  (%rdi,%rcx,4), %rax
    addq    %rax, %r8

    leaq    1(%rcx), %r10           # 元素个数
    movq    %r8, %rax
    addq    %rcx, %rax              # sum + count - 1，实现上取整
    xorl    %edx, %edx
    divq    %r10
    cmpl    %r9d, %eax
    jle     .Lma_next
    movl    %eax, %r9d
.Lma_next:
    incl    %ecx
    jmp     .Lma_loop

.Lma_done:
    movl    %r9d, %eax
    ret
    .size   minimizeArrayValue, .-minimizeArrayValue

    .section .note.GNU-stack,"",@progbits