# LeetCode 2750. Ways to Split Array Into Good Subarrays
# int numberOfGoodSubarraySplits(int *nums, int numsSize)
# 每个子数组必须恰好包含一个 1。相邻两个 1 之间若有 z 个 0，
# 则切分位置有 z + 1 种选择，把所有选择数相乘并对 1e9+7 取模。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  numberOfGoodSubarraySplits
    .type   numberOfGoodSubarraySplits, @function
numberOfGoodSubarraySplits:
    xorl    %eax, %eax              # 答案（0 表示还没遇到 1）
    xorl    %ecx, %ecx              # 下标
    xorl    %edx, %edx              # 上一个 1 之后的 0 个数

.Lngs_find_first:
    cmpl    %esi, %ecx
    jge     .Lngs_done
    cmpl    $0, (%rdi,%rcx,4)
    jne     .Lngs_first_one
    incl    %ecx
    jmp     .Lngs_find_first

.Lngs_first_one:
    movl    $1, %eax
    incl    %ecx

.Lngs_loop:
    cmpl    %esi, %ecx
    jge     .Lngs_done
    cmpl    $0, (%rdi,%rcx,4)
    je      .Lngs_zero
    leal    1(%rdx), %edx           # 可选切分位置数
    movq    %rax, %r8
    imulq   %rdx, %r8               # ans * (zeros + 1)
    movq    %r8, %rax
    xorl    %edx, %edx
    movl    $1000000007, %r9d
    divq    %r9
    movq    %rdx, %rax              # 取余
    xorl    %edx, %edx
    incl    %ecx
    jmp     .Lngs_loop

.Lngs_zero:
    incl    %edx
    incl    %ecx
    jmp     .Lngs_loop

.Lngs_done:
    ret
    .size   numberOfGoodSubarraySplits, .-numberOfGoodSubarraySplits

    .section .note.GNU-stack,"",@progbits