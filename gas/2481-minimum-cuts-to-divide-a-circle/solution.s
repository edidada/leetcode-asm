# LeetCode 2481. Minimum Cuts to Divide a Circle
# int numberOfCuts(int n)
# n == 1 时无需切割返回 0，其余情况 n 等分需要 n 刀。
#
# System V AMD64 ABI: edi = n, 返回值 eax

    .text
    .globl  numberOfCuts
    .type   numberOfCuts, @function
numberOfCuts:
    movl    %edi, %eax
    cmpl    $1, %edi
    jne     .Lnc_done
    xorl    %eax, %eax
.Lnc_done:
    ret
    .size   numberOfCuts, .-numberOfCuts

    .section .note.GNU-stack,"",@progbits