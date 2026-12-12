# LeetCode 3178. Find the Child Who Has the Ball After K Seconds
# int numberOfChild(int n, int k)
# 球在 0..n-1 之间往返，周期为 2*(n-1)。
# 令 t = k % (2*(n-1))：t < n 时位置为 t，否则为 2*(n-1) - t。
#
# System V AMD64 ABI: edi = n, esi = k, 返回值 eax

    .text
    .globl  numberOfChild
    .type   numberOfChild, @function
numberOfChild:
    leal    -1(%rdi), %ecx
    addl    %ecx, %ecx              # cycle = 2 * (n - 1)
    movl    %esi, %eax
    xorl    %edx, %edx
    divl    %ecx                    # edx = k % cycle

    movl    %edx, %eax              # t
    cmpl    %edi, %eax
    jl      .Lnc_done
    leal    -1(%rdi), %ecx
    addl    %ecx, %ecx
    subl    %eax, %ecx              # 2*(n-1) - t
    movl    %ecx, %eax

.Lnc_done:
    ret
    .size   numberOfChild, .-numberOfChild

    .section .note.GNU-stack,"",@progbits