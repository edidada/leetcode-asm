# LeetCode 2317. Maximum XOR After Operations
# int maximumXOR(int *nums, int numsSize)
# 所有元素的异或结果中，某一位为 1 当且仅当该位在奇数个元素中为 1。
# 通过操作可以调整每个元素的位，使得任意一个在原数组中出现过的位
# 都能被安排到异或结果中。因此答案就是所有元素的按位或。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  maximumXOR
    .type   maximumXOR, @function
maximumXOR:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lmx_loop:
    cmpl    %esi, %ecx
    jge     .Lmx_done
    orl     (%rdi,%rcx,4), %eax
    incl    %ecx
    jmp     .Lmx_loop
.Lmx_done:
    ret
    .size   maximumXOR, .-maximumXOR

    .section .note.GNU-stack,"",@progbits