# LeetCode 775. Global and Local Inversions
# int isIdealPermutation(int *nums, int numsSize)
#
# 全局逆序不少于局部逆序。两者相等当且仅当不存在距离 >= 2 的逆序，
# 对排列来说等价于每个元素与下标的偏移不超过 1。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  isIdealPermutation
    .type   isIdealPermutation, @function
isIdealPermutation:
    xorl    %ecx, %ecx
.Lip_loop:
    cmpl    %esi, %ecx
    jge     .Lip_yes
    movslq  %ecx, %rax
    movl    (%rdi,%rax,4), %edx
    subl    %ecx, %edx
    cmpl    $1, %edx
    jg      .Lip_no
    cmpl    $-1, %edx
    jl      .Lip_no
    incl    %ecx
    jmp     .Lip_loop
.Lip_yes:
    movl    $1, %eax
    ret
.Lip_no:
    xorl    %eax, %eax
    ret
    .size   isIdealPermutation, .-isIdealPermutation

    .section .note.GNU-stack,"",@progbits
