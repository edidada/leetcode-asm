# LeetCode 1884. Egg Drop With 2 Eggs and N Floors
# int twoEggDrop(int n)
# 用 k 次操作最多能覆盖 k(k+1)/2 层，找最小的 k 使该值不小于 n。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  twoEggDrop
    .type   twoEggDrop, @function
twoEggDrop:
    movl    $1, %eax
.Lte_loop:
    movl    %eax, %ecx
    leal    1(%rcx), %edx
    imull   %edx, %ecx
    shrl    $1, %ecx                # k(k+1)/2
    cmpl    %edi, %ecx
    jge     .Lte_done
    incl    %eax
    jmp     .Lte_loop
.Lte_done:
    ret
    .size   twoEggDrop, .-twoEggDrop

    .section .note.GNU-stack,"",@progbits