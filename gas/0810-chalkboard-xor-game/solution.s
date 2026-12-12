# LeetCode 810. Chalkboard XOR Game
# int xorGame(int *nums, int numsSize)
#
# 结论：整体异或为 0，或元素个数为偶数时，先手必胜。
#
# System V AMD64 ABI: rdi = nums, esi = numsSize, 返回值 eax

    .text
    .globl  xorGame
    .type   xorGame, @function
xorGame:
    xorl    %eax, %eax
    xorl    %ecx, %ecx
.Lxg_l:
    cmpl    %esi, %ecx
    jge     .Lxg_d
    movslq  %ecx, %rdx
    xorl    (%rdi,%rdx,4), %eax
    incl    %ecx
    jmp     .Lxg_l
.Lxg_d:
    testl   %eax, %eax
    jz      .Lxg_yes
    testl   $1, %esi
    jnz     .Lxg_no
.Lxg_yes:
    movl    $1, %eax
    ret
.Lxg_no:
    xorl    %eax, %eax
    ret
    .size   xorGame, .-xorGame

    .section .note.GNU-stack,"",@progbits
