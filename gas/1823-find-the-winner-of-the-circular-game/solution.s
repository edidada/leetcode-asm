# LeetCode 1823. Find the Winner of the Circular Game
# int findTheWinner(int n, int k)
# 约瑟夫环递推：f(1) = 0，f(i) = (f(i-1) + k) % i，最后加 1。
#
# System V AMD64 ABI: edi = n, esi = k

    .text
    .globl  findTheWinner
    .type   findTheWinner, @function
findTheWinner:
    xorl    %eax, %eax              # res = 0
    movl    $2, %ecx                # i = 2
.Lfw_loop:
    cmpl    %edi, %ecx
    jg      .Lfw_done
    addl    %esi, %eax
    xorl    %edx, %edx
    divl    %ecx                    # eax = (res + k) / i, edx = 余数
    movl    %edx, %eax
    incl    %ecx
    jmp     .Lfw_loop
.Lfw_done:
    incl    %eax
    ret
    .size   findTheWinner, .-findTheWinner

    .section .note.GNU-stack,"",@progbits